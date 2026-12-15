local slot0_0
slot0_0 = class("MainAsmrChatView", import("...base.MainBaseView"))
slot0_0.SET_CONTENT = "MainAsmrChatView:SetContent"
slot0_0.START_CHAT = "MainAsmrChatView:Start_Chat"

slot0_0.Ctor = function(slot0_1, slot1, slot2)
	slot0_0.super.Ctor(slot0_1, slot1, slot2)
	setActive(slot0_1._tf, true)

	slot0_1._textTF = findTF(slot0_1._tf, "text")
	slot0_1._chatTimer = nil

	setActive(slot0_1._tf, false)
	slot0_1:bind(MainAsmrChatView.SET_CONTENT, function (slot0, slot1, slot2)
		setText(slot0_1._textTF, slot2)
	end)
	slot0_1:bind(MainAsmrChatView.START_CHAT, function (slot0, slot1, slot2)
		if slot0_1._chatTimer then
			slot0_1._chatTimer:Stop()

			slot0_1._chatTimer = nil
		end

		setActive(slot0_1._tf, true)

		slot0_1._chatTimer = Timer.New(function ()
			if slot0_1._chatTimer then
				slot0_1._chatTimer:Stop()

				slot0_1._chatTimer = nil

				setActive(slot0_1._tf, false)
			end
		end, slot1 + slot2, 1)

		slot0_1._chatTimer:Start()
	end)
end

slot0_0.Init = function(slot0, slot1)
	setActive(slot0._tf, false)
	slot0:updateUI()
end

slot0_0.Refresh = function(slot0, slot1)
end

slot0_0.updateUI = function(slot0)
end

slot0_0.ShowChat = function(slot0, slot1, slot2)
end

slot0_0.SetVisible = function(slot0, slot1)
	if not slot1 then
		if slot0._chatTimer then
			slot0._chatTimer:Stop()

			slot0._chatTimer = nil
		end

		setText(slot0._textTF, "")
		setActive(slot0._tf, slot1)
	end
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)
end

return slot0_0
