-- PDF only: keeps a caption paragraph ("Taulukko 4: ...", "Kuva 2: ...") on the same page as the
-- table or image directly above it. The captions are plain paragraphs in the Markdown source, so
-- LaTeX would otherwise be free to break the page between the two.
local function is_caption(block)
  if block.t ~= 'Para' then return false end
  local text = pandoc.utils.stringify(block)
  return text:match('^Taulukko%s+%d+[%.:]') ~= nil or text:match('^Kuva%s+%d+[%.:]') ~= nil
end

local function is_captioned(block)
  if block.t == 'Table' then return true end
  -- an image on a paragraph of its own
  return block.t == 'Para' and #block.content == 1 and block.content[1].t == 'Image'
end

function Blocks(blocks)
  local out = pandoc.Blocks({})
  for i, block in ipairs(blocks) do
    if i > 1 and is_caption(block) and is_captioned(blocks[i - 1]) then
      out:insert(pandoc.RawBlock('latex', '\\nopagebreak[4]'))
    end
    out:insert(block)
  end
  return out
end
