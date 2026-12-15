local slot0_0
slot0_0 = class("BossRushBaseScene", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return nil
end

slot0_0.Ctor = function(slot0)
	slot0_0.super.Ctor(slot0)

	slot0.chapterAutoDetailPanel = ChapterAutoDetailPanelTypeRush.New(slot0._tf, slot0.event, slot0.contextData)

	slot0.chapterAutoDetailPanel:RegisterView(slot0)
end

slot0_0.CheckChapterAutoOccupied = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = getProxy(ChapterAutoProxy)
	slot2_1 = slot2_1:GetCommissionList()[1]
	slot2_1 = slot2_1:GetOccupiedName()

	switch(slot1, {
		[ChapterAutoProxy.TYPE.SLG] = function ()
			local slot2, slot0_2, slot1_2
			slot0_2 = getProxy(ChapterProxy):GetAutoChapterId()
			slot1_2 = pg.chapter_template[slot0_2].map
			slot2 = pg.MsgboxMgr.GetInstance()

			slot2:ShowMsgBox({
				content = i18n("auto_drop_is_activation", slot2_1),
				onYes = function ()
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, {
						chapterId = slot0_2,
						mapIdx = slot1_2
					})
				end,
				yesText = i18n("auto_drop_is_activation_go"),
				noText = i18n("auto_drop_is_activation_cancle")
			})
		end,
		[ChapterAutoProxy.TYPE.BOSS] = function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("auto_drop_is_activation", slot2_1),
				onYes = function ()
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACT_BOSS_BATTLE)
				end,
				yesText = i18n("auto_drop_is_activation_go"),
				noText = i18n("auto_drop_is_activation_cancle")
			})
		end,
		[ChapterAutoProxy.TYPE.RUSH] = function ()
			slot0_1.chapterAutoDetailPanel:ExecuteAction("Enter", getProxy(ChapterAutoProxy):GetCommissionList()[1]:GetID())
		end
	})
end

slot0_0.UpdateView = function(slot0)
end

slot0_0.OnStartChapterAuto = function(slot0, slot1)
	slot0:UpdateView()
end

slot0_0.OnEndChapterAuto = function(slot0)
	slot0.chapterAutoDetailPanel:ExecuteAction("Hide")
	slot0:UpdateView()
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)

	if slot0.chapterAutoDetailPanel then
		slot0.chapterAutoDetailPanel:Destroy()

		slot0.chapterAutoDetailPanel = nil
	end
end

return slot0_0
