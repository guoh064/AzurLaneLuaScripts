local slot0_0
slot0_0 = class("ShanchengPTOilPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)

	slot0_0.scrolltext = slot0.awardTF:Find("name")
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3
	slot0_0.super.OnUpdateFlush(slot0_1)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
	slot0_1:SetAwardName()

	slot1, slot2, slot3 = slot0_1.ptData:GetResProgress()

	setText(slot0_1.progress, (slot3 >= 1 and setColorStr(slot1, "#A2A2A2FF") or slot1) .. "/" .. slot2)
end

slot0_0.SetAwardName = function(slot0)
	local slot1
	slot1 = slot0.ptData:GetAward()

	if Item.getConfigData(slot1.id) then
		changeToScrollText(slot0_0.scrolltext, slot1:getName())
	else
		setActive(slot0.awardTF:Find("name"), false)
	end
end

return slot0_0
