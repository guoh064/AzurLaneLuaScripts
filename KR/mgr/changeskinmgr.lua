local slot0, slot1_0, slot2_0, slot3_0, slot4_0
pg = pg or {}
pg.ChangeSkinMgr = singletonClass("ChangeSkinMgr")
slot0 = pg.ChangeSkinMgr
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 4

slot0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0.Init = function(slot0, slot1)
	slot0._go = nil
	slot0._spineContent = nil
	slot0._mvContent = nil
	slot0._live2dContent = nil
	slot0._spineUI = nil
	slot0._loadObject = nil
	slot0._loadObjectName = nil

	slot0:initUI(slot1)
end

slot0.initUI = function(slot0_1, slot1_1)
	if slot0_1._go == nil then
		LoadAnyAsync("ui/ChangeSkinUI", "", typeof(GameObject), function (slot0)
			slot0_1._go = slot0

			slot0_1._go:SetActive(false)
			slot0_1._go.transform:SetParent(GameObject.Find("OverlayCamera/Overlay/UITop").transform, false)

			slot0_1._spineContent = findTF(slot0_1._go, "ad/spine")
			slot0_1._mvContent = findTF(slot0_1._go, "ad/mv")
			slot0_1._live2dContent = findTF(slot0_1._go, "ad/live2d")
			slot0_1._animatorContent = findTF(slot0_1._go, "ad/animator")

			slot1_1()
		end)
	end
end

slot0.preloadChangeAction = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = ShipSkin.GetChangeSkinAction(slot1)

	if slot3 and slot3 ~= "" then
		slot0_1._isloading = true

		pg.PoolMgr.GetInstance():PreloadAsset("changeskin/" .. slot3, "", nil, true, function ()
			if slot2_1 then
				slot2_1()
			end

			slot0_1._isloading = false
		end)
	elseif slot2_1 then
		slot2_1()
	end
end

slot0.isAble = function(slot0)
	return not slot0._isloading and not slot0._inPlaying
end

slot0.play = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1)
	if slot0_1._inPlaying then
		return
	end

	slot0_1._inPlaying = true
	slot0_1.changeIndex = ShipSkin.GetChangeSkinIndex(slot1)
	slot0_1.changeState = ShipSkin.GetChangeSkinState(slot1)
	slot0_1.changAction = ShipSkin.GetChangeSkinAction(slot1)
	slot0_1.delayIn = ShipSkin.GetChangeSkinCustomDataId(slot1, "delay_in")
	slot0_1.finishDelay = ShipSkin.GetChangeSkinCustomDataId(slot1, "finish_delay")

	if not slot0_1.finishDelay or slot0_1.finishDelay == "" or slot0_1.finishDelay <= 0 then
		slot0_1.finishDelay = 0.5
	end

	if slot0_1.changeState == slot1_0 then
		slot0_1._loadObjectName = "changeskin/" .. slot0_1.changAction

		slot0_1:GetLoader():RemoveInst(slot0_1._spineContent)
		slot0_1:GetLoader():RegisterInst(slot0_1._spineContent, slot0_1:GetLoader():GetPrefab(slot0_1._loadObjectName, "", true, function (slot0)
			slot0_1._go:SetActive(true)

			slot0_1._loadObject = slot0
			slot0_1._spineUI = tf(slot0)

			slot0_1._spineUI:SetParent(slot0_1._spineContent, false)
			setActive(slot0_1._spineUI, true)

			slot0_1._spineAnimUI = GetComponent(findTF(slot0_1._spineUI, "ad/spine"), typeof(SpineAnimUI))

			slot0_1._spineAnimUI:SetAction("change_" .. slot0_1.changeIndex, 0)
			slot0_1._spineAnimUI:SetActionCallBack(function (slot0)
				if slot0 == "action" then
					if slot2_1 then
						slot2_1()
					end
				elseif slot0 == "finish" then
					if slot3_1 then
						slot3_1()
					end

					slot0_1:finish(slot4_1)
				else
					print("触发音效" .. slot0)
					pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/" .. slot0)
				end
			end)
		end))
	elseif slot0_1.changeState == slot2_0 then
		-- Nothing
	elseif slot0_1.changeState == slot3_0 then
		-- Nothing
	elseif slot0_1.changeState == slot4_0 then
		if slot0_1.changAction and #slot0_1.changAction > 0 then
			slot0_1._loadObjectName = "changeskin/" .. slot0_1.changAction
		else
			slot0_1._loadObjectName = "changeskin/changeempty"
		end

		slot0_1:GetLoader():RemoveInst(slot0_1._spineContent)
		slot0_1:GetLoader():RegisterInst(slot0_1._spineContent, slot0_1:GetLoader():GetPrefab(slot0_1._loadObjectName, "", true, function (slot0)
			slot0_1._go:SetActive(true)

			slot0_1._loadObject = slot0
			slot0_1._aniamtorTf = tf(slot0)

			slot0_1._aniamtorTf:SetParent(slot0_1._spineContent, false)
			setActive(slot0_1._aniamtorTf, true)

			slot0_1._animatorCom = GetComponent(findTF(slot0_1._aniamtorTf, "ad/animator"), typeof(Animator))
			slot0_1._dftEventCom = GetComponent(findTF(slot0_1._aniamtorTf, "ad/animator"), typeof(DftAniEvent))

			slot0_1._animatorCom:SetTrigger("change_" .. slot0_1.changeIndex)
			slot0_1._dftEventCom:SetTriggerEvent(function (slot0)
				if slot2_1 then
					slot2_1()
				end
			end)
			slot0_1._dftEventCom:SetEndEvent(function (slot0)
				if slot3_1 then
					slot3_1()
				end

				if slot0_1.delayIn then
					slot0_1:finish(nil)
					onDelayTick(function ()
						if slot4_1 then
							slot4_1()
						end
					end, slot0_1.delayIn)
				else
					slot0_1:finish(slot4_1)
				end
			end)
			slot0_1:localizationUI(slot0_1._aniamtorTf, slot0_1.changAction, slot0_1.changeIndex)
		end))
	end
end

slot0.localizationUI = function(slot0, slot1, slot2, slot3)
	if slot2 == "changeAsmr" then
		setText(findTF(slot1, "ad/animator/desc"), i18n("change_skin_asmr_desc_" .. slot3))
	end
end

slot0.finish = function(slot0_1, slot1_1)
	if LeanTween.isTweening(slot0_1._go) then
		LeanTween.cancel(slot0_1._go)
	end

	LeanTween.delayedCall(slot0_1.finishDelay, System.Action(function ()
		if slot0_1._spineAnimUI then
			slot0_1._spineAnimUI:SetActionCallBack(nil)

			slot0_1._spineAnimUI = nil
		end

		slot0_1:GetLoader():RemoveInst(slot0_1._spineContent)

		slot0_1._inPlaying = false

		if slot0_1._go then
			slot0_1._go:SetActive(false)
		end

		if slot1_1 then
			slot1_1()
		end
	end))
end
