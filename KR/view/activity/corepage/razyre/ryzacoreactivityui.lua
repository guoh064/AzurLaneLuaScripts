local slot0_0
slot0_0 = class("RyzaCoreActivityUI", import("view.activity.CorePage.CoreActivityMainScene"))

slot0_0.getUIName = function(slot0)
	return "RyzaCoreActivityUI"
end

slot0_0.init = function(slot0_1, ...)
	slot0_0.super.init(slot0_1, ...)

	slot0_1.camEventId = pg.CameraFixMgr.GetInstance():bind(pg.CameraFixMgr.ASPECT_RATIO_UPDATE, function (slot0, slot1)
		slot0_1:UpdateAdapt()
	end)

	slot0_1:UpdateAdapt()
end

slot0_0.didEnter = function(slot0)
	slot0_0.super.didEnter(slot0)
end

slot0_0.UpdateAdapt = function(slot0)
	slot3 = pg.CameraFixMgr.GetInstance()
	slot0._tf:GetComponent(typeof(AspectRatioFitter)).aspectRatio = math.clamp(slot3.currentWidth / slot3.currentHeight, 1.3333333333333333, 2.1666666666666665)
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)

	if slot0.camEventId then
		pg.CameraFixMgr.GetInstance():disconnect(slot0.camEventId)

		slot0.camEventId = nil
	end
end

return slot0_0
