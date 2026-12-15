local slot0_0
slot0_0 = class("TownInfoPage", import("view.base.BaseSubView"))
slot0_0.SLOT_CNT = 9

slot0_0.getUIName = function(slot0)
	return "TownInfoPage"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.togglesTF = slot1:Find("frame/toggles")

	eachChild(slot0_1.togglesTF, function (slot0_2)
		onToggle(slot0_1, slot0_2, function (slot0)
			setImageColor(slot0_2:Find("name"), Color.NewHex(slot0 and "F5ECDD" or "796464"))
		end, SFX_PANEL)
	end)

	slot1 = slot0_1.togglesTF
	slot0_1.townTip = slot1:Find("town/tip")
	slot1 = slot0_1.togglesTF
	slot0_1.placeTip = slot1:Find("place/tip")
	slot1 = slot0_1.togglesTF
	slot0_1.shipTip = slot1:Find("ship/tip")
	slot1 = slot0_1._tf
	slot0_1.townPanel = slot1:Find("frame/panels/town_panel")
	slot1 = slot0_1.townPanel
	slot0_1.townLevelNow = slot1:Find("lvmask/level_now")
	slot1 = slot0_1.townPanel
	slot0_1.townLevelNext = slot1:Find("lvmask/level_next")
	slot1 = slot0_1.townPanel
	slot0_1.curExp = slot1:Find("infos/exp/value/cur")
	slot1 = slot0_1.townPanel
	slot0_1.needExp = slot1:Find("infos/exp/value/need")
	slot1 = slot0_1.townPanel
	slot0_1.goldOutput = slot1:Find("infos/output/value")
	slot1 = slot0_1.townPanel
	slot0_1.goldLimit = slot1:Find("infos/limit/value")
	slot1 = slot0_1.townPanel
	slot0_1.townUpgradeTF = slot1:Find("upgrade_status")
	slot1 = slot0_1._tf
	slot0_1.shipPanel = slot1:Find("frame/panels/ship_panel")
	slot2 = slot0_1.shipPanel
	slot3 = slot0_1.shipPanel
	slot0_1.shipUIList = UIItemList.New(slot2:Find("content"), slot3:Find("content/tpl"))
	slot1 = slot0_1.shipUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateShip(slot1, slot2)
		end
	end)

	slot1 = slot0_1._tf
	slot0_1.placePanel = slot1:Find("frame/panels/place_panel")
	slot2 = slot0_1.placePanel

	setText(slot2:Find("view/content/tpl/next/title"), i18n("town_place_next_title"))

	slot2 = slot0_1.placePanel
	slot3 = slot0_1.placePanel
	slot0_1.placeUIList = UIItemList.New(slot2:Find("view/content"), slot3:Find("view/content/tpl"))
	slot1 = slot0_1.placeUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdatePlace(slot1, slot2)
		end
	end)

	slot0_1.specialWorkGroup = pg.gameset.activity_town_special_work.key_value
end

slot0_0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1 or getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_TOWN)

	assert(slot0.activity and not slot0.activity:isEnd(), "not exist town act, type: " .. ActivityConst.ACTIVITY_TYPE_TOWN)
end

slot0_0.OnInit = function(slot0_1)
	slot0_1:SetActivity()

	slot0_1.slotUnlockLv = {}

	(function ()
		local slot5
		for slot3, slot4 in ipairs(pg.activity_town_level.all) do
			slot5 = pg.activity_town_level[slot4].unlock_chara

			for slot9 = 1, slot5 do
				if not slot0_1.slotUnlockLv[slot9] then
					slot0_1.slotUnlockLv[slot9] = slot4
				end

				if slot0_1.slotUnlockLv[slot0_0.SLOT_CNT] then
					return
				end
			end
		end
	end)()
	triggerToggle(slot0_1.togglesTF:Find("town"), true)
end

slot0_0.Flush = function(slot0)
	slot0:FlushTownPanel()
	slot0:FlushShipPanel()
	slot0:FlushPlacePanel()
	slot0:Show()
end

slot0_0.OnExpUpdate = function(slot0)
	local slot1, slot2
	slot1 = slot0.activity:GetExp()
	slot2 = pg.activity_town_level[slot0.townLv].exp

	setText(slot0.curExp, slot1)
	setTextColor(slot0.curExp, Color.NewHex(not isMaxLv and slot1 < slot2 and "CC3A33" or "63423E"))
	setText(slot0.needExp, "/" .. (isMaxLv and 0 or slot2))
end

slot0_0.OnTownUpgrade = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = slot0_1.townPanel
	slot2_1 = slot2_1:GetComponent(typeof(DftAniEvent))

	slot2_1:SetEndEvent(function ()
		if slot1_1 then
			slot1_1()
		end

		slot0_1.inTownAnim = false

		slot2_1:SetEndEvent(nil)
	end)
	slot2_1:SetTriggerEvent(function ()
		slot0_1:Flush()
		slot2_1:SetTriggerEvent(nil)
	end)

	slot3 = slot0_1.townPanel
	slot3 = slot3:GetComponent(typeof(Animation))

	slot3:Play("anim_cowboy_info_town_lvup")

	slot0_1.inTownAnim = true

	slot0_1:managedTween(LeanTween.delayedCall, function ()
		slot0_1:FlushTownWithoutLv()
	end, 0.265, nil)
end

slot0_0.OnPlaceUpgrade = function(slot0, slot1)
	slot0.townUpgradeCb = slot1

	slot0:Flush()
end

slot0_0.UpdateTownStatus = function(slot0_1)
	local slot3, slot6, slot1_1, slot2_1
	slot1_1 = slot0_1.activity
	slot1_1, slot2_1, slot3 = slot1_1:CanUpgradeTown()

	setActive(slot0_1.townTip, slot1_1)
	eachChild(slot0_1.townUpgradeTF, function (slot0)
		setActive(slot0, slot0.name == slot2_1)
	end)

	slot6 = slot0_1.townUpgradeTF

	onButton(slot0_1, slot6:Find("normal"), function ()
		if not slot1_1 or slot0_1.inTownAnim then
			return
		end

		slot0_1:emit(TownMediator.UPGRADE_TOWN)
	end, SFX_PANEL)

	if slot2_1 == "no_story" then
		setText(slot0_1.townUpgradeTF:Find("no_story/content/value/cur"), slot3[1])
		setText(slot0_1.townUpgradeTF:Find("no_story/content/value/need"), "/" .. slot3[2])
	elseif slot2_1 == "no_exp_or_gold" then
		setTextColor(slot0_1.townUpgradeTF:Find("no_exp_or_gold/cost/Text"), Color.NewHex(slot3 == "no_gold" and "FF756E" or "FFEBC9"))
	end
end

slot0_0.FlushTownWithoutLv = function(slot0)
	slot0:OnExpUpdate()
	setText(slot0.goldOutput, string.format("+%s/H", TownActivity.GoldToShow(slot0.activity:GetGoldOutput())))
	setText(slot0.goldLimit, TownActivity.GoldToShow(slot0.activity:GetLimitGold()))

	slot3 = TownActivity.GoldToShow(pg.activity_town_level[slot0.townLv].gold)

	setText(slot0.townUpgradeTF:Find("normal/cost/Text"), slot3)
	setText(slot0.townUpgradeTF:Find("no_exp_or_gold/cost/Text"), slot3)
	slot0:UpdateTownStatus()
end

slot0_0.FlushTownPanel = function(slot0)
	local slot1
	slot0.townLv = slot0.activity:GetTownLevel()
	slot1 = slot0.activity:IsMaxTownLevel()

	setText(slot0.townLevelNow, "LV." .. (slot1 and "MAX" or slot0.townLv))
	setText(slot0.townLevelNext, "LV." .. (slot1 and "MAX" or slot0.townLv + 1))
	slot0:FlushTownWithoutLv()
end

slot0_0.FlushShipPanel = function(slot0)
	slot0.shipIds = slot0.activity:GetShipIds()
	slot0.unlockCnt = slot0.activity:GetUnlockSlotCnt()

	slot0.shipUIList:align(slot0_0.SLOT_CNT)
	setActive(slot0.shipTip, slot0.activity:HasEmptySlot())
end

slot0_0.UpdateShip = function(slot0_1, slot1, slot2)
	local slot5, slot6, slot8, slot3_1, slot4_1, slot7_1
	slot3_1 = slot1 + 1
	slot4_1 = slot0_1.unlockCnt < slot3_1

	setActive(slot2:Find("lock"), slot4_1)

	if slot4_1 then
		setText(slot2:Find("lock/Text"), i18n("town_lock_level", "LV" .. slot0_1.slotUnlockLv[slot3_1]))
	end

	slot5 = slot0_1.shipIds[slot3_1]
	slot6 = not slot5 or slot5 == 0

	setActive(slot2:Find("empty"), slot6)
	setActive(slot2:Find("mask"), not slot6)

	slot7_1 = nil

	if not slot6 then
		slot8 = getProxy(BayProxy):RawGetShipById(slot5)

		if slot8 then
			setImageSprite(slot2:Find("mask/icon"), LoadSprite("qicon/" .. slot8:getPainting()), true)
		else
			setActive(slot2:Find("empty"), true)
			setActive(slot2:Find("mask"), false)
		end
	end

	onButton(slot0_1, slot2, function ()
		if slot4_1 then
			return
		end

		slot0_1:emit(TownMediator.OPEN_CHUANWU, slot3_1, slot7_1)
	end, SFX_PANEL)
end

slot0_0.FlushPlacePanel = function(slot0)
	slot0.placeList = slot0.activity:GetPlaceList()

	table.sort(slot0.placeList, CompareFuncs({
		function (slot0)
			return slot0:GetNextId() and 0 or 1
		end,
		function (slot0)
			return slot0.id
		end
	}))
	slot0.placeUIList:align(#slot0.placeList)
end

slot0_0.UpdatePlaceStatus = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4, slot5_1, slot6_1
	slot3 = slot2_1:Find("upgrade_status")
	slot4 = TownActivity.GoldToShow(slot1_1:GetCostGold())

	setText(slot3:Find("normal/cost/Text"), slot4)
	setText(slot3:Find("no_gold/cost/Text"), slot4)

	slot5_1, slot6_1 = slot0_1.activity:CanUpgradePlace(slot1_1.id)

	if slot5_1 then
		slot0_1.isShowPlaceTip = true
	end

	eachChild(slot3, function (slot0)
		setActive(slot0, slot0.name == slot6_1)
	end)
	onButton(slot0_1, slot3:Find("normal"), function ()
		if not slot5_1 or slot0_1.inPlaceAnim then
			return
		end

		slot0_1.upgradePlaceName = slot2_1.name

		slot0_1:emit(TownMediator.UPGRADE_WORKPLACE, slot1_1.id)
	end, SFX_PANEL)

	if slot6_1 == "no_level" then
		setText(slot3:Find("no_level/Text"), i18n("town_lock_level", "LV" .. slot1_1:GetNeedTownLv()))
	end
end

slot0_0.UpdatePlace = function(slot0_1, slot1, slot2_1)
	local slot3_1
	slot3_1 = slot0_1.placeList[slot1 + 1]
	slot2_1.name = slot1 + 1

	setImageSprite(slot2_1:Find("info/icon"), GetSpriteFromAtlas("ui/townui_atlas", slot3_1:GetIcon()), true)
	setText(slot2_1:Find("info/name"), slot3_1:GetName())
	setText(slot2_1:Find("info/gold/Text"), slot3_1:GetEffectStr())
	seriesAsync({
		function (slot0_2)
			if slot0_1.upgradePlaceName and slot2_1.name == slot0_1.upgradePlaceName then
				local slot1_2
				slot1_2 = slot2_1:GetComponent(typeof(DftAniEvent))

				slot1_2:SetEndEvent(function ()
					if slot0_1.townUpgradeCb then
						slot0_1.townUpgradeCb()

						slot0_1.townUpgradeCb = nil
					end

					slot0_1.inPlaceAnim = false

					slot1_2:SetEndEvent(nil)
				end)
				slot2_1:GetComponent(typeof(Animation)):Play("anim_cowboy_info_place_lvup")

				slot0_1.inPlaceAnim = true

				slot0_1:managedTween(LeanTween.delayedCall, function ()
					slot0_2()
				end, 0.2, nil)

				slot0_1.upgradePlaceName = nil

				return
			end

			slot0_2()
		end,
		function (slot0)
			local slot1, slot2
			slot1 = slot3_1:GetNextId()
			slot2 = not slot1

			setActive(slot2_1:Find("next"), not slot2)

			if not slot2 then
				setText(slot2_1:Find("next/infos/exp/value"), "+" .. slot3_1:GetAddExp())
				setText(slot2_1:Find("next/infos/gold/value"), TownWorkplace.New(slot1):GetEffectStr())
			end
		end
	}, function ()
	end)
	setActive(slot2_1:Find("info/gold"), slot3_1:GetGroup() ~= slot0_1.specialWorkGroup)
	setActive(slot2_1:Find("next/infos/gold"), slot3_1:GetGroup() ~= slot0_1.specialWorkGroup)
	slot0_1:UpdatePlaceStatus(slot3_1, slot2_1)
end

slot0_0.OnUpdateTime = function(slot0)
	slot0:UpdateTownStatus()

	slot0.isShowPlaceTip = false

	for slot4, slot5 in ipairs(slot0.placeList) do
		slot0:UpdatePlaceStatus(slot5, slot0.placeUIList.container:Find(slot4))
	end

	setActive(slot0.placeTip, slot0.isShowPlaceTip)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
