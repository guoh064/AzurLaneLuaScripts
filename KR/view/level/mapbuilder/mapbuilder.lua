local slot0_0
slot0_0 = class("MapBuilder", import("view.base.BaseSubView"))
slot0_0.TYPENORMAL = 1
slot0_0.TYPEESCORT = 2
slot0_0.TYPESHINANO = 3
slot0_0.TYPESKIRMISH = 4
slot0_0.TYPEBISMARCK = 5
slot0_0.TYPESSSS = 6
slot0_0.TYPEATELIER = 7
slot0_0.TYPESENRANKAGURA = 8
slot0_0.TYPESP = 9
slot0_0.TYPESPFULL = 10
slot0_0.TYPESPSERIES = 11
slot0_0.TYPESPSERIESFULL = 12
slot0_0.TYPEATELIERYUMIA = 13
slot0_0.TYPEEXSP = 14
slot0_0.TYPESPSERIESRECREW = 15

slot0_0.Ctor = function(slot0_1, slot1, slot2)
	local slot3
	slot0_0.super.Ctor(slot0_1, slot1, slot2.event, slot2.contextData)

	slot0_1.sceneParent = slot2
	slot0_1.map = slot1:Find("maps")
	slot0_1.float = slot1:Find("float")
	slot0_1.tweens = {}
	slot3 = slot0_1.sceneParent._tf.rect.size
	slot0_1.mapHeight = slot3.y
	slot0_1.mapWidth = slot3.x
	slot0_1.buffer = setmetatable({}, {
		__index = function (slot0, slot1_2)
			return function (slot0, ...)
				if slot1_2 == "UpdateMapItems" and underscore.any(slot0_1._funcQueue, function (slot0)
					return slot0.funcName == slot1_2
				end) then
					errorMsg("Multiple Calls of function 'UpdateMapItems' in Mapbuilder")

					return
				end

				slot0_1:ActionInvoke(slot1_2, ...)
			end
		end,
		__newindex = function ()
			errorMsg("Cant write Data in ActionInvoke buffer")
		end
	})
	slot0_1.isFrozen = nil

	slot0_1:bind(LevelUIConst.ON_FROZEN, function ()
		slot0_1.isFrozen = true
	end)
	slot0_1:bind(LevelUIConst.ON_UNFROZEN, function ()
		slot0_1.isFrozen = nil
	end)
end

slot0_0.Load = function(slot0_1)
	local slot1
	if slot0_1._state ~= slot0_0.STATES.NONE then
		return
	end

	slot0_1._state = slot0_0.STATES.LOADING

	slot0_1:setAutoLoaderRegister(true)

	slot1 = pg.UIMgr.GetInstance()

	slot1:LoadingOn()

	slot1 = slot0_1._loader

	slot1:GetPrefab("ui/" .. slot0_1:getUIName(), "", true, function (slot0)
		slot0_1:Loaded(slot0)
		slot0_1:Init()
	end)
end

slot0_0.isfrozen = function(slot0)
	return slot0.isFrozen
end

slot0_0.GetType = function(slot0)
	return 0
end

slot0_0.Destroy = function(slot0)
	if slot0._state == slot0_0.STATES.INITED then
		slot0:Hide()
	end

	slot0_0.super.Destroy(slot0)
end

slot0_0.OnDestroy = function(slot0)
	slot0.tweens = nil
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	slot0:OnShow()
end

slot0_0.Hide = function(slot0)
	slot0:OnHide()
	slot0_0.super.Hide(slot0)
end

slot0_0.OnShow = function(slot0)
end

slot0_0.OnHide = function(slot0)
	for slot4, slot5 in pairs(slot0.tweens) do
		LeanTween.cancel(slot5)
	end

	slot0.tweens = {}
end

slot0_0.UpdateMapVO = function(slot0, slot1)
	slot0.data = slot1
end

slot0_0.UpdateView = function(slot0)
	slot0:UpdateButtons()
end

slot0_0.UpdateButtons = function(slot0)
end

slot0_0.UpdateMapItems = function(slot0)
end

slot0_0.HideFloat = function(slot0)
end

slot0_0.ShowFloat = function(slot0)
end

slot0_0.RecordTween = function(slot0, slot1, slot2)
	slot0.tweens[slot1] = slot2
end

slot0_0.DeleteTween = function(slot0, slot1)
	local slot2
	slot2 = slot0.tweens[slot1]

	if slot2 then
		LeanTween.cancel(slot2)

		slot0.tweens[slot1] = nil
	end
end

slot0_0.UpdateChapterTF = function(slot0, slot1)
end

slot0_0.TryOpenChapter = function(slot0, slot1)
	errorMsg("Not Implent TryOpenChapter in " .. slot0.__cname)
end

slot0_0.TryOpenChapterInfo = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot9
	if slot0:isfrozen() then
		return
	end

	slot4 = getProxy(ChapterProxy):getChapterById(slot1, true)
	slot5 = getProxy(ChapterAutoProxy)

	if slot5:IsCommissionDoing() and not slot5:HasTypeCommission(ChapterAutoProxy.TYPE.WORLD) then
		slot0:CheckChapterAutoOccupied(slot4)

		return
	end

	if slot4.active then
		slot0.sceneParent:switchToChapter(slot4)

		return
	end

	if not slot4:isUnlock() then
		slot6 = slot4:GetPrevChapterNames()

		if #slot6 == 1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_tracking_error_pre", slot6[1]))
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_tracking_error_pre_2", slot6[1], slot6[2]))
		end

		return
	end

	if not getProxy(ChapterProxy):getMapById(slot4:getConfig("map")):isRemaster() and not slot4:inActTime() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("battle_levelScene_close"))

		return
	end

	slot7 = slot4:getConfig("unlocklevel")

	if getProxy(PlayerProxy):getRawData().level < slot7 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_chapter_level_limit", slot7))

		return
	end

	slot9 = getProxy(ChapterProxy):getActiveChapter(true)

	if slot9 and slot9.id ~= slot1 then
		slot0:emit(LevelMediator2.ON_STRATEGYING_CHAPTER)

		return
	end

	if slot4:IsSpChapter() then
		SettingsProxy.SetActivityMapSPTip()
		slot0:UpdateChapterTF(slot1)
	end

	if not slot3 then
		slot0.sceneParent:DisplayLevelInfoPanel(slot1, slot2)
	else
		slot0.sceneParent:DisplayLevelInfoSPPanel(slot1, slot3, slot2)
	end
end

slot0_0.CheckChapterAutoOccupied = function(slot0_1, slot1_1)
	local slot2, slot4
	slot2 = getProxy(ChapterAutoProxy)
	slot4 = slot2:GetCommissionDoingType()

	switch(slot4, {
		[ChapterAutoProxy.TYPE.SLG] = function ()
			local slot0
			slot0 = getProxy(ChapterProxy):GetAutoChapterId()

			if slot0 then
				if slot0 == slot1_1.id then
					slot0_1.sceneParent:ShowChapterAutoDetailPanel(slot1_1)
				else
					local slot1_2
					slot1_2 = getProxy(ChapterProxy):getChapterById(slot0)

					slot0_1.sceneParent:HandleShowMsgBox({
						content = i18n("auto_drop_is_activation", slot1_2:getConfig("name")),
						onYes = function ()
							slot0_1.sceneParent:ShowChapterAutoDetailPanel(slot1_2)
						end,
						yesText = i18n("auto_drop_is_activation_go"),
						noText = i18n("auto_drop_is_activation_cancle")
					})
				end
			end
		end,
		[ChapterAutoProxy.TYPE.BOSS] = function ()
			slot0_1.sceneParent:HandleShowMsgBox({
				content = i18n("auto_drop_is_activation", getProxy(ChapterAutoProxy):GetCommissionList()[1]:GetOccupiedName()),
				onYes = function ()
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACT_BOSS_BATTLE)
				end,
				yesText = i18n("auto_drop_is_activation_go"),
				noText = i18n("auto_drop_is_activation_cancle")
			})
		end,
		[ChapterAutoProxy.TYPE.RUSH] = function ()
			local slot2_2, slot3_2
			slot2_2 = pg.activity_series_enemy_auto[getProxy(ChapterAutoProxy):GetCommissionList()[1].id].link_id
			slot3_2 = BossRushChapterRemasterHelper.GetRemasterByActivityId(slot2_2) ~= nil

			slot0_1.sceneParent:HandleShowMsgBox({
				content = i18n("auto_drop_is_activation", getProxy(ChapterAutoProxy):GetCommissionList()[1]:GetOccupiedName()),
				onYes = function ()
					if slot3_2 then
						pg.m02:sendNotification(GAME.GO_SCENE, SCENE.BOSSRUSH_REMASTER, {
							id = slot2_2
						})
					else
						pg.m02:sendNotification(GAME.GO_SCENE, SCENE.BOSSRUSH_MAIN)
					end
				end,
				yesText = i18n("auto_drop_is_activation_go"),
				noText = i18n("auto_drop_is_activation_cancle")
			})
		end
	})
end

slot0_0.OnSubmitTaskDone = function(slot0)
end

slot0_0.PlayEnterAnim = function(slot0)
end

return slot0_0
