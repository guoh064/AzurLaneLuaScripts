slot0 = class("WorldBossEntrancePage", import("....base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "WorldBossEntranceUI"
end

slot0.Setup = function(slot0, slot1)
	slot0.proxy = slot1
end

slot0.OnLoaded = function(slot0)
	slot0.currentTr = slot0._tf:Find("current")
	slot0.pastTr = slot0._tf:Find("past")
	slot0.currTimeTxt = slot0.currentTr:Find("time"):GetComponent(typeof(Text))
	slot0.currConsumeTxt = slot0.currentTr:Find("consume"):GetComponent(typeof(Text))
	slot0.currAccTxt = slot0.currentTr:Find("acc"):GetComponent(typeof(Text))
	slot0.pastConsumeTxt = slot0.pastTr:Find("consume"):GetComponent(typeof(Text))
	slot0.pastAccTxt = slot0.pastTr:Find("acc"):GetComponent(typeof(Text))
	slot0.currProgressTr = slot0._tf:Find("current_progress")
	slot0.pastProgressTr = slot0._tf:Find("past_progress")
	slot0.currProgressTxt = slot0._tf:Find("current_progress/value"):GetComponent(typeof(Text))
	slot0.pastProgressTxt = slot0._tf:Find("past_progress/value"):GetComponent(typeof(Text))
	slot0.backBtn = slot0._tf:Find("blur_panel/adapt/top/back")
	slot2 = slot0._tf:Find("current"):GetComponent(typeof(Image))
	slot2.sprite = GetSpriteFromAtlas("MetaWorldboss/" .. WorldBossConst.GetCurrBossGroup(), "cur")

	slot2:SetNativeSize()
	setText(slot0._tf:Find("tip/Text"), i18n("world_boss_item_usage_tip"))
	setText(slot0.currentTr:Find("label"), i18n("world_boss_current_boss_label"))
	setText(slot0.currentTr:Find("label1"), i18n("world_boss_current_boss_label1"))
	setText(slot0.pastTr:Find("label"), i18n("world_boss_current_boss_label"))
	setText(slot0.pastTr:Find("label1"), i18n("world_boss_current_boss_label1"))

	slot0.pastLabels = {
		slot0.pastTr:Find("label"),
		slot0.pastTr:Find("label1"),
		slot0.pastTr:Find("label2"),
		slot0.pastTr:Find("label3")
	}
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(BaseUI.ON_BACK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.currentTr, function ()
		slot0_1:emit(WorldBossScene.ON_SWITCH, WorldBossScene.PAGE_CURRENT)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.pastTr, function ()
		slot0_1:emit(WorldBossScene.ON_SWITCH, WorldBossScene.PAGE_ARCHIVES)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.currProgressTr, function ()
		local slot1
		slot0 = WorldBossConst.GetCurrBossItemInfo()
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			hideNo = true,
			type = MSGBOX_TYPE_DROP_ITEM,
			name = slot0.name,
			content = slot0.display,
			iconPath = slot0.icon,
			frame = slot0.rarity
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.pastProgressTr, function ()
		local slot1
		slot0 = WorldBossConst.GetAchieveBossItemInfo()
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			hideNo = true,
			type = MSGBOX_TYPE_DROP_ITEM,
			name = slot0.name,
			content = slot0.display,
			iconPath = slot0.icon,
			frame = slot0.rarity
		})
	end, SFX_PANEL)
end

slot0.Update = function(slot0)
	slot0:UpdateCurrent()
	slot0:UpdatePast()
	slot0:Show()
end

slot0.UpdateCurrent = function(slot0_1)
	local slot3, slot4, slot5, slot1_1
	slot0_1:ClearTimer()

	slot1_1 = nil

	slot1_1 = function()
		local slot0, slot1
		slot0, slot1 = WorldBossConst.GetCurrBossLeftDay()
		slot0_1.currTimeTxt.text = i18n("world_boss_lefttime", slot0)

		if slot1 > 0 then
			slot0_1.timer = Timer.New(function ()
				slot1_1()
			end, slot1, 1)

			slot0_1.timer:Start()
		end
	end

	slot1_1()

	slot0_1.currConsumeTxt.text, slot3, slot4 = WorldBossConst.GetCurrBossConsume()
	slot5 = WorldBossConst.GetCurrBossItemProgress()
	slot0_1.currAccTxt.text = "<color=#ffdf5d>" .. WorldBossConst.GetCurrBossItemAcc() .. "</color>/" .. slot3
	slot0_1.currProgressTxt.text = slot5 .. "/" .. slot4
end

slot0.UpdatePast = function(slot0)
	local slot6, slot7
	slot1, slot2, slot3 = WorldBossConst.GetAchieveBossConsume()
	slot0.pastProgressTxt.text = WorldBossConst.GetAchieveBossItemProgress() .. "/" .. slot3
	slot5 = WorldBossConst.GetSummonPtOldAcc()
	slot6 = WorldBossConst.GetAchieveState()
	slot7 = slot0.pastTr:GetComponent(typeof(Image))
	slot8 = nil
	slot9 = ""

	if WorldBossConst.ACHIEVE_STATE_STARTING == slot6 then
		slot0.pastAccTxt.text = "<color=#ffdf5d>" .. slot5 .. "</color>/" .. slot2
		slot0.pastConsumeTxt.text = slot1
		slot7.sprite = GetSpriteFromAtlas("MetaWorldboss" .. ("/" .. WorldBossConst.BossId2MetaId(WorldBossConst.GetArchivesId())), "useitem_archives")

		slot7:SetNativeSize()
	else
		slot0.pastAccTxt.text = ""
		slot0.pastConsumeTxt.text = ""

		if WorldBossConst.ACHIEVE_STATE_NOSTART == slot6 then
			slot8 = "extra_unselect"
		elseif WorldBossConst.ACHIEVE_STATE_CLEAR == slot6 then
			slot8 = "extra_clear"
		end

		slot7.sprite = LoadSprite("MetaWorldboss/" .. slot8)

		slot7:SetNativeSize()
	end

	for slot13, slot14 in ipairs(slot0.pastLabels) do
		setActive(slot14, WorldBossConst.ACHIEVE_STATE_STARTING == slot6)
	end
end

slot0.ClearTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.OnDestroy = function(slot0)
	slot0:ClearTimer()
end

return slot0
