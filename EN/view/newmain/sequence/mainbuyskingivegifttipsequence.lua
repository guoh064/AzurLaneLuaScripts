local slot0_0
slot0_0 = class("MainBuySkinGiveGiftTipSequence", import(".MainOverDueAttireSequence"))

slot0_0.Execute = function(slot0_1, slot1)
	local slot3, slot7
	if slot0_0.TipFlag then
		slot1()

		return
	end

	slot3 = {}
	slot7 = ActivityConst.ACTIVITY_TYPE_BUY_SKIN_GIVE_GIFT

	for slot7, slot8_1 in ipairs(getProxy(ActivityProxy):getActivitiesByType(slot7)) do
		if not slot8_1:isEnd() and not slot8_1:IsAwardGot() and not MainBuySkinGiveGiftTipPage.IsStopRemind(slot8_1.id) then
			table.insert(slot3, function (slot0)
				slot0_1:Display(MainBuySkinGiveGiftTipPage, slot8_1, slot0)
			end)
		end
	end

	if #slot3 > 0 then
		slot0_0.TipFlag = true
	end

	seriesAsync(slot3, slot1)
end

return slot0_0
