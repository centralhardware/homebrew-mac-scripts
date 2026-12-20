function claudesrv
    set -l s claude
    if set -q argv[1]
        set s $argv[1]
    end
    ssh -t root@10.168.0.55 "su - claude -c 'tmux new-session -A -s $s'"
end
