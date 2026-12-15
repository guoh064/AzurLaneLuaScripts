local slot0_0
slot0_0 = class("SortGameScene")
slot0_0.GET_SCORE = "SortGameScene:get_score"
slot0_0.REMOVE_ITEM = "SortGameScene:remove_item"

slot0_0.Ctor = function(slot0_1, slot1, slot2, slot3)
	slot0_1._tf = slot1
	slot0_1._event = slot2
	slot0_1._gameVo = slot3
	slot0_1._sceneMask = findTF(slot0_1._tf, "sceneMask")
	slot0_1._sceneContainer = findTF(slot0_1._tf, "sceneMask/sceneContainer")

	slot0_1._eventCallback = function(slot0, slot1, slot2)
		slot0_1:onEventHandle(slot0, slot1, slot2)
	end

	slot0_1._sortGameRunningData = SortGameRunningData.New()
	slot0_1._gridController = SortGameGridController.New(findTF(slot0_1._sceneContainer, "scene/content"), slot0_1._event, slot0_1._sortGameRunningData)

	slot0_1:ShowContainer(false)
end

slot0_0.onEventHandle = function(slot0, slot1, slot2, slot3)
	if slot1 == slot0_0.GET_SCORE then
		slot0._event:emit(SimpleMGEvent.ADD_SCORE, {
			num = slot2
		})
	end
end

slot0_0.ShowContainer = function(slot0, slot1)
	setActive(slot0._sceneMask, slot1)
end

slot0_0.Prepare = function(slot0)
	slot0._sortGameRunningData:SetChapterData(SortGameConst.chapter_data[slot0._gameVo:GetGameRound()])
	slot0._gridController:Prepare()
	slot0._event:emit(SortGameView.UPDATE_PLAYER, slot0._sortGameRunningData:GetPlayerPrefab())
end

slot0_0.Start = function(slot0)
	slot0:ShowContainer(true)
	slot0._gridController:Start()

	slot0._gameTimeSpeak = false
end

slot0_0.Step = function(slot0)
	local slot2
	slot1 = slot0._gameVo:GetDeltaTime()
	slot2 = slot0._gameVo:GetTimeInteger()

	if slot2 <= SortGameConst.last_speak_time and not slot0._gameTimeSpeak then
		slot0._event:emit(SortGameView.PLAYER_SPEAK, slot0._sortGameRunningData:GetSpeakData(SortGameConst.sort_conifg_type_time))

		slot0._gameTimeSpeak = true
	end

	slot0._gridController:Step(slot1, slot2)
end

slot0_0.Clear = function(slot0)
	slot0._gridController:Clear()
end

slot0_0.Stop = function(slot0)
	slot0._gridController:Stop()
end

slot0_0.Resume = function(slot0)
	slot0._gridController:Resume()
end

slot0_0.Dispose = function(slot0)
	slot0._sortGameRunningData:Dispose()

	slot0._sortGameRunningData = nil

	slot0._gridController:Dispose()
end

return slot0_0
