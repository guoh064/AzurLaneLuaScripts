local slot0_0
slot0_0 = class("LoveLetterGiftLevelDisplayMediator", import("view.base.ContextMediator"))
slot0_0.ON_GO_COLLECTION = "LoveLetterGiftLevelDisplayMediator.ON_GO_COLLECTION"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_GO_COLLECTION, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.WORLD_COLLECTION, {
			page = WorldMediaCollectionScene.PAGE_ALBUM,
			albumType = WorldMediaCollectionAlbumGroupLayer.ALBUM_TYPE_LOVE_LETTER
		})
	end)
	slot0_1.viewComponent:SetLoveLetter(slot0_1.contextData.groupId)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {}
end

return slot0_0
