# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path("../lib", __dir__)
require "minitest/autorun"
require "jekyll-deskcrew/tag"

class TagTest < Minitest::Test
  def test_builds_the_tag_with_validated_attributes
    tag = JekyllDeskcrew::Tag.build("key" => "pub_abc123", "board" => "acme", "position" => "left", "color" => "#4f46e5")
    assert_includes tag, 'src="https://deskcrew.io/desk.js"'
    assert_includes tag, 'data-key="pub_abc123"'
    assert_includes tag, 'data-board="acme"'
    assert_includes tag, 'data-position="left"'
    assert_includes tag, 'data-color="#4f46e5"'
    assert_match(/ defer><\/script>\z/, tag)
  end

  def test_symbol_keys_and_bad_values
    tag = JekyllDeskcrew::Tag.build(key: "pub_abc123", board: "Not Slug", color: "red", position: "top")
    assert_includes tag, "data-key"
    refute_includes tag, "data-board"
    refute_includes tag, "data-color"
    refute_includes tag, "data-position"
  end

  def test_empty_without_key_or_when_disabled
    assert_equal "", JekyllDeskcrew::Tag.build("key" => "nope")
    assert_equal "", JekyllDeskcrew::Tag.build("key" => "pub_abc123", "enabled" => false)
    assert_equal "", JekyllDeskcrew::Tag.build(nil)
  end

  def test_greeting_is_escaped
    tag = JekyllDeskcrew::Tag.build("key" => "pub_abc123", "greeting" => '"><img src=x>')
    refute_includes tag, "<img"
  end

  def test_inject_once_before_body
    tag = JekyllDeskcrew::Tag.build("key" => "pub_abc123")
    once = JekyllDeskcrew::Tag.inject("<html><body><p>x</p></body></html>", tag)
    assert_match(%r{desk\.js.*</body>}m, once)
    assert_equal 1, JekyllDeskcrew::Tag.inject(once, tag).scan("desk.js").length
    assert_equal "no body", JekyllDeskcrew::Tag.inject("no body", tag)
  end
end
