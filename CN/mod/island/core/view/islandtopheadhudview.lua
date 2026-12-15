local slot0_0
slot0_0 = class("IslandTopHeadHudView", import(".IslandBaseHudView"))

slot0_0.GetUIName = function(slot0)
	return "IslandTopHeadHudUI"
end

slot0_0.GetHeadOffset = function(slot0)
	return Vector3(0, 1.8, 0)
end

slot0_0.SubViewInit = function(slot0)
	table.insert(slot0.views, IslandHudView.New(slot0.view))
end

slot0_0.OnInit = function(slot0, slot1)
	slot0.time = 0
	slot0.chatTpl = slot0._tf:Find("tpls/IslandChatWithEmojiTpl")
	slot0.animationOpTpl = slot0._tf:Find("tpls/IslandAnimationOpTpl")
	slot0.animationOpTpls = {}
	slot0.animationOpShowFlags = {}
	slot0.isResponeAnimationOp = {}
	slot0.bubblePlayers = {}
	slot0.chatPlayers = {}
	slot0.includePlayerStorys = {}
	slot0.animationOpShowDistance = pg.island_set.action_detection.key_value_int
	slot0.chatBubbleShowDistance = pg.island_set.island_message_bubble_range.key_value_int
	slot0.bubbleTasks = {}

	slot0_0.super.OnInit(slot0, slot1)
end

slot0_0.OnLateUpdate = function(slot0)
	local slot1
	slot0_0.super.OnLateUpdate(slot0)

	slot0.time = slot0.time + Time.deltaTime

	if slot0.time > 1 then
		slot0.time = 0
		slot1 = slot0:GetView().player

		if slot1 then
			slot0:CheckAnimationOpDistance(slot1)
			slot0:CheckChatBubbleDistance(slot1)
		end
	end
end

slot0_0.CheckAnimationOpDistance = function(slot0, slot1)
	local slot7, slot9
	for slot5, slot6 in pairs(slot0.animationOpShowFlags) do
		slot7 = slot0.animationOpTpls[slot5]
		slot8 = slot0:UnitKey2unitData(slot5)
		slot9 = slot0:GetView():GetUnitModuleWithType(slot8.type, slot8.id)

		if slot9 then
			slot10 = Vector3.Distance(slot1._go.transform.position, slot9._go.transform.position) <= slot0.animationOpShowDistance
			slot11 = isActive(slot7)

			setActive(slot7, slot10)

			if slot10 then
				slot0:PlayAnimationOpEffect(slot5, slot11, slot6, slot7)
			end
		end
	end
end

slot0_0.PlayAnimationOpEffect = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6_1, slot7_1
	if slot0.animationOpShowFlags[slot1] then
		slot0.animationOpShowFlags[slot1] = true
	end

	slot5 = slot4.transform:Find("tpl")
	slot6_1 = slot5:GetComponent(typeof(Animation))
	slot7_1 = slot5:GetComponent(typeof(DftAniEvent))

	if not slot3 and not slot2 then
		slot7_1:SetEndEvent(nil)
		slot7_1:SetEndEvent(function ()
			slot7_1:SetEndEvent(nil)
			slot6_1:Play("anim_IslandAnimationOpTpl_loadingcallback")
		end)
		slot6_1:Play("anim_IslandAnimationOpTpl_In")
	elseif not slot2 then
		slot7_1:SetEndEvent(nil)
		slot6_1:Play("anim_IslandAnimationOpTpl_loadingcallback")
	end
end

slot0_0.CheckChatBubbleDistance = function(slot0, slot1)
	local slot7
	for slot5, slot6 in pairs(slot0.chatPlayers) do
		if slot6:IsPlaying() then
			slot7 = slot1.role

			if slot7 then
				slot6:SetShowFlag(Vector3.Distance(slot1._go.transform.position, slot7._go.transform.position) <= slot0.chatBubbleShowDistance)
			end
		end
	end
end

slot0_0.CheckPlayerStory = function(slot0, slot1)
	return slot1 == slot0:GetView().player and #slot0.includePlayerStorys > 0
end

slot0_0.PlayChat = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7
	if slot0:CheckPlayerStory() then
		return
	end

	slot5 = slot0:GenUnitData(slot1.id, slot1.unitType)

	if slot0.chatPlayers[slot5.key] and slot0.chatPlayers[slot5.key]:IsPlaying() then
		slot0.chatPlayers[slot5.key]:Stop()
	end

	slot6 = slot0:GetUnitHudRoot(slot5):Find("chatContainer")
	slot7 = slot0.chatPlayers[slot5.key]
	slot7 = slot7 or IslandChatBubblePlayer.New(Object.Instantiate(slot0.chatTpl, slot6), slot1._go)

	slot7:Play(BubbleStep.New({
		say = slot3,
		emoji = slot2
	}), slot4)

	slot0.chatPlayers[slot5.key] = slot7
end

slot0_0.TryHidePlayerChat = function(slot0)
	local slot3
	slot1 = slot0:GetView().player
	slot3 = slot0.chatPlayers[slot0:GenUnitData(slot1.id, slot1.unitType).key]

	if slot3 and slot3:IsPlaying() then
		slot3:Stop()
	end
end

slot0_0.RawPlayBubble = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot5, slot6, slot4_1
	slot4_1 = slot1_1.id
	slot5 = IslandStory.New(slot1_1, slot2, IslandStory.MODE_BUBBLE)

	slot0_1:TryHidePlayerChat()

	if slot5:ContainerPlayer() then
		table.insert(slot0_1.includePlayerStorys, slot4_1)
	end

	slot6 = {}

	for slot10, slot11_1 in ipairs(slot5.steps) do
		local slot12_1, slot13_1, slot14_1
		slot12_1 = slot11_1:GetUnitData()
		slot13_1 = slot0_1:GetUnitHudRoot(slot12_1)
		slot13_1 = slot13_1:Find("bubleContainer")
		slot14_1 = slot0_1:GetView()
		slot14_1 = slot14_1:GetUnitModuleWithType(slot12_1.type, slot12_1.id)

		assert(slot14_1)
		table.insert(slot6, function (slot0)
			local slot1
			slot1 = slot0_1.bubblePlayers[slot12_1.key]
			slot1 = slot1 or IslandChatBubblePlayer.New(Object.Instantiate(slot0_1.chatTpl, slot13_1), slot14_1._go)

			slot1:Play(slot11_1, slot0)

			slot0_1.bubblePlayers[slot12_1.key] = slot1
		end)
	end

	seriesAsyncExtend(slot6, function ()
		table.removebyvalue(slot0_1.includePlayerStorys, slot4_1)

		slot0_1.bubbleTasks[slot1_1.id] = nil

		if slot3_1 then
			slot3_1()
		end
	end)

	slot0_1.bubbleTasks[slot1_1.id] = slot6
end

slot0_0.PlayBubble = function(slot0, slot1, slot2, slot3)
	slot0:RawPlayBubble(pg.NewStoryMgr.GetInstance():GetScript(slot1), slot2, slot3)
end

slot0_0.StopBubble = function(slot0, slot1)
	slot0:RawStopBubble(pg.NewStoryMgr.GetInstance():GetScript(slot1))
end

slot0_0.RawStopBubble = function(slot0, slot1)
	local slot8, slot9
	if not slot0.bubbleTasks[slot1.id] then
		return
	end

	slot0.bubbleTasks[slot1.id] = {}

	for slot6, slot7 in ipairs(IslandStory.New(slot1, unitList, IslandStory.MODE_BUBBLE).steps) do
		slot8 = slot7:GetUnitData()
		slot9 = slot0.bubblePlayers[slot8.key]

		if slot9 then
			slot9:Stop()
			slot9:Dispose()
		end

		slot0.bubblePlayers[slot8.key] = nil
	end
end

slot0_0.ShowAnimationOp = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot5, slot3_1
	slot3_1 = slot0_1:GenUnitData(slot1_1.id, slot1_1.unitType)
	slot4 = slot0_1:GetUnitHudRoot(slot3_1):Find("aniamtionOpContainer")
	slot5 = slot0_1.animationOpTpls[slot3_1.key]
	slot5 = slot5 or Object.Instantiate(slot0_1.animationOpTpl, slot4)

	setParent(slot5, slot4)
	setActive(slot5, false)

	slot0_1.animationOpTpls[slot3_1.key] = slot5

	onButton(slot0_1, slot5, function ()
		if not slot0_1:CanReponseAnimationOp(slot1_1, slot2_1) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_position_cant_response_cp_action"))

			return
		end

		slot0_1.isResponeAnimationOp[slot3_1.key] = true

		slot0_1:NotifiyMeditor(IslandBaseMediator.ANIMATION_OP, slot1_1.id, slot2_1)
	end, SFX_PANEL)

	slot0_1.animationOpShowFlags[slot3_1.key] = false
end

slot0_0.CanReponseAnimationOp = function(slot0, slot1, slot2)
	return IslandCalcUtil.CanReachPoint(slot0:GetView().player._go.transform.position, BuildVector3(pg.island_action[slot2].respond_point).magnitude, slot1.agent, slot1._tf.position, 36)
end

slot0_0.HideAnimationOp = function(slot0, slot1)
	local slot2, slot4, slot6, slot3_1, slot5_1
	slot2 = slot0:GenUnitData(slot1.id, slot1.unitType)

	if slot0.animationOpShowFlags[slot2.key] == nil then
		return
	end

	slot0.animationOpShowFlags[slot2.key] = nil
	slot3_1 = slot0.animationOpTpls[slot2.key]

	if not slot3_1 then
		return
	end

	slot4 = slot3_1.transform
	slot4 = slot4:Find("tpl")
	slot5_1 = slot4:GetComponent(typeof(DftAniEvent))
	slot6 = slot4:GetComponent(typeof(Animation))

	slot5_1:SetEndEvent(nil)
	slot5_1:SetEndEvent(function ()
		slot5_1:SetEndEvent(nil)
		setActive(slot3_1, false)
		removeOnButton(slot3_1)
	end)

	if slot0.isResponeAnimationOp[slot2.key] then
		slot6:Play("anim_IslandAnimationOpTpl_callback")
	else
		slot6:Play("anim_IslandAnimationOpTpl_Out")
	end

	slot0.isResponeAnimationOp[slot2.key] = nil
end

slot0_0.ShowHud = function(slot0, slot1)
	slot0:GetSubView(IslandHudView):ShowHud(slot1, slot0:GetUnitHudRoot(slot0:GenUnitData(slot1.id, slot1.type)):Find(IslandHudView.LuaName2ContainerName[slot1.uiLuaName]))
end

slot0_0.RefreshHud = function(slot0, slot1)
	slot0:GetSubView(IslandHudView):RefreshHud(slot1, slot0:GetUnitHudRoot(slot0:GenUnitData(slot1.id, slot1.type)):Find(IslandHudView.LuaName2ContainerName[slot1.uiLuaName]))
end

slot0_0.HideHud = function(slot0, slot1)
	slot0:GetSubView(IslandHudView):HideHud(slot1)
end

slot0_0.UpdateAllHud = function(slot0)
	slot0:GetSubView(IslandHudView):UpdateAllHud()
end

slot0_0.OnDispose = function(slot0)
	slot0_0.super.OnDispose(slot0)

	for slot4, slot5 in ipairs(slot0.views) do
		slot5:Dispose()
	end

	for slot4, slot5 in pairs(slot0.bubblePlayers) do
		slot5:Dispose()
	end

	for slot4, slot5 in ipairs(slot0.views) do
		slot5:Dispose()
	end

	slot0.bubblePlayers = nil

	for slot4, slot5 in pairs(slot0.chatPlayers) do
		slot5:Dispose()
	end

	slot0.chatPlayers = nil

	for slot4, slot5 in pairs(slot0.animationOpTpls) do
		slot5.transform:Find("tpl"):GetComponent(typeof(DftAniEvent)):SetEndEvent(nil)
		Object.Destroy(slot5)
	end

	slot0.animationOpTpls = nil
	slot0.animationOpShowFlags = nil
	slot0.includePlayerStorys = nil
	slot0.isResponeAnimationOp = nil
	slot0.bubbleTasks = nil
end

return slot0_0
