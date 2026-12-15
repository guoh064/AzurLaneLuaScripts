local slot0_0
slot0_0 = class("GuildMissionFormationPage", import(".GuildEventBasePage"))

slot0_0.getUIName = function(slot0)
	return "GuildMissionFormationPage"
end

slot0_0.OnRefreshMission = function(slot0, slot1)
	if not slot0.mission or slot0.mission.id ~= slot1.id then
		return
	end

	slot0:Flush(slot1)
end

slot0_0.OnFormationDone = function(slot0_1)
	local slot1, slot2
	slot1 = {}
	slot0_1.loading = true

	for slot5, slot6_1 in pairs(slot0_1.shipGos) do
		table.insert(slot1, function (slot0_2)
			local slot1
			slot1 = slot6_1

			slot1:SetAction("victory", 0)

			slot1 = slot6_1

			slot1:SetActionCallBack(function (slot0)
				if slot0 == "finish" then
					slot6_1:SetActionCallBack(nil)
					slot6_1:SetAction("stand", 0)
					slot0_2()
				end
			end)
		end)
	end

	parallelAsync(slot1, function ()
		slot0_1:Hide()

		slot0_1.loading = false
	end)

	slot2 = slot0_1.canFormationIndex or 1

	for slot6, slot7 in ipairs(slot0_1.pageFooter) do
		setActive(slot7, slot6 <= slot2)
	end

	setActive(slot0_1.pageFooterAdd, false)
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("frame/close")
	slot0.titleTxt = slot0._tf:Find("frame/title"):GetComponent(typeof(Text))
	slot0.recomBtn = slot0._tf:Find("frame/recom")
	slot0.clearBtn = slot0._tf:Find("frame/clear")
	slot0.goBtn = slot0._tf:Find("frame/bottom/go")
	slot0.inProgressBtn = slot0._tf:Find("frame/bottom/doingBtn")
	slot0.battleAreaTxt = slot0._tf:Find("frame/bottom/desc/area/Text"):GetComponent(typeof(Text))
	slot0.battleTypeTxt = slot0._tf:Find("frame/bottom/desc/type/Text"):GetComponent(typeof(Text))
	slot0.awardList = UIItemList.New(slot0._tf:Find("frame/bottom/award/list"), slot0._tf:Find("frame/bottom/award/list/item"))
	slot0.target1Text = slot0._tf:Find("frame/bottom/desc/target/content/Text"):GetComponent(typeof(Text))
	slot0.target2Text = slot0._tf:Find("frame/bottom/desc/target/content/Text2"):GetComponent(typeof(Text))
	slot0.target1Text4Effect = slot0._tf:Find("frame/bottom/desc/target/content1/Text"):GetComponent(typeof(Text))
	slot0.target2Text4Effect = slot0._tf:Find("frame/bottom/desc/target/content1/Text2"):GetComponent(typeof(Text))
	slot0.scoreAdditionTxt = slot0._tf:Find("frame/bottom/score_addition/Text"):GetComponent(typeof(Text))
	slot0.effectAdditionTxt = slot0._tf:Find("frame/bottom/effect_addition/Text"):GetComponent(typeof(Text))
	slot0.effectTxt = slot0._tf:Find("frame/bottom/effect/Text"):GetComponent(typeof(Text))
	slot1 = slot0._tf:Find("frame/bottom/bg")
	slot0.bg = slot1:GetComponent(typeof(Image))
	slot0.pageFooter = {
		slot0._tf:Find("frame/single/dot/1"),
		slot0._tf:Find("frame/single/dot/2"),
		slot0._tf:Find("frame/single/dot/3"),
		slot0._tf:Find("frame/single/dot/4")
	}
	slot0.pageFooterAdd = slot0._tf:Find("frame/single/dot/add")
	slot0.nextBtn = slot0._tf:Find("frame/single/next")
	slot0.prevBtn = slot0._tf:Find("frame/single/prev")

	setText(slot0._tf:Find("frame/bottom/desc/area"), i18n("guild_word_battle_area"))
	setText(slot0._tf:Find("frame/bottom/desc/type"), i18n("guild_word_battle_type"))
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2, slot5
	slot1 = function()
		if slot0_1.contextData.index > 1 then
			triggerToggle(slot0_1.pageFooter[slot0_1.contextData.index - 1], true)
		end
	end

	slot2 = function()
		local slot0
		if slot0_1.contextData.index < slot0_1.mission:GetMaxFleet() then
			slot0 = slot0_1.contextData.index + 1

			if slot0_1.mission:GetFleetCnt() < slot0 then
				triggerToggle(slot0_1.pageFooterAdd, true)
			else
				triggerToggle(slot0_1.pageFooter[slot0], true)
			end
		end
	end

	slot5 = slot0_1._tf

	addSlip(SLIP_TYPE_HRZ, slot5:Find("frame"), slot1, slot2)
	onButton(slot0_1, slot0_1.nextBtn, slot2, SFX_PANEL)
	onButton(slot0_1, slot0_1.prevBtn, slot1, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1.contextData.missionShips = nil

		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.recomBtn, function ()
		local slot0
		if not slot0_1:CheckFormation() then
			return
		end

		slot0 = slot0_1

		slot0:emit(GuildEventMediator.ON_GET_FORMATION, function ()
			local slot0, slot1, slot7
			slot0 = getProxy(GuildProxy):GetRecommendShipsForMission(slot0_1.mission)

			if #slot0 == 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("guild_event_recomm_ship_failed"))

				return
			end

			slot0_1.contextData.missionShips = slot0
			slot1 = {}

			for slot5, slot6 in ipairs(slot0) do
				slot7 = getProxy(BayProxy):getShipById(slot6)

				if slot7 then
					table.insert(slot1, "char/" .. slot7:getPrefab())
				end
			end

			SplitPackConst.DownloadByLuaArr(slot1, function ()
				slot0_1:UpdateFleet(slot0_1.contextData.index)
			end)
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.clearBtn, function ()
		if not slot0_1:CheckFormation() then
			return
		end

		slot0_1.contextData.missionShips = {}

		slot0_1:UpdateFleet(slot0_1.contextData.index)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.goBtn, function ()
		local slot0
		if slot0_1.mission:IsFinish() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_event_is_finish"))

			return
		end

		if not slot0_1:CheckFormation() then
			return
		end

		if not slot0_1.contextData.missionShips or #slot0_1.contextData.missionShips == 0 then
			return
		end

		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("guild_event_start_event_tip"),
			onYes = function ()
				slot0_1:emit(GuildEventMediator.JOIN_MISSION, slot0_1.mission.id, slot0_1.contextData.missionShips)
			end
		})
	end, SFX_PANEL)

	slot0_1.shipGos = {}
end

slot0_0.OnShow = function(slot0)
	slot0.loading = nil
	slot0.maxShipCnt = slot0.extraData.shipCnt

	slot0:UpdateLayout()
	slot0:Flush(slot0.extraData.mission)
	slot0:UpdatePageFooter()
	slot0:AddNextFormationTimer()
end

slot0_0.UpdatePageFooter = function(slot0_1)
	local slot1, slot2, slot4, slot3_1
	slot1 = slot0_1.mission
	slot2 = slot1:CanFormation()
	slot3_1 = slot1:GetFleetCnt()

	for slot7_1, slot8 in ipairs(slot0_1.pageFooter) do
		setActive(slot8, slot7_1 <= slot3_1)
		onToggle(slot0_1, slot8, function (slot0)
			if slot0 then
				slot0_1:UpdateFleet(slot7_1)
				slot0_1:UpdateSwitchBtns()
			end
		end, SFX_PANEL)
	end

	setActive(slot0_1.pageFooterAdd, slot2)
	onToggle(slot0_1, slot0_1.pageFooterAdd, function (slot0)
		if slot0 then
			slot0_1:UpdateFleet(slot3_1 + 1)
		end
	end, SFX_PANEL)

	slot4 = slot0_1.contextData.index
	slot4 = slot4 or 1

	if slot3_1 < slot4 then
		triggerToggle(slot0_1.pageFooterAdd, true)
	else
		triggerToggle(slot0_1.pageFooter[slot4], true)
	end
end

slot0_0.UpdateSwitchBtns = function(slot0)
	local slot2, slot3
	slot2 = slot0.mission:GetMaxFleet()
	slot3 = slot0.contextData.index

	setActive(slot0.prevBtn, slot3 ~= 1)
	setActive(slot0.nextBtn, slot3 < slot2)
end

slot0_0.AddNextFormationTimer = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.mission

	if slot1_1:IsMaxFleetCnt() then
		return
	end

	slot2_1 = function(slot0)
		slot0_1.canFormationIndex = slot1_1:GetCanFormationIndex()

		setActive(slot0_1.pageFooterAdd, true)

		if slot0 then
			triggerToggle(slot0_1.pageFooterAdd, false)
		end

		slot1_1:RecordFormationTip()
		setActive(slot0_1.pageFooterAdd:Find("tip"), slot1_1:ShouldShowFormationTip())
		slot0_1:UpdateSwitchBtns()
	end

	if not slot1_1:CanFormation() then
		slot0_1.timer = Timer.New(function ()
			slot0_1.timer:Stop()

			slot0_1.timer = nil

			slot2_1(true)
		end, slot1_1:GetNextFormationTime() - pg.TimeMgr.GetInstance():GetServerTime(), 1)

		slot0_1.timer:Start()
	else
		slot2_1()
	end
end

slot0_0.Flush = function(slot0, slot1)
	slot0.mission = slot1
	slot0.canFormationIndex = slot1:GetCanFormationIndex()

	slot0:InitView()
end

slot0_0.UpdateLayout = function(slot0)
	slot0.bg.sprite = GetSpriteFromAtlas("ui/GuildFormationUI_atlas", "bg3")
	slot1 = slot0._tf:Find("frame/single")
	slot0.shipContainer = slot1
	slot0.bg.gameObject.transform.sizeDelta = Vector2(slot0.bg.gameObject.transform.sizeDelta.x, 212)

	setActive(slot1, true)
end

slot0_0.InitView = function(slot0_1)
	local slot1
	slot1 = slot0_1.mission

	if slot0_1.initId ~= slot1.id then
		local slot2_1
		slot2_1 = slot1:GetAwards()

		slot0_1.awardList:make(function (slot0, slot1, slot2)
			local slot3
			if slot0 == UIItemList.EventUpdate then
				local slot4_2
				slot3 = slot2_1[slot1 + 1]
				slot4_2 = {
					type = slot3[1],
					id = slot3[2],
					count = slot3[3]
				}

				updateDrop(slot2, slot4_2)
				onButton(slot0_1, slot2, function ()
					slot0_1:send(BaseUI.ON_DROP, slot4_2)
				end, SFX_PANEL)
			end
		end)
		slot0_1.awardList:align(#slot2_1)

		slot0_1.battleAreaTxt.text = slot1:getConfig("ship_camp_display")
		slot0_1.battleTypeTxt.text = slot1:getConfig("ship_type_display")
		slot0_1.titleTxt.text = slot1:GetName()
		slot0_1.initId = slot1.id
	end
end

slot0_0.UpdateFleet = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot6, slot7, slot8, slot9, slot10, slot12, slot13, slot4_1
	slot0_1:ClearSlots()

	slot2 = slot0_1.mission
	slot3 = slot0_1.maxShipCnt
	slot4_1 = nil
	slot4_1 = slot1 == slot0_1.canFormationIndex and (slot0_1.contextData.missionShips or slot2:GetFleetByIndex(slot1)) or slot2:GetFleetByIndex(slot1)
	slot5 = {}
	slot4_1 = slot4_1 or {}

	for slot9_1 = 1, slot3 do
		local slot10_1
		slot10_1 = slot0_1.shipContainer
		slot10_1 = slot10_1:GetChild(slot9_1 - 1)

		table.insert(slot5, function (slot0)
			slot0_1:UpdateShipSlot(slot9_1, slot10_1, slot4_1, slot0)
		end)
	end

	pg.UIMgr.GetInstance():LoadingOn(false)
	parallelAsync(slot5, function ()
		pg.UIMgr.GetInstance():LoadingOff()
	end)

	if slot2:IsEliteType() then
		slot6 = slot0_1:GetTagShipCnt(slot4_1)
		slot7 = slot2:GetSquadronTargetCnt()
		slot10 = string.format("%s : (<color=%s>%d/%d</color>)", slot2:GetSquadronDisplay(), slot7 <= slot6 and COLOR_GREEN or COLOR_RED, slot6, slot7)
		slot0_1.target2Text.text = HXSet.hxLan(slot10)
		slot0_1.target2Text4Effect.text = HXSet.hxLan(slot10)
	else
		slot0_1.target2Text.text = ""
		slot0_1.target2Text4Effect.text = ""
	end

	slot0_1.effectTxt.text = GuildMission.CalcMyEffect(slot4_1)
	slot7 = slot0_1:CalcEffectAddition(slot4_1)
	slot8, slot9, slot10 = slot0_1:CalcScoreAddition(slot4_1)
	slot0_1.scoreAdditionTxt.text = i18n("guild_word_score_addition") .. slot8
	slot0_1.effectAdditionTxt.text = i18n("guild_word_effect_addition") .. slot7
	slot0_1.target1Text.text = table.concat(slot0_1:GetBattleTarget(slot9, slot10), " 、")
	slot0_1.target1Text4Effect.text = slot0_1.target1Text.text

	setButtonEnabled(slot0_1.goBtn, #slot4_1 > 0)

	slot12 = slot2:GetFleetCnt()
	slot13 = not slot2:CanFormation() or slot1 <= slot12

	setActive(slot0_1.inProgressBtn, slot13)
	setActive(slot0_1.goBtn, not slot13)

	slot0_1.contextData.index = slot1

	if slot0_1.target2Text.text ~= "" and slot0_1.target1Text.text ~= "" then
		setText(slot0_1._tf:Find("frame/bottom/desc/target/content/title"), i18n("guild_wrod_battle_target"))
	else
		setText(slot0_1._tf:Find("frame/bottom/desc/target/content/title"), "")
	end
end

slot0_0.UpdateShipSlot = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot7, slot8, slot9, slot10, slot5_1, slot6_1
	slot5_1 = slot0_1.mission
	slot6_1 = slot3_1[slot1_1]
	slot7 = slot2_1:Find("Image")
	slot8 = slot2_1:Find("effect")
	slot9 = slot2_1:Find("score")

	if slot6_1 then
		slot10 = getProxy(BayProxy):getShipById(slot6_1)

		if slot10 then
			local slot11_1
			slot11_1 = slot10:getPrefab()
			slot0_1.spineChar = SpineAnimChar.New()

			slot0_1.spineChar:SetPaint(slot11_1)
			slot0_1.spineChar:Load(true, function (slot0)
				slot0:SetName(slot11_1)
				slot0:SetPivot(Vector2(0.5, 0))
				slot0:SetSizeDelta(Vector2(200, 300))
				slot0:SetParent(slot2_1)
				slot0:SetLocalPosition(Vector3(0, 0, 0))
				slot0:SetLocalScale(Vector3(0.6, 0.6, 0.6))
				slot0:SetAction("stand")
				GetOrAddComponent(slot0:GetModel(), "EventTriggerListener"):AddPointClickFunc(function (slot0, slot1)
					slot0_1:emit(GuildEventMediator.ON_SELECT_MISSION_SHIP, slot5_1.id, slot1_1, slot3_1)
				end)

				slot0_1.shipGos[slot6_1] = slot0

				if slot4_1 then
					slot4_1()
				end
			end)
			setActive(slot8, slot0_1:HasEffectAddition(slot10))
			setActive(slot9, slot0_1:HasScoreAddition(slot10))
		elseif slot4_1 then
			slot4_1()
		end
	else
		onButton(slot0_1, slot7, function ()
			slot0_1:emit(GuildEventMediator.ON_SELECT_MISSION_SHIP, slot5_1.id, slot1_1, slot3_1)
		end, SFX_PANEL)
		setActive(slot8, false)
		setActive(slot9, false)

		if slot4_1 then
			slot4_1()
		end
	end

	setActive(slot7, not slot6_1)
end

slot0_0.CheckFormation = function(slot0)
	slot1 = slot0.mission

	if slot0.contextData.index ~= slot0.canFormationIndex then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_curr_fleet_can_not_edit"))

		return false
	end

	slot2, slot3 = slot0.mission:CanFormation()

	if not slot2 then
		if slot3 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_next_edit_fleet_time", slot3))
		end

		return false
	end

	return true
end

slot0_0.emit = function(slot0, ...)
	if slot0.loading then
		return
	end

	if not slot0:CheckFormation() then
		return
	end

	slot0_0.super.emit(slot0, ...)
end

slot0_0.send = function(slot0, ...)
	slot0_0.super.emit(slot0, ...)
end

slot0_0.GetBattleTarget = function(slot0, slot1, slot2)
	local slot6
	slot3 = slot0.mission
	slot5 = slot3:GetAttrAcc()
	slot6 = {}

	for slot10, slot11 in pairs(slot3:GetAttrCntAcc()) do
		table.insert(slot6, GuildMissionInfoPage.AttrCnt2Desc(slot10, {
			value = slot11.value + (slot1[slot10] or 0),
			total = slot11.total,
			goal = slot11.goal,
			score = slot11.score
		}))
	end

	for slot10, slot11 in pairs(slot5) do
		table.insert(slot6, GuildMissionInfoPage.AttrAcc2Desc(slot10, {
			value = slot11.value + (slot2[slot10] or 0),
			op = slot11.op,
			goal = slot11.goal,
			score = slot11.score
		}))
	end

	return slot6
end

slot0_0.GetTagShipCnt = function(slot0, slot1)
	local slot4, slot11
	slot3 = slot0.mission:GetSquadron()
	slot4 = 0
	slot5 = getProxy(BayProxy)

	for slot9, slot10 in ipairs(slot1) do
		slot11 = slot5:getShipById(slot10)

		if slot11 and slot11:IsTagShip(slot3) then
			slot4 = slot4 + 1
		end
	end

	return slot4
end

slot0_0.CalcScoreAddition = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot15, slot16, slot17
	slot2 = slot0.mission
	slot3 = slot2:GetAttrCntAcc()
	slot4 = slot2:GetAttrAcc()
	slot5 = pg.attribute_info_by_type
	slot6 = 0
	slot7 = {}
	slot8 = {}
	slot9 = getProxy(BayProxy)

	for slot13, slot14 in ipairs(slot1) do
		local slot15_1
		slot15_1 = slot9:getShipById(slot14)
		slot16 = nil

		if slot15_1 then
			slot16 = _.detect(slot2:getConfig("ship_camp_effect"), function (slot0)
				return slot0[1] == slot15_1:getNation()
			end)
		end

		if slot16 then
			slot6 = slot6 + slot16[2]
		end

		slot17 = slot15_1 and slot15_1:getProperties()
		slot17 = slot17 or {}

		for slot21, slot22 in pairs(slot3) do
			if slot22.total <= (slot17[slot5[slot21].name] or 0) then
				slot7[slot21] = (slot7[slot21] or 0) + 1
			end
		end

		for slot21, slot22 in pairs(slot4) do
			slot8[slot21] = (slot8[slot21] or 0) + (slot17[slot5[slot21].name] or 0)
		end
	end

	for slot13, slot14 in pairs(slot3) do
		if slot14.goal <= (slot7[slot13] or 0) + slot14.value then
			slot6 = slot6 + slot14.score
		end
	end

	for slot13, slot14 in pairs(slot4) do
		slot15 = slot14.value + (slot8[slot13] or 0)
		slot16 = nil

		if slot14.op == 1 then
			slot16 = slot14.goal <= slot15
		elseif slot14.op == 2 then
			slot16 = slot15 <= slot14.goal
		end

		if slot16 then
			slot6 = slot6 + slot14.score
		end
	end

	return slot6, slot7, slot8
end

slot0_0.getResource = function(slot0)
	local slot1, slot21, slot22
	slot1 = slot0_0.super.getResource(slot0)

	for slot8, slot9 in ipairs(getProxy(GuildProxy):getData():GetActiveEvent():GetMissions()) do
		for slot13, slot14 in ipairs(slot9) do
			for slot19, slot20 in ipairs(slot14:GetMyShips()) do
				slot21 = getProxy(BayProxy):getShipById(slot20)

				if slot21 then
					slot22 = slot21:getPrefab()

					table.insert(slot1, "char/" .. slot22)
					table.insert(slot1, "herohrzicon/" .. slot22)
				end
			end
		end
	end

	return slot1
end

slot0_0.CalcEffectAddition = function(slot0, slot1)
	local slot2, slot3, slot4, slot7, slot11
	slot2 = slot0.mission
	slot3 = GuildMission.CalcMyEffect(slot1)
	slot4 = getProxy(BayProxy)

	for slot8, slot9 in ipairs(slot1) do
		local slot10_1
		slot10_1 = slot4:getShipById(slot9)
		slot11 = nil

		if slot10_1 then
			slot11 = _.detect(slot2:getConfig("ship_type_effect"), function (slot0)
				return slot0[1] == slot10_1:getShipType()
			end)
		end

		if slot11 then
			slot3 = slot3 + slot11[2]
		end
	end

	slot7 = 1

	if slot2:GetSquadronTargetCnt() <= slot0:GetTagShipCnt(slot1) and slot2:IsEliteType() then
		slot7 = slot2:GetSquadronRatio()
	end

	return slot3 * slot7
end

slot0_0.HasScoreAddition = function(slot0, slot1_1)
	local slot2, slot4_1, slot5_1
	slot2 = slot0.mission
	slot4_1 = slot2:GetAttrCntAcc()
	slot5_1 = slot2:GetAttrAcc()

	return table.contains(slot2:GetRecommendShipNation(), slot1_1:getNation()) or (function ()
		local slot0, slot1, slot7
		slot0 = slot1_1:getProperties()
		slot1 = pg.attribute_info_by_type

		for slot5, slot6 in pairs(slot4_1) do
			slot7 = slot1[slot5].name

			assert(slot0[slot7], slot7)

			if slot6.total <= (slot0[slot7] or 0) then
				return true
			end
		end

		for slot5, slot6 in pairs(slot5_1) do
			slot7 = slot1[slot5].name

			assert(slot0[slot7], slot7)

			if slot6.op == 1 then
				return (slot0[slot7] or 0) > 0
			elseif slot6.op == 2 then
				return (slot0[slot7] or 0) == 0
			end
		end

		return false
	end)()
end

slot0_0.HasEffectAddition = function(slot0, slot1)
	local slot4
	slot2 = slot0.mission
	slot4 = slot2:GetSquadron()

	return table.contains(slot2:GetRecommendShipTypes(), slot1:getShipType()) or slot1:IsTagShip(slot4)
end

slot0_0.ClearSlots = function(slot0)
	for slot4, slot5 in pairs(slot0.shipGos) do
		slot5:SetPivot(Vector2(0.5, 0.5))
		GetOrAddComponent(slot5:GetModel(), "EventTriggerListener"):RemovePointClickFunc()
		slot5:SetActionCallBack(nil)
		slot5:Dispose()
	end

	slot0.shipGos = {}
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:ClearSlots()

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

return slot0_0
