# Use the release's symbol scanner on the actual guest-preprocessed inputs.
MRUBY_ROOT = ARGV.shift
require 'rake'
require_relative 'upstream/lib/mruby/core_ext'
require_relative 'upstream/lib/mruby/presym'
build = Struct.new(:build_dir).new(ARGV.shift)
presym = MRuby::Presym.new(build)
FileUtils.mkdir_p(presym.header_dir)
symbols = presym.scan(ARGV)
presym.write_id_header(symbols)
presym.write_table_header(symbols)
