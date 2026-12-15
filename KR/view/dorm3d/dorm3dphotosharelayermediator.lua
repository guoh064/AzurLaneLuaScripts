local slot0_0
slot0_0 = class("Dorm3dPhotoShareLayerMediator", import("view.base.ContextMediator"))
slot0_0.SELECTFRAME = "Dorm3dPhotoShareLayerMediator:SELECTFRAME"
slot0_0.EXIT_SHARE = "Dorm3dPhotoShareLayerMediator:EXIT_SHARE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.SELECTFRAME, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			mediator = Dorm3dPhotoSelectFrameMediator,
			viewComponent = Dorm3dPhotoSelectFrame,
			data = {
				photoTex = slot1,
				photoData = slot2
			}
		}))
	end)
	slot0_1:bind(slot0_0.EXIT_SHARE, function ()
		slot0_1:sendNotification(slot0_0.EXIT_SHARE)
	end)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[Dorm3dPhotoSelectFrameMediator.CONFIRMFRAME] = function (slot0, slot1)
			slot0.viewComponent:AfterSelectFrame(slot1:getBody())
		end
	}
end

return slot0_0
