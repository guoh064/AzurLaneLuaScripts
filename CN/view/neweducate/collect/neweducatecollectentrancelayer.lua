local slot0_0
slot0_0 = class("NewEducateCollectEntranceLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "NewEducateCollectEntranceUI"
end

slot0_0.getGroupName = function(slot0)
	return "NewEducateBaseUI"
end

slot0_0.init = function(slot0_1)
	slot0_1.anim = slot0_1._tf:Find("anim_root"):GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1._tf:Find("anim_root"):GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot0_1.contentTF = slot0_1._tf:Find("anim_root/content")
	slot0_1.contentTF.offsetMin = Vector2(slot0_1.contextData.isSelect and 208 or 0, 0)
	slot0_1.contentTF.offsetMax = Vector2(0, 0)
	slot0_1.memoryBtn = slot0_1.contentTF:Find("memory_btn")
	slot0_1.polaroidBtn = slot0_1.contentTF:Find("polaroid_btn")
	slot0_1.polaroidBtn2 = slot0_1.contentTF:Find("polaroid_btn2")
	slot0_1.buffBtn = slot0_1.contentTF:Find("buff_btn")
	slot0_1.endingBtn = slot0_1.contentTF:Find("ending_btn")
	slot0_1.reviewBtn = slot0_1.contentTF:Find("review_btn")
	slot0_1.leftTF = slot0_1._tf:Find("anim_root/left")
	slot0_1.togglesTF = slot0_1.leftTF:Find("toggles")
	slot0_1.ids = {
		0
	}
	slot0_1.ids = table.mergeArray(slot0_1.ids, pg.child2_data.all)
	slot0_1.toggleList = UIItemList.New(slot0_1.togglesTF, slot0_1.togglesTF:Find("tpl"))

	setText(slot0_1._tf:Find("anim_root/closeText"), i18n("world_collection_back"))
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:BlurPanel(slot0_1._tf)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:_close()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.memoryBtn, function ()
		if slot0_1.contextData.id == 0 then
			slot0_1:emit(NewEducateCollectEntranceMediator.GO_SUBLAYER, Context.New({
				mediator = EducateCollectMediatorTemplate,
				viewComponent = EducateMemoryLayer
			}))
		else
			slot0_1:emit(NewEducateCollectEntranceMediator.GO_SUBLAYER, Context.New({
				mediator = NewEducateCollectMediatorTemplate,
				viewComponent = NewEducateMemoryLayer,
				data = {
					permanentData = slot0_1.permanentData
				}
			}))
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.polaroidBtn, function ()
		if slot0_1.contextData.id == 0 then
			slot0_1:emit(NewEducateCollectEntranceMediator.GO_SUBLAYER, Context.New({
				mediator = EducateCollectMediatorTemplate,
				viewComponent = EducatePolaroidLayer
			}))
			setActive(slot0_1.polaroidBtn:Find("new"), false)
		else
			slot0_1:emit(NewEducateCollectEntranceMediator.GO_SUBLAYER, Context.New({
				mediator = NewEducateCollectMediatorTemplate,
				viewComponent = NewEducatePolaroidLayer,
				data = {
					permanentData = slot0_1.permanentData
				}
			}))
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.polaroidBtn2, function ()
		slot0_1:emit(NewEducateCollectEntranceMediator.GO_SUBLAYER, Context.New({
			mediator = NewEducateCollectMediatorTemplate,
			viewComponent = NewEducatePolaroidLayer,
			data = {
				permanentData = slot0_1.permanentData
			}
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.endingBtn:Find("unlock"), function ()
		if slot0_1.contextData.id == 0 then
			if isActive(slot0_1.endingBtn:Find("lock")) then
				return
			end

			slot0_1:emit(NewEducateCollectEntranceMediator.GO_SUBLAYER, Context.New({
				mediator = EducateCollectMediatorTemplate,
				viewComponent = EducateEndingLayer
			}))
		else
			slot0_1:emit(NewEducateCollectEntranceMediator.GO_SUBLAYER, Context.New({
				mediator = NewEducateCollectMediatorTemplate,
				viewComponent = NewEducateEndingLayer,
				data = {
					permanentData = slot0_1.permanentData
				}
			}))
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.reviewBtn, function ()
		if slot0_1.contextData.id == 0 then
			slot0_1:emit(slot0_0.ON_CLOSE)
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.WORLD_COLLECTION, {
				page = WorldMediaCollectionScene.PAGE_MEMORTY,
				memoryGroup = EducateConst.REVIEW_GROUP_ID
			})
		else
			slot0_1:emit(slot0_0.ON_CLOSE)
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.WORLD_COLLECTION, {
				page = WorldMediaCollectionScene.PAGE_MEMORTY,
				memoryGroup = pg.child2_data[slot0_1.contextData.id].memory_group
			})
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.buffBtn, function ()
		slot0_1:emit(NewEducateCollectEntranceMediator.GO_SUBLAYER, Context.New({
			mediator = NewEducateCollectMediatorTemplate,
			viewComponent = NewEducateBuffLayer,
			data = {
				permanentData = slot0_1.permanentData
			}
		}))
	end, SFX_PANEL)
	slot0_1.toggleList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			local slot3_2
			slot3_2 = slot0_1.ids[slot1 + 1]
			slot2.name = slot3_2

			LoadImageSpriteAsync("qicon/" .. (slot3_2 == 0 and "linghangyuan1_1" or pg.child2_data[slot3_2].head), "", slot2:Find("icon"))
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1.contextData.id = slot3_2

					if slot0_1.contextData.id == 0 then
						slot0_1:FlushTBView()
					else
						slot0_1:FlushView(slot0_1.contextData.id)
					end
				end
			end, SFX_PANEL)
		end
	end)
	slot0_1.toggleList:align(#slot0_1.ids)
	setActive(slot0_1.leftTF, slot0_1.contextData.isSelect)

	if slot0_1.contextData.isSelect then
		triggerToggle(slot0_1.togglesTF:Find(tostring(slot0_1.contextData.id)), true)
	else
		slot0_1:FlushView(slot0_1.contextData.id)
	end
end

slot0_0.FlushView = function(slot0, slot1)
	local slot9
	slot0.permanentData = getProxy(NewEducateProxy):GetChar(slot1):GetPermanentData()

	setText(slot0.memoryBtn:Find("Text"), #slot0.permanentData:GetUnlockMemoryIds() .. "/" .. #slot0.permanentData:GetAllMemoryIds())
	setActive(slot0.memoryBtn:Find("new"), false)

	slot4 = slot0.permanentData:IsTarotType()
	slot5 = #slot0.permanentData:GetUnlockPolaroidGroups()
	slot6 = #slot0.permanentData:GetAllPolaroidGroups()

	setText(slot0.polaroidBtn:Find("Text"), slot5 .. "/" .. slot6)
	setText(slot0.polaroidBtn2:Find("Text"), slot5 .. "/" .. slot6)
	setActive(slot0.polaroidBtn:Find("new"), false)
	setActive(slot0.polaroidBtn2:Find("new"), false)
	setActive(slot0.polaroidBtn, not slot4)
	setActive(slot0.polaroidBtn2, slot4)
	setActive(slot0.buffBtn, slot4)

	if slot4 then
		setText(slot0.buffBtn:Find("Text"), slot0.permanentData:GetAllUnlockBuffCnt() .. "/" .. slot0.permanentData:GetAllBuffCnt())
	end

	setText(slot0.endingBtn:Find("unlock/Text"), #slot0.permanentData:GetActivatedEndings() .. "/" .. #slot0.permanentData:GetAllEndingIds())

	slot9 = NewEducateConst.LOCK_ENDING
	slot9 = slot9 and slot0.permanentData:GetGameCnt()

	setActive(slot0.endingBtn:Find("unlock"), not slot9)
	setActive(slot0.endingBtn:Find("lock"), slot9)
end

slot0_0.FlushTBView = function(slot0)
	local slot3
	slot1 = getProxy(EducateProxy)
	slot3 = slot1:GetAllEndings()

	setText(slot0.memoryBtn:Find("Text"), #slot1:GetMemories() .. "/" .. #pg.child_memory.all)
	slot0:UpdateMemoryTip()

	slot5, slot6 = slot1:GetPolaroidGroupCnt()

	setText(slot0.polaroidBtn:Find("Text"), slot5 .. "/" .. slot6)
	setActive(slot0.polaroidBtn:Find("lock"), not EducateHelper.IsSystemUnlock(EducateConst.SYSTEM_POLAROID))
	setActive(slot0.polaroidBtn:Find("new"), EducateTipHelper.IsShowNewTip(EducateTipHelper.NEW_POLAROID))
	setActive(slot0.polaroidBtn, true)
	setActive(slot0.polaroidBtn2, false)
	setActive(slot0.buffBtn, false)
	setText(slot0.endingBtn:Find("unlock/Text"), #slot3 .. "/" .. #pg.child_ending.all)

	slot8 = EducateHelper.IsSystemUnlock(EducateConst.SYSTEM_ENDING) or #slot3 > 0

	setActive(slot0.endingBtn:Find("unlock"), slot8)
	setActive(slot0.endingBtn:Find("lock"), not slot8)
end

slot0_0.UpdateMemoryTip = function(slot0)
	slot3 = slot0.memoryBtn

	setActive(slot3:Find("new"), underscore.any(pg.child_memory.all, function (slot0)
		return EducateTipHelper.IsShowNewTip(EducateTipHelper.NEW_MEMORY, slot0)
	end))
end

slot0_0._close = function(slot0)
	slot0.anim:Play("anim_educate_collectentrance_out")
end

slot0_0.onBackPressed = function(slot0)
	slot0:_close()
end

slot0_0.willExit = function(slot0)
	slot0.animEvent:SetEndEvent(nil)
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0_0
