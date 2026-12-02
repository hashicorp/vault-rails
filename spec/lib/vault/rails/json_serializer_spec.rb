# Copyright IBM Corp. 2015, 2025
# SPDX-License-Identifier: MPL-2.0

require 'spec_helper'

RSpec.describe Vault::Rails::JSONSerializer do
  [
    nil,
    false,
    true,
    "",
    "foo",
    {},
    { "foo" => "bar" },
    [],
    ["foo", "bar"],
    0,
    123,
    0.0,
    0.123,
    0xff,
    123e123
  ].each do |object|
    it "encodes and decodes #{object.inspect}" do
      encoded = described_class.encode(object)
      expect(encoded).to be_a(String)
      decoded = described_class.decode(encoded)
      expect(decoded).to eq(object)
    end
  end

  describe ".decode" do
    subject(:decoded) { described_class.decode(raw) }

    context "with nil" do
      let(:raw) { nil }
      it { is_expected.to eq(nil) }
    end

    context "with an empty string (only possible if column has a default)" do
      let(:raw) { "" }
      it { is_expected.to eq(nil) }
    end

    context "with an object nested deeper than the json default limit of 100" do
      let(:raw) { "[" * 150 + "]" * 150 }
      it { is_expected.to eq(150.times.reduce([]) { |inner, _| [inner] }[0]) }
    end

    context "with a json_class key" do
      let(:raw) { '{"json_class":"Object","foo":"bar"}' }
      it { is_expected.to eq("json_class" => "Object", "foo" => "bar") }
    end
  end
end
