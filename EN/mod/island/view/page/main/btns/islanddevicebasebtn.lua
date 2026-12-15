slot0 = class("IslandDeviceBaseBtn", import(".IslandMainBaseBtn"))

slot0.Ctor = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	pg.DelegateInfo.New(slot0)

	slot0._tf = slot1
	slot0.event = slot2
	slot0.configId = slot3
	slot0.config = pg.island_main_btns[slot0.configId]
	slot0.lockTF = slot0._tf:Find("lock")
	slot4 = slot0.lockTF:Find("Text")

	if slot4 then
		setText(slot4, i18n("island_freight_btn_locked"))
	end

	slot0.unlockTF = slot0._tf:Find("unlock")
	slot0.tipTF = slot0.unlockTF:Find("tip")
	slot0.nameTF = slot0._tf:Find("name")
	slot5 = slot0.nameTF
	slot5 = slot5 and slot0.nameTF:GetComponent(typeof(Text))

	if slot5 then
		slot5.text = slot0.config.name
	end

	slot0:Init()
end

slot0.CheckCanPressDown = function(slot0)
	if slot0.configId == 19 and _IslandCore and _IslandCore:GetView():GetController():IsPlayerInTimeline() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_photo_fur_lock"))

		return false
	end

	return true
end

slot0.Init = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		if not slot0_1:IsUnlock() then
			return
		end

		if not slot0_1:CheckCanPressDown() then
			return
		end

		slot0_1:OnClick()
	end, SFX_PANEL)
end

slot0.UnlockCheck = function(slot0)
	slot1 = slot0:IsUnlock()

	setActive(slot0.lockTF, not slot1)
	setActive(slot0.unlockTF, slot1)

	if slot1 then
		slot0:FlushDataUI()
	end
end

slot0.FlushDataUI = function(slot0)
end

return slot0
