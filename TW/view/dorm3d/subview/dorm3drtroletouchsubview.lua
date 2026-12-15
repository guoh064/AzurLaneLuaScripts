slot0 = class("Dorm3dRTRoleTouchSubView", import("view.dorm3d.Game.Dorm3dGameBaseSubView"))

slot0.Init = function(slot0_1)
	local slot1, slot3
	slot0_1.touchConfigs = {}
	slot3 = slot0_1._tf
	slot0_1.uiList = UIItemList.New(slot0_1._tf, slot3:Find("tpl"))
	slot1 = slot0_1.uiList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.touchConfigs[slot1 + 1]

			setText(slot2:Find("bg/Text"), slot3_2.furnitureName and i18n("dorm3d_touch2", slot3_2.furnitureName) or i18n("dorm3d_touch"))
			onButton(slot0_1, slot2, function ()
				local slot0
				slot0 = getProxy(Dorm3dChatProxy)

				slot0:TriggerEvent({
					{
						value = 1,
						event_type = slot0_1.contextData.timeIndex == 1 and 111 or 116,
						ship_id = slot0_1.cacheGroupId
					},
					{
						value = 1,
						event_type = 156,
						ship_id = slot0_1.cacheGroupId
					}
				})
				slot0_1.contextData.onClick(slot3_2.touchId)
			end, SFX_DORM_CLICK)
		end
	end)
end

slot0.Flush = function(slot0, slot1, slot2, slot3)
	slot0.touchConfigs = slot1:GetAllTouchIDByZone(slot3, slot2)
	slot0.cacheGroupId = slot2

	slot0.uiList:align(#slot0.touchConfigs)
end

return slot0
