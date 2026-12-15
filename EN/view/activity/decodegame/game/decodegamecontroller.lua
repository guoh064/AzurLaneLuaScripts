slot0 = class("DecodeGameController")

slot0.Ctor = function(slot0, slot1)
	slot0.model = DecodeGameModel.New(slot0)
	slot0.view = DecodeGameView.New(slot0)
end

slot0.SetCallback = function(slot0, slot1, slot2, slot3)
	slot0.exitCallBack = slot1
	slot0.saveDataCallback = slot2
	slot0.successCallback = slot3
end

slot0.SetUp = function(slot0_1, slot1_1)
	seriesAsync({
		function (slot0)
			slot0_1.isIniting = true

			slot0_1.model:SetData(slot1_1)
			slot0_1:UpdateProgress()
			slot0_1.view:UpdateCanUseCnt(slot0_1.model.canUseCnt)
			slot0_1:SwitchMap(slot0_1.model.map.id, slot0())
		end,
		function (slot0)
			slot0_1:PlayVoice(DecodeGameConst.OPEN_DOOR_VOICE)
			slot0_1.view:DoEnterAnim(slot0)
		end,
		function (slot0)
			pg.NewStoryMgr.GetInstance():Play(DecodeGameConst.STORYID, slot0)
		end,
		function (slot0)
			slot0_1.view:ShowHelper(1, slot0)
		end,
		function (slot0)
			slot0_1.isIniting = nil

			slot0_1:ShowTip()
			slot0_1.view:Inited(slot0_1.model.isFinished)
		end
	})
end

slot0.ShowTip = function(slot0)
	local slot1
	slot1 = slot0.model:GetUnlockMapCnt()
	slot2 = nil

	if slot0.model.isFinished then
		slot2 = 0
	elseif slot1 < DecodeGameConst.MAX_MAP_COUNT and slot0.model.canUseCnt <= 0 then
		slot2 = 1
	elseif slot1 < DecodeGameConst.MAX_MAP_COUNT and slot0.model.canUseCnt > 0 then
		slot2 = 2
	elseif not slot0.isInDecodeMap and not slot0.isInComparison and slot1 == DecodeGameConst.MAX_MAP_COUNT then
		slot2 = 3
	elseif slot0.isInDecodeMap and not slot0.isInComparison and slot1 == DecodeGameConst.MAX_MAP_COUNT then
		slot2 = 4
	elseif slot0.isInDecodeMap and slot0.isInComparison and slot1 == DecodeGameConst.MAX_MAP_COUNT then
		slot2 = 5
	end

	slot0.view:ShowTip(slot2)
end

slot0.UpdateProgress = function(slot0, slot1)
	slot2 = slot0.model:GetUnlockedCnt()
	slot3 = slot0.model:GetUnlockMapCnt()
	slot4, slot5 = slot0.model:GetPassWordProgress()
	slot1 = slot1 or function ()
	end

	if slot5 > (slot0.finishCnt or 0) and slot5 ~= #slot4 then
		slot0.finishCnt = slot5

		slot0:PlayVoice(DecodeGameConst.INCREASE_PASSWORD_PROGRESS_VOICE)
	end

	slot0.view:UpdateProgress(slot2, slot3, slot4, slot1)
end

slot0.SwitchMap = function(slot0_1, slot1_1, slot2)
	if slot0_1.inSwitching then
		return
	end

	if slot0_1.mapId ~= slot1_1 then
		local slot3_1
		slot3_1 = function(slot0)
			parallelAsync({
				function (slot0)
					if not slot0_1.isInDecodeMap then
						slot0_1.view:OnSwitchMap(slot0)
					else
						slot0()
					end
				end,
				function (slot0)
					if not slot0_1.mapId then
						slot0()

						return
					end

					slot0_1.model:ExitMap()
					slot0_1.view:OnExitMap(slot0_1.mapId, slot0_1.isInDecodeMap, slot0)
				end,
				function (slot0)
					slot0_1.mapId = nil

					slot0_1.model:SwitchMap(slot1_1)
					slot0_1.view:UpdateMap(slot0_1.model.map)
					slot0_1.view:OnEnterMap(slot1_1, slot0_1.isInDecodeMap, slot0)
				end
			}, slot0)
		end

		seriesAsync({
			function (slot0)
				if not slot0_1.isIniting then
					slot0_1:PlayVoice(DecodeGameConst.SWITCH_MAP_VOCIE)
				end

				slot0_1.inSwitching = true

				slot3_1(slot0)
			end,
			function (slot0)
				slot0_1.mapId = slot1_1

				if not slot0_1.isInDecodeMap then
					slot0()

					return
				end

				slot0_1.isInComparison = true

				slot0_1:PlayVoice(DecodeGameConst.SCAN_MAP_VOICE)
				slot0_1.view:OnDecodeMap(slot0_1.model.map, slot0)
			end,
			function (slot0)
				slot0_1.inSwitching = nil

				if slot0_1.isInDecodeMap then
					slot0_1:ShowTip()
					slot0_1.view:ShowHelper(3, slot0)
				else
					slot0()
				end
			end
		}, slot2)
	end
end

slot0.Unlock = function(slot0, slot1)
	if slot0.inSwitching then
		return
	end

	if slot0.isInDecodeMap then
		slot0:EnterPassWord(slot1)
	else
		slot0:UnlockMapItem(slot1)
	end
end

slot0.EnterPassWord = function(slot0_1, slot1)
	local slot4
	if not slot0_1.model:IsMapKey(slot1) then
		return
	end

	if slot0_1.model:IsUsedMapKey(slot1) then
		return
	end

	if slot0_1.model:CheckIndex(slot1) then
		slot0_1.model:InsertMapKey(slot1)
		slot0_1.view:OnRightCode(slot1, slot0_1.model:GetMapKeyStr(slot1), slot0_1.model:GetCurrMapKeyIndex(slot1))

		if slot0_1.model:IsSuccess() then
			slot4 = slot0_1.model

			slot4:Finish()
			slot0_1:PlayVoice(DecodeGameConst.GET_AWARD_DONE_VOICE)

			slot4 = slot0_1.view

			slot4:OnSuccess(function ()
				pg.NewStoryMgr.GetInstance():Play(DecodeGameConst.LAST_STORYID)

				if slot0_1.successCallback then
					slot0_1.successCallback()
				end
			end)
		else
			slot0_1:PlayVoice(DecodeGameConst.PASSWORD_IS_RIGHT_VOICE)
		end

		slot0_1:UpdateProgress()
	else
		slot0_1:PlayVoice(DecodeGameConst.PASSWORD_IS_FALSE_VOICE)
		slot0_1.view:OnFalseCode(slot1)
	end
end

slot0.UnlockMapItem = function(slot0_1, slot1_1)
	if slot0_1.model.canUseCnt > 0 and not slot0_1.model:IsUnlock(slot1_1) then
		seriesAsync({
			function (slot0)
				slot0_1.inSwitching = true

				slot0_1.model:UnlockMapItem(slot1_1)
				slot0_1.view:UnlockMapItem(slot1_1, slot0)
			end,
			function (slot0)
				slot0_1:PlayStory(slot0)
			end,
			function (slot0)
				slot0_1.view:UpdateCanUseCnt(slot0_1.model.canUseCnt)

				if slot0_1.model:IsUnlockMap(slot0_1.model.map.id) then
					slot0_1:RepairMap()
				else
					slot0_1:PlayVoice(DecodeGameConst.INCREASE_PROGRESS_VOICE)
					slot0_1:UpdateProgress()

					if slot0_1.saveDataCallback then
						slot0_1.saveDataCallback()
					end

					slot0_1.inSwitching = nil
				end

				slot0_1:ShowTip()
				slot0()
			end
		})
	end
end

slot0.PlayStory = function(slot0, slot1)
	local slot3
	slot3 = DecodeGameConst.UNLOCK_STORYID[slot0.model:GetUnlockedCnt()]

	if slot3 then
		pg.NewStoryMgr.GetInstance():Play(slot3, slot1)
	else
		slot1()
	end
end

slot0.RepairMap = function(slot0_1)
	seriesAsync({
		function (slot0)
			slot0_1.model:OnRepairMap()
			slot0_1.view:OnMapRepairing(slot0)
		end,
		function (slot0)
			if slot0_1.saveDataCallback then
				slot0_1.saveDataCallback(slot0)
			else
				slot0()
			end
		end,
		function (slot0)
			slot0_1:PlayVoice(DecodeGameConst.INCREASE_PROGRESS_VOICE)
			slot0_1.view:UpdateMap(slot0_1.model.map)
			slot0_1:UpdateProgress(slot0)
		end,
		function (slot0)
			if slot0_1.model:GetUnlockMapCnt() == DecodeGameConst.MAX_MAP_COUNT then
				slot0_1.view:ShowHelper(2, slot0)
			end

			slot0_1.inSwitching = nil
		end
	})
end

slot0.CanSwitch = function(slot0)
	return not slot0.inSwitching
end

slot0.SwitchToDecodeMap = function(slot0, slot1)
	if slot0.inSwitching then
		return
	end

	if slot1 then
		slot0:EnterDecodeMap()
	else
		slot0:ExitDeCodeMap()
	end
end

slot0.ExitDeCodeMap = function(slot0_1)
	slot0_1.isFirstSwitch = false

	seriesAsync({
		function (slot0)
			slot0_1:PlayVoice(DecodeGameConst.PRESS_UP_PASSWORDBTN)

			slot0_1.finishCnt = 0
			slot0_1.isInComparison = nil
			slot0_1.inSwitching = true

			slot0_1.view:OnEnterNormalMapBefore(slot0)
		end,
		function (slot0)
			parallelAsync({
				function (slot0)
					slot0_1.view:OnEnterNormalMap(slot0_1.model.map, slot0)
				end,
				function (slot0)
					slot0_1.mapId = slot0_1.model.map.id

					slot0_1.view:OnEnterMap(slot0_1.mapId, false, slot0)
				end
			}, slot0)
		end,
		function ()
			slot0_1.model:ClearMapKeys()
			slot0_1:UpdateProgress()

			slot0_1.isInDecodeMap = nil
			slot0_1.inSwitching = nil

			slot0_1:ShowTip()
		end
	})
end

slot0.EnterDecodeMap = function(slot0_1)
	slot0_1.isInDecodeMap = true
	slot0_1.isFirstSwitch = true

	seriesAsync({
		function (slot0)
			local slot1
			slot1 = slot0_1

			slot1:PlayVoice(DecodeGameConst.PRESS_DOWN_PASSWORDBTN)

			slot0_1.inSwitching = true

			parallelAsync({
				function (slot0)
					slot0_1.view:OnEnterDecodeMapBefore(slot0)
				end,
				function (slot0)
					slot0_1.view:OnExitMap(slot0_1.mapId, true, slot0)
				end
			}, slot0)
		end,
		function (slot0)
			slot0_1.mapId = nil

			slot0_1.view:OnEnterDecodeMap(slot0_1.model:GetMapKeyStrs(), slot0)
		end,
		function (slot0)
			slot0_1:ShowTip()

			slot0_1.inSwitching = nil
		end
	})
end

slot0.ExitGame = function(slot0)
	if slot0.inSwitching then
		return
	end

	if slot0.exitCallBack then
		slot0.exitCallBack()
	end
end

slot0.PlayVoice = function(slot0, slot1)
	if slot1 and slot1 ~= "" then
		slot0.view:PlayVoice(slot1)
	end
end

slot0.GetSaveData = function(slot0)
	return slot0.model.unlocks
end

slot0.Dispose = function(slot0)
	slot0.model:Dispose()
	slot0.view:Dispose()
end

return slot0
