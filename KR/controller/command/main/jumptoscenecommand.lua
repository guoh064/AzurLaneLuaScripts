slot0 = class("JumpToSceneCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot6, slot7, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3 = slot2.sceneData
	slot4_1 = SCENE[slot3[1]]
	slot5_1 = slot3[2]
	slot6 = slot2.activityID

	if slot6 and slot6 ~= 0 then
		slot7 = getProxy(ActivityProxy):getActivityById(slot6)

		if not slot7 or slot7:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_end_tip"))

			return
		end
	end

	switch(slot4_1, {
		[SCENE.SHOP] = function ()
			slot0_1:JumpToShop(slot4_1, slot5_1)
		end,
		[SCENE.LEVEL] = function ()
			slot0_1:JumpToLevel(slot4_1, slot5_1)
		end,
		[SCENE.COLLECTSHIP] = function ()
			slot0_1:JumpToCollectShip(slot4_1, slot5_1)
		end
	}, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, slot4_1, slot5_1)
	end)
end

slot0.JumpToShop = function(slot0, slot1, slot2)
	if slot2.warp == NewShopsScene.TYPE_MILITARY_SHOP and not pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getData().level, "MilitaryExerciseMediator") then
		pg.TipsMgr.GetInstance():ShowTips(i18n("military_shop_no_open_tip"))

		return
	end

	slot0:sendNotification(GAME.GO_SCENE, slot1, slot2)
end

slot0.JumpToLevel = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7
	slot3 = slot2.chapterid
	slot4 = getProxy(ChapterProxy)
	slot5 = slot4:getChapterById(slot3)

	if slot5:isUnlock() then
		slot6 = slot4:getActiveChapter()

		if slot6 and slot6.id ~= slot3 then
			slot0_1:ShowMsgBox({
				content = i18n("collect_chapter_is_activation"),
				onYes = function ()
					slot0_1:sendNotification(GAME.CHAPTER_OP, {
						type = ChapterConst.OpRetreat
					})
				end
			})

			return
		else
			slot7 = {
				mapIdx = slot5:getConfig("map")
			}

			if slot5.active then
				slot7.chapterId = slot5.id
			else
				slot7.openChapterId = slot3
			end

			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, slot7)
		end
	else
		pg.TipsMgr.GetInstance():ShowTips(i18n("acquisitionmode_is_not_open"))

		return
	end
end

slot0.JumpToCollectShip = function(slot0, slot1, slot2)
	slot0:sendNotification(GAME.GO_SCENE, SCENE.COLLECTSHIP, {
		toggle = 2,
		displayGroupId = slot2.shipGroupId
	})
end

return slot0
