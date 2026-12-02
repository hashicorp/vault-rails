# Copyright IBM Corp. 2015, 2025
# SPDX-License-Identifier: MPL-2.0

module Vault
  module Rails
    module JSONSerializer
      # Keyword options only: json 3 takes no positional options hash and has no create_additions option (JSON.parse
      # never creates objects from "json_class" there). max_nesting was misspelt max_nested, which json 2 ignored and
      # json 3 rejects.
      DECODE_OPTIONS = {
        max_nesting: false,
      }.freeze

      def self.encode(raw)
        _init!

        JSON.generate(raw)
      end

      def self.decode(raw)
        _init!

        return nil if raw == nil || raw == ""

        JSON.parse(raw, **DECODE_OPTIONS)
      end

      protected

      def self._init!
        return if defined?(@_init)
        require "json"
        @_init = true
      end
    end
  end
end
