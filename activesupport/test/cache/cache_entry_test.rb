# frozen_string_literal: true

require_relative "../abstract_unit"
require "active_support/cache"

class CacheEntryTest < ActiveSupport::TestCase
  def test_expired
    entry = ActiveSupport::Cache::Entry.new("value")
    assert_false entry.expired?, "entry not expired"
    entry = ActiveSupport::Cache::Entry.new("value", expires_in: 60)
    assert_false entry.expired?, "entry not expired"
    Time.stub(:now, Time.at(entry.expires_at + 1)) do
      assert_true entry.expired?, "entry is expired"
    end
  end

  def test_initialize_with_expires_at
    entry = ActiveSupport::Cache::Entry.new("value", expires_in: 60)
    clone = ActiveSupport::Cache::Entry.new("value", expires_at: entry.expires_at)
    assert_equal entry.expires_at, clone.expires_at
  end

  def test_mismatched
    assert_false ActiveSupport::Cache::Entry.new("value").mismatched?("1")
    assert_false ActiveSupport::Cache::Entry.new("value", version: "1").mismatched?(nil)
    assert_false ActiveSupport::Cache::Entry.new("value", version: "1").mismatched?("1")
    assert_true ActiveSupport::Cache::Entry.new("value", version: "1").mismatched?("2")
  end
end
