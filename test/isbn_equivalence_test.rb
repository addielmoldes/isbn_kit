# frozen_string_literal: true

require "minitest/autorun"
require_relative "../lib/isbn_kit"

describe "ISBN equivalence test" do
  describe "With ISBN-10" do
    isbn10 = IsbnKit::Isbn.new "8493801313"

    describe "With the same ISBN-10" do
      it "must return true" do
        _(isbn10.equivalent?("8493801313")).must_equal true
      end
    end
    describe "With an invalid ISBN" do
      it "must return false" do
        _(isbn10.equivalent?("123456789X")).must_equal false
      end
    end
    describe "With a non equivalent ISBN" do
      it "must return false" do
        _(isbn10.equivalent?("9788494335433")).must_equal false
      end
    end
    describe "With an equivalent ISBN" do
      it "must return true" do
        _(isbn10.equivalent?("9788493801311")).must_equal true
      end
    end
    describe "With another IsbnKit::Isbn instance" do
      it "must return true" do
        _(isbn10.equivalent?(IsbnKit::Isbn.new("9788493801311"))).must_equal true
      end
    end
  end

  describe "With ISBN-13" do
    isbn13 = IsbnKit::Isbn.new "9788493801311"

    describe "With the same ISBN-10" do
      it "must return true" do
        _(isbn13.equivalent?("9788493801311")).must_equal true
      end
    end
    describe "With an invalid ISBN" do
      it "must return false" do
        _(isbn13.equivalent?("123456789X")).must_equal false
      end
    end
    describe "With a non equivalent ISBN" do
      it "must return false" do
        _(isbn13.equivalent?("849433543X")).must_equal false
      end
    end
    describe "With an equivalent ISBN" do
      it "must return true" do
        _(isbn13.equivalent?("8493801313")).must_equal true
      end
    end
    describe "With another IsbnKit::Isbn instance" do
      it "must return true" do
        _(isbn13.equivalent?(IsbnKit::Isbn.new("8493801313"))).must_equal true
      end
    end
  end
end
