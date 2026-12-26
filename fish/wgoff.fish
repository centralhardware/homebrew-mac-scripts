# Take every tunnel down. A tunnel that isn't up is not an error.
function wgoff
    set -l stopped
    set -l failed 0
    for t in wg0 wg1
        set -l out (sudo wg-quick down $t 2>&1)
        if test $status -eq 0
            set -a stopped $t
        else if not string match -q "*is not a WireGuard interface*" -- $out
            printf '%s\n' $out >&2
            set failed 1
        end
    end
    test $failed -eq 0; or return 1
    if set -q stopped[1]
        echo "WireGuard is off ($stopped down)"
    else
        echo "WireGuard is already off"
    end
end
