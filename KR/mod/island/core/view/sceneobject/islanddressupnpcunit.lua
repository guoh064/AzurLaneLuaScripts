local slot0_0
slot0_0 = class("IslandDressupNpcUnit", import(".IslandNpcUnit"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)
end

slot0_0.SetShipDressHelper = function(slot0, slot1)
	slot0.shipDressHelper = slot1
end

slot0_0.OnDetach = function(slot0)
	if slot0.shipDressHelper then
		slot0.shipDressHelper:Destroy()
	end
end

slot0_0.OnCharacterChangeDress = function(slot0_1, slot1, slot2, slot3)
	local slot5, slot14
	if slot1 then
		local slot4_1
		slot4_1 = {}

		slot5 = function()
			local slot3, slot4
			slot3 = typeof
			slot4 = Animator
			slot0_1._animator = slot0_1._tf:GetChild(0):GetComponent(slot3(slot4))

			for slot3, slot4 in ipairs(slot4_1) do
				slot0_1._animator:Play(slot4.shortNameHash, slot3 - 1, slot4.normalizedTime)
			end

			slot0_1._tf:GetComponent(typeof(NodeCanvas.BehaviourTrees.BehaviourTreeOwner)):StartBehaviour()
		end

		slot0_1._tf:GetComponent(typeof(NodeCanvas.BehaviourTrees.BehaviourTreeOwner)):PauseBehaviour()

		normalizedTime = slot0_1._animator:GetCurrentAnimatorStateInfo(0).normalizedTime % 1

		for slot12 = 1, slot0_1._animator.layerCount do
			slot14 = slot0_1._animator:GetCurrentAnimatorStateInfo(slot12 - 1)

			table.insert(slot4_1, {
				shortNameHash = slot14.shortNameHash,
				normalizedTime = slot14.normalizedTime
			})
		end

		slot0_1:DestroyInteractiveTools()

		slot0_1._animator = nil

		if #slot2 == 0 and #slot3 == 0 then
			slot0_1.shipDressHelper:ChangeModelTransfromByUnitId(slot1, slot5)
		else
			slot0_1.shipDressHelper:ChangeModelTransfromByUnitIdAndChangeDress(slot1, slot2, slot3, slot5)
		end

		return
	end

	for slot7, slot8 in ipairs(slot2) do
		slot0_1.shipDressHelper:ChangeDressByType(pg.island_dress_template[slot8].type, {
			id = 0,
			colorId = 0
		})
	end

	for slot7, slot8 in ipairs(slot3) do
		slot0_1.shipDressHelper:ChangeDressByType(pg.island_dress_template[slot8].type, {
			colorId = 0,
			id = slot8
		})
	end
end

return slot0_0
