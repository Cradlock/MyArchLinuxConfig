
hl.config({
    ecosystem = {
        enforce_permissions = true
    }
})


hl.permission({
  binary = "/usr/bin/grim",
  type = "screencopy",
  mode = "allow",
})



