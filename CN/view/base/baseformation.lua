slot0 = class("BaseFormation")

slot0.Ctor = function(slot0, slot1, slot2, slot3, slot4)
	slot0._mainTf = slot1
	slot0._heroContainer = slot2
	slot0._heroInfoTpl = slot3
	slot0._gridTFs = slot4
	slot0._widthRate = rtf(slot0._mainTf).rect.width / UnityEngine.Screen.width
	slot0._heightRate = rtf(slot0._mainTf).rect.height / UnityEngine.Screen.height
	slot0._halfWidth = rtf(slot0._mainTf).rect.width / 2
	slot0._halfHeight = rtf(slot0._mainTf).rect.height / 2
	slot0._offset = slot0._heroContainer.localPosition
	slot0._eventTriggers = {}

	pg.DelegateInfo.New(slot0)
end

slot0.SetFleetVO = function(slot0, slot1)
	slot0._currentFleetVO = slot1
end

slot0.SetShipVOs = function(slot0, slot1)
	slot0._shipVOs = slot1
end

slot0.DisableTip = function(slot0)
	slot0._disableTip = true
end

slot0.ForceDropChar = function(slot0)
	if slot0._currentDragDelegate then
		slot0._forceDropCharacter = true

		LuaHelper.triggerEndDrag(slot0._currentDragDelegate)
	end
end

slot0.AddHeroInfoModify = function(slot0, slot1)
	slot0._heroInfoModifyCb = slot1
end

slot0.AddLongPress = function(slot0, slot1)
	slot0._longPressCb = slot1
end

slot0.AddClick = function(slot0, slot1)
	slot0._click = slot1
end

slot0.AddBeginDrag = function(slot0, slot1)
	slot0._beginDrag = slot1
end

slot0.AddEndDrag = function(slot0, slot1)
	slot0._endDrag = slot1
end

slot0.AddCheckBeginDrag = function(slot0, slot1)
	slot0._checkBeginDrag = slot1
end

slot0.AddShiftOnly = function(slot0, slot1)
	slot0._shiftOnly = slot1
end

slot0.AddRemoveShip = function(slot0, slot1)
	slot0._removeShip = slot1
end

slot0.AddCheckRemove = function(slot0, slot1)
	slot0._checkRemove = slot1
end

slot0.AddCheckSwitch = function(slot0, slot1)
	slot0._checkSwitch = slot1
end

slot0.AddSwitchToDisplayMode = function(slot0, slot1)
	slot0._switchToDisplayModeHandler = slot1
end

slot0.AddSwitchToShiftMode = function(slot0, slot1)
	slot0._switchToShiftModeHandler = slot1
end

slot0.AddSwitchToPreviewMode = function(slot0, slot1)
	slot0._swtichToPreviewModeHandler = slot1
end

slot0.AddGridTipClick = function(slot0, slot1)
	slot0._gridTipClick = slot1
end

slot0.AddLoadComplete = function(slot0, slot1)
	slot0._loadComplete = slot1
end

slot0.GenCharInfo = function(slot0, slot1, slot2)
	return {
		heroInfoTF = slot1,
		spineRole = slot2
	}
end

slot0.ClearHeroContainer = function(slot0)
	if slot0._characterList then
		slot0:RecycleCharacterList(slot0._currentFleetVO:getTeamByName(TeamType.Main), slot0._characterList[TeamType.Main])
		slot0:RecycleCharacterList(slot0._currentFleetVO:getTeamByName(TeamType.Vanguard), slot0._characterList[TeamType.Vanguard])
		slot0:RecycleCharacterList(slot0._currentFleetVO:getTeamByName(TeamType.Submarine), slot0._characterList[TeamType.Submarine])
	end

	removeAllChildren(slot0._heroContainer)
end

slot0.LoadAllCharacter = function(slot0_1)
	local slot3, slot4, slot5, slot1_1, slot2_1
	slot0_1:ClearHeroContainer()

	slot0_1._characterList = {
		[TeamType.Vanguard] = {},
		[TeamType.Main] = {},
		[TeamType.Submarine] = {}
	}

	slot1_1 = function(slot0_2, slot1, slot2_2, slot3)
		local slot6, slot8, slot9, slot4_2, slot5_2, slot7_2, slot10_2
		if slot0_1._exited then
			return
		end

		slot4_2 = slot0_1._shipVOs[slot1]
		slot5_2 = tf(Instantiate(slot0_1._heroInfoTpl))

		slot5_2:SetParent(slot0_1._heroContainer, false)
		SetActive(slot5_2, true)
		slot0_2:SetParent(slot5_2)
		slot0_2:SetRaycastTarget(false)
		slot0_2:SetLocalScale(Vector3(0.8, 0.8, 1))
		slot0_2:SetLayer(Layer.UI)
		slot0_2:SetAsFirstSibling()

		if slot0_1._heroInfoModifyCb ~= nil then
			slot0_1._heroInfoModifyCb(slot5_2, slot4_2, slot0_2)
		end

		slot6 = slot0_1:GenCharInfo(slot5_2, slot0_2)
		slot7_2 = slot0_1._characterList[slot2_2]
		slot7_2[slot3] = slot6
		slot8, slot9, slot10_2 = slot0_2:CreateInterface()
		slot0_1._eventTriggers[slot10_2] = true

		pg.DelegateInfo.Add(slot0_1, slot9.onLongPressed)

		slot9.longPressThreshold = 1

		slot9.onLongPressed:RemoveAllListeners()
		slot9.onLongPressed:AddListener(function ()
			if slot0_1._longPressCb ~= nil then
				slot0_1._longPressCb(slot5_2, slot4_2, slot0_1._currentFleetVO, slot2_2)
			end
		end)
		pg.DelegateInfo.Add(slot0_1, slot8.onModelClick)
		slot8.onModelClick:AddListener(function ()
			if slot0_1._click ~= nil then
				slot0_1._click(slot4_2, slot2_2, slot0_1._currentFleetVO)
			end
		end)
		slot10_2:AddBeginDragFunc(function ()
			if slot0_1._modelDrag then
				return
			end

			if slot0_1._checkBeginDrag and not slot0_1._checkBeginDrag(slot4_2, slot2_2, slot0_1._currentFleetVO) then
				return
			end

			slot0_1._modelDrag = slot0_2:GetRootModel()
			slot0_1._currentDragDelegate = slot10_2

			LeanTween.cancel(slot0_1._modelDrag)
			slot5_2:SetAsLastSibling()
			slot0_1:SwitchToShiftMode(slot5_2, slot2_2)
			slot0_2:SetAction("tuozhuai")

			if slot0_1._beginDrag then
				slot0_1._beginDrag(slot5_2)
			end

			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_HOME_DRAG)
		end)
		slot10_2:AddDragFunc(function (slot0, slot1)
			if slot0_1._modelDrag ~= slot0_2:GetRootModel() then
				return
			end

			slot5_2.localPosition = Vector3(slot1.position.x * slot0_1._widthRate - slot0_1._halfWidth - slot0_1._offset.x, slot1.position.y * slot0_1._heightRate - slot0_1._halfHeight - slot0_1._offset.y, -22)
		end)
		slot10_2:AddDragEndFunc(function (slot0, slot1)
			local slot3, slot4, slot5, slot6
			if slot0_1._modelDrag ~= slot0_2:GetRootModel() then
				return
			end

			slot0_1._modelDrag = false
			slot0_1._forceDropCharacter = nil
			slot0_1._currentDragDelegate = nil

			slot0_2:SetAction("stand")

			slot3 = function()
				slot0_1:SwitchToDisplayMode()
				slot0_1:SortSiblingIndex()

				if slot0_1._shiftOnly ~= nil then
					slot0_1._shiftOnly(slot0_1._currentFleetVO)
				end
			end

			if slot0_1._forceDropCharacter then
				slot3()

				return
			end

			slot4 = function()
				for slot3, slot4 in ipairs(slot7_2) do
					if slot4.heroInfoTF == slot5_2 then
						slot4.spineRole:Dispose()
						slot5_2.gameObject:Destroy()
						table.remove(slot7_2, slot3)

						break
					end
				end

				slot0_1:SwitchToDisplayMode()
				slot0_1:SortSiblingIndex()

				if slot0_1._removeShip ~= nil then
					slot0_1._removeShip(slot4_2, slot0_1._currentFleetVO)
				end
			end

			slot5, slot6 = slot0_1:GetShipPos(slot0_1._currentFleetVO, slot4_2)

			if slot1.position.x < UnityEngine.Screen.width * 0.15 or slot1.position.x > UnityEngine.Screen.width * 0.87 or slot1.position.y < UnityEngine.Screen.height * 0.18 or slot1.position.y > UnityEngine.Screen.height * 0.7 then
				if slot0_1._checkRemove ~= nil then
					slot0_1._checkRemove(slot3, slot4, slot4_2, slot0_1._currentFleetVO, slot6)
				end
			else
				slot3()
			end

			if slot0_1._endDrag ~= nil then
				slot0_1._endDrag(slot5_2)
			end

			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_HOME_PUT)
		end)
		slot0_1:SetCharacterPos(slot2_2, slot3, slot6)
	end

	slot2_1 = {}

	slot3 = function(slot0, slot1_2)
		for slot5_2, slot6_2 in ipairs(slot0) do
			table.insert(slot2_1, function (slot0_3)
				local slot1_3
				slot1_3 = SpineRole.New(slot0_1._shipVOs[slot6_2])

				slot1_3:Load(function ()
					slot1_1(slot1_3, slot6_2, slot1_2, slot5_2)
					slot0_3()
				end, nil, slot1_3.ORBIT_KEY_UI)
			end)
		end
	end

	slot4 = slot0_1._currentFleetVO:getFleetType()

	if slot4 == FleetType.Normal then
		slot3(slot0_1._currentFleetVO:getTeamByName(TeamType.Vanguard), TeamType.Vanguard)
		slot3(slot0_1._currentFleetVO:getTeamByName(TeamType.Main), TeamType.Main)
	elseif slot4 == FleetType.Submarine then
		slot3(slot0_1._currentFleetVO:getTeamByName(TeamType.Submarine), TeamType.Submarine)
	end

	slot5 = pg.UIMgr.GetInstance()

	slot5:LoadingOn()
	parallelAsync(slot2_1, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()

		if slot0_1._exited then
			return
		end

		slot0_1:SortSiblingIndex()

		if slot0_1._loadComplete then
			slot0_1._loadComplete()
		end
	end)
end

slot0.GetShipPos = function(slot0, slot1, slot2)
	local slot3
	if not slot2 then
		return
	end

	slot3 = slot2:getTeamType()

	return table.indexof(slot1:getTeamByName(slot3), slot2.id) or -1, slot3
end

slot0.SetAllCharacterPos = function(slot0_1)
	_.each({
		TeamType.Main,
		TeamType.Vanguard,
		TeamType.Submarine
	}, function (slot0)
		for slot4, slot5 in ipairs(slot0_1._characterList[slot0]) do
			slot0_1:SetCharacterPos(slot0, slot4, slot5)
		end
	end)
end

slot0.SetCharacterPos = function(slot0, slot1, slot2, slot3)
	assert(slot0._gridTFs[slot1], "没有找到编队显示对象_teamType:" .. tostring(slot1))

	slot5 = slot3.spineRole
	slot6 = slot5:GetRootModel()
	slot7 = slot0._gridTFs[slot1][slot2]
	slot8 = slot7.localPosition

	LeanTween.cancel(slot6)

	slot3.heroInfoTF.localPosition = Vector3(slot8.x, slot8.y, -15 + slot8.z + slot2)
	slot6.transform.localPosition = Vector3(0, 20, 0)

	LeanTween.moveY(rtf(slot6), 0, 0.5):setDelay(0.5)
	SetActive(slot7:Find("shadow"), true)
	slot5:SetAction("stand")
	slot5:resumeRole()
end

slot0.ResetGrid = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot5, slot6
	if not slot0_1._gridTFs[slot1_1] then
		return
	end

	slot3 = slot0_1._currentFleetVO:getTeamByName(slot1_1)

	assert(slot3, slot1_1)

	slot4 = slot0_1._gridTFs[slot1_1]

	for slot8, slot9 in ipairs(slot4) do
		SetActive(slot9:Find("shadow"), false)
		SetActive(slot9:Find("tip"), false)
	end

	if slot1_1 == TeamType.Main and #slot0_1._currentFleetVO:getTeamByName(TeamType.Vanguard) == 0 then
		return
	end

	slot5 = #slot3

	if slot5 < 3 then
		local slot7_1
		slot6 = slot4[slot5 + 1]
		slot7_1 = slot6:Find("tip")
		slot7_1:GetComponent("Button").enabled = true

		onButton(slot0_1, slot7_1, function ()
			if slot0_1._gridTipClick then
				slot0_1._gridTipClick(slot1_1, slot0_1._currentFleetVO)
			end
		end, SFX_PANEL)

		slot7_1.localScale = Vector3(0, 0, 1)

		if not slot0_1._disableTip then
			SetActive(slot7_1, not slot2)
		end

		LeanTween.value(go(slot7_1), 0, 1, 1):setOnUpdate(System.Action_float(function (slot0)
			slot7_1.localScale = Vector3(slot0, slot0, 1)
		end)):setEase(LeanTweenType.easeOutBack)
	end
end

slot0.SwitchToShiftMode = function(slot0_1, slot1, slot2_1)
	local slot10, slot11, slot12, slot13, slot14, slot6_1, slot3_1
	slot6_1 = tostring(slot2_1)

	assert(slot0_1._gridTFs[slot2_1], "没有找到编队显示对象_teamType:" .. slot6_1)

	if slot0_1._switchToShiftModeHandler then
		slot0_1._switchToShiftModeHandler()
	end

	for slot6_1 = 1, 3 do
		_.each({
			TeamType.Vanguard,
			TeamType.Main,
			TeamType.Submarine
		}, function (slot0)
			if slot0_1._gridTFs[slot0] and slot0_1._gridTFs[slot0][slot6_1] then
				setActive(slot0_1._gridTFs[slot0][slot6_1]:Find("tip"), false)
			end
		end)
		setActive(slot0_1._gridTFs[slot2_1][slot6_1]:Find("shadow"), false)
	end

	slot3_1 = slot0_1._characterList[slot2_1]

	for slot7, slot8 in ipairs(slot3_1) do
		local slot9_1
		slot9_1 = slot8.heroInfoTF
		slot10 = slot8.spineRole
		slot11 = slot10:GetRootModel()

		if slot9_1 ~= slot1 then
			LeanTween.moveY(rtf(slot11), slot11.transform.localPosition.y + 20, 0.5)

			slot12, slot13, slot14 = slot10:GetInterface()
			slot0_1._eventTriggers[slot14] = true

			slot14:AddPointEnterFunc(function ()
				for slot3_2, slot4 in ipairs(slot3_1) do
					if slot4.heroInfoTF == slot9_1 then
						seriesAsync({
							function (slot0)
								if not slot0_1._checkSwitch then
									return slot0()
								end

								slot0_1._checkSwitch(slot0, slot0_1._shiftIndex, slot3_2, slot0_1._currentFleetVO, slot2_1)
							end,
							function (slot0)
								slot0_1:Shift(slot0_1._shiftIndex, slot3_2, slot2_1)
							end
						})

						break
					end
				end
			end)
		else
			slot0_1._shiftIndex = slot7

			slot10:DisableInterface()
		end

		slot10:SetAction("normal")
	end
end

slot0.SwitchToDisplayMode = function(slot0_1)
	local slot1
	if slot0_1._switchToDisplayModeHandler then
		slot0_1._switchToDisplayModeHandler()
	end

	slot1 = function(slot0)
		local slot6, slot7, slot8, slot9, slot10, slot11
		for slot4, slot5 in ipairs(slot0) do
			slot6 = slot5.heroInfoTF
			slot7 = slot5.spineRole
			slot8 = slot7:GetRootModel()
			slot9, slot10, slot11 = slot7:GetInterface()

			if slot11 then
				slot0_1._eventTriggers[slot11] = true

				if slot11 then
					slot11:RemovePointEnterFunc()
				end
			end
		end
	end

	slot0_1:TurnOffPreviewMode()
	slot1(slot0_1._characterList[TeamType.Vanguard])
	slot1(slot0_1._characterList[TeamType.Main])
	slot1(slot0_1._characterList[TeamType.Submarine])

	slot0_1._shiftIndex = nil
end

slot0.SwitchToPreviewMode = function(slot0)
	if slot0._swtichToPreviewModeHandler then
		slot0._swtichToPreviewModeHandler()
	end

	slot0:ResetGrid(TeamType.Vanguard, true)
	slot0:ResetGrid(TeamType.Main, true)
	slot0:ResetGrid(TeamType.Submarine, true)
	slot0:SetAllCharacterPos()
	slot0:SetEnableForSpineInterface(false)
end

slot0.TurnOffPreviewMode = function(slot0)
	slot0:ResetGrid(TeamType.Vanguard)
	slot0:ResetGrid(TeamType.Main)
	slot0:ResetGrid(TeamType.Submarine)
	slot0:SetAllCharacterPos()
	slot0:SetEnableForSpineInterface(true)
end

slot0.SetEnableForSpineInterface = function(slot0_1, slot1_1)
	_.each({
		TeamType.Main,
		TeamType.Vanguard,
		TeamType.Submarine
	}, function (slot0)
		for slot4, slot5 in ipairs(slot0_1._characterList[slot0]) do
			if slot1_1 then
				slot5.spineRole:EnableInterface()
			else
				slot5.spineRole:DisableInterface()
			end
		end
	end)
end

slot0.Shift = function(slot0, slot1, slot2, slot3)
	local slot8, slot13
	assert(slot0._gridTFs[slot3], "没有找到编队显示对象_teamType:" .. tostring(slot3))

	slot4 = slot0._characterList[slot3]
	slot6 = slot4[slot2]
	slot8 = slot6.spineRole:GetRootModel()
	slot10 = slot0._gridTFs[slot3][slot1].localPosition
	slot6.heroInfoTF.localPosition = Vector3(slot10.x, slot10.y + 20, -15 + slot10.z + slot1)

	LeanTween.cancel(slot8)

	slot13 = slot4[slot2]
	slot4[slot2] = slot4[slot1]
	slot4[slot1] = slot13

	slot0._currentFleetVO:switchShip(slot3, slot1, slot2, slot4[slot1].spineRole.ship.id, slot4[slot2].spineRole.ship.id)

	slot0._shiftIndex = slot2
end

slot0.SortSiblingIndex = function(slot0)
	local slot1, slot3, slot4, slot8
	slot1 = 0

	for slot6, slot7 in ipairs({
		2,
		1,
		3
	}) do
		slot8 = slot0._characterList[TeamType.Main][slot7]

		if slot8 then
			tf(slot8.heroInfoTF):SetSiblingIndex(slot1)

			slot1 = slot1 + 1
		end
	end

	slot3 = 3

	while slot3 > 0 do
		slot4 = slot0._characterList[TeamType.Vanguard][slot3]

		if slot4 then
			tf(slot4.heroInfoTF):SetSiblingIndex(slot1)

			slot1 = slot1 + 1
		end

		slot3 = slot3 - 1
	end

	slot3 = 3

	while slot3 > 0 do
		slot4 = slot0._characterList[TeamType.Submarine][slot3]

		if slot4 then
			tf(slot4.heroInfoTF):SetSiblingIndex(slot1)

			slot1 = slot1 + 1
		end

		slot3 = slot3 - 1
	end
end

slot0.UpdateGridVisibility = function(slot0)
	local slot1_1
	slot1_1 = slot0._currentFleetVO
	slot1_1 = slot1_1:getFleetType()

	_.each(slot0._gridTFs[TeamType.Main], function (slot0)
		setActive(slot0, slot1_1 == FleetType.Normal)
	end)
	_.each(slot0._gridTFs[TeamType.Vanguard], function (slot0)
		setActive(slot0, slot1_1 == FleetType.Normal)
	end)
	_.each(slot0._gridTFs[TeamType.Submarine], function (slot0)
		setActive(slot0, slot1_1 == FleetType.Submarine)
	end)
end

slot0.RecycleCharacterList = function(slot0, slot1, slot2)
	local slot8
	for slot6, slot7 in ipairs(slot1) do
		slot8 = slot2[slot6]

		if slot8 then
			slot8.spineRole:Dispose()

			slot2[slot6] = nil
		end
	end
end

slot0.Destroy = function(slot0)
	slot0._exited = true

	slot0:RecycleCharacterList(slot0._currentFleetVO:getTeamByName(TeamType.Main), slot0._characterList[TeamType.Main])
	slot0:RecycleCharacterList(slot0._currentFleetVO:getTeamByName(TeamType.Vanguard), slot0._characterList[TeamType.Vanguard])
	slot0:RecycleCharacterList(slot0._currentFleetVO:getTeamByName(TeamType.Submarine), slot0._characterList[TeamType.Submarine])

	if slot0._eventTriggers then
		for slot4, slot5 in pairs(slot0._eventTriggers) do
			ClearEventTrigger(slot4)
		end

		slot0._eventTriggers = nil
	end

	pg.DelegateInfo.Dispose(slot0)
end

return slot0
