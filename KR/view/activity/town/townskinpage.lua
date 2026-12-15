slot0 = class("TownSkinPage", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "TownSkinPageUI"
end

slot0.init = function(slot0)
	slot0.activity = getProxy(ActivityProxy):getActivityById(5535)
	slot0.story = slot0.activity:getConfig("config_client").story
	slot0.storyStateDic = {}

	slot0:ShowMask(false)

	slot0.isPlaying = false

	slot0:InitStoryState()
	slot0:UpdateStoryView()
	slot0:UpdateItemView(slot0.activity)
end

slot0.InitStoryState = function(slot0)
	local slot7
	for slot4, slot5 in ipairs(slot0.story) do
		if checkExist(slot0.story, {
			slot4
		}, {
			1
		}) then
			slot6 = false
			slot7 = slot5[1]

			if pg.NewStoryMgr.GetInstance():IsPlayed(slot7) then
				slot6 = true
			end

			slot0.storyStateDic[pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot7)] = slot6
		end
	end
end

slot0.UpdateStoryView = function(slot0_1)
	local slot9, slot10, slot11
	for slot5, slot6 in ipairs({
		"pittsburgh",
		"indiana",
		"fargo",
		"kersaint",
		"friedrich",
		"painleve"
	}) do
		local slot8_1
		slot8_1 = pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot0_1.story[slot5][1])
		slot9 = slot0_1.storyStateDic[slot8_1]
		slot10 = slot0_1._tf:Find("frame/bg/" .. slot6 .. "/locked")
		slot11 = slot0_1._tf:Find("frame/bg/" .. slot6 .. "/unlocked")

		setActive(slot10, not slot9)
		setActive(slot11, slot9)

		if slot9 then
			onButton(slot0_1, slot11, function ()
				pg.NewStoryMgr.GetInstance():Play(pg.NewStoryMgr.GetInstance():StoryId2StoryName(slot8_1), nil, true)
			end)
		else
			onButton(slot0_1, slot10, function ()
				if getProxy(ActivityProxy):getActivityById(5535).data1 <= 0 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("activity_0815_town_memory"))

					return
				end

				pg.m02:sendNotification(GAME.ACTIVITY_UNLOCKSTORY, {
					cmd = 1,
					activity_id = slot0_1.activity.id,
					arg1 = slot8_1
				})
			end)
		end
	end
end

slot0.UpdateItemView = function(slot0, slot1)
	setText(slot0._tf:Find("frame/des/count"), tostring(slot1.data1))
end

slot0.UpdataStoryState = function(slot0_1, slot1)
	local slot3, slot13, slot2_1
	slot2_1 = slot1.storyId
	slot0_1.storyStateDic[slot2_1] = true
	slot3 = 0

	for slot7, slot8 in ipairs(slot0_1.story) do
		if pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot8[1]) == slot2_1 then
			slot3 = slot7
		end
	end

	for slot8, slot9 in ipairs({
		"pittsburgh",
		"indiana",
		"fargo",
		"kersaint",
		"friedrich",
		"painleve"
	}) do
		if slot8 == slot3 then
			local slot10_1, slot11_1, slot12_1
			slot10_1 = slot0_1.storyStateDic[slot2_1]
			slot11_1 = slot0_1._tf
			slot11_1 = slot11_1:Find("frame/bg/" .. slot9 .. "/locked")
			slot12_1 = slot0_1._tf
			slot12_1 = slot12_1:Find("frame/bg/" .. slot9 .. "/unlocked")
			slot13 = slot11_1:GetComponent(typeof(Animation))

			slot13:Play("anim_cowboy_skin_fargo_unlock")
			slot0_1:ShowMask(true)

			slot0_1.isPlaying = true

			onDelayTick(function ()
				slot0_1.isPlaying = false

				slot0_1:ShowMask(false)
				setActive(slot11_1, not slot10_1)
				setActive(slot12_1, slot10_1)
				pg.NewStoryMgr.GetInstance():Play(pg.NewStoryMgr.GetInstance():StoryId2StoryName(slot2_1))
			end, slot13:GetClip("anim_cowboy_skin_fargo_unlock").length)

			if slot10_1 then
				onButton(slot0_1, slot12_1, function ()
					pg.NewStoryMgr.GetInstance():Play(pg.NewStoryMgr.GetInstance():StoryId2StoryName(slot2_1), nil, true)
				end)
			else
				onButton(slot0_1, slot11_1, function ()
					if getProxy(ActivityProxy):getActivityById(5535).data1 <= 0 then
						pg.TipsMgr.GetInstance():ShowTips(i18n("activity_0815_town_memory"))

						return
					end

					pg.m02:sendNotification(GAME.ACTIVITY_UNLOCKSTORY, {
						cmd = 1,
						activity_id = slot0_1.activity.id,
						arg1 = slot2_1
					})
				end)
			end
		end
	end
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("frame/back"), function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("frame/des/itemDes"), function ()
		local slot0
		slot0 = getProxy(ActivityProxy)

		slot0_1:emit(BaseUI.ON_DROP, {
			type = DROP_TYPE_VITEM,
			id = slot0_1.activity:getConfig("config_id"),
			count = slot0:getActivityById(5535).data1
		})
	end)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.ShowMask = function(slot0, slot1)
	GetOrAddComponent(slot0._tf:Find("mask"), typeof(CanvasGroup)).blocksRaycasts = slot1
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0.onBackPressed = function(slot0)
	if slot0.isPlaying then
		return
	end

	slot0.super.onBackPressed(slot0)
end

return slot0
