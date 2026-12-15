local slot0, slot1_0
slot0 = class("VedioStoryPlayer", import(".StoryPlayer"))

slot0.OnReset = function(slot0, slot1, slot2, slot3)
	slot3()
end

slot1_0 = function(slot0)
	return PathMgr.getAssetBundle("originsource/cpk/" .. slot0 .. ".cpk")
end

slot0.RegisetEvent = function(slot0, slot1, slot2)
	slot0:CheckAndPlay(slot1, slot1:GetVedioPath(), slot2)
end

slot0.CheckAndPlay = function(slot0, slot1, slot2, slot3)
	if not IsUnityEditor and not PathMgr.FileExists(slot1_0(slot2)) then
		slot3()

		return
	end

	slot0:PlayVedio(slot1, slot2, slot3)
end

slot0.PlayVedio = function(slot0_1, slot1_1, slot2, slot3_1)
	LoadAnyAsync("Story/" .. slot2, "", nil, function (slot0)
		local slot1, slot2, slot3_2
		if slot0_1.stop then
			return
		end

		slot1 = Object.Instantiate(slot0, slot0_1.frontTr)
		slot2 = slot1.transform:Find("cpk"):GetComponent(typeof(CriManaCpkUI))
		slot3_2 = slot1.transform:Find("skip_button")

		onButton(slot0_1, slot3_2, function ()
			slot0_1:ClearVedio()
			slot3_1()
		end, SFX_PANEL)
		slot2:SetPlayEndHandler(System.Action(function ()
			triggerButton(slot3_2)
		end))
		setActive(slot3_2, slot1_1:GetSkipFlag())

		slot0_1._vedioGo = slot1
	end)
end

slot0.ClearVedio = function(slot0)
	if slot0._vedioGo then
		Object.Destroy(slot0._vedioGo)

		slot0._vedioGo = nil
	end
end

slot0.OnClear = function(slot0)
	slot0:ClearVedio()
end

slot0.OnEnd = function(slot0)
	slot0:ClearVedio()
end

return slot0
