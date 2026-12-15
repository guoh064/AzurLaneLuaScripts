local slot0_0, slot1_0
slot0_0 = class("BaseWorldBossChallengePage", import("view.base.BaseSubView"))
slot0_0.Listeners = {
	onCacheBossUpdated = "OnCacheBossUpdated",
	onRankListUpdated = "OnRankListUpdated"
}
slot1_0 = {
	[970701] = {
		411,
		777
	},
	[970702] = {
		411,
		574
	},
	[970201] = {
		296,
		610,
		0.95,
		0.95
	},
	[970703] = {
		1424,
		1267.9,
		1.7,
		1.7
	},
	[970401] = {
		480,
		635
	},
	[970402] = {
		480,
		635
	},
	[970403] = {
		510,
		611.2,
		0.95,
		0.95
	}
}

slot0_0.Setup = function(slot0_1, slot1)
	for slot5, slot6_1 in pairs(slot0_0.Listeners) do
		slot0_1[slot5] = function (...)
			slot0_0[slot6_1](slot0_1, ...)
		end
	end

	slot0_1.proxy = slot1
end

slot0_0.OnLoaded = function(slot0)
	slot0.rankPage = WorldBossRankPage.New(slot0._tf.parent.parent, slot0.event)

	slot0:AddListeners(slot0.proxy)
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2, slot3
	slot0_1:UpdateEmptyCard()

	slot2 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.scrollRect = WorldBossItemList.New(slot2:Find("list_panel/mask/bg/container"), slot3:Find("list_panel/mask/tpl"))
	slot1 = slot0_1.scrollRect

	slot1:Make(function (slot0, slot1)
		slot0_1:OnInitCard(slot0, slot1)
	end, function (slot0, slot1)
		slot0_1:OnPreviewCard(slot0, slot1)
	end, function (slot0, slot1)
		slot0_1:OnSelectCard(slot0, slot1)
	end)

	slot1 = slot0_1._tf
	slot1 = slot1:Find("main/hp/slider")
	slot0_1.hpSlider = slot1:GetComponent(typeof(Slider))
	slot1 = slot0_1._tf
	slot1 = slot1:Find("main/hp/level/Text")
	slot0_1.levelTxt = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._tf
	slot1 = slot1:Find("main/hp/Text")
	slot0_1.hpTxt = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._tf
	slot1 = slot1:Find("main/time/Text")
	slot0_1.expiredTimeTxt = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._tf
	slot0_1.mainPanel = slot1:Find("main")
	slot1 = slot0_1._tf
	slot0_1.painting = slot1:Find("paint")

	setActive(slot0_1.painting, false)
	setActive(slot0_1.mainPanel, false)

	slot1 = slot0_1.mainPanel
	slot0_1.rankBtn = slot1:Find("rank_btn")
	slot1 = slot0_1.mainPanel
	slot0_1.startBtn = slot1:Find("start_btn")
	slot1 = slot0_1._tf
	slot0_1.refreshBtn = slot1:Find("list_panel/frame/filter/refresh_btn")
	slot1 = slot0_1._tf
	slot0_1.refreshBtnGray = slot1:Find("list_panel/frame/filter/refresh_btn_gray")
	slot0_1.cdTime = 0

	onButton(slot0_1, slot0_1.refreshBtn, function ()
		local slot0
		if slot0_1.cdTime <= pg.TimeMgr.GetInstance():GetServerTime() then
			slot0_1.worldBossId = nil

			slot0_1:emit(WorldBossMediator.UPDATE_CACHE_BOSS_HP, function ()
				slot0_1:OnCacheBossUpdated()
			end)
			assert(pg.gameset.world_boss_resfresh, "gameset >>>>>>>>>>world_boss_resfresh")

			slot0 = pg.gameset.world_boss_resfresh.key_value
			slot0_1.cdTime = pg.TimeMgr.GetInstance():GetServerTime() + slot0

			slot0_1:RotateRefreshBtn(slot0)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_not_refresh_frequently"))
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.refreshBtnGray, function ()
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_not_refresh_frequently"))
	end, SFX_PANEL)

	slot1 = slot0_1._tf
	slot0_1.filterToggle = slot1:Find("list_panel/frame/filter/toggles")
	slot0_1.filterFlags = {
		WorldBoss.BOSS_TYPE_WORLD,
		WorldBoss.BOSS_TYPE_FRIEND,
		WorldBoss.BOSS_TYPE_GUILD
	}
	slot3 = slot0_1._tf

	onToggle(slot0_1, slot3:Find("list_panel/frame/filter/toggles/friend"), function (slot0)
		slot0_1.filterFlags[2] = slot0 and WorldBoss.BOSS_TYPE_FRIEND or -1

		slot0_1:CheckToggle()
		slot0_1:UpdateNonProcessList()
	end, SFX_PANEL)

	slot2 = slot0_1._tf
	slot1 = GetComponent(slot2:Find("list_panel/frame/filter/toggles/friend/unsel"), typeof(Image))

	slot1:SetNativeSize()

	slot2 = slot0_1._tf
	slot1 = GetComponent(slot2:Find("list_panel/frame/filter/toggles/friend/sel"), typeof(Image))

	slot1:SetNativeSize()

	slot2 = slot0_1._tf
	slot1 = GetComponent(slot2:Find("list_panel/frame/filter/toggles/guild/sel"), typeof(Image))

	slot1:SetNativeSize()

	slot2 = slot0_1._tf
	slot1 = GetComponent(slot2:Find("list_panel/frame/filter/toggles/guild/unsel"), typeof(Image))

	slot1:SetNativeSize()

	slot3 = slot0_1._tf

	onToggle(slot0_1, slot3:Find("list_panel/frame/filter/toggles/guild"), function (slot0)
		slot0_1.filterFlags[3] = slot0 and WorldBoss.BOSS_TYPE_GUILD or -1

		slot0_1:CheckToggle()
		slot0_1:UpdateNonProcessList()
	end, SFX_PANEL)
end

slot0_0.UpdateEmptyCard = function(slot0)
	slot3 = slot0._tf:Find("list_panel/mask/tpl"):Find("empty"):GetComponent(typeof(Image))
	slot3.sprite = GetSpriteFromAtlas("MetaWorldboss/" .. WorldBossConst.GetCurrBossGroup(), "item_04")

	slot3:SetNativeSize()
end

slot0_0.CheckToggle = function(slot0)
	if _.all(slot0.filterFlags, function (slot0)
		return slot0 == -1
	end) then
		triggerToggle(slot0._tf:Find("list_panel/frame/filter/toggles/friend"), true)
		triggerToggle(slot0._tf:Find("list_panel/frame/filter/toggles/guild"), true)
	end
end

slot0_0.GetResSuffix = function(slot0)
	return ""
end

slot0_0.UpdatePainting = function(slot0, slot1)
	local slot2, slot4
	if slot0.groupId ~= slot1 then
		slot0.groupId = slot1
		slot2 = slot0._tf:Find("main/label"):GetComponent(typeof(Image))
		slot2.sprite = GetSpriteFromAtlas("MetaWorldboss/" .. slot1, "title" .. slot0:GetResSuffix())

		slot2:SetNativeSize()
		setMetaPaintingPrefabAsync(slot0.painting, slot0.groupId, "lihuisha")

		slot4 = pg.world_joint_boss_template[WorldBossConst.MetaId2BossId(slot0.groupId)].p_offset_other
		slot4 = slot4 or slot1_0[slot0.groupId]

		if slot4 then
			setAnchoredPosition(slot0.painting, {
				x = slot4[1],
				y = slot4[2]
			})

			slot0.painting.localScale = Vector3(slot4[3] or 1, slot4[4] or 1, 1)
		end
	end
end

slot0_0.RotateRefreshBtn = function(slot0_1, slot1)
	local slot2
	slot2 = LeanTween.rotate(rtf(slot0_1.refreshBtn), -360, 0.5)

	slot2:setOnComplete(System.Action(function ()
		slot0_1.refreshBtn.localEulerAngles = Vector3(0, 0, 0)

		setActive(slot0_1.refreshBtnGray, false)
		setActive(slot0_1.refreshBtnGray, true)
	end))

	if slot0_1.refreshtimer then
		slot0_1.refreshtimer:Stop()

		slot0_1.refreshtimer = nil
	end

	slot0_1.refreshtimer = Timer.New(function ()
		setActive(slot0_1.refreshBtnGray, true)
		setActive(slot0_1.refreshBtnGray, false)
	end, slot1, 1)

	slot0_1.refreshtimer:Start()
end

slot0_0.AddListeners = function(slot0, slot1)
	slot1:AddListener(WorldBossProxy.EventRankListUpdated, slot0.onRankListUpdated)
	slot1:AddListener(WorldBossProxy.EventCacheBossListUpdated, slot0.onCacheBossUpdated)
end

slot0_0.RemoveListeners = function(slot0, slot1)
	slot1:RemoveListener(WorldBossProxy.EventRankListUpdated, slot0.onRankListUpdated)
	slot1:RemoveListener(WorldBossProxy.EventCacheBossListUpdated, slot0.onCacheBossUpdated)
end

slot0_0.OnCacheBossUpdated = function(slot0)
	slot0:UpdateNonProcessList()
end

slot0_0.OnRankListUpdated = function(slot0, slot1, slot2, slot3)
	if slot0.boss and slot0.boss.id == slot3 and slot0.rankPage:GetLoaded() and slot0.rankPage:isActive() then
		slot0.rankPage:ExecuteAction("Update", slot0.proxy, slot0.boss.id)
	end
end

slot0_0.Update = function(slot0_1)
	slot0_1:emit(WorldBossMediator.UPDATE_CACHE_BOSS_HP, function ()
		slot0_1:UpdateNonProcessList()
		slot0_1:Show()
	end)
end

slot0_0.UpdateNonProcessList = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot1 = slot0_1.proxy
	slot2 = slot1:GetCacheBossList()

	slot3 = function(slot0_2)
		return _.any(_.select(slot0_1.filterFlags, function (slot0)
			return slot0 >= 0
		end), function (slot0)
			return slot0_2:GetType() == slot0
		end)
	end

	slot0_1.displays = {}

	for slot7, slot8 in ipairs(slot2) do
		if not slot8:isDeath() and not slot8:IsExpired() and slot3(slot8) and not slot8:IsFullPeople() and slot0_1:OnFilterBoss(slot8) then
			table.insert(slot0_1.displays, slot8)
		end
	end

	table.sort(slot0_1.displays, function (slot0, slot1)
		return slot1:GetJoinTime() < slot0:GetJoinTime()
	end)

	slot4 = 1

	for slot8, slot9 in ipairs(slot0_1.displays) do
		if slot9.id == slot0_1.contextData.worldBossId or slot9.id == slot0_1.worldBossId then
			slot4 = slot8

			break
		end
	end

	slot0_1.contextData.worldBossId = nil
	WorldBossScene.inOtherBossBattle = nil

	slot0_1.scrollRect:Align(#slot0_1.displays, slot4)
	setActive(slot0_1.filterToggle, true)
	setActive(slot0_1.refreshBtn, true)
end

slot0_0.OnFilterBoss = function(slot0, slot1)
	return true
end

slot0_0.OnInitCard = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot5, slot6, slot8
	slot3 = slot0_1.displays[slot2 + 1]
	slot4 = false
	slot5 = slot1_1:Find("tags")

	removeOnButton(slot1_1)
	setText(slot1_1:Find("tags/friend/Text"), "")
	setText(slot1_1:Find("tags/guild/Text"), "")

	if slot3 then
		slot4 = slot3:isDeath()
		slot6 = slot3:GetType()

		setActive(slot1_1:Find("tags/friend"), slot6 == WorldBoss.BOSS_TYPE_FRIEND)
		setActive(slot1_1:Find("tags/guild"), slot6 == WorldBoss.BOSS_TYPE_GUILD)
		setActive(slot1_1:Find("tags/world"), slot6 == WorldBoss.BOSS_TYPE_WORLD)

		slot5.anchoredPosition = Vector3(0, 14, 0)

		setText(slot1_1:Find("tags/friend/Text"), slot3:GetRoleName())
		setText(slot1_1:Find("tags/guild/Text"), slot3:GetRoleName())
		onButton(slot0_1, slot1_1, function ()
			slot0_1.scrollRect:SliceTo(slot1_1)
		end, SFX_PANEL)
		slot0_1:UpdateCardStyle(slot1_1, slot3.config.meta_id)
	end

	slot8 = slot1_1

	setActive(slot1_1.Find(slot8, "complete"), slot3 and slot4)

	slot8 = slot1_1

	setActive(slot1_1.Find(slot8, "raiding"), slot3 and not slot4)
	setActive(slot1_1:Find("empty"), not slot3)
	setActive(slot5, slot3)
	setActive(slot1_1:Find("tags/friend/Text"), false)
	setActive(slot1_1:Find("tags/guild/Text"), false)
end

slot0_0.UpdateCardStyle = function(slot0, slot1, slot2)
	slot1:Find("raiding"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("MetaWorldboss/" .. slot2, "item_03")
	slot3 = slot1:Find("empty"):GetComponent(typeof(Image))
	slot3.sprite = GetSpriteFromAtlas("MetaWorldboss/" .. slot2, "item_04")

	slot3:SetNativeSize()

	slot1:Find("selected/challenging"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("MetaWorldboss/" .. slot2, "item_01" .. slot0:GetResSuffix())
end

slot0_0.OnPreviewCard = function(slot0, slot1, slot2)
	local slot3
	if slot0.prevSelected and slot0.prevSelected.boss then
		slot0.prevSelected.childTF:Find("tags").anchoredPosition = Vector3(0, 14, 0)

		setActive(slot0.prevSelected.childTF:Find("tags/friend/Text"), false)
		setActive(slot0.prevSelected.childTF:Find("tags/guild/Text"), false)
		setActive(slot0.prevSelected.childTF:Find("selected"), false)
	end

	slot3 = slot0.displays[slot2 + 1]

	if slot3 then
		slot4 = slot3:isDeath()

		setActive(slot1:Find("selected/challenging"), not slot4)
		setActive(slot1:Find("selected/finished"), slot4)

		slot1:Find("tags").anchoredPosition = Vector3(-17, 41.69, 0)

		setActive(slot1:Find("tags/friend/Text"), true)
		setActive(slot1:Find("tags/guild/Text"), true)
		slot0:UpdateMainView(slot3)
	end

	setActive(slot1:Find("selected"), slot3)

	slot0.prevSelected = {
		childTF = slot1,
		boss = slot3
	}
end

slot0_0.OnSelectCard = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.displays[slot2 + 1]
	slot0.boss = slot3
	slot0.worldBossId = nil

	if slot0.boss then
		slot0.worldBossId = slot3.id

		slot0:UpdateMainView(slot3)
	else
		setActive(slot0.mainPanel, false)
		setActive(slot0.painting, false)
	end
end

slot0_0.UpdateMainView = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot5, slot6
	setActive(slot0_1.mainPanel, true)
	setActive(slot0_1.painting, true)

	slot3 = slot0_1.proxy
	slot4 = slot1_1:isDeath()
	slot5 = slot1_1:GetLeftTime()

	onButton(slot0_1, slot0_1.rankBtn, function ()
		slot0_1.rankPage:ExecuteAction("Update", slot0_1.proxy, slot1_1.id)
	end, SFX_PANEL)

	slot6 = slot1_1:GetMaxHp()
	slot0_1.hpSlider.value = 1
	slot0_1.levelTxt.text = slot1_1:GetLevel()
	slot0_1.hpTxt.text = "HP:" .. slot6

	onButton(slot0_1, slot0_1.startBtn, function ()
		slot0_1:emit(WorldBossMediator.ON_BATTLE, slot1_1.id, true)
	end, SFX_PANEL)
	setActive(slot0_1.startBtn, not slot4 and slot5 > 0)
	slot0_1:removeBattleTimer()

	if not slot4 and not slot2 then
		slot0_1:addBattleTimer(slot1_1)
	end

	slot0_1:UpdatePainting(slot1_1.config.meta_id)
end

slot0_0.addBattleTimer = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = slot1_1:GetExpiredTime()

	if slot2_1 - pg.TimeMgr.GetInstance():GetServerTime() >= 0 then
		slot0_1.timer = Timer.New(function ()
			local slot0
			if slot0_1.exited then
				slot0_1:removeBattleTimer()

				return
			end

			slot0 = slot2_1 - pg.TimeMgr.GetInstance():GetServerTime()

			if slot0 <= 0 then
				slot0_1.expiredTimeTxt.text = i18n("world_word_expired")

				slot0_1:removeBattleTimer()
				slot0_1:UpdateMainView(slot1_1, true)
			else
				slot0_1.expiredTimeTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot0)
			end
		end, 1, -1)

		slot0_1.timer:Start()
		slot0_1.timer.func()
	else
		slot0_1.expiredTimeTxt.text = i18n("world_word_expired")

		slot0_1:UpdateMainView(slot1_1, true)
	end
end

slot0_0.removeBattleTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	retMetaPaintingPrefab(slot0.painting, slot0.groupId)
	slot0:RemoveListeners(slot0.proxy)
	slot0:removeBattleTimer()
	slot0.scrollRect:Dispose()
	slot0.rankPage:Destroy()

	if slot0.refreshtimer then
		slot0.refreshtimer:Stop()

		slot0.refreshtimer = nil
	end

	slot0.exited = true
end

return slot0_0
