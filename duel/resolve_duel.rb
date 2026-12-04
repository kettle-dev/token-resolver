# frozen_string_literal: true

require "token-resolver"

setup do
  @replacements = {
    "KJ|GEM_NAME" => "kettle-family",
    "KJ|GH_ORG" => "kettle-dev",
    "KJ|NAMESPACE" => "Kettle::Family",
    "KJ|MIN_RUBY" => "3.2",
    "KJ|README:TITLE" => "Kettle Family",
    "KJ|README:GH_REPOSITORY_URL" => "https://github.com/kettle-dev/kettle-family",
    "KJ|README:CURRENT_MRI_PLATFORMS" => "Linux and macOS",
    "KJ|CI:EXEC_CMD" => "bundle exec kettle-test"
  }.freeze

  section = <<~MARKDOWN
    ## {KJ|README:TITLE} ({KJ|GEM_NAME})

    Install `{KJ|GEM_NAME}` from RubyGems (requires Ruby >= {KJ|MIN_RUBY}).
    Repository: {KJ|README:GH_REPOSITORY_URL} ({KJ|GH_ORG} / `{KJ|NAMESPACE}`).
    Tested on {KJ|README:CURRENT_MRI_PLATFORMS} via `{KJ|CI:EXEC_CMD}`.
  MARKDOWN

  @config = Token::Resolver::Config.new(separators: ["|", ":"])
  @scanner_config = Token::Resolver::Config.new(separators: ["|", ":"], parser: :scanner)
  @template = section * 20
  @document = Token::Resolver::Document.new(@template, config: @config)
  @resolver = Token::Resolver::Resolve.new
end

duel "document: parse template (parslet)" do
  Token::Resolver::Document.new(@template, config: @config)
end

duel "document: parse template (scanner)" do
  Token::Resolver::Document.new(@template, config: @scanner_config)
end

duel "resolve: parsed document" do
  @resolver.resolve(@document, @replacements)
end

duel "resolve: parse and resolve (parslet)" do
  @resolver.resolve(Token::Resolver::Document.new(@template, config: @config), @replacements)
end

duel "resolve: parse and resolve (scanner)" do
  @resolver.resolve(Token::Resolver::Document.new(@template, config: @scanner_config), @replacements)
end
