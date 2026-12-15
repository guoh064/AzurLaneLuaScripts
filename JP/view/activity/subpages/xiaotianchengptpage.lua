local slot0_0
slot0_0 = class("XiaoTianChengPtPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnInit = function(slot0)
	local slot1, slot2, slot3
	slot0_0.super.OnInit(slot0)

	slot2 = slot0._tf
	slot3 = slot0._tf
	slot0.hearts = UIItemList.New(slot2:Find("AD/heart"), slot3:Find("AD/heart/mark"))
	slot1 = slot0._tf
	slot0.helpBtn = slot1:Find("AD/Image")

	onButton(slot0, slot0.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.gametip_xiaotiancheng.tip
		})
	end, SFX_PANEL)
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3
	slot0_0.super.OnUpdateFlush(slot0_1)

	slot1, slot2, slot3 = slot0_1.ptData:GetLevelProgress()

	slot0_1.hearts:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setActive(slot2, slot1 < slot0_1.ptData.level)
		end
	end)
	slot0_1.hearts:align(slot2)
end

return slot0_0
