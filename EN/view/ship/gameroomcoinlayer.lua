slot0 = class("GameRoomCoinLayer", import("..base.BaseUI"))

slot0.getUIName = function(slot0)
	return "GameRoomCoinUI"
end

slot0.init = function(slot0)
	slot0.totalCount = 0
	slot0.curCount = 0
	slot0.maxCoin = 0
end

slot0.didEnter = function(slot0_1)
	local slot1, slot2
	slot0_1.ad = findTF(slot0_1._tf, "ad")
	slot0_1.window = findTF(slot0_1._tf, "ad/window")
	slot0_1.text = findTF(slot0_1._tf, "ad/window/text")
	slot1 = slot0_1.contextData.position
	slot0_1.window.anchoredPosition = Vector2(slot1[1], slot1[2])
	slot0_1.maxCoin = slot0_1.contextData.coin_max

	onButton(slot0_1, findTF(slot0_1.window, "add"), function ()
		if slot0_1.lockCount then
			return
		end

		slot0_1.curCount = slot0_1.curCount + 1

		slot0_1:updateCount()
	end)
	onButton(slot0_1, findTF(slot0_1.window, "sub"), function ()
		if slot0_1.lockCount then
			return
		end

		slot0_1.curCount = slot0_1.curCount - 1

		slot0_1:updateCount()
	end)

	slot2 = getProxy(GameRoomProxy)

	if slot2:lastMonthlyTicket() == 0 or slot2:lastTicketMax() == 0 then
		slot0_1.curCount = 0
		slot0_1.lockCount = true
	else
		slot0_1.curCount = 1
		slot0_1.lockCount = false
	end

	slot0_1:updateUI()
end

slot0.changeVisible = function(slot0, slot1)
	setActive(slot0.window, slot1)
	slot0:updateUI()
end

slot0.updateUI = function(slot0)
	slot0:updateCoin()
	slot0:updateCount()
end

slot0.updateCoin = function(slot0)
	slot0.totalCount = getProxy(GameRoomProxy):getCoin() or 0

	if slot0.totalCount < slot0.curCount then
		slot0.curCount = 0
	end
end

slot0.updateCount = function(slot0)
	if slot0.maxCoin < slot0.curCount then
		slot0.curCount = slot0.maxCoin
	end

	if slot0.totalCount < slot0.curCount then
		slot0.curCount = slot0.totalCount
	end

	if slot0.curCount < 0 then
		slot0.curCount = 0
	end

	setText(slot0.text, slot0.curCount .. "/" .. slot0.totalCount)
	slot0:emit(GameRoomCoinMediator.CHANGE_COIN_NUM, slot0.curCount)
end

slot0.onBackPressed = function(slot0)
end

slot0.willExit = function(slot0)
end

return slot0
