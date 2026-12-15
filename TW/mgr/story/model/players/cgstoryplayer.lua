local slot0_0
slot0_0 = class("CGStoryPlayer", import(".StoryPlayer"))

slot0_0.OnReset = function(slot0, slot1, slot2, slot3)
	setActive(slot0.frontTr, false)

	slot0.color = slot0.mainImg.color
	slot0.mainImg.color = Color.New(1, 1, 1, 0)

	slot3()
end

slot0_0.OnInit = function(slot0_1, slot1_1, slot2, slot3)
	seriesAsync({
		function (slot0)
			gcAll(true)
			onNextTick(slot0)
		end,
		function (slot0)
			slot0_1:LoadCGUI(slot0)
		end,
		function (slot0)
			slot0_1:PlayCGAnimation(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:ClearCGUI()
			slot0()
		end
	}, slot3)
end

slot0_0.LoadCGUI = function(slot0_1, slot1_1)
	local slot2, slot5
	if slot0_1.cgUI and not IsNil(slot0_1.cgUI) then
		slot1_1()

		return
	end

	slot2 = slot0_1:GetLoader()
	slot5 = slot0_1:GetLoader()

	slot2:RegisterInst(slot0_1._tf, slot5:GetPrefab("ui/" .. "StoryCGPlayerUI", "", true, function (slot0)
		slot0_1.cgUI = slot0
		slot0_1.cgTF = slot0.transform

		slot0_1.cgTF:SetParent(slot0_1._tf, false)

		slot0_1.cgPlayer = ReFluxCGPlayer.New(slot0)

		slot1_1()
	end))
end

slot0_0.PlayCGAnimation = function(slot0, slot1, slot2)
	slot0.cgPlayer:Play(slot1:GetBgs(), slot2)
end

slot0_0.RegisetEvent = function(slot0, slot1, slot2)
	slot0_0.super.RegisetEvent(slot0, slot1, slot2)
	triggerButton(slot0._go)
end

slot0_0.ClearCGUI = function(slot0)
	if slot0.cgPlayer then
		slot0.cgPlayer:Dispose()

		slot0.cgPlayer = nil

		gcAll()
	end

	if slot0.cgUI then
		slot0.cgUI = nil
		slot0.cgTF = nil
	end

	if slot0.color then
		slot0.mainImg.color = slot0.color
		slot0.color = nil
	end

	slot0:GetLoader():RemoveInst(slot0._tf)
end

slot0_0.OnClear = function(slot0)
	slot0:ClearCGUI()
end

slot0_0.OnEnd = function(slot0)
	slot0:ClearCGUI()
end

return slot0_0
