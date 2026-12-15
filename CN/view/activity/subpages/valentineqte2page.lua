local slot0_0
slot0_0 = class("ValentineQte2Page", import("view.base.BaseActivityPage"))
slot0_0.MINIGAME_HUB_ID = 63
slot0_0.MINIGAME_ID = 50

slot0_0.OnInit = function(slot0)
	slot0.awardPreviewBtn = slot0._tf:Find("AD/award_preview_btn")
	slot0.goBtn = slot0._tf:Find("AD/go")
	slot4 = Text
	slot0.indexTxt = slot0._tf:Find("AD/index"):GetComponent(typeof(slot4))
	slot0.iconBtn = slot0._tf:Find("AD/icon")
	slot0.markContainer = slot0._tf:Find("AD/marks")
	slot0.markTpl = slot0._tf:Find("AD/marks/1")

	setActive(slot0.markTpl, false)

	slot0.markTrs = {}

	for slot4 = 1, 7 do
		table.insert(slot0.markTrs, cloneTplTo(slot0.markTpl, slot0.markContainer, slot4))
	end
end

slot0_0.OnDataSetting = function(slot0)
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1, slot2
	onButton(slot0_1, slot0_1.goBtn, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, slot0_0.MINIGAME_ID)
	end, SFX_PANEL)

	slot1 = getProxy(MiniGameProxy)

	onButton(slot0_1, slot0_1.iconBtn, function ()
		slot0_1:ShowAwards()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.indexTxt, function ()
		slot0_1:ShowAwards()
	end, SFX_PANEL)

	slot2 = slot1:GetHubByHubId(slot0_0.MINIGAME_HUB_ID)

	slot0_1:FlushMarks(slot2)
	Canvas.ForceUpdateCanvases()
	slot0_1:FlushIndex(slot2)
end

slot0_0.ShowAwards = function(slot0)
	local slot1, slot2
	slot1 = getProxy(MiniGameProxy)
	slot2 = slot0:GetDropList()

	slot0:emit(ActivityMediator.ON_AWARD_WINDOW, slot2, slot1:GetHubByHubId(slot0_0.MINIGAME_HUB_ID).usedtime, {
		i18n("Valentine_minigame_label3"),
		i18n("Valentine_minigame_label2")
	})
end

slot0_0.GetDropList = function(slot0)
	return pg.mini_game[slot0_0.MINIGAME_ID].simple_config_data.drop_ids
end

slot0_0.FlushMarks = function(slot0, slot1)
	local slot2
	slot2 = slot1.usedtime
	slot4 = slot2 + slot1.count

	for slot8, slot9 in ipairs(slot0.markTrs) do
		setActive(slot9, slot8 <= slot4)
		setActive(slot9:Find("finish"), slot8 <= slot2)
		setActive(slot9:Find("finish/line"), slot2 >= slot8 + 1)
	end
end

slot0_0.FlushIndex = function(slot0, slot1)
	slot0.indexTxt.text = "<color=#e68f72>" .. slot1.usedtime .. "</color><color=#5a4141>/7</color>"
end

slot0_0.OnUpdateFlush = function(slot0)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
