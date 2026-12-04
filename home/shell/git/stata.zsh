# Body of the `stata` zsh function, installed via programs.zsh.siteFunctions (see default.nix).
#
# For each git repo directly under the current directory, print its branch (red if it's not
# main/master) and how many files have changes.  Repos on main/master with a clean tree are
# skipped unless `-a` is passed.
emulate -L zsh
autoload -Uz colors && colors

local flag="$1" dir branch branch_color
local -a changes

for dir in *(N/); do
	[[ -d "${dir}/.git" ]] || continue

	branch="$(git -C "${dir}" rev-parse --abbrev-ref HEAD)"
	# One element per changed file (staged, unstaged or untracked).
	changes=( ${(f)"$(git -C "${dir}" status --porcelain)"} )

	if [[ "${branch}" == (main|master) ]]; then
		branch_color="${fg[green]}"
		[[ "${flag}" == "-a" || ${#changes} -gt 0 ]] || continue
	else
		branch_color="${fg[red]}"
	fi

	print -- "${dir} -- ${branch_color}${branch}${reset_color}"
	if (( ${#changes} > 0 )); then
		print -- "\t${#changes} changed files"
	fi
done
