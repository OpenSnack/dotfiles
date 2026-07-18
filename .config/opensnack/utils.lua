require "setup_env"
Lume = require "lume"

Snack = {}

function Snack.debug_log(obj)
    print(Lume.serialize(obj))
end

function Snack.debug_hl_notify(obj, timeout)
    hl.notification.create({
        text = Lume.serialize(obj),
        timeout = timeout or 1000
    })
end

function Snack.debug_notify(obj)
    os.execute("notify-send " .. Lume.serialize(obj))
end

return Snack
