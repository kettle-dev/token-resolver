# frozen_string_literal: true

module Token
  module Resolver
    # Parses input text and provides access to the resulting text and token nodes.
    #
    # Document is the primary public API for parsing. By default (`parser: :parslet`)
    # it uses a PEG-first Parslet Grammar with `pre`-delimiter byte-index skipping so
    # plain prose is skipped in C while every candidate token is parsed by Parslet's
    # PEG rules. Set `Config.new(parser: :scanner)` to use the pure compiled `Regexp`
    # scanner for maximum throughput on large documents with many delimiter occurrences.
    #
    # @example Basic usage
    #   doc = Token::Resolver::Document.new("Hello {KJ|NAME}!")
    #   doc.nodes       # => [Text("Hello "), Token(["KJ", "NAME"]), Text("!")]
    #   doc.tokens      # => [Token(["KJ", "NAME"])]
    #   doc.token_keys  # => ["KJ|NAME"]
    #   doc.to_s        # => "Hello {KJ|NAME}!"
    #   doc.text_only?  # => false
    #
    # @example Fast-path for text without tokens
    #   doc = Token::Resolver::Document.new("No tokens here")
    #   doc.text_only?  # => true
    class Document
      # @return [Array<Node::Text, Node::Token>] Parsed nodes
      attr_reader :nodes

      # @return [Config] The config used for parsing
      attr_reader :config

      # Parse input text into a Document.
      #
      # @param input [String] Text to parse for tokens
      # @param config [Config] Token configuration (default: Config.default)
      def initialize(input, config: Config.default)
        @config = config
        @input = input
        @nodes = parse(input)
      end

      # Return only the Token nodes.
      #
      # @return [Array<Node::Token>]
      def tokens
        @tokens ||= @nodes.select(&:token?)
      end

      # Return the unique token keys found in the input.
      #
      # @return [Array<String>]
      def token_keys
        @token_keys ||= tokens.map(&:key).uniq
      end

      # Reconstruct the original input from nodes (roundtrip fidelity).
      #
      # @return [String]
      def to_s
        @nodes.join
      end

      # Whether the input contains no tokens.
      #
      # @return [Boolean]
      def text_only?
        tokens.empty?
      end

      @scanner_cache = {} # rubocop:disable ThreadSafety/MutableClassInstanceVariable
      @scanner_cache_mutex = Mutex.new

      class << self
        # Build (or retrieve from cache) compiled Regexp matchers for a Config.
        #
        # @param config [Config] Token configuration
        # @return [Array(Regexp, Regexp)] [token_pattern, separator_pattern]
        def compiled_patterns(config)
          @scanner_cache_mutex.synchronize do
            @scanner_cache[config] ||= build_patterns(config)
          end
        end

        private

        def build_patterns(config)
          terminators = ([config.post] + config.separators).uniq
          term_lookahead = "(?!#{terminators.map { |t| Regexp.escape(t) }.join("|")})"
          seg_re = "(?:#{term_lookahead}#{config.segment_pattern})+"
          sep_re = config.separators.map { |s| Regexp.escape(s) }.join("|")
          min_rep = config.min_segments - 1
          max_rep = config.max_segments ? (config.max_segments - 1).to_s : ""

          token_re = Regexp.new(
            "\\G#{Regexp.escape(config.pre)}(#{seg_re}(?:(?:#{sep_re})#{seg_re}){#{min_rep},#{max_rep}})#{Regexp.escape(config.post)}"
          )
          sep_split_re = Regexp.new("(?:#{sep_re})")
          [token_re, sep_split_re]
        end
      end

      private

      def parse(input)
        # Fast-path: if input doesn't contain the pre delimiter, no tokens possible
        return [Node::Text.new(input)] if input.nil? || input.empty? || !input.include?(@config.pre)

        if @config.parser == :scanner
          parse_with_scanner(input)
        else
          parse_with_parslet(input)
        end
      end

      def parse_with_scanner(input)
        scan(input)
      rescue RegexpError
        # Fallback to Parslet if a custom segment_pattern isn't directly embeddable
        parse_with_parslet(input)
      end

      def parse_with_parslet(input)
        parser = Grammar.build(@config).new
        return parse_indexed_parslet(input, parser.token) if parser.respond_to?(:token)

        tree = parser.parse(input)
        Transform.apply(tree, @config)
      rescue Parslet::ParseFailed
        # Grammar should never fail, but if it does, treat entire input as text
        [Node::Text.new(input)]
      end

      def parse_indexed_parslet(input, token_atom)
        pre = @config.pre
        pre_step = pre.chr.bytesize
        nodes = []
        text_start = 0
        search_pos = 0
        len = input.bytesize
        source = Parslet::Source.new(input)
        context = Parslet::Atoms::Context.new

        while search_pos < len && (hit = input.byteindex(pre, search_pos))
          source.bytepos = hit
          success, value = token_atom.apply(source, context, false)
          if success
            nodes << Node::Text.new(input.byteslice(text_start, hit - text_start)) if hit > text_start
            segments = Transform.extract_segments(token_atom.flatten(value))
            nodes << Node::Token.new(segments, @config)
            text_start = source.bytepos
            search_pos = text_start
          else
            search_pos = hit + pre_step
          end
        end

        nodes << Node::Text.new(input.byteslice(text_start, len - text_start)) if text_start < len
        nodes
      end

      def scan(input)
        token_re, sep_split_re = self.class.compiled_patterns(@config)
        pre = @config.pre
        nodes = []
        text_start = 0
        search_pos = 0
        len = input.length

        while search_pos < len && (hit = input.index(pre, search_pos))
          match = token_re.match(input, hit)
          if match
            nodes << Node::Text.new(input[text_start...hit]) if hit > text_start
            segments = match[1].split(sep_split_re, -1)
            nodes << Node::Token.new(segments, @config)
            text_start = match.end(0)
            search_pos = text_start
          else
            search_pos = hit + 1
          end
        end

        nodes << Node::Text.new(input[text_start..]) if text_start < len
        nodes
      end
    end
  end
end
