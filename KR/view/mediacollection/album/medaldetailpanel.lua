slot0 = class("MedalDetailPanel")
slot0.setColorstateText = "#73757f"
slot0.setColorstate = "#ed4646"

slot0.SetIconScale = function(slot0, slot1)
	slot0._iconScale = Vector2.New(slot1, slot1)
end

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0._parent = slot2

	pg.DelegateInfo.New(slot0)
	slot0:InitUI()
end

slot0.InitUI = function(slot0_1)
	slot0_1._mask = findTF(slot0_1._tf, "mask")
	slot0_1._medalIcon = findTF(slot0_1._tf, "icon")
	slot0_1._medalLock = findTF(slot0_1._tf, "lock")
	slot0_1._nameText = findTF(slot0_1._tf, "name")
	slot0_1._descText = findTF(slot0_1._tf, "desc")
	slot0_1._progressBG = findTF(slot0_1._tf, "progress")
	slot0_1._progressText = findTF(slot0_1._tf, "progress/label")
	slot0_1._conditionText = findTF(slot0_1._tf, "condition")
	slot0_1._stateText = findTF(slot0_1._tf, "state")
	slot0_1._prevBtn = findTF(slot0_1._tf, "prevBtn")
	slot0_1._nextBtn = findTF(slot0_1._tf, "nextBtn")
	slot0_1._closeBtn = findTF(slot0_1._tf, "backbtn")

	onButton(slot0_1, slot0_1._mask, function ()
		if slot0_1._parent.DETAIL_CLOSE_ANIM and slot0_1._parent.DETAIL_CLOSE_ANIM_Time then
			quickPlayAnimation(slot0_1._go, slot0_1._parent.DETAIL_CLOSE_ANIM)
			onDelayTick(function ()
				slot0_1:SetActive(false)
			end, slot0_1._parent.DETAIL_CLOSE_ANIM_Time)
		else
			slot0_1:SetActive(false)
		end
	end, SFX_CANCEL)

	if slot0_1._closeBtn then
		onButton(slot0_1, slot0_1._closeBtn, function ()
			if slot0_1._parent.DETAIL_CLOSE_ANIM and slot0_1._parent.DETAIL_CLOSE_ANIM_Time then
				quickPlayAnimation(slot0_1._go, slot0_1._parent.DETAIL_CLOSE_ANIM)
				onDelayTick(function ()
					slot0_1:SetActive(false)
				end, slot0_1._parent.DETAIL_CLOSE_ANIM_Time)
			else
				slot0_1:SetActive(false)
			end
		end, SFX_CANCEL)
	end

	onButton(slot0_1, slot0_1._prevBtn, function ()
		slot0_1._currentIndex = math.max(slot0_1._currentIndex - 1, 1)

		slot0_1:UpdateMedal()
	end)
	onButton(slot0_1, slot0_1._nextBtn, function ()
		slot0_1._currentIndex = math.min(slot0_1._currentIndex + 1, #slot0_1._medalGroup:GetMedalIds())

		slot0_1:UpdateMedal()
	end)
end

slot0.SetMedalGroup = function(slot0, slot1)
	slot0._medalGroup = slot1
end

slot0.SetCurrentIndex = function(slot0, slot1)
	slot0._currentIndex = slot1
end

slot0.UpdateMedal = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = slot0._medalGroup:GetMedalIds()[slot0._currentIndex]
	slot0._medal = slot0._medalGroup:GetMedalList()[slot1]
	slot2 = pg.activity_medal_template[slot1]

	setText(slot0._nameText, slot2.activity_medal_name)
	setText(slot0._descText, slot2.activity_medal_desc)

	if slot0._medal.timeStamp then
		LoadImageSpriteAsync("activitymedal/" .. slot1, "", slot0._medalIcon, true)
	else
		LoadImageSpriteAsync("activitymedal/" .. slot1 .. "_l", "", slot0._medalIcon, true)
	end

	slot0._medalIcon.transform.localScale = slot0._iconScale

	SetActive(slot0._medalLock, not slot0._medal.timeStamp)

	if slot0._medal.timeStamp then
		setText(slot0._conditionText, i18n("word_gain_date") .. pg.TimeMgr.GetInstance():CTimeDescC(slot0._medal.timeStamp, "%Y/%m/%d"))
		setText(slot0._progressText, i18n("word_unlock"))
	else
		setText(slot0._conditionText, pg.task_data_template[slot2.task_id].desc)
		setText(slot0._progressText, i18n("word_lock"))
	end

	slot3 = findTF(slot0._tf, "progress/lock")

	if slot3 then
		SetActive(slot3, not slot0._medal.timeStamp)
	end

	slot4 = slot0._medalGroup:GetMedalGroupState()

	if slot4 == ActivityMedalGroup.STATE_EXPIRE then
		setText(slot0._stateText, setColorStr(i18n("word_cant_gain_anymore"), slot0._parent.setColorstateText or slot0.setColorstateText))
	elseif slot4 == ActivityMedalGroup.STATE_CLOSE then
		setText(slot0._stateText, setColorStr(i18n("word_activity_not_open"), slot0._parent.setColorstate or slot0.setColorstate))
	end

	SetActive(slot0._stateText, slot4 ~= ActivityMedalGroup.STATE_ACTIVE)
	SetActive(slot0._prevBtn, slot0._currentIndex ~= 1)
	SetActive(slot0._nextBtn, slot0._currentIndex ~= #slot0._medalGroup:GetMedalIds())
end

slot0.SetActive = function(slot0, slot1)
	SetActive(slot0._go, slot1)

	slot0._active = slot1

	if slot1 then
		pg.UIMgr.GetInstance():BlurPanel(slot0._go)
	else
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._go, slot0._parent._tf)
	end
end

slot0.IsActive = function(slot0)
	return slot0._active
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
end

return slot0
