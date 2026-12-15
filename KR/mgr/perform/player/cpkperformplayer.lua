local slot0_0
slot0_0 = class("CpkPerformPlayer", import(".BasePerformPlayer"))

slot0_0.Ctor = function(slot0, slot1)
	local slot2
	slot0_0.super.Ctor(slot0, slot1)

	slot0.bgTF = slot0._tf:Find("bg")
	slot0.nameTF = slot0.bgTF:Find("name")
	slot0.sliderTF = slot0.bgTF:Find("slider")
	slot0.cpkParentTF = slot0.bgTF:Find("cpk")
	slot0.cpkCoverTF = slot0.bgTF:Find("cpk_cover")
	slot0.frameRate = Application.targetFrameRate or 60
	slot2 = pg.child_data[1]
	slot0.maxStage = #slot2.stage
	slot0.personalityIds = slot2.attr_2_list
end

slot0_0.getCpkName = function(slot0, slot1)
	local slot2
	slot2 = getProxy(EducateProxy):GetCharData():GetStage()

	if slot2 < slot0.maxStage then
		return slot1[slot2]
	elseif slot2 == slot0.maxStage then
		return slot1[slot2][table.indexof(slot0.personalityIds, getProxy(EducateProxy):GetPersonalityId())]
	end

	return ""
end

slot0_0.Play = function(slot0_1, slot1, slot2_1, slot3)
	local slot4, slot5_1
	slot0_1:Show()

	if slot3 then
		setText(slot0_1.nameTF, slot3)
	end

	setActive(slot0_1.bgTF, not IsNil(slot0_1.cpkTF))

	slot4 = slot0_1:getCpkName(slot1.param[1])
	slot4 = slot4 or ""
	slot5_1 = slot1.param[2]
	slot5_1 = slot5_1 or 3

	if checkABExist("educateanim/" .. slot4) then
		LoadAnyAsync("educateanim/" .. slot4, "", nil, function (slot0)
			local slot1, slot2, slot3
			slot1 = Object.Instantiate(slot0, slot0_1.cpkParentTF)

			setActive(slot0_1.bgTF, true)

			slot3 = slot1.transform
			slot3 = slot3:Find("usm")
			slot0_1.player = slot3:GetComponent(typeof(CriManaCpkUI))
			slot0_1.time = slot5_1
			slot2 = slot0_1.cpkTF
			slot0_1.cpkTF = slot1
			slot3 = slot0_1.player

			slot3:SetPlayEndHandler(function ()
				if slot2_1 then
					slot2_1()
				end

				slot0_1:onCpkEnd()
			end)

			if slot0_1._anim then
				slot0_1._anim:Play()
			end

			slot0_1.player:SetMaxFrameDrop(CriWare.CriManaMovieMaterialBase.MaxFrameDrop.Infinite)
			slot0_1.player:SetCpkTotalTimeCallback(function (slot0)
				slot0_1.time = slot0

				slot0_1:onCpkStart(slot0)
			end)
			slot0_1.player:PlayerManualUpdate()
			slot0_1.player:PlayCpk()

			if not IsNil(slot2) then
				Destroy(slot2)
			end
		end)
	elseif slot2_1 then
		slot2_1()
	end
end

slot0_0.onCpkStart = function(slot0_1, slot1_1)
	setSlider(slot0_1.sliderTF, 0, 1, 0)

	slot0_1.playingTime = 0
	slot0_1.timer = Timer.New(function ()
		slot0_1.playingTime = slot0_1.playingTime + 1 / slot0_1.frameRate

		setSlider(slot0_1.sliderTF, 0, 1, slot0_1.playingTime / slot1_1)
	end, 1 / slot0_1.frameRate, -1)

	slot0_1.timer:Start()
end

slot0_0.onCpkEnd = function(slot0)
	setSlider(slot0.sliderTF, 0, 1, 1)

	if slot0.timer ~= nil then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.SetUIParam = function(slot0, slot1)
	setAnchoredPosition(slot0.sliderTF, slot1.sliderPos)
	setAnchoredPosition(slot0.cpkParentTF, slot1.cpkPos)
	setAnchoredPosition(slot0.cpkCoverTF, slot1.cpkCoverPos)

	GetComponent(slot0.bgTF, typeof(Image)).enabled = slot1.showCpkBg
end

slot0_0.Clear = function(slot0)
	if not IsNil(slot0.cpkTF) then
		Destroy(slot0.cpkTF)
	end

	if slot0.timer ~= nil then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	slot0.player = nil

	setText(slot0.nameTF, "")
	slot0:Hide()
	gcAll()
end

slot0_0.Dispose = function(slot0)
	slot0:Clear()
end

return slot0_0
