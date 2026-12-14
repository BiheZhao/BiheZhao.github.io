require "bibtex"

# Keep previously shared paper URLs working when an arXiv ID is added.
Jekyll::Hooks.register :pages, :pre_render do |page, payload|
  key = page.data["paper_key"]
  next unless key

  paper = BibTeX.open(page.site.in_source_dir("_bibliography", "papers.bib"))[key]
  arxiv = paper[:arxiv].to_s.strip
  payload["paper_url"] = if arxiv.empty?
                           "/assets/pdf/#{paper[:pdf]}"
                         else
                           "https://arxiv.org/abs/#{arxiv}"
                         end
end
