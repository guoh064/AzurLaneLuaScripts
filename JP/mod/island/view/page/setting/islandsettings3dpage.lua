slot0 = class("IslandSettings3DPage", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "IslandSettingsCombinationPage"
end

slot0.OnLoaded = function(slot0)
	local slot1
	slot0:OnBindEvent()

	slot0.panelContainer = slot0._tf:Find("content")
	slot1 = slot0:GetPanels()
	slot0.panels = {}

	for slot5, slot6 in ipairs(slot1) do
		table.insert(slot0.panels, slot6.New(slot0.panelContainer))
	end

	slot0.contentSizeFitter = slot0.panelContainer:GetComponent(typeof(ContentSizeFitter))
	slot0.cg = slot0._tf:GetComponent(typeof(CanvasGroup))
	slot0.scrollrect = slot0.panelContainer:GetComponent(typeof(ScrollRect))

	slot0:InitPanels()
	setActive(slot0._tf, true)
end

slot0.OnBindEvent = function(slot0_1)
	slot0_1:bind(IslandSettingsOtherGraphicsPanle.EVT_UPDTAE, function ()
		local slot0, slot1
		slot0 = slot0_1:GetPanel(IslandSettingsOtherGraphicsPanle)

		if slot0 then
			slot0:RefreshPanelByGraphcLevel()

			slot1 = slot0_1

			slot1:RebuildLayout(function ()
			end)
		end
	end)
	slot0_1:bind(IslandSettingsGraphicsPanle.EVT_UPDTAE, function ()
		local slot0
		slot0 = slot0_1:GetPanel(IslandSettingsGraphicsPanle)

		if slot0 then
			slot0:OnUpdate()
		end
	end)
end

slot0.GetPanels = function(slot0)
	local slot1
	slot1 = {
		IslandSettingsGraphicsPanle,
		IslandSettingsOtherGraphicsPanle
	}

	if slot0:NeedAdjustScreen() then
		table.insert(slot1, 1, IslandSettingsAdjustScreenPanle)
	end

	return slot1
end

slot0.NeedAdjustScreen = function(slot0)
	return ADAPT_NOTICE < Screen.width / Screen.height - 0.001
end

slot0.GetPanel = function(slot0, slot1_1)
	if not slot0.panels then
		return nil
	end

	return _.detect(slot0.panels, function (slot0)
		return isa(slot0, slot1_1)
	end)
end

slot0.InitPanels = function(slot0_1)
	local slot1, slot2
	slot1 = {}
	slot2 = GetOrAddComponent(slot0_1.contentSizeFitter, typeof(CanvasGroup))
	slot0_1.scrollrect.enabled = false

	for slot6, slot7_1 in ipairs(slot0_1.panels) do
		table.insert(slot1, function (slot0)
			slot7_1:Init(slot0)
		end)
	end

	seriesAsync(slot1, function ()
		slot0_1.scrollrect.enabled = true

		slot0_1:OnInitPanle()
	end)
end

slot0.RebuildLayout = function(slot0_1, slot1_1)
	onDelayTick(function ()
		slot0_1.contentSizeFitter.enabled = false
		slot0_1.contentSizeFitter.enabled = true

		slot1_1()
	end, 0.05)
end

slot0.OnInitPanle = function(slot0_1)
	if slot0_1.contextData.scroll then
		local slot1_1
		slot1_1 = nil
		slot1_1 = slot0_1:GetPanel(slot0_1.contextData.scroll)

		if slot1_1 then
			slot0_1:RebuildLayout(function ()
				slot0_1:ScrollToPanel(slot1_1)
			end)
		end
	end
end

slot0.ScrollToPanel = function(slot0, slot1)
	setAnchoredPosition(slot0.panelContainer, {
		y = -slot0.panelContainer:InverseTransformPoint(slot1._tf.position).y
	})
end

slot0.OnDestroy = function(slot0)
	for slot4, slot5 in ipairs(slot0.panels) do
		slot5:Dispose()
	end

	slot0.panels = nil
end

slot0.Show = function(slot0)
	slot0.cg.blocksRaycasts = true
	slot0.cg.alpha = 1
end

slot0.Hide = function(slot0)
	slot0.cg.blocksRaycasts = false
	slot0.cg.alpha = 0
end

return slot0
