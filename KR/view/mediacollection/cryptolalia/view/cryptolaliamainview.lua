local slot0, slot2, slot3, slot1_0
slot0 = class("CryptolaliaMainView")

slot0.Ctor = function(slot0, slot1_1)
	setmetatable(slot0, {
		__index = function (slot0, slot1)
			local slot2
			slot2 = rawget(slot0, "class")

			return slot2[slot1] and slot2[slot1] or slot1_1[slot1]
		end
	})

	slot0.downloadBtnAnim = slot0.downloadBtn:GetComponent(typeof(Animation))
end

slot0.Flush = function(slot0, slot1, slot2, slot3)
	local slot4
	if not slot0.cryptolalia or slot0.cryptolalia.id ~= slot1.id then
		slot0.shipName.text = slot1:GetShipName()
		slot0.nameTxt.text = slot1:GetName()
		slot0.descTxt.text = slot1:GetDescription()

		slot0.auditionTxt:SetText(slot1:GetAuditionTitle())
		slot0:LoadCryptolaliaSpriteForShipGroup(slot1:GetShipGroupId())

		slot4 = not slot1:IsForever() and slot1:IsLock()

		setActive(slot0.timeLimit, slot4)
		slot0:RemoveTimer()
		slot0:AddTimer(slot1, slot4)
	end

	slot0.authorTxt.text = "CV:" .. slot1:GetCvAuthor(slot2)

	slot0:FlushState(slot1, slot2, slot3)

	slot0.cryptolalia = slot1
end

slot0.AddTimer = function(slot0_1, slot1_1, slot2)
	if slot2 then
		local slot3_1
		slot3_1 = ""
		slot0_1.timer = Timer.New(function ()
			local slot0
			slot0 = slot1_1:GetExpiredTimeStr()

			if slot3_1 ~= slot0 then
				slot3_1 = slot0
				slot0_1.timeTxt.text = slot0
			end
		end, 1, -1)

		slot0_1.timer:Start()
		slot0_1.timer.func()

		return
	end

	slot0_1.timeTxt.text = ""
end

slot0.FlushState = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot10
	slot4 = slot3 and Cryptolalia.STATE_DOWNLOADING
	slot4 = slot4 or slot1:GetState(slot2)

	setActive(slot0.lockBtn, Cryptolalia.STATE_LOCK == slot4)
	setActive(slot0.downloadBtn, Cryptolalia.STATE_DOWNLOADABLE == slot4)

	if slot0.state and slot0.state == Cryptolalia.STATE_LOCK and slot4 == Cryptolalia.STATE_DOWNLOADABLE then
		slot0.downloadBtnAnim:Stop()
		slot0.downloadBtnAnim:Play("anim_Cryptolalia_dowmload")
	end

	setSlider(slot0.downloadingBtn, 0, 1, 0)
	setActive(slot0.downloadingBtn, slot4 == Cryptolalia.STATE_DOWNLOADING)
	setActive(slot0.playBtn, Cryptolalia.STATE_PLAYABLE == slot4)
	setActive(slot0.deleteBtn, Cryptolalia.STATE_PLAYABLE == slot4)
	setText(slot0.deleteBtn:Find("label"), i18n("cryptolalia_delete_res", slot1:GetResSize(slot2)))
	setActive(slot0.stateBtn, Cryptolalia.STATE_PLAYABLE ~= slot4)
	setActive(slot0.switchBtn, slot4 ~= Cryptolalia.STATE_DOWNLOADING and PLATFORM_CODE == PLATFORM_CH and slot1:IsMultiVersion())

	slot5 = Vector2(0, 0)
	slot6 = Vector2(20, -9.2)
	slot7 = slot2 == Cryptolalia.LANG_TYPE_CH
	slot9 = slot0.switchBtn
	slot10 = slot9

	setAnchoredPosition(slot9.Find(slot10, "ch"), slot7 and slot5 or slot6)

	slot9 = slot0.switchBtn
	slot10 = slot9

	setAnchoredPosition(slot9.Find(slot10, "jp"), slot7 and slot6 or slot5)
	setActive(slot0.listBtn, slot4 ~= Cryptolalia.STATE_DOWNLOADING)

	if Cryptolalia.STATE_LOCK == slot4 then
		slot0.stateBtnTxt.text = i18n("cryptolalia_lock_res")
	elseif Cryptolalia.STATE_PLAYABLE ~= slot4 then
		slot0.stateBtnTxt.text = i18n("cryptolalia_not_download_res")
	else
		slot0.stateBtnTxt.text = ""
	end

	slot0.state = slot4
end

slot1_0 = function(slot0_1, slot1, slot2_1)
	LoadSpriteAtlasAsync("CryptolaliaShip/" .. slot1, "cd", function (slot0)
		if slot0_1.exited then
			return
		end

		slot0_1.cdImg.sprite = slot0

		slot0_1.cdImg:SetNativeSize()
		slot2_1()
	end)
end

slot2 = function(slot0_1, slot1, slot2_1)
	LoadSpriteAtlasAsync("CryptolaliaShip/" .. slot1, "name", function (slot0)
		if slot0_1.exited then
			return
		end

		slot0_1.cdSignatureImg.sprite = slot0

		slot0_1.cdSignatureImg:SetNativeSize()
		slot2_1()
	end)
end

slot3 = function(slot0_1, slot1, slot2_1)
	LoadSpriteAtlasAsync("CryptolaliaShip/" .. slot1, "name", function (slot0)
		if slot0_1.exited then
			return
		end

		slot0_1.signatureImg.sprite = slot0

		slot0_1.signatureImg:SetNativeSize()
		slot2_1()
	end)
end

slot0.LoadCryptolaliaSpriteForShipGroup = function(slot0_1, slot1_1)
	slot0_1.cg.blocksRaycasts = false

	parallelAsync({
		function (slot0)
			slot1_0(slot0_1, slot1_1, slot0)
		end
	}, function ()
		slot0_1.cg.blocksRaycasts = true
	end)
end

slot0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.Dispose = function(slot0)
	slot0.exited = true

	slot0:RemoveTimer()
end

return slot0
