local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleBuffStory = class("BattleBuffStory", slot0.Battle.BattleBuffEffect)
slot0.Battle.BattleBuffStory.__name = "BattleBuffStory"
slot1_0 = slot0.Battle.BattleBuffStory

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot3 = slot0._tempData.arg_list
	slot0._storyID = slot3.story_id
	slot0._countType = slot3.countType
end

slot1_0.doOnHPRatioUpdate = function(slot0, slot1, slot2, slot3)
	pg.NewStoryMgr.GetInstance():Play(slot0._storyID)
end
