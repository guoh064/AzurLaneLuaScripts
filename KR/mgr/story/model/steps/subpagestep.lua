local slot0_0, slot1_0
slot0_0 = class("SubPageStep", import(".StoryStep"))
slot1_0 = "MonopolyCar2026SetNamePage"

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.page = slot1.name

	if slot1.type == 1 then
		slot0.page = slot1_0
	end
end

slot0_0.GetMode = function(slot0)
	return Story.MODE_SUBPAGE
end

slot0_0.GetSubPageCls = function(slot0)
	return _G[slot0.page]
end

slot0_0.ShouldShowSubPage = function(slot0)
	local slot1, slot2, slot4, slot5, slot6
	if slot0.page == slot1_0 then
		slot1 = getProxy(ActivityProxy)
		slot2 = slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_MONOPOLY)

		if not slot2 or slot2:isEnd() then
			return false
		end

		slot4 = slot1:RawGetActivityById(slot2:getConfig("config_client").link_act)
		slot5 = pg.NewStoryMgr.GetInstance()
		slot6 = slot5
		slot5 = slot5.IsReView(slot6)

		return slot4 and not slot4:isEnd() and not slot5
	else
		return true
	end
end

return slot0_0
