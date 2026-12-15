local slot0_0, slot1_0
slot0_0 = class("BaseWorldBossDetailPage", import("....base.BaseSubView"))
slot1_0 = {
	[970701] = {
		-36.45481,
		717.0379
	},
	[970702] = {
		-36.45481,
		629.5
	},
	[970201] = {
		-36.45481,
		610.5,
		0.95,
		0.95
	},
	[970703] = {
		818,
		1268.1,
		1.7,
		1.7
	},
	[970401] = {
		-58.2,
		634.2
	},
	[970402] = {
		-58.2,
		634.2
	},
	[970403] = {
		-28.2,
		609.2,
		0.95,
		0.95
	}
}

slot0_0.Setup = function(slot0_1, slot1)
	for slot6, slot7_1 in pairs({
		onBossUpdated = "OnBossUpdated",
		onRankListUpdated = "OnRankListUpdated",
		onPtUpdated = "OnPtUpdated",
		onBossProgressUpdate = "OnBossProgressUpdate"
	}) do
		slot0_1[slot6] = function (...)
			slot0_0[slot7_1](slot0_1, ...)
		end
	end

	slot0_1.proxy = slot1

	slot0_1:AddListeners(slot0_1.proxy)
end

slot0_0.OnLoaded = function(slot0_1)
	slot0_1.supportBtn = slot0_1._tf:Find("btns/help_btn")
	slot0_1.startBtn = slot0_1._tf:Find("btns/start_btn")
	slot0_1.awardBtn = slot0_1._tf:Find("btns/award_btn")
	slot0_1.timeTF = slot0_1._tf:Find("btns/time")
	slot0_1.leftTime = slot0_1._tf:Find("btns/time/label/Text"):GetComponent(typeof(Text))
	slot0_1.awardList = UIItemList.New(slot0_1._tf:Find("award_panel/list"), slot0_1._tf:Find("award_panel/list/tpl"))
	slot0_1.levelTxt = slot0_1._tf:Find("hp/level/Text"):GetComponent(typeof(Text))
	slot0_1.hpTxt = slot0_1._tf:Find("hp/Text"):GetComponent(typeof(Text))
	slot0_1.hpSlider = slot0_1._tf:Find("hp/slider"):GetComponent(typeof(Slider))
	slot0_1.painting = slot0_1._tf:Find("paint")
	slot0_1.infoAndRankPanel = WorldBossInfoAndRankPanel.New(slot0_1._tf, slot0_1.event)

	slot0_1.infoAndRankPanel:SetCallback(function (slot0)
		setGray(slot0_1.awardBtn, slot0, true)
	end, function (slot0_2, slot1_2)
		setGray(slot0_1.supportBtn, slot1_2 <= slot0_2, true)
		onButton(slot0_1, slot0_1.supportBtn, function ()
			if slot1_2 <= slot0_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_max_challenge_people_cnt"))

				return
			end

			if slot0_1.boss:isDeath() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_boss_is_death"))
			else
				slot0_1:OnRescue()
			end
		end, SFX_PANEL)
	end)
	setText(slot0_1._tf:Find("btns/time/label"), i18n("time_remaining_tip"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.startBtn, function ()
		slot0_1:OnStart()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.awardBtn, function ()
		if slot0_1.boss:GetLeftTime() <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_boss_award_expired"))
		else
			if slot0_1.boss:ShouldWaitForResult() then
				return
			end

			slot0_1:emit(WorldBossMediator.ON_SUBMIT_AWARD, slot0_1.boss.id)
		end
	end, SFX_PANEL)
end

slot0_0.OnStart = function(slot0)
	if slot0.boss:isDeath() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_boss_is_death"))
	elseif slot0.boss:GetLeftTime() <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_boss_is_death"))
	else
		slot0:emit(WorldBossMediator.ON_BATTLE, slot0.boss.id, false, slot0.hpSlider.value)
	end
end

slot0_0.AddListeners = function(slot0, slot1)
	slot1:AddListener(WorldBossProxy.EventPtUpdated, slot0.onPtUpdated)
	slot1:AddListener(WorldBossProxy.EventBossUpdated, slot0.onBossUpdated)
	slot1:AddListener(WorldBossProxy.EventRankListUpdated, slot0.onRankListUpdated)
	slot1:AddListener(WorldBossProxy.EventUnlockProgressUpdated, slot0.onBossProgressUpdate)
end

slot0_0.RemoveListeners = function(slot0, slot1)
	slot1:RemoveListener(WorldBossProxy.EventPtUpdated, slot0.onPtUpdated)
	slot1:RemoveListener(WorldBossProxy.EventBossUpdated, slot0.onBossUpdated)
	slot1:RemoveListener(WorldBossProxy.EventRankListUpdated, slot0.onRankListUpdated)
	slot1:RemoveListener(WorldBossProxy.EventUnlockProgressUpdated, slot0.onBossProgressUpdate)
end

slot0_0.OnBossUpdated = function(slot0)
	if slot0:isShowing() then
		slot0:UpdateBoss()
	end
end

slot0_0.OnRankListUpdated = function(slot0, slot1, slot2, slot3)
	if slot0:isShowing() and slot0.boss and slot0.boss.id == slot3 and slot0.infoAndRankPanel and slot0.infoAndRankPanel:GetLoaded() then
		slot0.infoAndRankPanel:FlushRank()
	end
end

slot0_0.OnBossProgressUpdate = function(slot0)
	if slot0:isShowing() then
		slot0:OnUpdateRes()
	end
end

slot0_0.OnPtUpdated = function(slot0)
	if slot0:isShowing() then
		slot0:OnUpdatePt()
	end
end

slot0_0.UpdatePainting = function(slot0_1, slot1)
	local slot2, slot3, slot4
	if not slot1 then
		return
	end

	if slot0_1.groupId ~= slot1 then
		slot0_1.groupId = slot1
		slot2 = slot0_1._tf:Find("label"):GetComponent(typeof(Image))
		slot2.sprite = GetSpriteFromAtlas("MetaWorldboss/" .. slot0_1.groupId, "title" .. slot0_1:GetResSuffix())

		slot2:SetNativeSize()
		setMetaPaintingPrefabAsync(slot0_1.painting, slot0_1.groupId, "lihuisha", function ()
			slot0_1:OnPaintingLoad()
		end)

		slot3 = nil
		slot4 = WorldBossConst.MetaId2BossId(slot1)
		slot3 = slot4 and (pg.world_joint_boss_template[slot4].p_offset or slot1_0[slot1]) or slot1_0[slot1]

		if slot3 then
			setAnchoredPosition(slot0_1.painting, {
				x = slot3[1],
				y = slot3[2]
			})

			slot0_1.painting.localScale = Vector3(slot3[3] or 1, slot3[4] or 1, 1)
		end
	else
		slot0_1:OnPaintingLoad()
	end
end

slot0_0.UpdateBoss = function(slot0)
	slot0.boss = slot0.proxy:GetBoss()

	if slot0.boss then
		slot0:UpdateMainInfo()
		slot0:RemoveChallengeTimer()
		slot0:AddChanllengTimer()
		slot0:RemoveGetAwardTimer()
		slot0:AddGetAwaradTimer()
	end
end

slot0_0.Update = function(slot0)
	slot0:UpdateBoss()
	slot0:Show()

	if slot0.boss then
		slot0.infoAndRankPanel:ExecuteAction("Flush", slot0.boss, slot0.proxy)
		slot0:UpdateAward()
		slot0:OnUpdateRes()
		slot0:OnUpdatePt()
	end
end

slot0_0.UpdateAward = function(slot0_1)
	local slot2_1
	slot2_1 = slot0_1.boss:GetAwards()

	slot0_1.awardList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot2_1[slot1 + 1]
			slot4_2 = {
				count = 0,
				type = slot3[1],
				id = slot3[2]
			}

			updateDrop(slot2:Find("equipment/bg"), slot4_2)
			slot2:Find("mask/name"):GetComponent("ScrollText"):SetText(slot4_2:getConfig("name"))
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.awardList:align(math.min(#slot2_1, 3))
end

slot0_0.UpdateMainInfo = function(slot0)
	local slot1, slot5, slot6, slot7
	slot1 = slot0.boss
	slot3 = slot1:GetHP()
	slot4 = slot1:GetMaxHp()
	slot0.levelTxt.text = slot1:GetLevel()
	slot0.hpTxt.text = slot3 .. "/<color=#E31D15>" .. slot4 .. "</color>"
	slot0.hpSlider.value = slot3 / slot4
	slot5 = slot1:isDeath()
	slot6 = slot1:IsExpired()
	slot7 = slot0.proxy:canGetSelfAward()

	setActive(slot0.supportBtn, not slot5 and not slot6)
	setActive(tf(slot0.leftTime).parent, true)
	setActive(slot0.awardBtn, slot5 and slot7)
	setActive(slot0.startBtn, not slot5 and not slot6)
	slot0:UpdatePainting(slot1.config.meta_id)
end

slot0_0.AddChanllengTimer = function(slot0_1)
	local slot1, slot2, slot3_1, slot4_1
	slot1 = slot0_1.boss

	if slot1:isDeath() then
		return
	end

	slot2 = pg.TimeMgr.GetInstance()
	slot3_1 = slot1:GetExpiredTime()

	slot4_1 = function()
		slot0_1.leftTime.text = i18n("world_word_expired")

		onNextTick(function ()
			slot0_1:OnBossExpired()
		end)
	end

	if slot3_1 < slot2:GetServerTime() then
		slot4_1()
	else
		slot0_1.bossTimer = Timer.New(function ()
			local slot0
			slot0 = slot3_1 - pg.TimeMgr.GetInstance():GetServerTime()

			if slot0 > 0 then
				slot0_1.leftTime.text = pg.TimeMgr.GetInstance():DescCDTime(slot0)
			else
				slot4_1()
				slot0_1:RemoveChallengeTimer()
			end
		end, 1, -1)

		slot0_1.bossTimer:Start()
		slot0_1.bossTimer.func()
	end
end

slot0_0.RemoveChallengeTimer = function(slot0)
	if slot0.bossTimer then
		slot0.bossTimer:Stop()

		slot0.bossTimer = nil
	end
end

slot0_0.AddGetAwaradTimer = function(slot0_1)
	local slot1, slot2, slot3_1, slot4_1
	slot1 = slot0_1.boss

	if not slot1:isDeath() then
		return
	end

	slot2 = pg.TimeMgr.GetInstance()
	slot3_1 = slot1:GetExpiredTime()

	slot4_1 = function()
		slot0_1.leftTime.text = i18n("world_word_expired")

		onNextTick(function ()
			slot0_1:OnBossExpired()
		end)
	end

	if slot3_1 < slot2:GetServerTime() then
		slot4_1()
	else
		slot0_1.awardTimer = Timer.New(function ()
			local slot0
			slot0 = slot3_1 - pg.TimeMgr.GetInstance():GetServerTime()

			if slot0 > 0 then
				slot0_1.leftTime.text = pg.TimeMgr.GetInstance():DescCDTime(slot0)
			else
				slot4_1()
				slot0_1:RemoveGetAwardTimer()
			end
		end, 1, -1)

		slot0_1.awardTimer:Start()
		slot0_1.awardTimer.func()
	end
end

slot0_0.OnBossExpired = function(slot0)
	slot0:emit(WorldBossMediator.ON_SELF_BOSS_OVERTIME)
end

slot0_0.RemoveGetAwardTimer = function(slot0)
	if slot0.awardTimer then
		slot0.awardTimer:Stop()

		slot0.awardTimer = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0.groupId then
		slot0:OnRetPaintingPrefab()
		retMetaPaintingPrefab(slot0.painting, slot0.groupId)
	end

	slot0:RemoveGetAwardTimer()
	slot0:RemoveListeners(slot0.proxy)
	slot0:RemoveChallengeTimer()

	if slot0.infoAndRankPanel then
		slot0.infoAndRankPanel:Destroy()

		slot0.infoAndRankPanel = nil
	end

	if slot0:isShowing() then
		slot0:Hide()
	end
end

slot0_0.OnRetPaintingPrefab = function(slot0)
end

slot0_0.GetResSuffix = function(slot0)
	return ""
end

slot0_0.OnPaintingLoad = function(slot0)
end

slot0_0.OnUpdateRes = function(slot0)
end

slot0_0.OnUpdatePt = function(slot0)
end

slot0_0.OnRescue = function(slot0)
end

return slot0_0
