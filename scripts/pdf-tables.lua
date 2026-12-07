-- PDF only: header cells of tables get the HTML look (Figtree semibold, Navy; see "Tables" in
-- templates/rytv.css). The rules, the header underline and the row striping are set in
-- templates/pdf.latex.
-- Not ported: the HTML script that bands "grouped" requirements tables (first header cell "PIR")
-- by group instead of by row. No table in the content matches that rule at the moment.
local function wrap(blocks, before, after)
  if #blocks == 0 then return end
  local function inl(b) return (b.t == 'Plain' or b.t == 'Para') and b.content or nil end
  local first, last = inl(blocks[1]), inl(blocks[#blocks])
  if first then first:insert(1, pandoc.RawInline('latex', before)) end
  if last then last:insert(pandoc.RawInline('latex', after)) end
end

function Table(tbl)
  for _, row in ipairs(tbl.head.rows) do
    for _, cell in ipairs(row.cells) do
      wrap(cell.contents, '{\\figtreesemibold\\color{rytvnavy}', '}')
    end
  end
  return tbl
end
