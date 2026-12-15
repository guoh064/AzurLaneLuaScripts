local slot0_0
slot0_0 = class("VoteFameHallLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	if PLATFORM_CODE == PLATFORM_CHT then
		return "VoteFameHallUIForCht"
	else
		return "VoteFameHallUI"
	end
end

slot0_0.SetPastVoteData = function(slot0, slot1)
	slot0.voteData = slot1
end

slot0_0.init = function(slot0)
	slot0.tip = slot0._tf:Find("Text"):GetComponent(typeof(Text))
	slot0.backBtn = slot0._tf:Find("adapt/back")
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_PANEL)
	slot0_1:InitData()
end

slot0_0.InitData = function(slot0_1)
	local slot1, slot7
	slot0_1.displays = {}
	slot0_1.btns = {}
	slot1 = 0

	for slot5_1, slot6 in pairs(slot0_1.voteData) do
		slot7 = slot0_1._tf
		slot7 = slot7:Find("adapt/btns/btn_" .. slot5_1)
		slot0_1.displays[slot5_1] = slot6

		onToggle(slot0_1, slot7, function (slot0)
			if slot0 then
				slot0_1:Flush(slot5_1)
			end
		end, SFX_PANEL)

		slot0_1.btns[slot5_1] = slot7

		if slot1 < slot5_1 then
			slot1 = slot5_1
		end
	end

	triggerToggle(slot0_1.btns[slot1], true)
	slot0_1:UpdateBtnsTip()
end

slot0_0.Flush = function(slot0_1, slot1)
	local slot8, slot9
	for slot6, slot7 in ipairs(slot0_1.displays[slot1]) do
		local slot10_1, slot11_1
		slot8 = pg.vote_champion[slot7]
		slot9 = slot0_1._tf
		slot10_1 = slot8.story
		slot11_1 = slot8.task

		onButton(slot0_1, slot9:Find(slot1 .. "/" .. slot8.rank), function ()
			slot0_1:GetAward(slot10_1, slot11_1)
		end, SFX_PANEL)
	end

	slot0_1:UpdateTips(slot1)

	slot0_1.year = slot1
end

slot0_0.UpdateTips = function(slot0, slot1)
	local slot4, slot10, slot12, slot13, slot14, slot15, slot17
	if not slot1 then
		return
	end

	slot3 = getProxy(AttireProxy)
	slot4 = {
		{
			"",
			false
		},
		{
			"",
			false
		},
		{
			"",
			false
		}
	}

	for slot8, slot9 in ipairs(slot0.displays[slot1]) do
		slot10 = pg.vote_champion[slot9]
		slot11 = slot10.story
		slot12 = slot10.task
		slot13 = getProxy(TaskProxy)
		slot14 = slot13:getTaskById(slot12)
		slot14 = slot14 or slot13:getFinishTaskById(slot12)
		slot15 = slot0._tf:Find(slot1 .. "/" .. slot10.rank .. "/title/tip")
		slot17 = slot3:getAttireFrame(AttireConst.TYPE_ICON_FRAME, pg.task_data_template[slot12].award_display[1][2])
		slot4[slot8][2] = slot17 ~= nil and slot17:isOwned()
		slot4[slot8][1] = ShipGroup.getDefaultShipConfig(slot10.ship_group).name

		setActive(slot15, slot14 and slot14:isFinish() and not slot14:isReceive() and (slot17 == nil or not slot17:isOwned()))
	end

	slot5 = _.map(slot4, function (slot0)
		return slot0[2] and slot0[1] .. "(<color=#92fc63>" .. i18n("word_got") .. "</color>)" or slot0[1]
	end)
	slot0.tip.text = i18n("vote_fame_tip", slot5[1], slot5[2], slot5[3])
end

slot0_0.UpdateBtnsTip = function(slot0)
	local slot10, slot1_1, slot2_1
	slot1_1 = getProxy(TaskProxy)
	slot2_1 = getProxy(AttireProxy)

	for slot6, slot7 in pairs(slot0.displays) do
		slot10 = slot0.btns[slot6]

		setActive(slot10:Find("tip"), _.any(slot7, function (slot0)
			local slot2, slot3, slot5, slot6
			slot2 = pg.vote_champion[slot0].task
			slot3 = slot1_1:getTaskById(slot2)
			slot3 = slot3 or slot1_1:getFinishTaskById(slot2)
			slot5 = slot2_1
			slot6 = slot5
			slot5 = slot5.getAttireFrame(slot6, AttireConst.TYPE_ICON_FRAME, pg.task_data_template[slot2].award_display[1][2])

			return slot3 and slot3:isFinish() and not slot3:isReceive() and (slot5 == nil or not slot5:isOwned())
		end))
	end
end

slot0_0.GetAward = function(slot0_1, slot1_1, slot2_1)
	seriesAsync({
		function (slot0)
			pg.NewStoryMgr.GetInstance():Play(slot1_1, slot0, true)
		end,
		function (slot0)
			local slot1, slot2
			slot1 = getProxy(TaskProxy)
			slot2 = slot1:getTaskById(slot2_1)
			slot2 = slot2 or slot1:getFinishTaskById(slot2_1)

			if slot2 and slot2:isFinish() and not slot2:isReceive() then
				slot0_1:emit(VoteFameHallMediator.ON_SUBMIT_TASK, slot2.id)
			end

			slot0()
		end
	})
end

slot0_0.willExit = function(slot0)
end

return slot0_0
