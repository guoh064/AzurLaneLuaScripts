local slot0_0
slot0_0 = class("NewWorldMediaCollectionMemoryLayer", import(".WorldMediaCollectionTemplateLayer"))

slot0_0.getUIName = function(slot0)
	return "NewWorldMediaCollectionMemoryUI"
end

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)
	assert(slot0.viewParent, "Need assign ViewParent for " .. slot0.__cname)

	slot0._top = slot0._tf:Find("Top")
	slot0.memoryMask = slot0._top:Find("StoryMask")

	setActive(slot0.memoryMask, false)

	slot0.Layer = -1
end

slot0_0.GetDetailLayer = function(slot0)
	setActive(slot0._top:Find("RoleTitle"), true)
	setActive(slot0._top:Find("HonorTitle"), false)

	if not slot0.detailUI then
		slot0.detailUI = NewWorldMediaCollectionMemoryDetailLayer.New(slot0, slot0._tf, slot0.event, slot0.contextData)

		slot0.detailUI:Load()
		slot0.detailUI:SetStoryMask(slot0.memoryMask)
	end

	return slot0.detailUI
end

slot0_0.HideDetailLayer = function(slot0)
	if not slot0.detailUI then
		return
	end

	slot0.detailUI.buffer:Hide()
end

slot0_0.CloseDetailLayer = function(slot0)
	if slot0.detailUI then
		slot0.detailUI:Destroy()

		slot0.detailUI = nil
	end
end

slot0_0.GetGroupLayer = function(slot0)
	setActive(slot0._top:Find("RoleTitle"), true)
	setActive(slot0._top:Find("HonorTitle"), false)

	if not slot0.groupUI then
		slot0.groupUI = NewWorldMediaCollectionMemoryGroupLayer.New(slot0, slot0._tf, slot0.event, slot0.contextData)

		slot0.groupUI:RegisterView(slot0)
		slot0.groupUI:Load()
	end

	return slot0.groupUI
end

slot0_0.HideGroupLayer = function(slot0)
	if not slot0.groupUI then
		return
	end

	slot0.groupUI.buffer:Hide()
end

slot0_0.CloseGroupLayer = function(slot0)
	if slot0.groupUI then
		slot0.groupUI:Destroy()

		slot0.groupUI = nil
	end
end

slot0_0.GetHallGloryLayer = function(slot0)
	setActive(slot0._top:Find("RoleTitle"), false)
	setActive(slot0._top:Find("HonorTitle"), true)

	if not slot0.HallGloryUI then
		slot0.HallGloryUI = HallGloryLayer.New(slot0, slot0._tf, slot0.event, slot0.contextData)

		slot0.HallGloryUI:SetStoryMask(slot0.memoryMask)
		slot0.HallGloryUI:Load()
	end

	return slot0.HallGloryUI
end

slot0_0.HideHallGloryLayer = function(slot0)
	if not slot0.HallGloryUI then
		return
	end

	slot0.HallGloryUI.buffer:Hide()
end

slot0_0.CloseHallGloryLayer = function(slot0)
	if slot0.HallGloryUI then
		slot0.HallGloryUI:Destroy()

		slot0.HallGloryUI = nil
	end
end

slot0_0.SwitchBetweenGroupsAndItems = function(slot0, slot1)
	if slot0.groupUI then
		slot0.groupUI.buffer:SetActive(slot1)
	end

	if slot0.detailUI then
		slot0.detailUI.buffer:SetActive(not slot1)
	end
end

slot0_0.OnSelected = function(slot0_1)
	local slot3, slot4, slot7, slot8, slot2_1
	slot0_0.super.OnSelected(slot0_1)

	slot2_1 = getProxy(ActivityProxy):getActivityById(ActivityConst.QIXI_ACTIVITY_ID)

	if slot2_1 and not slot2_1:isEnd() then
		slot4 = _.flatten(slot2_1:getConfig("config_data"))
		slot7 = getProxy(TaskProxy):getTaskById(slot4[#slot4])

		if slot7 and not slot7:isFinish() then
			slot8 = pg.NewStoryMgr.GetInstance()

			slot8:Play("HOSHO8", function ()
				slot0_1:emit(CollectionScene.ACTIVITY_OP, {
					cmd = 2,
					activity_id = slot2_1.id
				})
			end, true)
		end
	end

	slot3 = slot0_1.contextData.memoryGroup
	slot0_1.contextData.memoryGroup = nil

	if slot3 and pg.memory_group[slot3] then
		slot0_1:ShowSubMemories(pg.memory_group[slot3])
	else
		slot0_1:MemoryFilter()
		slot0_1:SwitchReddotMemory()
	end
end

slot0_0.OnReselected = function(slot0)
	slot0:Return2MemoryGroup()
end

slot0_0.OnDeselected = function(slot0)
	slot0.contextData.memoryGroup = nil

	slot0_0.super.OnDeselected(slot0)
end

slot0_0.Hide = function(slot0)
	slot0:HideDetailLayer()
	slot0:HideGroupLayer()
	slot0:HideHallGloryLayer()
	slot0_0.super.Hide(slot0)
end

slot0_0.OnBackward = function(slot0)
	return slot0:Return2MemoryGroup()
end

slot0_0.SwitchMemoryFilter = function(slot0, slot1)
	if slot1 == 1 then
		slot0.memoryFilterIndex = {
			true,
			true,
			true
		}
	else
		for slot5 in ipairs(slot0.memoryFilterIndex) do
			slot0.memoryFilterIndex[slot5] = slot1 - 1 == slot5
		end
	end
end

slot0_0.MemoryFilter = function(slot0)
	slot1 = slot0:GetGroupLayer()

	slot1.buffer:Show()
	slot1.buffer:MemoryFilter()
	slot0:HideDetailLayer()
end

slot0_0.SwitchReddotMemory = function(slot0)
	slot0:GetGroupLayer().buffer:SwitchReddotMemory()
end

slot0_0.ShowSubMemories = function(slot0, slot1, slot2, slot3)
	slot4 = slot0:GetDetailLayer()

	slot4.buffer:Show()
	slot4.buffer:ShowSubMemories(slot1, slot3)

	if not slot2 then
		slot0:HideGroupLayer()
		slot0:HideHallGloryLayer()
	end
end

slot0_0.ShowHallGloryLayer = function(slot0, slot1, slot2, slot3)
	slot0:GetHallGloryLayer().buffer:Show()

	if not slot2 then
		slot0:HideGroupLayer()
	end
end

slot0_0.Return2MemoryGroup = function(slot0)
	local slot2
	slot1 = slot0.contextData.memoryGroup
	slot2 = slot0:GetGroupLayer()

	if slot2.index == -1 then
		return
	elseif slot2.index == 1 then
		slot2.buffer:Show()
		slot2.buffer:Return2MemoryGroup()
		slot0:HideDetailLayer()
	elseif slot2.index == 2 then
		slot2.buffer:Show()
		slot2.buffer:Return2MemoryGroup()
		slot0:HideHallGloryLayer()
	end

	return true
end

slot0_0.Return2Line = function(slot0)
end

slot0_0.UpdateView = function(slot0)
	local slot1
	slot1 = nil
	slot1 = (not slot0.contextData.memoryGroup or slot0.groupUI) and slot0.detailUI

	if not slot1 then
		return
	end

	slot1.buffer:UpdateView()
end

slot0_0.WrapToStoryLine = function(slot0, slot1)
	slot2 = slot0:GetGroupLayer()

	slot2:SwitchStoryLineMode(slot2.LINE_MODE)
	slot2.storyLineView:ShowNodeDetail(slot1)
end

slot0_0.OnDestroy = function(slot0)
	slot0:CloseDetailLayer()
	slot0:CloseGroupLayer()
	slot0_0.super.OnDestroy(slot0)
end

return slot0_0
