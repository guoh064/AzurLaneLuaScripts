local slot0_0
slot0_0 = class("WSAtlasOverall", import(".WSAtlas"))
slot0_0.windowSize = Vector2(1747, 776)
slot0_0.Fields = {
	tfMarkScene = "userdata",
	tfActiveMarkRect = "userdata"
}
slot0_0.Listeners = {
	onUpdateActiveEntrance = "OnUpdateActiveEntrance"
}

slot0_0.Dispose = function(slot0)
	if slot0.tfActiveMarkRect then
		slot0:RemoveExtraMarkPrefab(slot0.tfActiveMarkRect)
		Destroy(slot0.tfActiveMarkRect)
	end

	slot0:RemoveExtraMarkPrefab(slot0.tfMarkScene)
	slot0_0.super.Dispose(slot0)
end

slot0_0.LoadScene = function(slot0_1, slot1_1)
	local slot2
	gcAll(true)

	slot2 = SceneOpMgr.Inst

	slot2:LoadSceneAsync("scenes/worldoverview", "WorldOverview", LoadSceneMode.Additive, function (slot0, slot1)
		local slot2_2
		slot0_1.transform = tf(slot0:GetRootGameObjects()[0])

		setActive(slot0_1.transform, false)

		slot0_1.tfEntity = slot0_1.transform:Find("entity")
		slot0_1.tfMapScene = slot0_1.tfEntity:Find("map_scene")
		slot0_1.tfMapSelect = slot0_1.tfMapScene:Find("selected_layer")
		slot0_1.tfSpriteScene = slot0_1.tfEntity:Find("sprite_scene")
		slot0_1.tfMarkScene = slot0_1.tfEntity:Find("mark_scene")
		slot0_1.defaultSprite = slot0_1.tfEntity:Find("decolation_layer/edge"):GetComponent("SpriteRenderer").material
		slot0_1.addSprite = slot0_1.tfEntity:Find("map_scene/mask_layer"):GetComponent("SpriteRenderer").material

		slot0_1:UpdateCenterEffectDisplay()
		slot0_1:BuildActiveMark()

		slot0_1.cmPointer = slot0_1.tfEntity:Find("Plane"):GetComponent(typeof(PointerInfo))
		slot2_2 = nowWorld()

		slot0_1.cmPointer:AddColorMaskClickListener(function (slot0, slot1)
			local slot2
			slot2 = slot2_2:ColorToEntrance(slot0)

			if slot2 then
				slot0_1.onClickColor(slot2, slot1.position)
			end
		end)

		slot0_1.tfCamera = slot0_1.transform:Find("Main Camera")

		CameraFittingSettin(slot0_1.tfCamera)

		return existCall(slot1_1)
	end)
end

slot0_0.ReturnScene = function(slot0)
	if slot0.tfEntity then
		SceneOpMgr.Inst:UnloadSceneAsync("scenes/worldoverview", "WorldOverview")

		slot0.cmPointer = nil
	end
end

slot0_0.BuildActiveMark = function(slot0)
	slot0_0.super.BuildActiveMark(slot0)
	slot0:DoUpdatExtraMark(slot0.tfActiveMark, "overview_player", true)

	slot0.tfActiveMarkRect = tf(GameObject.New())
	slot0.tfActiveMarkRect.gameObject.layer = Layer.UI
	slot0.tfActiveMarkRect.name = "active_mark_rect"

	slot0.tfActiveMarkRect:SetParent(slot0.tfSpriteScene, false)
	setActive(slot0.tfActiveMarkRect, false)
	slot0:DoUpdatExtraMark(slot0.tfActiveMarkRect, "overview_player_rect", true)
end

slot0_0.OnUpdateActiveEntrance = function(slot0, slot1, slot2, slot3)
	slot0_0.super.OnUpdateActiveEntrance(slot0, slot1, slot2, slot3)

	if slot3 then
		slot0.tfActiveMarkRect.localPosition = slot0.tfActiveMark.localPosition
	end

	setActive(slot0.tfActiveMarkRect, slot3)
end

slot0_0.UpdateStaticMark = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot9
	slot4 = slot0_1

	slot0_1.RemoveExtraMarkPrefab(slot4, slot0_1.tfMarkScene)

	slot3 = pairs
	slot4 = slot1 or {}

	for slot6, slot7 in slot3(slot4) do
		if slot7 then
			local slot8_1
			slot8_1 = slot0_1.atlas:GetEntrance(slot6)
			slot9 = slot8_1:HasPort() and slot2[1]
			slot9 = slot9 or slot2[2]

			if slot9 then
				slot0_1:LoadExtraMarkPrefab(slot0_1.tfMarkScene, slot9, function (slot0)
					tf(slot0).localPosition = WorldConst.CalcModelPosition(slot8_1, slot0_1.spriteBaseSize)
				end)
			end
		end
	end

	slot0_0.super.UpdateStaticMark(slot0_1, slot1)
end

slot0_0.UpdateTargetEntrance = function(slot0, slot1)
	slot2 = slot0.atlas:GetEntrance(slot1)
	slot3 = slot0.atlas:GetActiveEntrance()
	slot0.tfActiveMark.localEulerAngles = Vector3(0, calcPositionAngle(slot2.config.area_pos[1] - slot3.config.area_pos[1], slot2.config.area_pos[2] - slot3.config.area_pos[2]), 0)
end

return slot0_0
