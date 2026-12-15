local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("IslandAniamtionOpView", import(".IslandBaseOpView"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3

slot0_0.GetUIName = function(slot0)
	return "IslandActionOpUI"
end

slot0_0.GetEnterAnimationName = function(slot0)
	return "Anim_IslandActionOpUI_In"
end

slot0_0.GetExitAnimationName = function(slot0)
	return "Anim_IslandActionOpUI_Out"
end

slot0_0.GetUIParent = function(slot0, slot1)
	return slot0:GetView().topContainer
end

slot0_0.FirstFlush = function(slot0_1)
	local slot1, slot3
	slot0_1.waitTime = pg.island_set.action_waiting_time.key_value_int
	slot1 = slot0_1._tf
	slot1 = slot1:Find("adapt/frame/scrollrect")
	slot0_1.scrollrect = slot1:GetComponent("LScrollRect")
	slot1 = slot0_1._tf
	slot0_1.opPanel = slot1:Find("adapt/opPanel")
	slot0_1.lookParent = slot0_1.opPanel.parent
	slot1 = slot0_1.opPanel
	slot0_1.moveBtn = slot1:Find("move")
	slot1 = slot0_1.opPanel
	slot0_1.lookBtn = slot1:Find("look")
	slot0_1.moveBtnCg = GetOrAddComponent(slot0_1.moveBtn, typeof(CanvasGroup))

	slot0_1.scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	onNextTick(function ()
		slot0_1:TryDisable(false)
	end)

	slot3 = slot0_1._tf
	slot0_1.chatView = IslandChatView.New(slot0_1:GetView(), slot3:Find("adapt/chat"))

	onButton(slot0_1, slot0_1._go, function ()
		slot0_1:TryDisable()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onToggle(slot0_1, slot3:Find("adapt/tags/1"), function (slot0)
		if slot0 then
			slot0_1:SwitchPage(slot1_0)
		end
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onToggle(slot0_1, slot3:Find("adapt/tags/2"), function (slot0)
		if slot0 then
			slot0_1:SwitchPage(slot2_0)
		end
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onToggle(slot0_1, slot3:Find("adapt/tags/3"), function (slot0)
		if slot0 then
			slot0_1:SwitchPage(slot3_0)
		end
	end, SFX_PANEL)

	slot0_1.cards = {}
	slot0_1.isShowing = false
	slot0_1.isInitList = false
	slot0_1.page = slot1_0
end

slot0_0.SwitchPage = function(slot0, slot1)
	slot0.page = slot1

	if slot1 == slot1_0 then
		slot0:InitList()

		slot0.lookBtn.offsetMax = Vector2(-594, slot0.lookBtn.offsetMax.y)
	elseif slot1 == slot2_0 then
		slot0:InitList()

		slot0.lookBtn.offsetMax = Vector2(-594, slot0.lookBtn.offsetMax.y)
	elseif slot1 == slot3_0 then
		slot0.chatView:Execute("Show", true)

		slot0.lookBtn.offsetMax = Vector2(-985, slot0.lookBtn.offsetMax.y)
	end
end

slot0_0.UpdateMoveBtn = function(slot0)
	slot1 = tf(GameObject.Find("UICamera/Canvas")).sizeDelta
	slot4 = IslandSettingsConst.ISLAND_JOY_STICK_DEFAULT_PREFERENCE
	slot0.moveBtn.anchoredPosition = Vector2(PlayerPrefs.GetFloat(IslandSettingsConst.ISLAND_KEY_JOYSTICK_ANCHORX, slot4.x) * slot1.x / IslandSettingsConst.settingRectSize.x, PlayerPrefs.GetFloat(IslandSettingsConst.ISLAND_KEY_JOYSTICK_ANCHORY, slot4.y) * slot1.y / IslandSettingsConst.settingRectSize.y)
end

slot0_0.OnStartCoupleAction = function(slot0)
	slot0.moveBtnCg.alpha = 0
	slot0.moveBtnCg.blocksRaycasts = false
end

slot0_0.OnEndCoupleAction = function(slot0)
	slot0.moveBtnCg.alpha = 1
	slot0.moveBtnCg.blocksRaycasts = true
end

slot0_0.UpdateChatRoom = function(slot0)
	if not slot0.isShowing then
		return
	end

	if not slot0.chatView:IsLoaded() then
		return
	end

	slot0.chatView:Execute("Flush")
end

slot0_0.UpdateMsgList = function(slot0)
	if not slot0.isShowing then
		return
	end

	if not slot0.chatView:IsLoaded() then
		return
	end

	slot0.chatView:Execute("Flush", true)
end

slot0_0.OnMovePlayerBefore = function(slot0)
	if not slot0.isShowing then
		return
	end

	slot0:RemoveWaitTimer()

	slot0.startSingleActionId = nil

	slot0:ClearSelected()
end

slot0_0.OnEnable = function(slot0)
	slot0:InitList()
	slot0:UpdateMoveBtn()

	slot0.isShowing = true

	setParent(slot0.opPanel, slot0:GetView().layer2UIContianer)
end

slot0_0.GetData = function(slot0_1)
	local slot1, slot2, slot10
	slot1 = {}
	slot2 = {}

	for slot8, slot9 in ipairs(getProxy(IslandProxy):GetIsland():GetActionAgency():GetActionList()) do
		slot10 = pg.island_action[slot9]

		if slot10.type == IslandConst.ANIMATION_OP_SIGNLE then
			table.insert(slot1, slot9)
		elseif slot10.type == IslandConst.ANIMATION_OP_DOUBLE then
			table.insert(slot2, slot9)
		end
	end

	if slot0_1.markActionId then
		table.sort(slot1, function (slot0, slot1)
			local slot2, slot3
			slot2 = slot0 == slot0_1.markActionId and 1 or 0
			slot3 = slot1 == slot0_1.markActionId and 1 or 0

			if slot2 == slot3 then
				return slot0 < slot1
			else
				return slot3 < slot2
			end
		end)
	end

	return slot1, slot2
end

slot4_0 = function(slot0)
	local slot1
	slot1 = {}

	for slot5 = 1, #slot0, 2 do
		table.insert(slot1, {
			slot0[slot5],
			slot0[slot5 + 1]
		})
	end

	return slot1
end

slot0_0.InitList = function(slot0)
	local slot1, slot2, slot3
	slot1, slot2 = slot0:GetData()
	slot3 = {}

	if slot0.page == slot1_0 then
		for slot8, slot9 in ipairs(slot4_0(slot1)) do
			table.insert(slot3, slot9)
		end
	end

	if slot0.page == slot2_0 then
		for slot8, slot9 in ipairs(slot4_0(slot2)) do
			table.insert(slot3, slot9)
		end
	end

	slot0.displays = slot3
	slot0.scrollrect.enabled = true

	slot0.scrollrect:SetTotalCount(#slot3, 0)

	slot0.isInitList = true
end

slot0_0.SortForNpcAction = function(slot0, slot1)
	local slot4, slot5
	if not slot1 then
		slot0.markActionId = nil

		slot0:InitList()

		return
	end

	slot2, slot3 = IslandCalcUtil.GetTypeAndIdByUniqueId(slot1)
	slot4 = slot0:GetView():GetUnitModuleWithType(slot2, slot3)

	if not slot4 then
		return
	end

	if not slot4.data or not isa(slot4.data, IslandStrollUnitVO) then
		return
	end

	slot5 = slot4.data:GetGreetingFeedback()

	if not slot5 then
		return
	end

	slot0.markActionId = slot5

	slot0:InitList()
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = IslandAniamtionOpCard.New(slot1)

	onButton(slot0_1, slot2_1.item1, function ()
		slot0_1.selectedId = slot2_1.firstId

		slot0_1:UpdateCardsSelected()
		slot0_1:PlayAniamtion(slot2_1.firstId)
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.item2, function ()
		slot0_1.selectedId = slot2_1.secondId

		slot0_1:UpdateCardsSelected()
		slot0_1:PlayAniamtion(slot2_1.secondId)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.CanPlayCoupleAction = function(slot0, slot1)
	slot2 = slot0:GetPlayerUnit()

	return IslandCalcUtil.IsCircleInsideNavMesh(slot2.agent, slot2._tf.position, BuildVector3(slot1.respond_point).magnitude, 12)
end

slot0_0.PlayAniamtion = function(slot0_1, slot1)
	local slot3, slot2_1
	if not slot1 then
		return
	end

	slot2_1 = pg.island_action[slot1]

	if slot2_1.type == IslandConst.ANIMATION_OP_DOUBLE then
		if slot0_1.startCoupleActionId == slot1 then
			return
		end

		if not slot0_1:CanPlayCoupleAction(slot2_1) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_position_cant_play_cp_action"))

			return
		end

		slot0_1:NotifiyCore(ISLAND_EVT.LOCK_PLAYER_INPUT)

		slot0_1.startSingleActionId = nil

		slot0_1:AddWaitTimer(slot1)
		slot0_1:GetPlayerUnit():PlayAnimation(slot2_1.resource, 0.25, function ()
			if not slot0_1.startCoupleActionId then
				return
			end

			if slot0_1:HasFollowerAndNoVisitorAround() then
				slot0_1:NotifiyCore(ISLAND_EVT.COUPLE_ACTION_WITH_FOLLOWER, slot0_1.startCoupleActionId)
			else
				slot0_1.isWaitingCoupleAction = true

				slot0_1:NotifiyMeditor(IslandBaseMediator.ANIMATION_OP, 0, slot0_1.startCoupleActionId)
			end
		end)
		slot0_1:ApplyEffect(slot1)
	elseif slot2_1.type == IslandConst.ANIMATION_OP_SIGNLE then
		if slot0_1.startSingleActionId == slot1 then
			return
		end

		slot0_1:NotifiyCore(ISLAND_EVT.LOCK_PLAYER_INPUT)

		slot0_1.startSingleActionId = slot1

		slot0_1:RemoveWaitTimer()

		slot3 = slot0_1:GetPlayerUnit()

		slot3:PlayAnimation(slot2_1.resource, 0.25, function ()
			slot0_1.startSingleActionId = nil

			IslandTaskHelper.OnActionEnd(slot2_1.id)
			slot0_1:NotifiyCore(ISLAND_EVT.PLAY_SIGNLE_ANIMATION_END, slot2_1.id)
			slot0_1:ClearSelected()
		end)
	end
end

slot0_0.ClearSelected = function(slot0, ...)
	slot0.selectedId = nil

	slot0:UpdateCardsSelected()
end

slot0_0.HasFollowerAndNoVisitorAround = function(slot0)
	local slot4, slot6, slot7, slot1_1, slot2_1, slot3_1
	slot1_1 = pg.island_set.action_bubble_range.key_value_int
	slot2_1 = slot0:GetView()
	slot3_1 = slot2_1:GetPlayerPosition()
	slot4 = slot2_1:GetUnitListByKey(IslandConst.UNIT_LIST_PLAYER)
	slot6 = slot2_1:GetUnitListByKey(IslandConst.UNIT_LIST_FOLLOW)
	slot7 = _.any(slot4, function (slot0)
		return Vector3.Distance(slot0:GetPosition(), slot3_1) <= slot1_1
	end)

	return not _.any(slot4, function (slot0)
		return slot0 ~= slot2_1.player and Vector3.Distance(slot0:GetPosition(), slot3_1) <= slot1_1
	end) and slot7
end

slot0_0.ApplyEffect = function(slot0, slot1)
	local slot2, slot3
	slot0:CancelEffect()

	slot2 = pg.TimeMgr.GetInstance():GetServerTime()
	slot3 = pg.TimeMgr.GetInstance()
	slot0.loadingData = {
		id = slot1,
		startTime = slot2,
		endTime = slot3:GetServerTime() + slot0.waitTime
	}

	for slot7, slot8 in pairs(slot0.cards) do
		if slot8:Contains(slot1) then
			slot8:LoadingEffect(slot0.loadingData)

			break
		end
	end
end

slot0_0.CancelEffect = function(slot0)
	if slot0.loadingData then
		slot1 = slot0.loadingData.id
		slot0.loadingData = nil

		for slot5, slot6 in pairs(slot0.cards) do
			if slot6:Contains(slot1) then
				slot6:ClearLoadingEffect()

				break
			end
		end
	end
end

slot0_0.AddWaitTimer = function(slot0_1, slot1)
	slot0_1:RemoveWaitTimer()

	slot0_1.startCoupleActionId = slot1
	slot0_1.timer = Timer.New(function ()
		slot0_1:RemoveWaitTimer()
		slot0_1:ClearSelected()
	end, slot0_1.waitTime, 1)

	slot0_1.timer:Start()
end

slot0_0.RemoveWaitTimer = function(slot0, slot1)
	slot1 = defaultValue(slot1, true)

	if not slot1 then
		slot0:ClearSelected()
	end

	slot0:CancelEffect()

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	if slot0.startCoupleActionId then
		if slot1 then
			slot0:GetPlayerUnit():CheckMovement()
		end

		slot0.startCoupleActionId = nil
	end

	if slot0.isWaitingCoupleAction then
		slot0.isWaitingCoupleAction = false

		slot0:NotifiyMeditor(IslandBaseMediator.ANIMATION_OP, 0, 0)
	end
end

slot0_0.UpdateCardsSelected = function(slot0)
	for slot4, slot5 in pairs(slot0.cards) do
		slot5:UpdateSelected(slot0.selectedId)
	end
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.displays[slot1 + 1], slot0.selectedId, slot0.loadingData, slot0.markActionId)
end

slot0_0.OnDisable = function(slot0)
	if slot0.isShowing then
		slot0:NotifiyCore(ISLAND_EVT.CLOSE_ANIMATION_OP)

		slot0.isShowing = false

		for slot4, slot5 in pairs(slot0.cards) do
			slot5:Clear()
		end

		setParent(slot0.opPanel, slot0.lookParent)
	end
end

slot0_0.OnDispose = function(slot0)
	slot0:OnDisable()
	slot0_0.super.OnDispose(slot0)
	ClearLScrollrect(slot0.scrollrect)
	slot0.chatView:Dispose()

	slot0.chatView = nil

	slot0:RemoveWaitTimer()

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = nil
	slot0.isShowing = false
	slot0.markActionId = nil
end

return slot0_0
