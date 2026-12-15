local slot0_0
slot0_0 = class("TrophyGalleryMediator", import("..base.ContextMediator"))
slot0_0.ON_TROPHY_CLAIM = "TrophyGalleryMediator:ON_TROPHY_CLAIM"
slot0_0.ON_GET_ALL_LOVE_LETTER_REWARD = "TrophyGalleryMediator.ON_GET_ALL_LOVE_LETTER_REWARD"
slot0_0.OPEN_DISPLAY_WINDOW = "TrophyGalleryMediator.OPEN_DISPLAY_WINDOW"
slot0_0.OPEN_REALIZE_GIFT_LAYER = "TrophyGalleryMediator.OPEN_REALIZE_GIFT_LAYER"

slot0_0.register = function(slot0_1)
	local slot1, slot3
	slot1 = getProxy(CollectionProxy)

	slot0_1:bind(slot0_0.ON_TROPHY_CLAIM, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TROPHY_CLAIM, {
			trophyID = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_GET_ALL_LOVE_LETTER_REWARD, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GET_LOVE_LETTER_REWARD, {
			list = slot1
		})
	end)
	slot0_1:bind(slot0_0.OPEN_DISPLAY_WINDOW, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = LoveLetterGiftLevelDisplayMediator,
			viewComponent = LoveLetterGiftLevelDisplayLayer,
			data = {
				groupId = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_REALIZE_GIFT_LAYER, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = LoveLetterGiftCollectMediator,
			viewComponent = LoveLetterGiftCollectLayer
		}))
	end)

	slot3 = slot1:getTrophys()

	slot0_1.viewComponent:setTrophyGroups(slot1:getTrophyGroup())
	slot0_1.viewComponent:setTrophyList(slot3)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.TROPHY_CLAIM_DONE] = function (slot0, slot1)
			local slot3, slot5, slot8
			slot3 = slot1:getBody().trophyID

			if pg.medal_template[slot3].hide == Trophy.ALWAYS_HIDE then
				return
			end

			slot5 = math.floor(slot3 / 10)
			slot6 = getProxy(CollectionProxy)
			slot8 = slot6:getTrophys()

			slot0.viewComponent:setTrophyGroups(slot6:getTrophyGroup())
			slot0.viewComponent:setTrophyList(slot8)
			slot0.viewComponent:PlayTrophyClaim(slot5)
		end,
		[GAME.GET_LOVE_LETTER_REWARD_DONE] = function (slot0_2, slot1)
			local slot3, slot2_2
			slot2_2 = slot1:getBody()
			slot3 = {}

			if #slot2_2.awards > 0 then
				table.insert(slot3, function (slot0)
					slot0_2.viewComponent:emit(BaseUI.ON_ACHIEVE, slot2_2.awards, slot0)
				end)
			end

			seriesAsync(slot3, function ()
				slot0_2.viewComponent:updateLoveLetterPage()
				pg.EasyRedDotMgr.GetInstance():TriggerMarks("love_letter_level_reward")
			end)
		end,
		[GAME.LOVE_LETTER_LEVEL_UP_DONE] = function (slot0, slot1)
			slot0.viewComponent:updateLoveLetterPage()
			pg.EasyRedDotMgr.GetInstance():TriggerMarks("love_letter_level_up")
		end,
		[GAME.REALIZE_LOVE_LETTER_GIFT_DONE] = function (slot0, slot1)
			slot0.viewComponent:updateLoveLetterPage()
		end
	}
end

return slot0_0
