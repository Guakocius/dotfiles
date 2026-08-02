# config.nu
#
# Installed by:
# version = "0.114.1"
#
# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html
#
# Nushell sets "sensible defaults" for most configuration settings, 
# so your `config.nu` only needs to override these defaults if desired.
#
# You can open this file in your default editor using:
#     config nu
#
# You can also pretty-print and page through the documentation for configuration
# options using:
#     config nu --doc | nu-highlight | less -R
use ($nu.default-config-dir | path join "starship.nu")

let bg = "#1a1625"
let fg = "#e6d9ff"
let cursor = "#f5b8ff"

let selection_bg = "#3a2f52"
let selection_fg = "#ffffff"

# ANSI bases
let base00 = "#1a1625"
let base01 = "#ff8ad8"
let base02 = "#b4f9f8"
let base03 = "#ffe29a"
let base04 = "#a4c8ff"
let base05 = "#f5b8ff"
let base06 = "#8be9fd"
let base07 = "#e6d9ff"

let base08 = "#5b4f7a"
let base09 = "#ff6ec7"
let base0a = "#c3fff6"
let base0b = "#ffe8b3"
let base0c = "#bdd6ff"
let base0d = "#ffcaff"
let base0e = "#a6f0ff"
let base0f = "#ffffff"

let bg_opacity = 0.80

let base16_theme = {
  separator: $base01
  leading_trailing_space_bg: $base04
  header: $base0d
  datetime: $base0b
  filesize: { |x| if $x == 0b { $base08 } else if $x < 1mb { $base0c } else { $base04 } }
  bool: { |x| if $x { $base0a } else { $base09 } }
  row_index: $base06
  int: $base03
  duration: $base06
  range: $base06
  float: $base06
  string: $fg
  nothing: $base00
  binary: $base07
  cell-path: $base07
  hints: $base08
}

$env.config = {
  buffer_editor: nvim
  show_banner: false

  table: {
    mode: with_love
  }

  color_config: $base16_theme
  float_precision: 2
  use_ansi_coloring: true
}

$env.PATH = (
  $env.PATH
  | prepend "/usr/bin"
  | prepend $"($env.HOME)/.cargo/bin"
  | prepend $"($env.HOME)/.local/npm-global/bin"
  | uniq
)

$env.LS_COLORS = "di=1;34"
$env.QT_QPA_PLATFORM = "xcb"
$env.QT_QPA_PLATFORMTHEME = "qt6ct"

alias n = nvim .
alias sudoedit = sudo nvim

def --env fh [semester?: string] {
  mut fh_path = $"($env.HOME)/programming/fh/htwg"

  if ($semester != null) {
    $fh_path = ($fh_path | path join $"sem($semester)")
  }

  cd $fh_path
}

def --env mkcd [dir?: string] {
  if ($dir == null) {
    print "Enter a directory name"
  } else if ($dir | path exists) {
    print $"`($dir)' already exists"
  } else {
    mkdir $dir
    cd $dir
  }
}

const NU_PLUGIN_DIRS = [
  ($nu.current-exe | path dirname)
  ...$NU_PLUGIN_DIRS
  ]
