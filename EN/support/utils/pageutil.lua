slot0 = class("PageUtil")
PageUtil = slot0

slot0.Ctor = function(slot0_1, slot1, slot2, slot3, slot4)
	pg.DelegateInfo.New(slot0_1)

	slot0_1._leftBtn = slot1
	slot0_1._rightBtn = slot2
	slot0_1._maxBtn = slot3
	slot0_1._numTxt = slot4

	pressPersistTrigger(slot0_1._leftBtn, 0.5, function ()
		local slot0
		slot0 = slot0_1._curNum - slot0_1._addNum

		if slot0 <= 0 then
			slot0 = slot0_1._curNum or slot0
		end

		slot0_1:setCurNum(slot0)
	end, nil, true, true, 0.1, SFX_PANEL)
	pressPersistTrigger(slot0_1._rightBtn, 0.5, function ()
		local slot0
		slot0 = slot0_1._curNum + slot0_1._addNum

		if slot0_1._maxNum < 0 then
			slot0_1:setCurNum(slot0)
		else
			if slot0_1._maxNum < slot0 then
				slot0 = slot0_1._maxNum or slot0
			end

			slot0_1:setCurNum(slot0)
		end
	end, nil, true, true, 0.1, SFX_PANEL)
	onButton(slot0_1, slot0_1._maxBtn, function ()
		if slot0_1._maxNum >= 0 then
			slot0_1:setCurNum(slot0_1._maxNum)
		end
	end)
	slot0_1:setAddNum(1)
	slot0_1:setDefaultNum(1)
	slot0_1:setMaxNum(-1)
end

slot0.setAddNum = function(slot0, slot1)
	slot0._addNum = slot1
end

slot0.setDefaultNum = function(slot0, slot1)
	slot0._defaultNum = slot1

	slot0:setCurNum(slot0._defaultNum)
end

slot0.setMaxNum = function(slot0, slot1)
	slot0._maxNum = slot1

	setActive(slot0._maxBtn, slot0._maxNum > 0)
end

slot0.setCurNum = function(slot0, slot1)
	slot0._curNum = slot1

	setText(slot0._numTxt, slot0._curNum)

	if slot0._numUpdate ~= nil then
		slot0._numUpdate(slot0._curNum)
	end
end

slot0.setNumUpdate = function(slot0, slot1)
	slot0._numUpdate = slot1
end

slot0.getCurNum = function(slot0)
	return slot0._curNum
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
end

return slot0
