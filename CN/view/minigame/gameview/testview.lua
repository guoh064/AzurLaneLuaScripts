local slot0_0
slot0_0 = class("TestView", import("..BaseMiniGameView"))

slot0_0.getUIName = function(slot0)
	return "MailBoxUI2"
end

slot0_0.init = function(slot0)
	print("初始化")

	slot0._closeBtn = slot0._tf:Find("main/top/btnBack")
	slot0._btn1 = slot0._tf:Find("main/delete_all_button")
	slot0._btn2 = slot0._tf:Find("main/get_all_button")
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._closeBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end)
	onButton(slot0_1, slot0_1._btn1, function ()
		slot0_1:SendSuccess(1)
	end)
	onButton(slot0_1, slot0_1._btn2, function ()
		slot0_1:SendFailure(1)
	end)
end

return slot0_0
