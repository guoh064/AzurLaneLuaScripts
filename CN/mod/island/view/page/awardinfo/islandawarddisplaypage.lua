local slot0_0
slot0_0 = class("IslandAwardDisplayPage", import("view.base.BaseSubView"))
slot0_0.TYPE_COMMON = 1
slot0_0.TYPE_SHIP_SKILL = 2
slot0_0.TYPE_SHIP_BREAK = 3
slot0_0.TYPE_SIGN_GIFT = 4
slot0_0.AUTO_COLLECT = 5

slot0_0.getUIName = function(slot0)
	return "IslandAwardDisplayConatiner"
end

slot0_0.OnLoaded = function(slot0)
	slot0.windows = {
		[slot0_0.TYPE_COMMON] = IslandAwardDisplayWindow.New(slot0._tf),
		[slot0_0.TYPE_SHIP_SKILL] = IslandAwardDisplay4ShipSkillWindow.New(slot0._tf),
		[slot0_0.TYPE_SHIP_BREAK] = IslandAwardDisplay4ShipBreakWindow.New(slot0._tf),
		[slot0_0.TYPE_SIGN_GIFT] = IslandAwardDisplay4SignGiftWindow.New(slot0._tf),
		[slot0_0.AUTO_COLLECT] = IslandAutoCollectAwardDisplayWindow.New(slot0._tf)
	}
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		local slot0
		if not slot0_1.window then
			return
		end

		if slot0_1.playing then
			return
		end

		slot0_1.playing = true
		slot0 = slot0_1.window

		slot0:PlayExitAniamtion(function ()
			slot0_1.playing = false

			if slot0_1.callback then
				slot0_1.callback()

				slot0_1.callback = nil
			end

			slot0_1:Hide()
		end)

		slot0_1.window = nil
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	local slot3
	slot0_0.super.Show(slot0)
	assert(not slot0:AnyWindowShowing(), "同时只能存在一个奖励界面")
	slot0:HideWindows()

	slot0.callback = slot1.callback
	slot3 = slot0.windows[slot1.type or slot0_0.TYPE_COMMON]

	slot3:ExecuteAction("Show", slot1)

	slot0.window = slot3
end

slot0_0.AnyWindowShowing = function(slot0)
	for slot4, slot5 in pairs(slot0.windows) do
		if slot5:GetLoaded() and slot5:isShowing() then
			return true
		end
	end

	return false
end

slot0_0.HideWindows = function(slot0)
	for slot4, slot5 in pairs(slot0.windows) do
		slot0:HideWindow(slot5, slot4)
	end
end

slot0_0.HideWindow = function(slot0, slot1, slot2)
	if slot1:GetLoaded() and slot1:isShowing() then
		if slot2 == slot0_0.TYPE_COMMON then
			slot1:Hide()
		else
			slot1:Destroy()
			slot1:Reset()
		end
	end
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:HideWindows()

	slot0.callback = nil
end

slot0_0.OnDestroy = function(slot0)
	local slot1
	slot1 = slot0.windows[slot0_0.TYPE_COMMON]

	if slot1:GetLoaded() and slot1:isShowing() then
		slot1:Destroy()
		window:Reset()
	end
end

return slot0_0
