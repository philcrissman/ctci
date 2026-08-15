# frozen_string_literal: true

require "rake/testtask"
require "yaml"
require "fileutils"

ROOT = __dir__

Rake::TestTask.new(:test) do |t|
  t.libs = %w[lib solutions test]
  t.test_files = FileList["test/**/*_test.rb", "test/**/test_*.rb"].uniq
  t.warning = false
end

task default: :test

# ---------------------------------------------------------------------------
# problems.yml, and the files that fall out of it
# ---------------------------------------------------------------------------

module Manifest
  PATH = File.join(ROOT, "problems.yml")

  module_function

  def all
    @all ||= YAML.load_file(PATH)
  end

  # "4.5" finds one entry. "16.25" finds both LRU variants, since the whole
  # point of that one is that it gets written twice.
  def lookup(number)
    number = number.to_s.strip
    return { number => all[number] } if all.key?(number)

    matches = all.select { |key, _| key.start_with?("#{number}-") }
    if matches.empty?
      abort "No such problem: #{number}. Try `rake plan` for the rotation."
    end
    matches
  end

  def chapter_dir(entry)
    format("ch%02d", entry.fetch("chapter"))
  end

  def solution_path(entry)
    File.join(ROOT, "solutions", chapter_dir(entry), "#{entry.fetch('file')}.rb")
  end

  def test_path(entry)
    File.join(ROOT, "test", chapter_dir(entry), "#{entry.fetch('file')}_test.rb")
  end

  def require_path(entry)
    File.join(chapter_dir(entry), entry.fetch("file"))
  end

  def test_class(number, entry)
    prefix = chapter_dir(entry).capitalize
    "#{prefix}#{entry.fetch('file').split('_').first.capitalize}#{entry.fetch('name')}Test"
  end

  def wrap(text, width, indent)
    text.to_s.split(/\s+/).reject(&:empty?).each_with_object([""]) do |word, lines|
      if lines.last.empty?
        lines[-1] = word
      elsif lines.last.length + 1 + word.length <= width
        lines[-1] = "#{lines.last} #{word}"
      else
        lines << word
      end
    end.map { |line| "#{indent}# #{line}".rstrip }.join("\n")
  end

  def stub_source(number, entry)
    name = entry.fetch("name")
    marker = "#{number} #{entry.fetch('title')}"
    methods = Array(entry["methods"])
    methods = ["call"] if methods.empty?

    body = methods.map do |signature|
      [
        "    def #{signature}",
        %(      raise NotImplementedError, "#{marker}"),
        "    end"
      ].join("\n")
    end.join("\n\n")

    opener =
      if entry.fetch("kind") == "class"
        "  class #{name}"
      else
        "  module #{name}\n    module_function\n"
      end

    <<~RUBY
      # frozen_string_literal: true

      # #{marker}
      #
      #{wrap(entry['statement'], 74, '')}

      module CTCI
      #{opener}
      #{body}
        end
      end
    RUBY
  end

  def test_source(number, entry)
    <<~RUBY
      # frozen_string_literal: true

      require "test_helper"
      require "#{require_path(entry)}"

      # #{number} #{entry.fetch('title')}
      class #{test_class(number, entry)} < Minitest::Test
        def test_placeholder
          skip "no tests written for #{number} yet"
        end
      end
    RUBY
  end

  def stub?(number, entry, path)
    File.exist?(path) && File.read(path) == stub_source(number, entry)
  end

  def next_attic_path(entry)
    loop_number = 1
    loop_number += 1 while File.exist?(attic_path(entry, loop_number))
    attic_path(entry, loop_number)
  end

  def attic_path(entry, loop_number)
    File.join(ROOT, "attic", "loop#{loop_number}", chapter_dir(entry),
              "#{entry.fetch('file')}.rb")
  end

  def write(path, contents)
    FileUtils.mkdir_p(File.dirname(path))
    File.write(path, contents)
  end

  def relative(path)
    path.delete_prefix("#{ROOT}/")
  end
end

desc "Create the solution stub and test skeleton for a problem, e.g. rake stub[4.5]"
task :stub, [:problem] do |_t, args|
  abort "usage: rake stub[4.5]" if args[:problem].nil?

  Manifest.lookup(args[:problem]).each do |number, entry|
    solution = Manifest.solution_path(entry)
    if File.exist?(solution)
      puts "exists  #{Manifest.relative(solution)}"
    else
      Manifest.write(solution, Manifest.stub_source(number, entry))
      puts "stub    #{Manifest.relative(solution)}"
    end

    test = Manifest.test_path(entry)
    if File.exist?(test)
      puts "exists  #{Manifest.relative(test)}"
    else
      Manifest.write(test, Manifest.test_source(number, entry))
      puts "test    #{Manifest.relative(test)}"
    end
  end
end

desc "Move a solution to the attic and leave a fresh stub, e.g. rake retire[4.5]"
task :retire, [:problem] do |_t, args|
  abort "usage: rake retire[4.5]" if args[:problem].nil?

  Manifest.lookup(args[:problem]).each do |number, entry|
    solution = Manifest.solution_path(entry)

    unless File.exist?(solution)
      puts "missing #{Manifest.relative(solution)} — nothing to retire"
      next
    end

    if Manifest.stub?(number, entry, solution)
      puts "stub    #{Manifest.relative(solution)} is already empty, left alone"
      next
    end

    attic = Manifest.next_attic_path(entry)
    FileUtils.mkdir_p(File.dirname(attic))
    FileUtils.mv(solution, attic)
    Manifest.write(solution, Manifest.stub_source(number, entry))

    puts "attic   #{Manifest.relative(attic)}"
    puts "stub    #{Manifest.relative(solution)}"
  end
end

desc "Run one problem's tests, e.g. rake focus[4.5]"
task :focus, [:problem] do |_t, args|
  abort "usage: rake focus[4.5]" if args[:problem].nil?

  files = Manifest.lookup(args[:problem]).filter_map do |_number, entry|
    path = Manifest.test_path(entry)
    File.exist?(path) ? path : nil
  end
  abort "no test files for #{args[:problem]}" if files.empty?

  libs = %w[lib solutions test].map { |dir| File.join(ROOT, dir) }.join(File::PATH_SEPARATOR)
  loader = files.map { |f| "require '#{f}'" }.join("; ")
  sh "ruby", "-I#{libs}", "-e", loader
end

desc "Show the rotation and where each problem stands"
task :plan do
  by_loop = Manifest.all.group_by { |_number, entry| entry.fetch("loop") }

  by_loop.keys.sort.each do |loop_number|
    puts "\nLoop #{loop_number}"
    by_loop[loop_number]
      .sort_by { |number, e| [e.fetch("chapter"), number] }
      .each do |number, entry|
        solution = Manifest.solution_path(entry)
        state =
          if !File.exist?(solution) then "—"
          elsif Manifest.stub?(number, entry, solution) then "stub"
          else "written"
          end
        attempts = Dir[File.join(ROOT, "attic", "loop*", Manifest.chapter_dir(entry),
                                 "#{entry.fetch('file')}.rb")].size
        attic = attempts.zero? ? "" : "  (#{attempts} in the attic)"
        puts format("  %-8s %-30s %-8s%s", number, entry.fetch("title"), state, attic)
      end
  end
  puts
end
