# frozen_string_literal: true

require "cgi"

# The per-claim pages were merged into one page per Copyright Office class, and
# the old claim URLs had already been shared. A page lists its old paths under
# `redirect_from`, each mapped to the anchor of the claim it now holds:
#
#   redirect_from:
#     /claims/4k-playback/: claim-a
#
# Each old path gets a small static page that forwards to that anchor.
module OpticalEndgame
  class RedirectPage < Jekyll::PageWithoutAFile
    def initialize(site, from, target, title)
      super(site, site.source, from.delete_prefix("/"), "index.html")
      self.data = {
        "layout" => "none",
        "nav_exclude" => true,
        "search_exclude" => true,
        "render_with_liquid" => false,
      }
      self.content = <<~HTML
        <!DOCTYPE html>
        <html lang="#{site.config.fetch("lang", "en")}">
        <head>
        <meta charset="utf-8">
        <title>#{CGI.escapeHTML(title)}</title>
        <link rel="canonical" href="#{CGI.escapeHTML("#{site.config["url"]}#{target}")}">
        <meta name="robots" content="noindex">
        <meta http-equiv="refresh" content="0; url=#{CGI.escapeHTML(target)}">
        </head>
        <body>
        <p><a href="#{CGI.escapeHTML(target)}">#{CGI.escapeHTML(target)}</a></p>
        </body>
        </html>
      HTML
    end
  end

  class RedirectGenerator < Jekyll::Generator
    safe true
    priority :lowest

    def generate(site)
      redirects = site.pages.flat_map do |page|
        (page.data["redirect_from"] || {}).map do |from, anchor|
          target = "#{site.baseurl}#{page.url}##{anchor}"
          RedirectPage.new(site, from, target, page.data["title"].to_s)
        end
      end
      site.pages.concat(redirects)
    end
  end
end
