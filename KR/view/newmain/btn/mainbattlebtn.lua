slot0 = class("MainBattleBtn", import(".MainBaseBtn"))

slot0.OnClick = function(slot0)
	local slot2, slot7, slot8
	getProxy(ChapterAutoProxy):MarkBattleExpiredTip()

	slot2 = getProxy(ChapterProxy):getActiveChapter()
	slot7 = {}
	slot8 = slot2 and slot2.id
	slot7.chapterId = slot8
	slot7.mapIdx = slot2 and slot2:getConfig("map")

	slot0:emit(NewMainMediator.GO_SCENE, SCENE.LEVEL, slot7)
end

slot0.Flush = function(slot0, slot1)
	SetActive(slot0:GetTarget():Find("LevelDropUpTag"), LevelDropUpActUtil.EixstLevelDropUpAct())
end

slot0.IsFixed = function(slot0)
	return true
end

slot0.ShowOrHideBtnEffect = function(slot0, slot1)
	local slot2
	slot2 = slot0._tf:Find("FX")

	if IsNil(slot2) then
		return
	end

	setActive(slot2, slot1)
end

return slot0
