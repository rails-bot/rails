# frozen_string_literal: true

require_relative "../../abstract_unit"
require "active_support/core_ext/object/inclusion"

class InTest < ActiveSupport::TestCase
  def test_in_array
    assert_true 1.in?([1, 2])
    assert_false 3.in?([1, 2])
  end

  def test_in_hash
    h = { "a" => 100, "b" => 200 }
    assert_true "a".in?(h)
    assert_false "z".in?(h)
  end

  def test_in_string
    assert_true "lo".in?("hello")
    assert_false "ol".in?("hello")
    assert ?h.in?("hello")
  end

  def test_in_range
    assert_true 25.in?(1..50)
    assert_false 75.in?(1..50)
  end

  def test_in_set
    s = Set.new([1, 2])
    assert_true 1.in?(s)
    assert_false 3.in?(s)
  end

  def test_in_date_range
    assert_true Date.today.in?(..Date.tomorrow)
    assert_false Date.today.in?(Date.tomorrow..)
  end

  module A
  end
  class B
    include A
  end
  class C < B
  end
  class D
  end

  def test_in_module
    assert_true A.in?(B)
    assert_true A.in?(C)
    assert_false A.in?(A)
    assert_false A.in?(D)
  end

  def test_no_method_catching
    assert_raise(ArgumentError) { 1.in?(1) }
  end

  def test_presence_in
    assert_equal "stuff", "stuff".presence_in(%w( lots of stuff ))
    assert_nil "stuff".presence_in(%w( lots of crap ))
    assert_raise(ArgumentError) { 1.presence_in(1) }
  end
end
