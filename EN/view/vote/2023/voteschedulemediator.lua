local slot0_0
slot0_0 = class("VoteScheduleMediator", import("view.base.ContextMediator"))
slot0_0.GO_RANK = "VoteScheduleMediator:GO_RANK"
slot0_0.FETCH_RANK = "VoteScheduleMediator:FETCH_RANK"
slot0_0.ON_VOTE = "VoteScheduleMediator:ON_VOTE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_VOTE, function ()
		local slot0
		slot0 = getProxy(VoteProxy):GetOpeningNonFunVoteGroup()
		slot0 = slot0 or getProxy(VoteProxy):GetOpeningFunVoteGroup()

		if not slot0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_notStartOrEnd"))

			return
		end

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.VOTE, {
			voteGroup = slot0
		})
	end)
	slot0_1:bind(slot0_0.FETCH_RANK, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.FETCH_VOTE_RANK, {
			voteId = slot1,
			callback = slot2
		})
	end)
	slot0_1:bind(slot0_0.GO_RANK, function (slot0, slot1_2)
		seriesAsync({
			function (slot0)
				slot0_1:CheckPaintingRes(slot1_2, slot0)
			end
		}, function ()
			slot0_1:addSubLayers(Context.New({
				mediator = ContextMediator,
				viewComponent = VoteRankScene,
				data = {
					voteGroup = slot1_2
				}
			}))
		end)
	end)
end

slot0_0.CheckPaintingRes = function(slot0, slot1, slot2)
	local slot8, slot9, slot11
	if slot1 and slot1:isFinalsRace() or slot1:IsFunRace() then
		slot3 = slot1:GetRankList()
		slot8 = slot3[2]:getPainting()
		slot9 = slot3[3]:getPainting()
		slot11 = {}

		for slot15, slot16 in ipairs({
			slot3[1]:getPainting(),
			slot8,
			slot9
		}) do
			PaintingGroupConst.AddPaintingNameWithFilteMap(slot11, slot16)
		end

		PaintingGroupConst.PaintingDownload({
			isShowBox = true,
			paintingNameList = slot11,
			finishFunc = slot2
		})
	else
		slot2()
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
end

return slot0_0
