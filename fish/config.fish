starship init fish | source



set -gx EDITOR nvim
set -gx VISUAL nvim

function warp-on
    sudo systemctl start warp-svc
    sleep 1
    warp-cli connect
end
funcsave warp-on

function warp-off
    warp-cli disconnect
    sudo systemctl stop warp-svc
end
funcsave warp-off


