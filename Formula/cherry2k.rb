# typed: false
# frozen_string_literal: true

class Cherry2k < Formula
  desc "AI assistant for your zsh terminal"
  homepage "https://github.com/ddunnock/cherry2k"
  version "0.1.0"
  license "AGPL-3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ddunnock/cherry2k/releases/download/v#{version}/cherry2k-macos-aarch64.tar.gz"
      sha256 "PLACEHOLDER_ARM64_CHECKSUM"
    else
      url "https://github.com/ddunnock/cherry2k/releases/download/v#{version}/cherry2k-macos-x86_64.tar.gz"
      sha256 "PLACEHOLDER_X86_64_CHECKSUM"
    end
  end

  def install
    # Install binary
    bin.install "cherry2k"

    # Install zsh completion (auto-added to $fpath by brew shellenv)
    zsh_completion.install "zsh/completions/_cherry2k"

    # Install plugin file and widgets to pkgshare
    pkgshare.install "zsh/cherry2k.plugin.zsh"
    pkgshare.install "zsh/widgets"
  end

  def caveats
    <<~EOS
      To enable zsh integration, add this line to your ~/.zshrc:
        source $(brew --prefix)/share/cherry2k/cherry2k.plugin.zsh

      Ensure these lines are in your ~/.zprofile:
        eval "$(brew shellenv)"

      And in your ~/.zshrc (for completions):
        autoload -Uz compinit
        compinit

      Available keybindings:
        Ctrl+G    - Toggle AI mode
        * (space) - Enter AI mode
        Backspace - Exit AI mode

      For more information:
        https://github.com/ddunnock/cherry2k#zsh-integration
    EOS
  end

  test do
    assert_match "cherry2k", shell_output("#{bin}/cherry2k --version")
  end
end