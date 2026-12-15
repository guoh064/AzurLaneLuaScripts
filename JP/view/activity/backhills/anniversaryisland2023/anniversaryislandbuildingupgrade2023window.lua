local slot0, slot1_0
slot0 = class("AnniversaryIslandBuildingUpgrade2023Window", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "AnniversaryIslandBuildingUpgrade2023Window"
end

slot0.GetAtlasPath = function(slot0)
	return "ui/" .. slot0:getUIName() .. "_atlas"
end

slot0.init = function(slot0)
	slot0.window = slot0._tf:Find("Window")
	slot0.upgradeWindow = slot0.window:Find("Upgrade")
	slot0.displayWindow = slot0.window:Find("Display")

	setText(slot0.window:Find("Upgrade/MaterialsTitle"), i18n("workbench_need_materials"))
	setText(slot0.window:Find("Display/MaxTip"), i18n("workbench_tips6"))

	slot0.loader = AutoLoader.New()
end

slot0.didEnter = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.contextData.buildingID

	onButton(slot0_1, slot0_1._tf:Find("BG"), function ()
		slot0_1:onBackPressed()
	end)
	onButton(slot0_1, slot0_1.upgradeWindow:Find("Cancel"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.upgradeWindow:Find("Upgrade"), function ()
		if slot0_1.isMaxLevel then
			return
		elseif slot0_1.isOverAvg then
			pg.TipsMgr.GetInstance():ShowTips(i18n("haidaojudian_upgrade_limit"))
		elseif slot0_1.isLackMat then
			pg.TipsMgr.GetInstance():ShowTips(i18n("haidaojudian_building_tip"))
		else
			slot0_1:emit(BuildingUpgradeMediator.ACTIVITY_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.activityId,
				arg1 = slot1_1
			})
		end
	end)
	onButton(slot0_1, slot0_1.displayWindow:Find("Confirm"), function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)
	slot0_1:UpdateView()
end

slot0.UpdateView = function(slot0_1)
	local slot1, slot2, slot3_1, slot4_1, slot5_1, slot6_1, slot8_1
	slot1 = slot0_1.contextData.buildingID
	slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2)
	slot0_1.activityId = slot2.id
	slot3_1 = slot2:GetBuildingLevel(slot1)
	slot4_1 = pg.activity_event_building[slot1]
	slot5_1 = #slot4_1.buff
	slot0_1.isMaxLevel = slot3_1 >= slot5_1
	slot0_1.isOverAvg = slot2:GetTotalBuildingLevel() < slot3_1

	setActive(slot0_1.upgradeWindow, not slot0_1.isMaxLevel)
	setActive(slot0_1.displayWindow, slot0_1.isMaxLevel)

	if slot0_1.isMaxLevel then
		slot6_1 = slot0_1.displayWindow

		if not slot6_1 then
			slot6_1 = slot0_1.upgradeWindow
		end
	end

	slot8_1 = slot0_1.loader

	slot8_1:GetSpriteQuiet(slot0_1:GetAtlasPath(), AnniversaryIsland2023Scene.Buildings[slot1], slot6_1:Find("Title/BuildingName"), true)

	slot8_1 = 0

	(function ()
		local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10
		slot2 = slot0_1

		slot0_1.loader:GetSpriteQuiet(slot2:GetAtlasPath(), slot3_1, slot6_1:Find("Title/LevelBefore"), true)

		slot1 = CommonBuff.New({
			id = slot4_1.buff[slot3_1]
		})
		slot2 = string.split(slot1:getConfig("desc"), "/")

		assert(slot2)

		slot3, slot4, slot5 = string.find(slot2[1], "([^%+]*)%+")
		slot6 = string.sub(slot2[1], slot4, #slot2[1])
		slot7, slot8, slot9 = string.find(slot2[2], "([^%+]*)%+")
		slot10 = string.sub(slot2[2], slot8, #slot2[2])

		setText(slot6_1:Find("Progress1/1/Desc"), slot5)
		setText(slot6_1:Find("Progress1/1/Value"), slot6)
		setText(slot6_1:Find("Progress2/1/Desc"), slot9)
		setText(slot6_1:Find("Progress2/1/Value"), slot10)

		slot8_1 = tonumber(slot1:getConfig("benefit_effect"))
	end)();
	(function ()
		local slot0, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11
		if slot5_1 <= slot3_1 then
			return
		end

		slot0 = slot3_1 + 1

		slot0_1.loader:GetSpriteQuiet(slot0_1:GetAtlasPath(), slot0, slot6_1:Find("Title/LevelAfter"), true)

		slot2 = CommonBuff.New({
			id = slot4_1.buff[slot0]
		})
		slot3 = string.split(slot2:getConfig("desc"), "/")

		assert(slot3)

		slot4, slot5, slot6 = string.find(slot3[1], "([^%+]*)%+")
		slot7 = string.sub(slot3[1], slot5, #slot3[1])
		slot8, slot9, slot10 = string.find(slot3[2], "([^%+]*)%+")
		slot11 = string.sub(slot3[2], slot9, #slot3[2])

		setText(slot6_1:Find("Progress1/2/Desc"), slot6)
		setText(slot6_1:Find("Progress1/2/Value"), slot7)
		setText(slot6_1:Find("Progress2/2/Desc"), slot10)
		setText(slot6_1:Find("Progress2/2/Value"), slot11)
		setActive(slot6_1:Find("Progress2/2/Up"), slot8_1 < tonumber(slot2:getConfig("benefit_effect")))
	end)();
	(function ()
		local slot3, slot4, slot0_2, slot1_2
		if slot5_1 <= slot3_1 then
			return
		end

		slot0_2 = slot4_1.material[slot3_1]
		slot1_2 = getProxy(ActivityProxy)
		slot1_2 = slot1_2:getActivityByType(ActivityConst.ACTIVITY_TYPE_VIRTUAL_BAG)
		slot0_1.isLackMat = false
		slot3 = slot6_1
		slot4 = slot6_1
		slot4 = slot4:Find("Materials")

		UIItemList.StaticAlign(slot3:Find("Materials"), slot4:GetChild(0), #slot0_2, function (slot0, slot1, slot2)
			local slot3, slot6, slot7, slot8, slot4_3
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot3 = slot0_2[slot1 + 1]
			slot4_3 = {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			}

			slot0_1:UpdateActivityDrop(slot2:Find("Icon"), slot4_3)
			onButton(slot0_1, slot2:Find("Icon"), function ()
				if slot4_3.type == DROP_TYPE_WORKBENCH_DROP then
					slot0_1:emit(WorkBenchItemDetailMediator.SHOW_DETAIL, WorkBenchItem.New({
						configId = slot4_3.id,
						count = slot4_3.count
					}))
				else
					slot0_1:emit(BaseUI.ON_DROP, slot4_3)
				end
			end)

			slot6 = slot3[3]
			slot7 = slot1_2:getVitemNumber(slot3[2])
			slot8 = slot7 < slot6

			setText(slot2:Find("Text"), setColorStr(slot7, slot8 and "#bb6754" or "#6b5a48") .. "/" .. slot6)

			slot0_1.isLackMat = slot0_1.isLackMat or slot8
		end)
	end)()
end

slot1_0 = "ui/AtelierCommonUI_atlas"

slot0.UpdateActivityDrop = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	updateDrop(slot1, slot2)
	SetCompomentEnabled(slot1:Find("icon_bg"), typeof(Image), false)
	setActive(slot1:Find("bg"), false)
	setActive(slot1:Find("icon_bg/frame"), false)
	setActive(slot1:Find("icon_bg/stars"), false)

	slot4 = slot2:getConfig("rarity")

	if slot2.type == DROP_TYPE_EQUIP or slot2.type == DROP_TYPE_EQUIPMENT_SKIN then
		slot4 = slot4 - 1
	end

	slot5 = "icon_frame_" .. slot4

	if slot3 then
		slot5 = slot5 .. "_small"
	end

	slot0.loader:GetSpriteQuiet(slot1_0, slot5, slot1)
end

slot0.willExit = function(slot0)
	slot0.loader:Clear()
end

return slot0
