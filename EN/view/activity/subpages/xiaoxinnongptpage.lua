local slot0_0
slot0_0 = class("XiaoXinNongPtPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.hearts = UIItemList.New(slot0._tf:Find("AD/heart"), slot0._tf:Find("AD/heart/mark"))
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot0_0.super.OnUpdateFlush(slot0_1)

	slot1, slot2, slot3 = slot0_1.ptData:GetLevelProgress()
	slot4, slot5, slot6 = slot0_1.ptData:GetResProgress()

	slot0_1.hearts:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setActive(slot2, slot1 < slot0_1.ptData.level)
		end
	end)
	setText(slot0_1.progress, setColorStr(slot4, "#7780D3") .. "/" .. setColorStr(slot5, "#ffffff"))
	slot0_1.hearts:align(slot2)
end

return slot0_0
