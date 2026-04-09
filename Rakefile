require 'rubygems'
require 'rake'
require 'fileutils'

include FileUtils

HOMEDIR = File.expand_path('~')
DOTFILES_REPO_DIR = File.join(HOMEDIR, '.dotfiles')
CONFIG_FILES = %w(ackrc autotest bash_profile bashrc colordiffrc gemrc gitconfig gitignore gitk htoprc irbrc rdebugrc rspec vim vimrc gvimrc asdfrc default-gems psqlrc tool-versions)

desc 'link Sublime Text 2 Preferences'
task 'link:sublime-prefs' => ['link:dotfiles-repo'] do
  # backup whatever User settings already exist
  user_prefs_dir = File.expand_path('~/Library/Application Support/Sublime Text 2/Packages/User')

  if File.exists?(user_prefs_dir)
    puts "backing up User Preferences (#{user_prefs_dir})..."
    mv user_prefs_dir, "#{user_prefs_dir}.#{Time.now.to_i}.bak"
  end

  # create link to versioned preferences
  ln_s File.join(DOTFILES_REPO_DIR, 'sublime_text_2', 'Packages', 'User'), user_prefs_dir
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
    if File.exist?(config_filepath)
      puts "overwrite #{config_filepath}?"
      next unless STDIN.gets.chomp.downcase.chars.first == "y"
      rm_rf config_filepath
    end

    ln_s File.join(".dotfiles", config), config_filepath    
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
  sh "brew bundle install --file=#{brewfile}"
end

desc 'snapshot current Homebrew packages into Brewfile'
task 'brew:dump' => ['link:dotfiles-repo'] do
  brewfile = File.join(DOTFILES_REPO_DIR, 'Brewfile')
  sh "brew bundle dump --file=#{brewfile} --force"
  puts "Brewfile updated at #{brewfile}"
end

desc 'full setup: link dotfiles, install brew packages, configure asdf'
task setup: ['link:dotfiles-repo', 'link:home-dir', 'setup:brew', 'link:gh', 'link:k9s', 'setup:asdf']
