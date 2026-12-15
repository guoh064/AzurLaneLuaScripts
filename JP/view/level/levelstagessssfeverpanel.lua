local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("LevelStageSSSSFeverPanel", import("view.base.BaseSubPanel"))

slot0_0.getUIName = function(slot0)
	return "LevelStageSSSSFeverPanel"
end

slot0_0.stepCount = 10
slot0_0.enemyCount = 4
slot1_0 = {
	liuhua = {
		9401,
		9403,
		9406,
		9409,
		9412,
		9415
	},
	mengya = {
		9421,
		9423,
		9426,
		9429,
		9432,
		9435
	},
	qianlai = {
		9441,
		9443,
		9446,
		9449,
		9452,
		9455
	}
}
slot2_0 = {
	qian = {
		9461,
		9463,
		9466,
		9469,
		9472,
		9475
	},
	he = {
		9481,
		9483,
		9486,
		9489,
		9492,
		9495
	}
}

slot0_0.OnInit = function(slot0)
	local slot3, slot4, slot5
	slot0.barGroup1 = slot0:GetBarTFGroup(slot0._tf:Find("Bar1"))
	slot3 = slot0._tf
	slot4 = slot3
	slot5 = "Bar2"
	slot0.barGroup2 = slot0:GetBarTFGroup(slot3.Find(slot4, slot5))
	slot0.banner = slot0._tf:Find("Banner")

	setActive(slot0.banner, false)

	slot0.buff2Character = {}

	for slot4, slot5 in pairs(slot1_0) do
		for slot9, slot10 in ipairs(slot5) do
			slot0.buff2Character[slot10] = slot4
		end
	end

	slot0.buff2Enemy = {}

	for slot4, slot5 in pairs(slot2_0) do
		for slot9, slot10 in ipairs(slot5) do
			slot0.buff2Enemy[slot10] = slot4
		end
	end

	slot0.loader = AutoLoader.New()
	slot0.animations = AsyncExcutionRequestPackage.New({})
	slot0.PanelAnimations = AsyncExcutionRequestPackage.New({})
	slot0.cleanActions = {}
end

slot0_0.GetIcon = function(slot0, slot1, slot2)
	local slot4
	slot3 = slot1.buff_list
	slot4 = slot2 and slot0.buff2Character
	slot4 = slot4 or slot0.buff2Enemy

	for slot8, slot9 in ipairs(slot3) do
		if slot4[slot9] then
			return slot4[slot9]
		end
	end

	return ""
end

slot0_0.GetBarTFGroup = function(slot0, slot1)
	return {
		main = slot1,
		fillImg = slot1:Find("Fill"),
		ratioText = slot1:Find("Text"),
		iconImg = slot1:Find("Icon")
	}
end

slot3_0 = {
	1590001,
	1590051
}

slot0_0.UpdateView = function(slot0, slot1, slot2_1)
	if table.contains(slot3_0, slot1.id) then
		slot0:Hide()
		existCall(slot2_1)

		return
	end

	slot0:UpdateKaijuBar(slot1)
	slot0:UpdateSyberSquadBar(slot1)
	slot0.animations:Resume()
	slot0.PanelAnimations:Insert(function (slot0)
		existCall(slot2_1)
		slot0()
	end)
	slot0.PanelAnimations:Resume()
end

slot0_0.UpdateKaijuBar = function(slot0_1, slot1)
	local slot10, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot2_1 = getProxy(ChapterProxy):GetExtendChapterData(slot1.id, "FleetMoveDistance")
	slot3_1 = slot1.moveStep
	slot4_1 = slot1:isLoop() and 0 or slot0_0.stepCount
	slot5_1 = math.min(slot3_1 / slot4_1, 1)
	slot6_1 = slot0_1.barGroup1.fillImg
	slot7_1 = slot6_1:GetComponent(typeof(Image))
	slot8_1 = slot0_1.barGroup1.ratioText

	if slot2_1 and slot3_1 <= slot4_1 then
		slot9_1 = slot0_1.animations

		slot9_1:Insert(function (slot0)
			local slot1, slot2_2
			slot1 = slot3_1 - slot2_1
			slot2_2 = slot1 / slot4_1

			LeanTween.value(go(slot6_1), 0, 1, math.min(slot2_1, slot4_1 - slot1)):setOnUpdate(System.Action_float(function (slot0)
				local slot1
				slot1 = Mathf.Lerp(slot2_2, slot5_1, slot0)
				slot7_1.fillAmount = slot1

				setText(slot8_1, string.format("%02d%%", math.floor(slot1 * 100)))
			end)):setOnComplete(System.Action(slot0))
		end)
	end

	slot9_1 = slot0_1:GetIcon(slot1, false)
	slot10 = slot0_1.animations

	slot10:Insert(function (slot0)
		slot7_1.fillAmount = slot5_1

		setText(slot8_1, string.format("%02d%%", math.floor(slot5_1 * 100)))

		if slot5_1 >= 1 then
			slot0_1.loader:GetSpriteQuiet("ui/LevelStageSSSSFeverPanel_atlas", "icon_" .. slot9_1, slot0_1.barGroup1.iconImg, true)
		end

		slot0()
	end)

	if slot2_1 and slot4_1 > slot3_1 - slot2_1 and slot4_1 <= slot3_1 then
		slot10 = slot0_1.PanelAnimations

		slot10:Insert(function (slot0)
			slot0_1:ShowPanel(slot9_1, "Kaiju", slot0, slot9_1 == "he" and "" or "2")
		end)
	end
end

slot0_0.UpdateSyberSquadBar = function(slot0_1, slot1)
	local slot2, slot10, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot2 = getProxy(ChapterProxy):GetLastDefeatedEnemy(slot1.id)
	slot3_1 = slot1.defeatEnemies
	slot4_1 = slot1:isLoop() and 0 or slot0_0.enemyCount
	slot5_1 = math.min(slot3_1 / slot4_1, 1)
	slot6_1 = slot0_1.barGroup2.fillImg
	slot7_1 = slot6_1:GetComponent(typeof(Image))
	slot8_1 = slot0_1.barGroup2.ratioText

	if slot2 and slot3_1 <= slot4_1 then
		slot9_1 = slot0_1.animations

		slot9_1:Insert(function (slot0)
			local slot2_2
			slot2_2 = math.max(slot3_1 - 1, 0) / slot4_1

			LeanTween.value(go(slot6_1), 0, 1, 1):setOnUpdate(System.Action_float(function (slot0)
				local slot1
				slot1 = Mathf.Lerp(slot2_2, slot5_1, slot0)
				slot7_1.fillAmount = slot1

				setText(slot8_1, string.format("%02d%%", math.floor(slot1 * 100)))
			end)):setOnComplete(System.Action(slot0))
		end)
	end

	slot9_1 = slot0_1:GetIcon(slot1, true)
	slot10 = slot0_1.animations

	slot10:Insert(function (slot0)
		slot7_1.fillAmount = slot5_1

		setText(slot8_1, string.format("%02d%%", math.floor(slot5_1 * 100)))

		if slot5_1 >= 1 then
			slot0_1.loader:GetSpriteQuiet("ui/LevelStageSSSSFeverPanel_atlas", "icon_" .. slot9_1, slot0_1.barGroup2.iconImg, true)
		end

		slot0()
	end)

	if slot2 and slot3_1 == slot4_1 then
		slot10 = slot0_1.PanelAnimations

		slot10:Insert(function (slot0)
			slot0_1:ShowPanel(slot9_1, "SyberSquad", slot0)
		end)
	end
end

slot0_0.ShowPanel = function(slot0_1, slot1, slot2, slot3_1, slot4)
	local slot6, slot10, slot5_1, slot7_1, slot8_1, slot9_1
	slot0_1:emit(LevelUIConst.FROZEN)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.banner)

	slot5_1 = slot0_1.banner:Find(slot2)
	slot6 = slot5_1:Find("Character")
	slot7_1 = slot6:GetComponent(typeof(Image))

	slot0_1.loader:GetSpriteQuiet("ui/LevelStageSSSSFeverPanel_atlas", slot1, slot6, true)
	setActive(slot0_1.banner, true)
	setAnchoredPosition(slot5_1, {
		x = 2436
	})
	setActive(slot5_1, true)

	slot7_1.enabled = true

	if slot4 ~= nil then
		setActive(slot5_1:Find("Word"), false)
		setActive(slot5_1:Find("Word2"), false)
		setActive(slot5_1:Find("Word" .. slot4), true)
	end

	slot8_1 = slot5_1:GetComponent(typeof(DftAniEvent))
	slot9_1 = nil

	slot9_1 = function()
		table.removebyvalue(slot0_1.cleanActions, slot9_1)
		slot8_1:SetEndEvent(nil)

		slot7_1.enabled = false
		slot7_1.sprite = nil

		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.banner, slot0_1._tf)
		setActive(slot0_1.banner, false)
		setActive(slot5_1, false)
		slot0_1:emit(LevelUIConst.UN_FROZEN)
	end

	slot10 = function()
		slot9_1()
		existCall(slot3_1)
	end

	slot8_1:SetEndEvent(slot10)
	onButton(slot0_1, slot0_1.banner, slot10)
	table.insert(slot0_1.cleanActions, slot9_1)
end

slot0_0.CloseActions = function(slot0)
	if slot0.animations and not slot0.animations.stopped then
		slot0.animations:Stop()
	end

	slot0.animations = nil

	if slot0.PanelAnimations and not slot0.PanelAnimations.stopped then
		slot0.PanelAnimations:Stop()
	end

	slot0.PanelAnimations = nil

	if slot0.cleanActions then
		_.each(slot0.cleanActions, function (slot0)
			slot0()
		end)
	end

	slot0.cleanActions = nil

	slot0.loader:ClearRequests()
end

slot0_0.OnHide = function(slot0)
	slot0:CloseActions()
end

return slot0_0
