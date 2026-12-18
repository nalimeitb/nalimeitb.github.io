# frozen_string_literal: true

# Lets blog posts use LaTeX math the way it is written in Overleaf:
#   $...$, \(...\)                     inline math
#   $$...$$, \[...\]                   display math (unnumbered)
#   \begin{equation} ... \end{equation} numbered environments (also align, gather, multline, ...)
#   \label{eq:x}, \eqref{eq:x}, Eq.~\eqref{eq:x}
#
# Before Markdown runs, every math segment is swapped for a placeholder so that Markdown
# cannot touch it (backslashes, underscores, asterisks and | stay exactly as written).
# After Markdown has produced HTML, the placeholders are swapped back and MathJax renders them.
# Code blocks and `inline code` are left alone, so a $ inside code is not treated as math.

require "cgi"

module LatexMath
  ENVIRONMENTS = %w[equation align gather multline alignat flalign eqnarray]
                 .flat_map { |name| [name, "#{name}*"] }

  CODE           = /^(`{3,}|~{3,})[^\n]*\n.*?^\1[ \t]*$|`[^`\n]+`/m
  DISPLAY_DOLLAR = /(?<!\\)\$\$(.+?)\$\$/m
  ENVIRONMENT    = /\\begin\{(#{ENVIRONMENTS.map { |e| Regexp.escape(e) }.join("|")})\}.*?\\end\{\1\}/m
  DISPLAY_SQUARE = /\\\[(.+?)\\\]/m
  INLINE_PAREN   = /\\\((.+?)\\\)/m
  INLINE_DOLLAR  = /(?<![\\$])\$(?!\$)((?:\\.|[^\\$\n]|\n(?!\s*\n))+?)\$/
  REFERENCE      = /(~?)(\\(?:eq)?ref\{[^}\n]*\})/

  PLACEHOLDER = /XXLATEXMATH(\d+)XX/
  CODE_MARK   = /XXLATEXCODE(\d+)XX/

  module_function

  def protect(text, store)
    code = []
    text = text.gsub(CODE) { code << Regexp.last_match(0); "XXLATEXCODE#{code.length - 1}XX" }

    text = text.gsub(DISPLAY_DOLLAR) { stash(store, display("\\[#{Regexp.last_match(1)}\\]")) }
    text = text.gsub(ENVIRONMENT)    { stash(store, display(Regexp.last_match(0))) }
    text = text.gsub(DISPLAY_SQUARE) { stash(store, display("\\[#{Regexp.last_match(1)}\\]")) }
    text = text.gsub(INLINE_PAREN)   { stash(store, inline("\\(#{Regexp.last_match(1)}\\)")) }
    text = text.gsub(INLINE_DOLLAR)  { stash(store, inline("\\(#{Regexp.last_match(1)}\\)")) }
    text = text.gsub(REFERENCE) do
      space = Regexp.last_match(1).empty? ? "" : "&nbsp;"
      stash(store, space + CGI.escapeHTML(Regexp.last_match(2)))
    end

    text.gsub(CODE_MARK) { code[Regexp.last_match(1).to_i] }
  end

  def restore(html, store)
    html = html.gsub(%r{<p>\s*#{PLACEHOLDER.source}\s*</p>}) { store[Regexp.last_match(1).to_i] }
    html.gsub(PLACEHOLDER) { store[Regexp.last_match(1).to_i] }
  end

  def stash(store, html)
    store << html
    "XXLATEXMATH#{store.length - 1}XX"
  end

  def display(tex)
    %(<span class="math-display">#{CGI.escapeHTML(tex)}</span>)
  end

  def inline(tex)
    %(<span class="math-inline">#{CGI.escapeHTML(tex)}</span>)
  end
end

Jekyll::Hooks.register :posts, :pre_render do |post|
  next if post.data["latex"] == false

  store = []
  post.content = LatexMath.protect(post.content, store)
  post.instance_variable_set(:@latex_math_store, store)
end

Jekyll::Hooks.register :posts, :post_convert do |post|
  store = post.instance_variable_get(:@latex_math_store)
  next if store.nil? || store.empty?

  post.content = LatexMath.restore(post.content, store)
end
