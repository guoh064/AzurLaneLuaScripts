local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0
slot0 = class("StorySetSpeedPanel")
slot1_0 = Color.New(1, 0.8705, 0.4196, 1)
slot2_0 = Color.New(1, 1, 1, 1)
slot3_0 = 0
slot4_0 = 1
slot5_0 = 2

slot6_0 = function(slot0)
	return ({
		"0.5",
		"1",
		"2",
		"10"
	})[slot0]
end

slot7_0 = function(slot0)
	local slot2
	slot2 = table.indexof(Story.STORY_AUTO_SPEED, slot0:GetPlaySpeed() or 0)

	if slot2 <= 0 or slot2 > #Story.STORY_AUTO_SPEED then
		slot2 = 1
	end

	return slot6_0(slot2)
end

slot0.Ctor = function(slot0, slot1, slot2)
	pg.DelegateInfo.New(slot0)

	slot0._tf = slot1
	slot0.speedBtn = findTF(slot0._tf, "front/btns/btns/speed")
	slot0.speedImg = slot0.speedBtn:Find("Text"):GetComponent(typeof(Image))
	slot0.speedAnim = slot0.speedBtn:GetComponent(typeof(Animation))
	slot3 = slot0.speedBtn
	slot0.speedAniEvent = slot3:GetComponent(typeof(DftAniEvent))
	slot0.speedPanel = findTF(slot0._tf, "front/speed_panel")
	slot0.speedList = {
		slot0.speedPanel:Find("adpter/frame/content/0.5"),
		slot0.speedPanel:Find("adpter/frame/content/1"),
		slot0.speedPanel:Find("adpter/frame/content/2"),
		slot0.speedPanel:Find("adpter/frame/content/10")
	}
	slot0.speedPanelImg = slot0.speedPanel:Find("adpter/frame/speed/Text"):GetComponent(typeof(Image))
	slot0.speedPanelAnim = slot0.speedPanel:GetComponent(typeof(Animation))
	slot0.speedPanelAniEvent = slot0.speedPanel:GetComponent(typeof(DftAniEvent))
	slot0.onUpdate = slot2

	slot0:Init()
end

slot0.Init = function(slot0_1)
	local slot5, slot4_1
	onButton(slot0_1, slot0_1.speedBtn, function ()
		slot0_1:ShowSettings()
	end, SFX_PANEL)

	slot4_1 = function()
		if slot0_1.speedPanelStatus == slot5_0 then
			slot0_1:ShowSettings()
		elseif slot0_1.speedPanelStatus == slot3_0 then
			slot0_1:HideSettings()
		end
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.speedPanel, slot4_1, slot5)

	for slot4_1, slot5 in ipairs(slot0_1.speedList) do
		onButton(slot0_1, slot5, function ()
			local slot0
			slot0 = Story.STORY_AUTO_SPEED[slot4_1]

			if slot0_1.onUpdate then
				slot0_1.onUpdate(slot0)
			end

			slot0_1:HideSettings()
		end, SFX_PANEL)
	end

	slot0_1.speedPanelStatus = slot3_0
end

slot0.Show = function(slot0_1, slot1)
	slot0_1.story = slot1

	setActive(slot0_1.speedBtn, true)
	setActiveByCanvasGroup(slot0_1.speedBtn, true)

	slot0_1.speedImg.sprite = GetSpriteFromAtlas("ui/story_atlas", slot7_0(slot1))

	slot0_1.speedImg:SetNativeSize()
	slot0_1.speedAniEvent:SetEndEvent(function ()
		setActive(slot0_1.speedBtn, false)
		slot0_1.speedAniEvent:SetEndEvent(nil)
	end)
	slot0_1.speedAnim:Stop()
	slot0_1.speedAnim:Play("anim_newstoryUI_speed_in")
end

slot0.Hide = function(slot0)
	slot0:RemoveTimer()
	slot0.speedAnim:Stop()
	slot0.speedAnim:Play("anim_newstoryUI_speed_out")
end

slot0.ShowSettings = function(slot0_1)
	local slot1, slot5, slot7, slot8, slot9
	setActiveByCanvasGroup(slot0_1.speedBtn, false)
	setActive(slot0_1.speedPanel, true)

	slot1 = slot7_0(slot0_1.story)
	slot5 = slot1
	slot0_1.speedPanelImg.sprite = GetSpriteFromAtlas("ui/story_atlas", slot5)

	slot0_1.speedPanelImg:SetNativeSize()

	for slot5, slot6 in ipairs(slot0_1.speedList) do
		slot7 = slot6.name == slot1
		slot8 = slot6:Find("Text"):GetComponent(typeof(Image))
		slot9 = slot7 and slot1_0
		slot8.color = slot9 or slot2_0
	end

	slot0_1.speedPanelAniEvent:SetEndEvent(function ()
		if slot0_1.speedPanelStatus == slot5_0 then
			setActive(slot0_1.speedPanel, false)
			slot0_1.speedPanelAniEvent:SetEndEvent(nil)
		elseif slot0_1.speedPanelStatus == slot3_0 then
			-- Nothing
		end

		slot0_1.speedPanelStatus = slot3_0
	end)
	slot0_1.speedPanelAnim:Stop()
	slot0_1.speedPanelAnim:Play("anim_newstoryUI_speedpanel_in")

	slot0_1.speedPanelStatus = slot4_0

	slot0_1:AddHideSettingsTimer()
end

slot0.AddHideSettingsTimer = function(slot0_1)
	slot0_1:RemoveTimer()

	slot0_1.timer = Timer.New(function ()
		slot0_1:HideSettings()
	end, 5, 1)

	slot0_1.timer:Start()
end

slot0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.HideSettings = function(slot0)
	slot0:RemoveTimer()
	slot0:Show(slot0.story)
	slot0.speedPanelAnim:Stop()
	slot0.speedPanelAnim:Play("anim_newstoryUI_speedpanel_out")

	slot0.speedPanelStatus = slot5_0
end

slot0.Clear = function(slot0)
	slot0:RemoveTimer()
	setActive(slot0.speedBtn, false)
	setActiveByCanvasGroup(slot0.speedBtn, true)
	setActive(slot0.speedPanel, false)
	slot0.speedAnim:Stop()
	slot0.speedPanelAnim:Stop()
end

slot0.Dispose = function(slot0)
	slot0:Clear()
end

return slot0
