require "sinatra"
require "stringio"
Fixnum = Integer unless defined?(Fixnum)
require "data_mapper"
require "dm-serializer"
require_relative "bookmark"

DataMapper::setup(:default, "sqlite3://#{Dir.pwd}/bookmarks.db")
DataMapper.finalize.auto_upgrade!

def get_all_bookmarks
  Bookmark.all(:order => :title)
end
get "/bookmarks" do
  content_type :json
  get_all_bookmarks.to_json
end