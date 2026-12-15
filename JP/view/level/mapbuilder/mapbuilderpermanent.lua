local slot0_0
slot0_0 = class("MapBuilderPermanent", import(".MapBuilder"))

slot0_0.OnLoaded = function(slot0)
	setParent(slot0._tf, slot0.float)
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)
	setActive(slot0.sceneParent.float, true)
end

slot0_0.OnHide = function(slot0)
	slot0.sceneParent:HideBtns()
	setActive(slot0.sceneParent.float, false)
	slot0_0.super.OnHide(slot0)
end

slot0_0.UpdateButtons = function(slot0)
	slot0.sceneParent:updateDifficultyBtns()
	slot0.sceneParent:updateActivityBtns()
	slot0.sceneParent:UpdateSwitchMapButton()
end

slot0_0.UpdateMapItems = function(slot0_1)
	local slot2, slot1_1
	slot0_0.super.UpdateMapItems(slot0_1)

	slot1_1 = slot0_1.contextData.map

	if not slot1_1 then
		return
	end

	slot2 = slot1_1:getConfig("cloud_suffix")

	if slot2 == "" then
		setActive(slot0_1.sceneParent.clouds, false)
	else
		local slot6_1
		setActive(slot0_1.sceneParent.clouds, true)

		slot6_1 = "clouds_pos"

		for slot6_1, slot7 in ipairs(slot1_1:getConfig(slot6_1)) do
			local slot8_1, slot9_1
			slot8_1 = slot0_1.sceneParent.cloudRTFs[slot6_1]
			slot9_1 = slot8_1:GetComponent(typeof(Image))
			slot9_1.enabled = false

			GetSpriteFromAtlasAsync("clouds/cloud_" .. slot6_1 .. "_" .. slot2, "", function (slot0)
				if slot0_1:CheckState(slot0_0.STATES.DESTROY) then
					return
				end

				if not IsNil(slot9_1) and slot1_1 == slot0_1.contextData.map then
					slot9_1.enabled = true
					slot9_1.sprite = slot0

					slot9_1:SetNativeSize()

					slot0_1.sceneParent.cloudRects[slot6_1] = slot8_1.rect.width
				end
			end)
		end
	end
end

return slot0_0
