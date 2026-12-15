local slot0_0
slot0_0 = class("LittleRenownRePage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot0_0.super.OnInit(slot0_1)

	slot1 = slot0_1.bg
	slot0_1.heartTpl = slot1:Find("HeartTpl")
	slot1 = slot0_1.bg
	slot0_1.heartContainer = slot1:Find("HeartContainer")
	slot0_1.heartUIItemList = UIItemList.New(slot0_1.heartContainer, slot0_1.heartTpl)
	slot1 = slot0_1.heartUIItemList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("Full"), slot0_1.ptData:GetLevelProgress() >= slot1 + 1)
		end
	end)

	slot1 = slot0_1.bg
	slot0_1.helpBtn = slot1:Find("help_btn")

	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.littleRenown_npc.tip
		})
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2
	slot0_0.super.OnUpdateFlush(slot0)

	slot1, slot2 = slot0.ptData:GetLevelProgress()

	slot0.heartUIItemList:align(slot2)
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.LEVEL)
	end, SFX_PANEL)
end

return slot0_0
