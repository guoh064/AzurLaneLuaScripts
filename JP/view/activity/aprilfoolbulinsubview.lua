local slot0_0
slot0_0 = class("AprilFoolBulinSubView", import("view.base.BaseSubPanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.pieceId = slot2
end

slot0_0.getUIName = function(slot0)
	return "AprilFoolBulinSubView"
end

slot0_0.OnInit = function(slot0_1)
	local slot3, slot1_1, slot2_1
	slot1_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA)

	if not slot1_1 or slot1_1:isEnd() then
		slot0_1:Destroy()

		return
	end

	slot2_1 = pg.activity_event_picturepuzzle[slot1_1.id]

	assert(slot2_1, "Can't Find activity_event_picturepuzzle 's ID : " .. slot1_1.id)

	slot3 = slot0_1._tf
	slot0_1.bulin = slot3:Find("bulin")

	onButton(slot0_1, slot0_1.bulin, function ()
		local slot0_2
		slot0_2 = slot0_1.pieceId

		pg.m02:sendNotification(GAME.PUZZLE_PIECE_OP, {
			cmd = 2,
			actId = slot1_1.id,
			id = slot0_2,
			callback = function ()
				local slot0
				slot0 = slot2_1.awards[table.indexof(slot2_1.pickup_picturepuzzle, slot0_2)]

				assert(slot0, "Cant Find Award of PieceID " .. slot0_2)
				slot0_1:emit(BaseUI.ON_ACHIEVE, {
					{
						type = slot0[1],
						id = slot0[2],
						count = slot0[3]
					}
				})
				slot0_1:Destroy()
			end
		})
	end)
end

slot0_0.SetPosition = function(slot0, slot1)
	setAnchoredPosition(slot0._tf, slot1)
end

slot0_0.SetParent = function(slot0, slot1)
	setParent(slot0._tf, slot1)
end

slot0_0.ShowAprilFoolBulin = function(slot0, slot1, slot2)
	local slot3, slot4, slot6, slot7, slot8
	slot3, slot4 = nil
	slot3 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA)

	if not slot3 or slot3:isEnd() then
		return
	end

	slot4 = pg.activity_event_picturepuzzle[slot3.id]

	if not slot4 then
		return
	end

	slot6 = slot4.pickup_picturepuzzle[table.indexof(slot4.pickup_views, slot0.__cname)]

	if not slot6 or table.contains(slot3.data2_list, slot6) then
		return
	end

	slot7 = _G[slot3:getConfig("config_client").subView]

	if not slot7 then
		return
	end

	slot8 = slot7.New(slot0, slot6)

	slot8:Load()

	if slot1 then
		slot8.buffer:SetParent(slot1)
	end

	if slot2 then
		slot8.buffer:SetPosition(slot2)
	end

	return slot8
end

slot0_0.OnDestroy = function(slot0)
	existCall(slot0.destroyCall)

	slot0.destroyCall = nil
end

return slot0_0
