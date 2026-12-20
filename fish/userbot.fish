function userbot
    set -l since 60m
    test (count $argv) -gt 0; and set since $argv[1]
    ssh -t root@10.168.0.77 "docker logs -f --since $since rust-telegram-user-bot"
end
