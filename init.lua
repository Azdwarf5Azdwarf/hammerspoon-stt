-- Step 3: full STT toggle
local hyper = {"ctrl", "alt", "cmd"}
local recording = false
local alertID = nil
local sttScript = os.getenv("HOME") .. "/.hammerspoon/stt.sh"
local sttResult = "/tmp/hs_stt_result.txt"

hs.hotkey.bind(hyper, "space", function()
  if not recording then
    recording = true
    hs.task.new("/bin/bash", nil, {sttScript, "start"}):start()
    alertID = hs.alert.show("REC — Hyper+Space to stop", hs.alert.defaultStyle, hs.screen.mainScreen(), "indefinite")
  else
    recording = false
    if alertID then hs.alert.closeSpecific(alertID); alertID = nil end
    hs.alert.show("Transcribing…", 10)
    hs.task.new("/bin/bash", function()
      local f = io.open(sttResult, "r")
      if f then
        local text = f:read("*a"):gsub("^%s+",""):gsub("%s+$","")
        f:close()
        if #text > 0 then
          hs.pasteboard.setContents(text)
          hs.eventtap.keyStroke({"cmd"}, "v")
          hs.alert.show("Pasted", 1.5)
        else
          hs.alert.show("No speech detected", 1.5)
        end
      end
    end, {sttScript, "stop"}):start()
  end
end)

hs.alert.show("STT ready — Hyper+Space")
