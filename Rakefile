require 'rubygems'
require 'rake'
require 'fileutils'
require 'shellwords'

include FileUtils

HOMEDIR = File.expand_path('~')
DOTFILES_REPO_DIR = File.join(HOMEDIR, '.dotfiles')
CONFIG_FILES = %w(ackrc autotest bash_profile bashrc colordiffrc gemrc gitconfig gitignore gitk htoprc irbrc rdebugrc rspec vim vimrc gvimrc asdfrc default-gems psqlrc tool-versions zshenv zprofile zshrc)

# Rake often runs with a minimal PATH (no login shell), so `brew` is missing (exit 127)
# until shellenv is added to ~/.zprofile. Prefer well-known install locations.
def brew_bin
  %w(/opt/homebrew/bin/brew /usr/local/bin/brew).detect { |p| File.executable?(p) } || 'brew'
end

desc 'link the dotfiles repo to the home directory'
task 'link:dotfiles-repo' do
  if File.symlink?(DOTFILES_REPO_DIR) && File.readlink(DOTFILES_REPO_DIR) == pwd
    next
  end

  puts "linking '#{DOTFILES_REPO_DIR}' to '#{pwd}'"
  ln_s pwd, DOTFILES_REPO_DIR
end

desc 'link home directory dot files'
task 'link:home-dir' do
  CONFIG_FILES.each do |config|
    config_filepath = File.join(HOMEDIR, ".#{config}")
    desired_target  = File.join(".dotfiles", config)

    # Already a symlink pointing where we want? Nothing to do.
    if File.symlink?(config_filepath) && File.readlink(config_filepath) == desired_target
      next
    end

    # Something is there (real file, directory, or a symlink to elsewhere)
    # — confirm before we stomp it.
    if File.symlink?(config_filepath) || File.exist?(config_filepath)
      puts "overwrite #{config_filepath}?"
      next unless STDIN.gets.chomp.downcase.chars.first == "y"
      rm_rf config_filepath
    end

    ln_s desired_target, config_filepath
  end
end

desc 'link Cursor editor settings'
task 'link:cursor' => ['link:dotfiles-repo'] do
  cursor_user_dir = File.join(HOMEDIR, 'Library', 'Application Support', 'Cursor', 'User')
  mkdir_p cursor_user_dir

  %w(settings.json keybindings.json).each do |config|
    target = File.join(cursor_user_dir, config)
    source = File.join(DOTFILES_REPO_DIR, 'cursor', config)

    if File.exist?(target) && !File.symlink?(target)
      puts "overwrite #{target}?"
      next unless STDIN.gets.chomp.downcase.chars.first == "y"
      rm_rf target
    end

    ln_sf source, target
  end
end

desc 'link gh CLI config'
task 'link:gh' => ['link:dotfiles-repo'] do
  gh_config_dir = File.join(HOMEDIR, '.config', 'gh')
  mkdir_p gh_config_dir

  target = File.join(gh_config_dir, 'config.yml')
  source = File.join(DOTFILES_REPO_DIR, 'gh', 'config.yml')

  if File.exist?(target) && !File.symlink?(target)
    puts "overwrite #{target}?"
    next unless STDIN.gets.chomp.downcase.chars.first == "y"
    rm_rf target
  end

  ln_sf source, target
end

desc 'link k9s aliases'
task 'link:k9s' => ['link:dotfiles-repo'] do
  k9s_dir = File.join(HOMEDIR, 'Library', 'Application Support', 'k9s')
  mkdir_p k9s_dir

  target = File.join(k9s_dir, 'aliases.yaml')
  source = File.join(DOTFILES_REPO_DIR, 'k9s', 'aliases.yaml')

  if File.exist?(target) && !File.symlink?(target)
    puts "overwrite #{target}?"
    next unless STDIN.gets.chomp.downcase.chars.first == "y"
    rm_rf target
  end

  ln_sf source, target
end

desc 'link OSX autocorrect spellings'
task 'link:spellings' do
  ln_s File.join(DOTFILES_REPO_DIR, "osx-dictionary/LocalDictionary"), File.join(HOMEDIR, "Library/Spelling/LocalDictionary")
end

ASDF_PLUGINS = %w(elixir erlang golang kubectl ruby terraform)

desc 'install asdf plugins and global tool versions'
task 'setup:asdf' do
  ASDF_PLUGINS.each do |plugin|
    sh "asdf plugin add #{plugin}" do |ok, _|
      puts "#{plugin} plugin already installed" unless ok
    end
  end

  tool_versions = File.join(HOMEDIR, '.tool-versions')
  if File.exist?(tool_versions)
    File.readlines(tool_versions).each do |line|
      plugin, version = line.strip.split(/\s+/, 2)
      next if plugin.nil? || plugin.empty?
      sh "asdf install #{plugin} #{version}"
    end
  end
end

desc 'install Homebrew packages from Brewfile'
task 'setup:brew' => ['link:dotfiles-repo'] do
  brewfile = File.join(DOTFILES_REPO_DIR, 'Brewfile')
  sh "#{brew_bin} bundle install --file=#{Shellwords.escape(brewfile)}"
end

desc 'snapshot current Homebrew packages into Brewfile'
task 'brew:dump' => ['link:dotfiles-repo'] do
  brewfile = File.join(DOTFILES_REPO_DIR, 'Brewfile')
  sh "#{brew_bin} bundle dump --file=#{Shellwords.escape(brewfile)} --force"
  puts "Brewfile updated at #{brewfile}"
end

desc 'full setup: link dotfiles, install brew packages, configure asdf'
task setup: ['link:dotfiles-repo', 'link:home-dir', 'setup:brew', 'link:gh', 'link:k9s', 'setup:asdf']
