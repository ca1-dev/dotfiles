let result = try {
  zoxide init nushell | save -f ~/.zoxide.nu
} catch {|_|
  # if zoxide is not installed, silently fail allowing cd to be used instead
  touch ~/.zoxide.nu
}
