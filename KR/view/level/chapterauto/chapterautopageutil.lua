local slot0_0
slot0_0 = class("ChapterAutoPageUtil", import("Support.Utils.PageUtil"))

slot0_0.Ctor = function(slot0_1, ...)
	slot0_0.super.Ctor(slot0_1, ...)
	pressPersistTrigger(slot0_1._leftBtn, 0.5, function ()
		local slot0
		slot0 = slot0_1._curNum - slot0_1._addNum

		if slot0 < 0 then
			slot0 = slot0_1._curNum or slot0
		end

		slot0_1:setCurNum(slot0)
	end, nil, true, true, 0.1, SFX_PANEL)
	pressPersistTrigger(slot0_1._rightBtn, 0.5, function ()
		local slot0
		slot0 = slot0_1._curNum + slot0_1._addNum

		for slot4, slot5 in ipairs(slot0_1._tipCntList) do
			if slot5 < slot0 then
				pg.TipsMgr.GetInstance():ShowTips(slot0_1._tipList[slot4])

				break
			end
		end

		if slot0_1._maxNum < 0 then
			slot0_1:setCurNum(slot0)
		else
			if slot0_1._maxNum < slot0 then
				slot0 = slot0_1._maxNum or slot0
			end

			slot0_1:setCurNum(slot0)
		end
	end, nil, true, true, 0.1, SFX_PANEL)
	onInputEndEdit(slot0_1, slot0_1._numTxt, function (slot0)
		local slot1
		slot1 = slot0_1._curNum

		if not slot0 or slot0 == "" or not tonumber(slot0) then
			slot1 = slot0_1._curNum
		end

		slot0_1:setCurNum(math.clamp(tonumber(slot0), 0, slot0_1._maxNum))
	end)
end

slot0_0.SetTipInfo = function(slot0, slot1, slot2)
	slot0._tipCntList = slot1
	slot0._tipList = slot2
end

slot0_0.setMaxNum = function(slot0, slot1)
	slot0._maxNum = slot1

	setActive(slot0._maxBtn, true)
end

slot0_0.setCurNum = function(slot0, slot1)
	slot0._curNum = slot1

	setInputText(slot0._numTxt, slot0._curNum)

	if slot0._numUpdate ~= nil then
		slot0._numUpdate(slot0._curNum)
	end
end

return slot0_0
