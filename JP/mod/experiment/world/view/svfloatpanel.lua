local slot0_0
slot0_0 = class("SVFloatPanel", import("view.base.BaseSubView"))
slot0_0.ShowView = "SVFloatPanel.ShowView"
slot0_0.HideView = "SVFloatPanel.HideView"
slot0_0.ReturnCall = "SVFloatPanel.ReturnCall"
slot0_0.DelegateCall = "SVFloatPanel.DelegateCall"

slot0_0.getUIName = function(slot0)
	return "SVFloatPanel"
end

slot0_0.OnLoaded = function(slot0)
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.rtBasePoint = slot1:Find("point")
	slot1 = slot0_1.rtBasePoint
	slot0_1.rtInfoPanel = slot1:Find("line/bg")
	slot1 = slot0_1.rtInfoPanel
	slot0_1.rtMarking = slot1:Find("icon/marking")
	slot1 = slot0_1._tf
	slot0_1.rtRes = slot1:Find("res")
	slot2 = slot0_1.rtInfoPanel
	slot3 = slot0_1.rtInfoPanel
	slot0_1.awardItemList = UIItemList.New(slot2:Find("pressing_award"), slot3:Find("pressing_award/award_tpl"))
	slot1 = slot0_1.awardItemList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot5
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot0_1.awardConfig[slot1 + 1]
			slot4_2 = {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			}

			updateDrop(slot2:Find("IconTpl"), slot4_2)
			onButton(slot0_1, slot2:Find("IconTpl"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)

			slot5 = slot0_1.mapList[slot0_1.destIndex]

			setActive(slot2:Find("is_pressing"), slot5.isPressing)
			setActive(slot2:Find("IconTpl"), not slot5.isPressing)
		end
	end)

	slot1 = slot0_1.rtInfoPanel
	slot0_1.btnBack = slot1:Find("back")

	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:emit(WorldScene.SceneOp, "OpSetInMap", true)
	end, SFX_CONFIRM)

	slot1 = slot0_1.rtInfoPanel
	slot0_1.btnEnter = slot1:Find("enter")

	onButton(slot0_1, slot0_1.btnEnter, function ()
		local slot0, slot1_2
		slot0 = {}
		slot1_2 = slot0_1.mapList[slot0_1.destIndex]

		if WorldConst.HasDangerConfirm(slot1_2.config.entrance_ui) then
			table.insert(slot0, function (slot0_3)
				local slot1
				slot1 = slot0_1

				slot1:emit(WorldScene.SceneOp, "OpCall", function (slot0)
					local slot1
					slot0()

					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						content = i18n("world_map_dangerous_confirm"),
						onYes = slot0_3
					})
				end)
			end)
		end

		seriesAsync(slot0, function ()
			local slot0
			slot0 = nowWorld().staminaMgr

			if not slot1_2.isCost and slot0:GetTotalStamina() < slot1_2.config.enter_cost then
				slot0:Show()
			else
				slot0_1:emit(WorldScene.SceneOp, "OpTransport", slot0_1.entrance, slot1_2)
			end
		end)
	end, SFX_CONFIRM)

	slot1 = slot0_1.btnEnter
	slot0_1.btnDelegate = slot1:Find("delegate")

	onButton(slot0_1, slot0_1.btnDelegate, function ()
		slot0_1:emit(slot0_0.DelegateCall, slot0_1.mapList[slot0_1.destIndex].id)
	end, SFX_PANEL)

	slot2 = slot0_1.btnDelegate

	setText(slot2:Find("lock/Text"), i18n("world_auto_buy_unlock"))

	slot1 = slot0_1.rtInfoPanel
	slot0_1.btnLock = slot1:Find("lock")
	slot1 = slot0_1.rtInfoPanel
	slot0_1.btnReturn = slot1:Find("return")

	onButton(slot0_1, slot0_1.btnReturn, function ()
		slot0_1:emit(slot0_0.ReturnCall, slot0_1.entrance)
	end, SFX_CONFIRM)

	slot1 = slot0_1.rtInfoPanel
	slot0_1.btnSwitch = slot1:Find("switch")

	onButton(slot0_1, slot0_1.btnSwitch, function ()
		if slot0_1.isTweening then
			return
		end

		slot0_1:ShowToggleMask()
	end, SFX_PANEL)

	slot1 = slot0_1._tf
	slot0_1.rtSelectMask = slot1:Find("select_mask")
	slot3 = slot0_1.rtSelectMask

	onButton(slot0_1, slot3:Find("bg"), function ()
		if slot0_1.isTweening then
			return
		end

		slot0_1:HideToggleMask()
	end, SFX_PANEL)

	slot1 = slot0_1.rtSelectMask
	slot0_1.rtMaskMarking = slot1:Find("marking")
	slot1 = slot0_1.rtMaskMarking
	slot0_1.rtToggles = slot1:Find("toggles")
	slot3 = slot0_1.rtToggles
	slot0_1.toggleItemList = UIItemList.New(slot0_1.rtToggles, slot3:Find("toggle"))
	slot1 = slot0_1.toggleItemList

	slot1:make(function (slot0, slot1_2, slot2)
		local slot4, slot5
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			slot4, slot5 = World.ReplacementMapType(slot0_1.entrance, slot0_1.mapList[slot1_2])

			setText(slot2:Find("Text"), slot5)
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1:HideToggleMask()

					slot0_1.destIndex = slot1_2

					slot0_1:UpdatePanel()
				end
			end, SFX_PANEL)
			triggerToggle(slot2, false)
		end
	end)
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.Show = function(slot0)
	setActive(slot0._tf, true)
end

slot0_0.Hide = function(slot0)
	setActive(slot0._tf, false)
end

slot0_0.Setup = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4)
	local slot6, slot7, slot8, slot10
	slot0_1.entrance = slot1_1
	slot8 = slot0_1._tf
	slot10 = GameObject.Find("OverlayCamera")
	slot10 = slot10:GetComponent(typeof(Camera))

	setAnchoredPosition(slot0_1.rtBasePoint, slot8:InverseTransformPoint(slot10:ScreenToWorldPoint(slot4:GetMapScreenPos(Vector2(slot1_1.config.area_pos[1], slot1_1.config.area_pos[2])))))

	slot6 = nowWorld()
	slot0_1.mapList = slot6:EntranceToReplacementMapList(slot1_1)
	slot7 = slot0_1.toggleItemList

	slot7:align(#slot0_1.mapList)

	slot8 = slot0_1.rtToggles

	triggerToggle(slot8:GetChild((function ()
		if slot2_1 then
			for slot3, slot4 in ipairs(slot0_1.mapList) do
				if slot4.id == slot2_1 then
					return slot3
				end
			end
		end

		if slot3_1 then
			for slot3, slot4 in ipairs(slot3_1) do
				for slot8, slot9 in ipairs(slot0_1.mapList) do
					if slot4 == World.ReplacementMapType(slot1_1, slot9) then
						return slot8
					end
				end
			end
		end

		if slot1_1.active then
			for slot3, slot4 in ipairs(slot0_1.mapList) do
				if slot4.active then
					return slot3
				end
			end
		end

		return 1
	end)() - 1), true)
end

slot0_0.setColorfulImage = function(slot0, slot1, slot2, slot3)
	setImageSprite(slot1, getImageSprite(slot0.rtRes:Find(slot1.name .. "/" .. slot2)), defaultValue(slot3, true))
end

slot0_0.UpdatePanel = function(slot0)
	local slot2, slot5, slot6, slot11, slot12, slot13, slot14, slot16, slot17, slot20
	slot1 = nowWorld()
	slot2 = slot0.mapList[slot0.destIndex]
	slot3, slot4 = World.ReplacementMapType(slot0.entrance, slot2)
	slot5 = slot3 == "complete_chapter" and "safe" or WorldConst.GetMapIconState(slot2.config.entrance_ui)
	slot6 = slot2:IsMapOpen()

	slot0:setColorfulImage(slot0.rtBasePoint, slot5)
	slot0:setColorfulImage(slot0.rtInfoPanel, slot5, false)
	setImageSprite(slot0.rtInfoPanel:Find("icon"), GetSpriteFromAtlas("world/mapicon/" .. slot2.config.entrance_mapicon, ""))
	slot0:setColorfulImage(slot0.btnBack, slot5)
	slot0:setColorfulImage(slot0.btnEnter, slot5)
	slot0:setColorfulImage(slot0.rtMarking, slot5)
	slot0:setColorfulImage(slot0.rtMarking:Find("mark_bg"), slot5)
	slot0:setColorfulImage(slot0.rtMaskMarking, slot5)
	slot0:setColorfulImage(slot0.rtMaskMarking:Find("mark_bg"), slot5)
	setText(slot0.rtMarking:Find("Text"), slot4)
	setText(slot0.rtMaskMarking:Find("Text"), slot4)
	setActive(slot0.rtInfoPanel:Find("sairen"), slot3 == "sairen_chapter")
	setText(slot0.rtInfoPanel:Find("sairen/Text"), i18n("area_yaosai_2"))
	setText(slot0.rtInfoPanel:Find("danger_text"), slot6 and slot2:GetDanger() or "?")
	changeToScrollText(slot0.rtInfoPanel:Find("title/name"), slot2:GetName(slot0.entrance))

	slot8, slot9, slot10 = slot1:CountAchievements(slot0.entrance)

	setText(slot0.rtInfoPanel:Find("title/achievement/number"), slot8 + slot9 .. "/" .. slot10)

	slot11 = slot1:GetPressingAward(slot2.id)
	slot13 = slot0.rtInfoPanel
	slot14 = slot13

	setActive(slot13.Find(slot14, "pressing_award"), slot11 and slot11.flag)

	if slot11 and slot11.flag then
		slot0.awardConfig = pg.world_event_complete[slot11.id].tips_icon

		slot0.awardItemList:align(#slot0.awardConfig)
	end

	slot0:UpdateCost()
	slot0:UpdateDelegate()

	slot12 = nowWorld():GetAtlas()
	slot13 = slot12:GetActiveMap()
	slot14, slot15 = slot13:CkeckTransport()
	slot16 = false
	slot17 = getProxy(ChapterAutoProxy):HasTypeCommission(ChapterAutoProxy.TYPE.WORLD)

	setActive(slot0.btnLock, slot17)

	if slot17 then
		setText(slot0.btnLock:Find("Text"), i18n("world_auto_plan_in_progress"))
	end

	slot16 = slot16 or isActive(slot0.btnLock)
	slot20 = not slot16 and slot12:GetActiveEntrance() == slot0.entrance and slot13 == slot2

	setActive(slot0.btnBack, slot20)

	slot16 = slot16 or isActive(slot0.btnBack)

	setActive(slot0.btnEnter, not slot16 and slot14 and slot6 and slot12.transportDic[slot0.entrance.id])

	slot16 = slot16 or isActive(slot0.btnEnter)

	if not slot17 then
		setText(slot0.btnLock:Find("Text"), slot6 and i18n("world_map_locked_border") or i18n("world_map_locked_stage"))
		setActive(slot0.btnLock, not slot16 and slot14)
	end

	slot16 = slot16 or isActive(slot0.btnLock)

	setActive(slot0.btnReturn, not slot16)

	slot16 = slot16 or isActive(slot0.btnReturn)
end

slot0_0.UpdateCost = function(slot0)
	local slot4
	slot1 = slot0.mapList[slot0.destIndex]
	slot2 = slot0.btnEnter:Find("cost")

	setActive(slot2, not slot1.isCost)

	slot3 = nowWorld().staminaMgr:GetTotalStamina()
	slot4 = slot1.config.enter_cost

	setText(slot2:Find("Text"), setColorStr(slot3, slot3 < slot4 and COLOR_RED or COLOR_GREEN) .. "/" .. slot4)
end

slot0_0.UpdateDelegate = function(slot0)
	local slot1, slot2
	slot1 = nowWorld()

	if not slot1:IsSystemOpen(WorldConst.SystemAutoSwitch) then
		setActive(slot0.btnDelegate, false)

		return
	end

	slot2 = slot0.mapList[slot0.destIndex]

	setActive(slot0.btnDelegate, pg.world_auto_statistics[slot2.id] and not slot2.isCost)
	setActive(slot0.btnDelegate:Find("lock"), not slot1:GetGobalFlag("treasure_flag"))
end

slot0_0.ShowToggleMask = function(slot0_1)
	local slot1
	slot0_1.isTweening = true

	setActive(slot0_1.rtMarking, false)
	setActive(slot0_1.rtSelectMask, true)
	setActive(slot0_1.rtToggles, false)

	slot0_1.rtMaskMarking.position = slot0_1.rtMarking.position
	slot1 = LeanTween.moveY(slot0_1.rtMaskMarking, slot0_1.rtMaskMarking.anchoredPosition.y + 150, 0.2)

	slot1:setOnComplete(System.Action(function ()
		setActive(slot0_1.rtToggles, true)

		slot0_1.isTweening = false
	end))
	setActive(slot0_1.btnSwitch, false)
end

slot0_0.HideToggleMask = function(slot0_1)
	local slot1
	slot0_1.isTweening = true

	setActive(slot0_1.rtToggles, false)

	slot0_1.rtMaskMarking.position = slot0_1.rtMarking.position

	setAnchoredPosition(slot0_1.rtMaskMarking, {
		y = slot0_1.rtMaskMarking.anchoredPosition.y + 150
	})

	slot1 = LeanTween.moveY(slot0_1.rtMaskMarking, slot0_1.rtMaskMarking.anchoredPosition.y - 150, 0.2)

	slot1:setOnComplete(System.Action(function ()
		setActive(slot0_1.rtSelectMask, false)
		setActive(slot0_1.rtMarking, true)

		slot0_1.isTweening = false

		setActive(slot0_1.btnSwitch, #slot0_1.mapList > 1)
	end))
end

return slot0_0
