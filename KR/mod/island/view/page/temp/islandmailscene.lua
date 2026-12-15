local slot0_0
slot0_0 = class("IslandMailScene", import("view.main.Mail.MailScene"))

slot0_0.didEnter = function(slot0_1)
	slot0_0.super.didEnter(slot0_1)
	onNextTick(function ()
		slot0_1:ExtraHandle()
	end)
end

slot0_0.ExtraHandle = function(slot0)
	setActive(slot0._tf:Find("adapt/top/res"), false)
	setActive(slot0._tf:Find("adapt/top/option"), false)
	setActive(slot0._tf:Find("adapt/left_length/frame/tagRoot/store"), false)
	setActive(slot0._tf:Find("adapt/left_length/frame/tagRoot/collection"), false)
end

slot0_0.closeView = function(slot0)
	slot0.contextData.onClose()
end

slot0_0.onBackPressed = function(slot0)
end

return slot0_0
