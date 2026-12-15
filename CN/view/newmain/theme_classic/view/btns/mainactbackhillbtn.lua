slot0 = class("MainActBackHillBtn", import(".MainBaseActivityBtn"))

slot0.GetEventName = function(slot0)
	return "event_minigame"
end

slot0.OnInit = function(slot0)
	setActive(slot0.tipTr.gameObject, slot0:IsShowTip())
end

slot0.GetActivityID = function(slot0)
	local slot1
	slot1 = checkExist(slot0.config, {
		"time"
	})

	if not slot1 then
		return nil
	end

	return slot1[1] == "default" and slot1[2] or nil
end

slot0.CustomOnClick = function(slot0)
	local slot1, slot2, slot3, slot5
	slot1 = slot0:GetActivityID()
	slot2 = getProxy(ActivityProxy):getActivityById(slot1)

	if slot2 then
		slot3 = slot2:getConfig("config_client").scene

		if slot3 then
			slot5 = slot0

			slot0.emit(slot5, NewMainMediator.GO_SCENE, slot3)

			return
		end
	end

	errorMsg("not bind backhill Activity id:", slot1 or "NIL")
	slot0:OnClick()
end

slot0.IsShowTip = function(slot0)
	local slot1, slot2, slot4, slot5, slot8
	slot1 = slot0:GetActivityID()
	slot2 = getProxy(ActivityProxy):getActivityById(slot1)

	if slot2 then
		local slot3_1
		slot3_1 = slot2:getConfig("config_client").scene

		if slot3_1 then
			slot4 = Context.New()

			if IsUnityEditor then
				slot8 = slot3_1

				assert(table.Find(SCENE, function (slot0, slot1)
					return slot1 == slot3_1
				end), "not Find name in scene.lua : " .. slot8)
			end

			SCENE.SetSceneInfo(slot4, slot3_1)

			slot5 = slot4.viewComponent.IsShowMainTip

			if slot5 then
				return slot5(slot2)
			end

			errorMsg("scene has not function IsShowMainTip Tip Activity id:", slot1 or "NIL")
		end
	end
end

return slot0
