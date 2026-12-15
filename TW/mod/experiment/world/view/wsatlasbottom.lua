local slot0_0
slot0_0 = class("WSAtlasBottom", import("...BaseEntity"))
slot0_0.Fields = {
	btnShop = "userdata",
	rtBg = "userdata",
	btnOverview = "userdata",
	transform = "userdata",
	wsTimer = "table",
	rtButton = "userdata",
	btnBoss = "userdata",
	comSilder = "userdata",
	twId = "number",
	btnCollection = "userdata",
	btnDailyTask = "userdata"
}
slot0_0.EventUpdateScale = "WSAtlasBottom.EventUpdateScale"

slot0_0.Setup = function(slot0)
	pg.DelegateInfo.New(slot0)
	slot0:Init()
end

slot0_0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0:Clear()
end

slot0_0.Init = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.transform
	slot0_1.rtBg = slot1:Find("bg")
	slot0_1.rtButton = slot1:Find("button")
	slot0_1.btnBoss = slot0_1.rtButton:Find("btn_boss")
	slot0_1.btnShop = slot0_1.rtButton:Find("btn_shop")
	slot0_1.btnOverview = slot0_1.rtButton:Find("btn_overview")
	slot0_1.btnCollection = slot0_1.rtButton:Find("btn_collection")
	slot0_1.btnDailyTask = slot0_1.rtButton:Find("btn_daily")
	slot0_1.comSilder = slot1:Find("scale/Slider"):GetComponent(typeof(Slider))
	slot0_1.comSilder.interactable = CAMERA_MOVE_OPEN

	if CAMERA_MOVE_OPEN then
		slot2 = slot0_1.comSilder.onValueChanged

		slot2:AddListener(function (slot0)
			slot0_1:DispatchEvent(slot0_0.EventUpdateScale, slot0)
		end)
	end
end

slot0_0.UpdateScale = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4
	if slot2 then
		slot4 = slot0_1.comSilder.value

		setImageAlpha(slot0_1.btnOverview, slot4)
		setActive(slot0_1.btnOverview, true)

		slot0_1.twId = LeanTween.value(go(slot0_1.comSilder), slot4, slot1_1, WSAtlasWorld.baseDuration):setEase(LeanTweenType.easeInOutSine):setOnUpdate(System.Action_float(function (slot0)
			slot0_1.comSilder.value = slot0

			setImageAlpha(slot0_1.btnOverview, slot0)
		end)):setOnComplete(System.Action(function ()
			setActive(slot0_1.btnOverview, slot1_1 == 1)

			return existCall(slot3_1)
		end)).uniqueId

		slot0_1.wsTimer:AddTween(slot0_1.twId)
	else
		setImageAlpha(slot0_1.btnOverview, slot1_1)
		setActive(slot0_1.btnOverview, slot1_1 == 1)

		slot0_1.comSilder.value = slot1_1

		return existCall(slot3_1)
	end
end

slot0_0.CheckIsTweening = function(slot0)
	return slot0.twId and LeanTween.isTweening(slot0.twId)
end

slot0_0.SetOverSize = function(slot0, slot1)
	slot0.rtBg.offsetMin = Vector2(slot1, slot0.rtBg.offsetMin.y)
	slot0.rtBg.offsetMax = Vector2(-slot1, slot0.rtBg.offsetMax.y)
end

return slot0_0
