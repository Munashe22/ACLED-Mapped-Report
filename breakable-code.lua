-- Let long inline code (S3 paths, Spark calls) wrap in the PDF.
-- LaTeX never breaks inside \texttt, so long paths run into the margin.
-- This adds break points after / _ . , ( = and spaces. HTML is untouched.

local MIN_LENGTH = 25

local escapes = {
  ["\\"] = "\\textbackslash{}", ["{"] = "\\{", ["}"] = "\\}",
  ["$"] = "\\$", ["&"] = "\\&", ["#"] = "\\#", ["%"] = "\\%",
  ["^"] = "\\^{}", ["~"] = "\\textasciitilde{}", ["_"] = "\\_",
  ["<"] = "\\textless{}", [">"] = "\\textgreater{}",
}
local breakable = { ["/"] = true, ["_"] = true, ["."] = true, [","] = true,
                    ["("] = true, ["="] = true }

function Code(el)
  if not quarto.doc.is_format("latex") or #el.text < MIN_LENGTH then
    return nil
  end
  local out = {}
  for ch in el.text:gmatch(".") do
    out[#out + 1] = escapes[ch] or ch
    if breakable[ch] then out[#out + 1] = "\\allowbreak{}" end
  end
  return pandoc.RawInline("latex", "\\texttt{" .. table.concat(out) .. "}")
end
