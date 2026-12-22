-- pkgdown shows each author in its own paragraph and joins them with no
-- space. Collapse the authors into one comma-separated line, each name
-- followed by an ORCID icon link. The icon comes from Font Awesome, which
-- pkgdown already loads. It uses the ORCID green, as in the PDF, because
-- pkgdown would otherwise colour it like a link.
function Meta(meta)
  if not FORMAT:match("html") then return nil end
  local authors = meta.authors
  if not authors then return nil end

  local combined = pandoc.Inlines({})
  for i, author in ipairs(authors) do
    if i > 1 then
      combined:insert(pandoc.Str(","))
      combined:insert(pandoc.Space())
    end
    -- Keep each name and its icon on the same line
    combined:insert(pandoc.RawInline("html", '<span style="white-space: nowrap">'))
    combined:insert(pandoc.Str(pandoc.utils.stringify(author.name.literal)))
    if author.orcid then
      local orcid = pandoc.utils.stringify(author.orcid)
      combined:insert(pandoc.RawInline(
        "html",
        ' <a href="https://orcid.org/' .. orcid .. '" aria-label="ORCID of ' ..
          pandoc.utils.stringify(author.name.literal) ..
          '"><i class="fa-brands fa-orcid" style="color: #A6CE39"></i></a>'
      ))
    end
    combined:insert(pandoc.RawInline("html", "</span>"))
  end

  meta.author = pandoc.MetaInlines(combined)
  -- Without affiliations, Quarto's own title block lists only the authors
  meta["by-affiliation"] = nil
  return meta
end
