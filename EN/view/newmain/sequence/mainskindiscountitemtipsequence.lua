local slot0_0
slot0_0 = class("MainSkinDiscountItemTipSequence", import(".MainOverDueSkinDiscountItemSequence"))

slot0_0.Execute = function(slot0, slot1)
	local slot2, slot3, slot4
	if not slot0:ShouldTip() then
		slot1()

		return
	end

	slot2, slot3 = slot0:CollectExpiredItems()

	if #slot2 <= 0 and #slot3 <= 0 then
		slot1()

		return
	end

	slot0_0.TipFlag = true
	slot4 = {}

	for slot8, slot9 in ipairs(slot2) do
		table.insert(slot4, slot9)
	end

	for slot8, slot9 in ipairs(slot3) do
		table.insert(slot4, slot9)
	end

	slot0:DisplayResults(slot4, slot1)
end

slot0_0.ShouldTip = function(slot0)
	local slot2
	slot2 = PlayerPrefs.GetString("SkinDiscountItemTip" .. getProxy(PlayerProxy):getRawData().id, "")

	if slot2 == "" then
		return not slot0_0.TipFlag
	end

	if pg.TimeMgr.GetInstance():GetServerTime() < tonumber(slot2) then
		return false
	else
		return not slot0_0.TipFlag
	end
end

slot0_0.DisplayResults = function(slot0, slot1, slot2)
	slot0:Display(MainSkinDiscountItemTipDisplayPage, slot1, slot2)
end

slot0_0.InTime = function(slot0, slot1)
	local slot3, slot5
	if type(slot1) == "table" then
		slot3 = pg.TimeMgr.GetInstance():parseTimeFromConfig(slot1[2])
		slot5 = pg.TimeMgr.GetInstance():GetServerTime()

		return slot3 - 86400 <= slot5 and slot5 < slot3
	end

	return false
end

return slot0_0
