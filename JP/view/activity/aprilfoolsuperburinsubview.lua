slot0 = class("AprilFoolSuperBurinSubView", import(".AprilFoolBulinSubView"))

slot0.getUIName = function(slot0)
	return "AprilFoolSuperBurinSubView"
end

slot0.OnInit = function(slot0_1)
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
			actId = slot1_1.id,
			id = slot0_2,
			cmd = PuzzleActivity.CMD_ACTIVATE,
			callback = function ()
				seriesAsync({
					function (slot0)
						local slot1
						slot1 = slot2_1.awards[table.indexof(slot2_1.pickup_picturepuzzle, slot0_2)]

						assert(slot1, "Cant Find Award of PieceID " .. slot0_2)
						slot0_1:emit(BaseUI.ON_ACHIEVE, {
							{
								type = slot1[1],
								id = slot1[2],
								count = slot1[3]
							}
						}, slot0)
					end,
					function (slot0)
						local slot1
						slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA)

						if #table.mergeArray(slot1.data1_list, slot1.data2_list, true) < #slot2_1.pickup_picturepuzzle + #slot2_1.drop_picturepuzzle then
							return slot0()
						end

						pg.NewStoryMgr.GetInstance():Play(slot1:getConfig("config_client").comStory, slot0)
					end,
					function ()
						slot0_1:Destroy()
					end
				})
			end
		})
	end)
end

return slot0
