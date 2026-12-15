local slot0_0
slot0_0 = class("ValentineQteGameMsgBox")
slot0_0.EXIT_TXT = 1
slot0_0.PAUSE_TXT = 2

slot0_0.Ctor = function(slot0, slot1)
	pg.DelegateInfo.New(slot0)

	slot0._tf = slot1

	slot0:OnInit()
	slot0:OnRegister()
end

slot0_0.OnInit = function(slot0)
	local slot1
	slot0.confirmBtn = slot0._tf:Find("frame/btns/confirm_btn")
	slot0.cancelBtn = slot0._tf:Find("frame/btns/cancel_btn")

	GetComponent(slot0._tf:Find("frame/exit"), typeof(Image)):SetNativeSize()

	slot1 = GetComponent(slot0._tf:Find("frame/puase"), typeof(Image))

	slot1:SetNativeSize()

	slot0.texts = {
		[slot0_0.EXIT_TXT] = slot0._tf:Find("frame/exit"),
		[slot0_0.PAUSE_TXT] = slot0._tf:Find("frame/puase")
	}
end

slot0_0.OnRegister = function(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot0_1.settings.onYes then
			slot0_1.settings.onYes()
		end

		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		if slot0_1.settings.onNo then
			slot0_1.settings.onNo()
		end

		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0.settings = slot1

	setActive(slot0._tf, true)

	for slot5, slot6 in pairs(slot0.texts) do
		setActive(slot6, false)
	end

	if slot0.texts[slot1.content] then
		setActive(slot0.texts[slot1.content], true)
	end

	setActive(slot0.cancelBtn, not slot1.noNo)
end

slot0_0.Hide = function(slot0)
	setActive(slot0._tf, false)

	slot0.settings = nil
end

slot0_0.Destroy = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0:Hide()
end

return slot0_0
