slot0 = class("TrophyDetailPanel")

slot0.Ctor = function(slot0_1, slot1, slot2)
	local slot3
	slot0_1._go = slot1
	slot0_1._tf = slot1.transform
	slot0_1._parent = slot2

	pg.DelegateInfo.New(slot0_1)

	slot0_1._medalIcon = findTF(slot0_1._tf, "center/medalBG/icon")
	slot0_1._nameLabel = findTF(slot0_1._tf, "center/name")
	slot3 = findTF(slot0_1._tf, "center/timeStamp/Text")
	slot0_1._timeStamp = slot3:GetComponent(typeof(Text))
	slot3 = findTF(slot0_1._tf, "center/desc/Text")
	slot0_1._desc = slot3:GetComponent(typeof(Text))
	slot0_1._progressBar = findTF(slot0_1._tf, "center/progress_bar/progress")
	slot3 = findTF(slot0_1._tf, "center/rank/Text")
	slot0_1._rank = slot3:GetComponent(typeof(Text))
	slot0_1._lock = findTF(slot0_1._tf, "center/medalBG/lock")
	slot0_1._conditionList = findTF(slot0_1._tf, "center/conditions/container")
	slot0_1._conditionTpl = findTF(slot0_1._tf, "center/conditions/condition_tpl")

	onButton(slot0_1, slot0_1._go, function ()
		slot0_1:SetActive(false)
	end, SFX_CANCEL)

	slot0_1._stepper = findTF(slot0_1._tf, "center/stepper")
	slot0_1._preTrophyBtn = findTF(slot0_1._stepper, "pre")
	slot0_1._postTrophyBtn = findTF(slot0_1._stepper, "post")
	slot0_1._pageText = findTF(slot0_1._stepper, "page")
	slot0_1._backTipsText = findTF(slot0_1._tf, "center/backTips/GameObject (1)")

	setText(slot0_1._backTipsText, i18n("world_collection_back"))
	onButton(slot0_1, slot0_1._postTrophyBtn, function ()
		slot0_1:UpdateTrophy(slot0_1._trophyGroup:getPostTrophy(slot0_1._trophy))
	end)
	onButton(slot0_1, slot0_1._preTrophyBtn, function ()
		slot0_1:UpdateTrophy(slot0_1._trophyGroup:getPreTrophy(slot0_1._trophy))
	end)

	slot0_1._active = false
end

slot0.SetTrophyGroup = function(slot0, slot1)
	slot0._trophyGroup = slot1
end

slot0.UpdateTrophy = function(slot0, slot1)
	local slot2
	if slot1 == nil then
		return
	end

	slot0._trophy = slot1
	slot0._rank.text = slot1:getConfig("rank")
	slot0._desc.text = slot1:getConfig("desc")

	if slot1:isClaimed() then
		slot2 = pg.TimeMgr.GetInstance():STimeDescS(slot1.timestamp, "*t")
		slot0._timeStamp.text = slot2.year .. "/" .. slot2.month .. "/" .. slot2.day
	else
		slot0._timeStamp.text = "-"
	end

	removeAllChildren(slot0._conditionList)
	LoadImageSpriteAsync("medal/" .. slot1:getConfig("icon"), "", slot0._medalIcon, true)
	SetActive(slot0._lock, not slot1:isClaimed())
	LoadImageSpriteAsync("medal/" .. slot1:getConfig("label"), "", slot0._nameLabel, true)

	slot2 = function(slot0, slot1)
		setText(findTF(slot0, "desc"), slot1:getConfig("condition"))

		slot2, slot3 = slot1:getProgress()

		if slot1:getTargetType() == Trophy.INTAMACT_TYPE then
			setText(findTF(slot0, "progress"), slot1:isDummy() and "" or "[" .. math.modf(slot2 / 100) .. "/" .. math.modf(slot3 / 100) .. "]")
		else
			setText(findTF(slot0, "progress"), slot1:isDummy() and "" or "[" .. slot2 .. "/" .. slot3 .. "]")
		end
	end

	if not slot1:isComplexTrophy() then
		slot2(cloneTplTo(slot0._conditionTpl, slot0._conditionList), slot1)
	else
		for slot6, slot7 in pairs(slot1:getSubTrophy()) do
			slot2(cloneTplTo(slot0._conditionTpl, slot0._conditionList), slot7)
		end
	end

	slot0._progressBar:GetComponent(typeof(Image)).fillAmount = slot1:getProgressRate()

	slot0:updateStepper(slot1)
end

slot0.updateStepper = function(slot0, slot1)
	setText(slot0._pageText, slot0._trophyGroup:getTrophyIndex(slot0._trophy) .. "/" .. slot0._trophyGroup:getTrophyCount())
end

slot0.SetActive = function(slot0, slot1)
	SetActive(slot0._go, slot1)

	slot0._active = slot1

	if slot1 then
		pg.UIMgr.GetInstance():BlurPanel(slot0._go)
	else
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._go, slot0._parent)
	end
end

slot0.IsActive = function(slot0)
	return slot0._active
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
end

return slot0
