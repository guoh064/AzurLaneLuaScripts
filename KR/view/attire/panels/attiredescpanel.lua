slot0 = class("AttireDescPanel")

slot0.Ctor = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = tf(slot1)
	slot0.icon = findTF(slot0._tf, "icon")
	slot0.frame = findTF(slot0._tf, "frame")
	slot0.chatContainer = findTF(slot0._tf, "chatContainer")
	slot0.conditionTF = findTF(slot0._tf, "condition")
	slot0.nameTxt = findTF(slot0._tf, "name/Text"):GetComponent(typeof(Text))
	slot0.stateTxt = findTF(slot0._tf, "get_info/lock"):GetComponent(typeof(Text))
	slot0.timeTxt = findTF(slot0._tf, "get_info/time"):GetComponent(typeof(Text))
	slot0.conditionTxt = findTF(slot0._tf, "condition/Text"):GetComponent(typeof(Text))
	slot0.applyBtn = findTF(slot0._tf, "apply_btn")
	slot0.applyingBtn = findTF(slot0._tf, "applying_btn")
	slot0.getBtn = findTF(slot0._tf, "get_btn")
end

slot0.Update = function(slot0, slot1, slot2)
	local slot3, slot5, slot6, slot8
	slot0:UpdateIconDesc(slot1, slot2)

	slot0.nameTxt.text = HXSet.hxLan(slot1:getConfig("name"))
	slot3 = slot1:isOwned()
	slot0.stateTxt.text = setColorStr(slot3 and i18n("word_got") or i18n("word_not_get"), slot3 and "#3DC6FFFF" or "#a5afdf")
	slot5 = slot1:expiredType()

	slot0:RemoveTimer()

	if slot3 and slot5 then
		slot0:AddTimer(slot1, slot2)
	elseif slot3 and not slot5 then
		slot0.timeTxt.text = ""
	elseif not slot3 then
		slot0.timeTxt.text = ""
	end

	slot0.conditionTxt.text = HXSet.hxLan(slot1:getConfig("desc"))
	slot6 = slot1:getState()
	slot8 = slot2:getAttireByType(slot1:getType()) == slot1.id

	setActive(slot0.applyBtn, slot6 == AttireFrame.STATE_UNLOCK and not slot8)
	setActive(slot0.applyingBtn, slot6 == AttireFrame.STATE_UNLOCK and slot8)
	setActive(slot0.getBtn, slot6 == AttireFrame.STATE_LOCK)
end

slot0.UpdateIconDesc = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot5, slot6
	slot3 = slot1_1:getType() == AttireConst.TYPE_ICON_FRAME
	slot4 = slot1_1:getType() == AttireConst.TYPE_CHAT_FRAME

	if slot0_1.loadedIcon and slot0_1.loadedIconTF then
		slot5 = slot0_1.loadedIcon:getIcon()

		if slot4 then
			slot0_1.loadedIconTF.transform:Find("Text"):GetComponent(typeof(Text)).supportRichText = false
		end

		PoolMgr.GetInstance():ReturnPrefab(slot5, slot0_1.loadedIcon.id, slot0_1.loadedIconTF)
	end

	if slot3 then
		if not slot0_1.startList then
			slot0_1.startList = UIItemList.New(findTF(slot0_1._tf, "stars"), findTF(slot0_1._tf, "stars/tpl"))
		end

		PoolMgr.GetInstance():GetPrefab(slot1_1:getIcon(), slot1_1:getConfig("id"), true, function (slot0)
			slot0_1.loadedIcon = slot1_1
			slot0_1.loadedIconTF = slot0

			setParent(slot0, slot0_1.frame, false)
		end)

		slot6 = slot2:GetFlagShip()

		LoadSpriteAsync("qicon/" .. slot6:getPrefab(), function (slot0)
			slot0_1.icon:GetComponent(typeof(Image)).sprite = slot0
		end)
		slot0_1.startList:align(slot6:getStar())
	elseif slot4 then
		slot6 = PoolMgr.GetInstance()

		slot6:GetPrefab(slot1_1:getIcon(), slot1_1:getConfig("id") .. "_self", true, function (slot0)
			slot0_1.loadedIcon = slot1_1
			slot0_1.loadedIconTF = slot0

			setParent(slot0, slot0_1.chatContainer, false)

			tf(slot0).localPosition = Vector3(0, 0, 0)
			findTF(slot0, "Text"):GetComponent(typeof(Text)).supportRichText = true

			setText(findTF(slot0, "Text"), slot1_1:getConfig("desc"))
		end)
	end

	setActive(slot0_1.conditionTF, not slot4)
end

slot0.AddTimer = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = slot1_1:getExpiredTime()
	slot0_1.timer = Timer.New(function ()
		local slot1
		slot1 = slot3_1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot1 > 0 then
			slot0_1.timeTxt.text = "/ " .. attireTimeStamp(slot1)
		else
			slot0_1:Update(slot1_1, slot2_1)
			slot0_1:RemoveTimer()
		end
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.Dispose = function(slot0)
	slot0:RemoveTimer()
end

return slot0
