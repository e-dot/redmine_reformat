Redmine::Plugin.register :redmine_reformat do
  name 'Redmine richtext conversion plugin'
  author 'Martin Cizek, Orchitech Solutions'
  author_url 'https://orchi.tech/'
  description 'Rake task providing configurable format conversions.'
  version '0.8.10' # CLAUDE CORRECTION 20261216-4, -13, -15 à -19, -21 à -28, -30, -31 et -33 à -35 : version adaptée à Redmine 7 (Replay)
  hidden true if respond_to? :hidden

  requires_redmine version_or_higher: '4.0.0'
end

# CLAUDE CORRECTION 20261216-4 : fichiers qui demandent les gems retirées du Gemfile, exclus du
# chargement de Rails. En production, Rails charge tout le code des plugins au démarrage : sans cela,
# Redmine ne démarrerait plus. Le service HTTP (rake reformat:microservice), le convertisseur Ws et
# les convertisseurs Markdown -> CommonMark ne sont donc pas disponibles dans cette version.
REDMINE_REFORMAT_EXCLUS = %w[
  microservice.rb
  converters/ws
  converters/gfm_editor.rb
  converters/markdown_to_commonmark
  converters/commonmark_list_formatter
].map { |chemin| File.join(__dir__, 'lib', 'redmine_reformat', chemin) }.freeze unless defined?(REDMINE_REFORMAT_EXCLUS)
Rails.autoloaders.each do |loader|
  REDMINE_REFORMAT_EXCLUS.each { |chemin| loader.ignore(chemin) }
end
