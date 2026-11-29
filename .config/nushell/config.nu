match ($env.THEME?) {
    'catppuccin-mocha' => { source themes/catppuccin-mocha.nu }
    _ => { source themes/tokyonight.nu }
}

alias ll = ls -l
alias la = ls -a
alias lla = ls -la
alias gs = git status
alias gl = git log --oneline --graph
alias dev = nix develop -c nu
alias nix-shell = nix-shell --command nu

$env.EDITOR = 'nvim'
$env.NIXPKGS_ALLOW_UNFREE = 1

$env.config.show_banner = false

$env.config.edit_mode = 'vi'
$env.config.buffer_editor = 'nvim'
$env.config.cursor_shape.vi_insert = 'line'
$env.config.cursor_shape.vi_normal = 'block'

$env.config.table.mode = 'single'
$env.config.table.index_mode = 'auto'

$env.config.filesize.unit = 'metric'

$env.config.keybindings ++= [
  {
    name: acceptHistoryHint
    modifier: control
    keycode: char_f
    mode: [vi_normal vi_insert]
    event: [
      { send: HistoryHintComplete }
    ]
  }
]

$env.path ++= ['~/.local/bin', '~/.cargo/bin']

# prompt
$env.PROMPT_COMMAND_RIGHT = {||}

let indicator = $'(ansi $env.config.color_config.prompt_indicator)❯ '
$env.PROMPT_INDICATOR = $indicator
$env.PROMPT_INDICATOR_VI_NORMAL = $indicator
$env.PROMPT_INDICATOR_VI_INSERT = $indicator

def git-info [] {
    let branch_result = git branch --show-current | complete
    let branch = $branch_result.stdout | str trim

    let git_info = if ($branch | is-empty) {
        ''
    } else {
        let unstaged = (git diff --quiet | complete).exit_code == 1
        let staged = (git diff --cached --quiet | complete).exit_code == 1

        let bang = if $unstaged { '!' } else { '' }
        let plus = if $staged { '+' } else { '' }
        let sep = if $unstaged or $staged { ' ' } else { '' }

        $'(ansi $env.config.color_config.git_branch) ($branch)(ansi $env.config.color_config.git_indicator)($sep)($bang)($plus)(ansi reset)'
    }

    $'($git_info)'
}

def prompt-path [] {
    let dir = match (do -i { $env.PWD | path relative-to $nu.home-dir }) {
        null => $env.PWD
        '' => '~'
        $relative_pwd => ([~ $relative_pwd] | path join)
    }

    let colors: record<path: string, separator: string> = match [(config use-colors), (is-admin)] {
        [false, _] => {path: '', separator: ''}
        [true, true] => {path: (ansi red_bold), separator: (ansi light_red_bold)}
        [true, false] => {path: (ansi $env.config.color_config.prompt_path), separator: (ansi $env.config.color_config.prompt_path_sep)}
    }
    let path_segment = $'($colors.path)($dir)(ansi reset)'
    $path_segment | str replace --all (char path_sep) $'($colors.separator)(char path_sep)($colors.path)'
}

$env.PROMPT_COMMAND = {||
    let path = prompt-path
    let git = git-info
    let sep = if (git-info | is-empty) { '' } else { ' ' }
    $'($path)($sep)($git) '
}

# newline between prompts
$env.__prompt_seen = false
$env.config.hooks.pre_prompt = (
    $env.config.hooks.pre_prompt
    | append {||
        if $env.__prompt_seen {
            print ''
        } else {
            $env.__prompt_seen = true
        }
    }
)

# window title
$env.config.shell_integration.osc2 = false

def title-pwd [] {
    $env.PWD
    | str replace $nu.home-dir '~'
    | str replace --all --regex '/' '//'
    | str replace --all --regex '(/[.]*[^/])[^/]*/' '${1}'
    | str replace --all --regex '//' '/'
}

$env.config.hooks.pre_prompt = (
    $env.config.hooks.pre_prompt
    | append {||
        print -n $"(ansi title)nu \((title-pwd)\)(ansi st)"
    }
)

$env.config.hooks.pre_execution = ($env.config.hooks.pre_execution | append {||
        let cmd = (commandline | str trim | split words | first)
        print -n $"(ansi title)($cmd) \((title-pwd)\)(ansi st)"
    }
)

def mutt [account: int] {
  with-env { ACCOUNT_NUMBER: ($account | into string) } {
    ^neomutt
  }
}

source ~/.zoxide.nu
rm ~/.zoxide.nu

