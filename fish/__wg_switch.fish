# wgfull / wgsplit: make <target> the active tunnel and take <other> down. A target that is
# already up is not an error.
function __wg_switch -a target other
    set -l switched
    sudo wg-quick down $other 2>/dev/null; and set switched 1
    set -l out (sudo wg-quick up $target 2>&1)
    set -l code $status
    if test $code -ne 0; and string match -q "*already exists as*" -- $out
        if not set -q switched[1]
            echo "$target is already up"
            return 0
        end
        # both were up: taking $other down reset the DNS, so bring $target up again
        sudo wg-quick down $target; and sudo wg-quick up $target
        return
    end
    printf '%s\n' $out >&2
    return $code
end
