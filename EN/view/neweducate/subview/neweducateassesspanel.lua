local slot0_0
slot0_0 = class("NewEducateAssessPanel", import("view.base.BaseSubView"))
slot0_0.CRIT_PERCENT = 200
slot0_0.SPEED = 3

slot0_0.getUIName = function(slot0)
	return "NewEducateAssessPanel"
end

slot0_0.OnLoaded = function(slot0)
	slot0.rootTF = slot0._tf:Find("root")
	slot0.assessTF = slot0.rootTF:Find("assess")
	slot0.bgTF = slot0.assessTF:Find("bg")
	slot0.endlessTF = slot0.assessTF:Find("endless")
	slot0.damageBlood = slot0.assessTF:Find("content/blood/red")
	slot0.bloodText = slot0.assessTF:Find("content/blood/Text"):GetComponent(typeof(Text))
	slot0.bossTF = slot0.assessTF:Find("content/boss")
	slot0.roleTF = slot0.assessTF:Find("content/role")
	slot0.damageTF = slot0.assessTF:Find("content/damage")
	slot0.damageCritTF = slot0.assessTF:Find("content/damage_crit")
	slot1 = slot0.assessTF:Find("content/attrs")
	slot0.attrUIList = UIItemList.New(slot1, slot1:Find("tpl"))
	slot0.resultTF = slot0.assessTF:Find("content/result")
	slot0.rankTF = slot0.resultTF:Find("rank")
	slot0.tipTF = slot0.rootTF:Find("tip")
	slot0.assessTextTF = slot0.tipTF:Find("content/assess/Text")

	setText(slot0.assessTextTF, i18n("child2_assess_start_tip"))

	slot0.targetTextTF = slot0.tipTF:Find("content/target/Text")
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:AdjustSpeed()
	end, SFX_PANEL)

	slot1 = slot0_1.attrUIList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventInit then
			slot3 = slot0_1.attrIds[slot1 + 1]
			slot2.name = slot3
			slot4 = pg.child2_attr[slot3].icon

			LoadImageSpriteAsync("ui/neweducateassesspanel_atlas", slot4, slot2)
			LoadImageSpriteAsync("ui/neweducateassesspanel_atlas", slot4 .. "_l", slot2:Find("selected"))
		elseif slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("selected"), slot0_1.curAttrIdx == slot1 + 1)
			setText(slot2:Find("value"), slot0_1.contextData.char:GetAttr(slot0_1.attrIds[slot1 + 1]))
			setTextColor(slot2:Find("value"), Color.NewHex(slot0_1.curAttrIdx == slot1 + 1 and "47b9f4" or "6f6f82"))
		end
	end)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.callback = slot1

	slot0:OverlayPanel(slot0._tf, {
		groupDelta = 1
	})
	slot0:InitData()
	slot0:InitStaticUI()
	slot0:PlayAnim()
end

slot0_0.InitData = function(slot0_1)
	local slot1, slot2, slot4, slot5, slot6
	slot0_1.speed = 1
	slot1 = slot0_1.contextData.char:GetRoundData()
	slot0_1.isEndless = slot1:IsEndless()
	slot2 = pg.child2_target[slot1:getConfig("target_id")]
	slot0_1.rank = slot2.display[slot0_1.contextData.char:GetAssessRankIdx()]
	slot0_1.totolHP = slot2.attr_sum * slot1:GetExtraFactor()
	slot0_1.isFail = slot0_1.contextData.char:GetAttrSum() < slot0_1.totolHP
	slot0_1.damageHP = 0
	slot0_1.attrIds = slot0_1.contextData.char:GetAttrIds()
	slot0_1.curAttrIdx = 1
	slot0_1.tag = slot0_1.contextData.char:GetPersonalityTag()
	slot0_1.charConfig = slot0_1.contextData.char:getConfig("spine_char")
	slot0_1.standardValue = slot0_1.totolHP / #slot0_1.attrIds
	slot0_1.actionConfig = {}

	underscore.each(slot0_1.contextData.char:getConfig("exam_action")[slot0_1.tag], function (slot0)
		table.insert(slot0_1.actionConfig, {
			value = slot0_1.standardValue * slot0[1] / 100,
			name = slot0[2]
		})
	end)
	table.sort(slot0_1.actionConfig, CompareFuncs({
		function (slot0)
			return -slot0.value
		end
	}))

	if slot0_1.isEndless then
		slot4, slot5, slot6 = slot1:GetEndlessProgressInfos()

		setText(slot0_1.targetTextTF, i18n("child2_assess_tip_target", slot6))
	else
		slot4, slot5, slot6 = slot1:GetProgressInfo()

		setText(slot0_1.targetTextTF, i18n("child2_assess_tip_target", slot6))
	end
end

slot0_0.GetAtkActionName = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.actionConfig) do
		if slot6.value < slot1 then
			return slot6.name
		end
	end

	return slot0.actionConfig[#slot0.actionConfig].name
end

slot0_0.InitStaticUI = function(slot0)
	local slot1
	slot1 = slot0.contextData.char:GetRoundData()
	slot2 = slot1:IsEndless()

	setActive(slot0.endlessTF, slot2)

	if slot2 then
		slot3 = slot1:GetWave()

		setText(slot0.endlessTF:Find("Text"), i18n("child2_endless_assest_wave", slot3))
		setActive(slot0.endlessTF:Find("new"), slot1:GetHeighestWave() < slot3)
	end

	LoadImageSpriteAsync("ui/neweducateassesspanel_atlas", "bg_" .. slot0.tag, slot0.bgTF)
	removeAllChildren(slot0.bossTF)
	removeAllChildren(slot0.roleTF)
	setActive(slot0.resultTF, false)
	setActive(slot0.damageTF, false)
	setActive(slot0.damageCritTF, false)
	setActive(slot0.resultTF:Find("title_gold"), slot0.rank == "S")
	setActive(slot0.resultTF:Find("title_red"), slot0.rank ~= "S")
	LoadImageSpriteAsync("ui/neweducateassesspanel_atlas", slot0.rank, slot0.rankTF)
	setFillAmount(slot0.damageBlood, 0)

	slot0.bloodText.text = slot0.totolHP - slot0.damageHP .. "/" .. slot0.totolHP

	table.sort(slot0.attrIds)
	slot0.attrUIList:align(#slot0.attrIds)
end

slot0_0.ShowResult = function(slot0_1)
	setActive(slot0_1.resultTF, true)
	slot0_1:emit(NewEducateMainMediator.ON_SET_ASSESS_RANK, slot0_1.contextData.char:GetAssessRankIdx(), slot0_1.isEndless and slot0_1.isFail, function ()
		existCall(slot0_1.callback)
	end)
end

slot0_0.PlayAnim = function(slot0_1)
	seriesAsync({
		function (slot0)
			slot0_1:ShowTip(slot0)
		end,
		function (slot0)
			slot0_1:LoadChar(slot0)
		end,
		function (slot0)
			slot0_1:CheckGuide(slot0)
		end,
		function (slot0)
			slot0_1:PlayOneATK(slot0)
		end
	}, function ()
		slot0_1:ShowResult()
	end)
end

slot0_0.ShowTip = function(slot0_1, slot1_1)
	setActive(slot0_1.assessTF, false)
	setActive(slot0_1.tipTF, true)
	onDelayTick(function ()
		setActive(slot0_1.tipTF, false)
		setActive(slot0_1.assessTF, true)
		slot1_1()
	end, 1)
end

slot0_0.CheckGuide = function(slot0, slot1)
	local slot2
	if pg.NewStoryMgr.GetInstance():IsPlayed("tb2_12") then
		slot1()
	else
		pg.m02:sendNotification(GAME.STORY_UPDATE, {
			storyId = "tb2_12"
		})

		slot2 = pg.NewGuideMgr.GetInstance()

		slot2:Play("tb2_12", {
			slot0.contextData.char.id
		}, slot1, slot1)
	end
end

slot0_0.LoadChar = function(slot0_1, slot1_1)
	local slot2
	slot2 = pg.UIMgr.GetInstance()

	slot2:LoadingOn()
	seriesAsync({
		function (slot0_2)
			local slot3, slot1_2
			if slot0_1.isEndless then
				slot1_2 = slot0_1.charConfig.endless_boss

				if not slot1_2 then
					slot1_2 = slot0_1.charConfig.boss
				end
			end

			slot3 = slot0_1._loader
			slot0_1.requestBoss = slot3:GetSpineChar(slot1_2, true, function (slot0)
				slot0_1.bossName = slot1_2
				slot0_1.bossModel = slot0
				tf(slot0).localScale = Vector3(1, 1, 1)

				slot0:GetComponent("SpineAnimUI"):SetAction("child2_boss_normal", 0)
				setParent(slot0, slot0_1.bossTF)
				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot2
			slot2 = slot0_1._loader
			slot0_1.requestRole = slot2:GetSpineChar(slot0_1.charConfig[slot0_1.tag], true, function (slot0)
				slot0_1.roleName = slot0_1.charConfig[slot0_1.tag]
				slot0_1.roleModel = slot0
				tf(slot0).localScale = Vector3(1, 1, 1)

				slot0:GetComponent("SpineAnimUI"):SetAction(slot0_1.roleName .. "_normal", 0)
				setParent(slot0, slot0_1.roleTF)
				slot0_2()
			end)
		end
	}, function ()
		pg.UIMgr.GetInstance():LoadingOff()
		existCall(slot1_1)
	end)
end

slot0_0.PlayOneATK = function(slot0_1, slot1_1)
	local slot3, slot2_1, slot4_1, slot6_1, slot7_1, slot8_1
	slot2_1 = slot0_1.attrIds[slot0_1.curAttrIdx]
	slot3 = slot0_1.contextData.char:GetAttr(slot2_1)
	slot0_1.damageHP = slot0_1.damageHP + slot3
	slot4_1 = slot0_1:GetAtkActionName(slot3)

	if slot3 >= slot0_1.standardValue * slot0_0.CRIT_PERCENT / 100 then
		slot6_1 = slot0_1.damageCritTF

		if not slot6_1 then
			slot6_1 = slot0_1.damageTF
		end
	end

	setText(slot6_1, "-" .. slot3)

	slot7_1 = slot0_1.bossModel
	slot7_1 = slot7_1:GetComponent(typeof(SpineAnimUI))

	slot7_1:SetAction("child2_boss_normal", 0)

	slot8_1 = slot0_1.roleModel
	slot8_1 = slot8_1:GetComponent(typeof(SpineAnimUI))

	slot8_1:SetAction(slot0_1.roleName .. "_normal", 0)
	seriesAsync({
		function (slot0_2)
			local slot1, slot2
			slot1 = slot0_1.attrUIList

			slot1:align(#slot0_1.attrIds)

			slot2 = slot0_1.attrUIList.container

			blinkAni(slot2:Find(tostring(slot2_1)), 0.2 / slot0_1.speed, 3)

			slot1 = slot0_1

			slot1:managedTween(LeanTween.delayedCall, function ()
				slot0_2()
			end, 1 / slot0_1.speed, nil)
		end,
		function (slot0_2)
			slot8_1:SetActionCallBack(function (slot0)
				if slot0 == "finish" then
					slot0_2()
					slot8_1:SetActionCallBack(nil)
					slot8_1:SetAction(slot0_1.roleName .. "_normal", 0)
				end
			end)
			slot8_1:SetAction(slot4_1, 0)
		end,
		function (slot0_2)
			setActive(slot6_1, true)
			setFillAmount(slot0_1.damageBlood, math.min(slot0_1.damageHP / slot0_1.totolHP, 1))

			slot0_1.bloodText.text = math.max(0, slot0_1.totolHP - slot0_1.damageHP) .. "/" .. slot0_1.totolHP

			if slot0_1.damageHP < slot0_1.totolHP then
				slot7_1:SetActionCallBack(function (slot0)
					if slot0 == "finish" then
						setActive(slot6_1, false)
						slot0_2()
						slot7_1:SetActionCallBack(nil)
						slot7_1:SetAction("child2_boss_normal", 0)
					end
				end)
				slot7_1:SetAction("child2_boss_shouji", 0)
			else
				slot7_1:SetActionCallBack(function (slot0)
					if slot0 == "finish" then
						setActive(slot6_1, false)
						slot0_2()
						slot7_1:SetActionCallBack(nil)
						slot7_1:Pause()
					end
				end)
				slot7_1:SetAction("child2_boss_jidao", 0)
			end
		end
	}, function ()
		local slot0
		if slot0_1.totolHP <= slot0_1.damageHP or slot0_1.curAttrIdx == #slot0_1.attrIds then
			slot1_1()
		else
			slot0_1.curAttrIdx = slot0_1.curAttrIdx + 1
			slot0 = slot0_1

			slot0:managedTween(LeanTween.delayedCall, function ()
				slot0_1:PlayOneATK(slot1_1)
			end, 0.5 / slot0_1.speed, nil)
		end
	end)
end

slot0_0.AdjustSpeed = function(slot0)
	slot0.speed = slot0_0.SPEED

	if slot0.bossModel then
		slot0:GetAnimationState(slot0.bossModel).TimeScale = slot0.speed
	end

	if slot0.roleModel then
		slot0:GetAnimationState(slot0.roleModel).TimeScale = slot0.speed
	end
end

slot0_0.GetAnimationState = function(slot0, slot1)
	return slot1:GetComponent("Spine.Unity.SkeletonAnimation").AnimationState
end

slot0_0.Hide = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)

	if slot0.bossName and slot0.bossModel then
		slot0:GetAnimationState(slot0.bossModel).TimeScale = 1
		slot0.bossName = nil
		slot0.bossModel = nil
	end

	if slot0.requestBoss then
		slot0._loader:CancelRequest(slot0.requestBoss)

		slot0.requestBoss = nil
	end

	if slot0.roleName and slot0.roleModel then
		slot0:GetAnimationState(slot0.roleModel).TimeScale = 1
		slot0.roleName = nil
		slot0.roleModel = nil
	end

	if slot0.requestRole then
		slot0._loader:CancelRequest(slot0.requestRole)

		slot0.requestRole = nil
	end

	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0_0
