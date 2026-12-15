slot0 = class("Dorm3dFurnitureAcessesWindow", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "Dorm3dFurnitureAcessesWindow"
end

slot0.init = function(slot0)
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("Mask"), function ()
		existCall(slot0_1.contextData.onClose)
		slot0_1:closeView()
	end)
	onButton(slot0_1, slot0_1._tf:Find("Window/Close"), function ()
		existCall(slot0_1.contextData.onClose)
		slot0_1:closeView()
	end, SFX_CANCEL)
	setText(slot0_1._tf:Find("Window/Title"), slot0_1.contextData.title)
	setText(slot0_1._tf:Find("Window/Acesses/Text"), i18n("dorm3d_furniture_window_acesses"))
	slot0_1:ShowSingleItemBox(slot0_1.contextData)
	slot0_1:ShowCommonObtainWindow(slot0_1.contextData)
end

slot0.ShowSingleItemBox = function(slot0, slot1)
	slot2 = slot0._tf:Find("Window/Icon")

	updateDrop(slot2, slot1.drop)
	GetImageSpriteFromAtlasAsync("weaponframes", "dorm3d_" .. ItemRarity.Rarity2Print(slot1.drop:getConfig("rarity")), slot2)
	setText(slot0._tf:Find("Window/Name"), slot1.name or slot1.drop.cfg.name or "")
	setText(slot0._tf:Find("Window/Count"), i18n("child_msg_owned", setColorStr(slot1.drop.count, "#39bfff")))
	setText(slot0._tf:Find("Window/Content"), slot1.drop.cfg.desc)
end

slot0.ShowCommonObtainWindow = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = defaultValue(slot1_1.showGOBtn, false)
	slot0_1.obtainSkipList = slot0_1.obtainSkipList or UIItemList.New(slot0_1._tf:Find("Window/List"), slot0_1._tf:Find("Window/List"):GetChild(0))

	slot0_1.obtainSkipList:make(function (slot0, slot1, slot2)
		local slot3, slot9
		if slot0 == UIItemList.EventUpdate then
			local slot5_2, slot6_2
			slot3 = slot1_1.list[slot1 + 1]
			slot5_2 = slot3[2]
			slot6_2 = slot3[3]

			slot2:Find("Mask/Text"):GetComponent("ScrollText"):SetText(HXSet.hxLan(slot3[1]))

			slot9 = slot2_1

			setActive(slot2:Find("Button"), slot9 and slot5_2[1] ~= "" and slot5_2[1] ~= "COLLECTSHIP")

			if slot5_2[1] ~= "" then
				onButton(slot0_1, slot2:Find("Button"), function ()
					local slot0, slot1, slot2, slot3, slot4
					if slot6_2 and slot6_2 ~= 0 then
						slot0 = getProxy(ActivityProxy):getActivityById(slot6_2)

						if not slot0 or slot0:isEnd() then
							pg.TipsMgr.GetInstance():ShowTips(i18n("collection_way_is_unopen"))

							return
						end
					elseif slot5_2[1] == "SHOP" and slot5_2[2].warp == NewShopsScene.TYPE_MILITARY_SHOP and not pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getData().level, "MilitaryExerciseMediator") then
						pg.TipsMgr.GetInstance():ShowTips(i18n("military_shop_no_open_tip"))

						return
					elseif slot5_2[1] == "LEVEL" and slot5_2[2] then
						slot0 = slot5_2[2].chapterid
						slot1 = getProxy(ChapterProxy)
						slot2 = slot1:getChapterById(slot0)

						if slot2:isUnlock() then
							slot3 = slot1:getActiveChapter()

							if slot3 and slot3.id ~= slot0 then
								pg.TipsMgr.GetInstance():ShowTips(i18n("collect_chapter_is_activation"))

								return
							else
								slot4 = {
									mapIdx = slot2:getConfig("map")
								}

								if slot2.active then
									slot4.chapterId = slot2.id
								else
									slot4.openChapterId = slot0
								end

								pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, slot4)
							end
						else
							pg.TipsMgr.GetInstance():ShowTips(i18n("acquisitionmode_is_not_open"))

							return
						end
					elseif slot5_2[1] == "COLLECTSHIP" then
						if slot1_1.mediatorName == CollectionMediator.__cname then
							pg.m02:sendNotification(CollectionMediator.EVENT_OBTAIN_SKIP, {
								toggle = 2,
								displayGroupId = slot5_2[2].shipGroupId
							})
						else
							pg.m02:sendNotification(GAME.GO_SCENE, SCENE.COLLECTSHIP, {
								toggle = 2,
								displayGroupId = slot5_2[2].shipGroupId
							})
						end
					elseif slot5_2[1] == "SHOP" then
						pg.m02:sendNotification(GAME.GO_SCENE, SCENE[slot5_2[1]], slot5_2[2])
					else
						pg.m02:sendNotification(GAME.GO_SCENE, SCENE[slot5_2[1]], slot5_2[2])
					end

					slot0_1:closeView()
				end, SFX_PANEL)
			end
		end
	end)
	slot0_1.obtainSkipList:align(#slot1_1.list)
end

slot0.willExit = function(slot0)
end

return slot0
