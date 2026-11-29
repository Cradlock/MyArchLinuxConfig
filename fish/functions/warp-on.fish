function warp-on
    sudo systemctl start warp-svc
    sleep 1
    warp-cli connect
end
