local slot0_0
slot0_0 = class("JavelinComicSkinPage", import(".TemplatePage.SkinTemplatePage"))
slot0_0.FADE_OUT_TIME = 1

slot0_0.OnFirstFlush = function(slot0)
	slot0:InitView()
	slot0:RegisterEvent()
	slot0_0.super.OnFirstFlush(slot0)
end

slot0_0.InitView = function(slot0)
	slot0.animations = {}
	slot0.puzzle = slot0.bg:Find("Puzzle")
	slot0.linkActId = slot0:GetLinkId()
	slot0.activityProxy = getProxy(ActivityProxy)
	slot0.chargeIDList = Clone(slot0.activityProxy:getActivityById(slot0.linkActId).data1_list)
	slot0.puzzleIDList = Clone(pg.activity_template[slot0.linkActId].config_data)

	slot0:CheckFinalAward()
end

slot0_0.RegisterEvent = function(slot0)
	slot1 = slot0.bg
	slot0.helpBtn = slot1:Find("HelpBtn")

	onButton(slot0, slot0.helpBtn, function ()
		local slot0
		if pg.gametip.comic_help then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = pg.gametip.comic_help.tip
			})
		end
	end, SFX_PANEL)
end

slot0_0.GetLinkId = function(slot0)
	return pg.activity_const.JAVELIN_COMIC_PUZZLE_TASK.act_id
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot7, slot8
	slot0_0.super.OnUpdateFlush(slot0)

	slot0.linkActivity = slot0.activityProxy:getActivityById(slot0.linkActId)
	slot1 = true

	for slot5 = 1, #slot0.puzzleIDList do
		slot7 = slot0.puzzleIDList[slot5]
		slot8 = table.contains(slot0.linkActivity.data1_list, slot7)

		slot0:UpdatePuzzle(slot0.puzzle:GetChild(slot5 - 1), slot8, slot7)

		if not slot8 then
			slot1 = false
		end
	end

	slot0:UpdateMainView(slot1)
end

slot0_0.UpdatePuzzle = function(slot0_1, slot1_1, slot2_1, slot3)
	if slot2_1 and not table.contains(slot0_1.chargeIDList, slot3) then
		table.insert(slot0_1.chargeIDList, slot3)
		slot0_1:DoPieceAnimation(slot1_1, 0, 1, function ()
			setActive(slot1_1, slot2_1)
			slot0_1:CheckFinalAward()
		end)
	else
		setActive(slot1_1, slot2_1)
	end
end

slot0_0.DoPieceAnimation = function(slot0, slot1, slot2, slot3, slot4)
	if LeanTween.isTweening(slot1) then
		LeanTween.cancel(go(slot1), true)

		slot0.animations[slot1] = nil
	end

	slot0.animations[slot1] = true

	LeanTween.alpha(slot1, slot3, slot0_0.FADE_OUT_TIME):setFrom(slot2):setOnComplete(System.Action(slot4))
end

slot0_0.UpdateMainView = function(slot0, slot1)
	slot2 = nil

	setText(slot0.dayTF, #slot0.chargeIDList == #slot0.taskGroup and "<color=#00FF00><size=48>" .. #slot0.chargeIDList .. "</size></color><color=#00B8FF><size=28>     " .. #slot0.taskGroup .. "</size></color>" or "<color=#E75198><size=48>" .. #slot0.chargeIDList .. "</size></color><color=#00B8FF><size=28>     " .. #slot0.taskGroup .. "</size></color>")
end

slot0_0.OnDestroy = function(slot0)
	local slot1, slot2
	slot0_0.super.OnDestroy(slot0)

	slot1 = pairs
	slot2 = slot0.animations or {}

	for slot4, slot5 in slot1(slot2) do
		if LeanTween.isTweening(slot4.gameObject) then
			LeanTween.cancel(slot4.gameObject)
		end
	end

	slot0.animations = nil
end

slot0_0.CheckFinalAward = function(slot0)
	local slot1
	slot1 = slot0.activityProxy:getActivityById(slot0.linkActId)

	if #slot1.data1_list == #slot0.puzzleIDList then
		if slot1.data1 == 0 then
			slot0:FetchFinalAward()
		else
			slot0:OnFetchFinalAwardDone()
		end
	end
end

slot0_0.FetchFinalAward = function(slot0)
	slot0:emit(ActivityMediator.EVENT_OPERATION, {
		cmd = 1,
		activity_id = slot0.linkActId
	})
end

slot0_0.OnFetchFinalAwardDone = function(slot0)
end

return slot0_0
