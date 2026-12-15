local slot0_0, slot1_0
slot0_0 = class("QiShengLitUI", import(".MainPaintingLitUI"))
slot1_0 = {
	["Particle System_1"] = {
		translate = true,
		max_particle = 20
	},
	["Particle System_2"] = {
		translate = false,
		max_particle = 20
	}
}

slot0_0.initLitUI = function(slot0, slot1)
	slot0_0.super.initLitUI(slot0, slot1)

	slot0._particleTable = {}

	for slot5, slot6 in pairs(slot1_0) do
		slot0._particleTable[slot5] = GetComponent(findTF(slot0._tf, "ad/effect/" .. slot5), "ParticleSystem")
	end
end

slot0_0.UpdateLit = function(slot0)
	slot0_0.super.UpdateLit(slot0)
	slot0:updateEffect()
end

slot0_0.updateEffect = function(slot0)
	local slot1, slot7, slot9
	slot1 = SpinePaintingConst.painting_lit_value

	for slot5, slot6 in pairs(slot1_0) do
		slot7 = slot0._particleTable[slot5]
		slot9 = nil
		slot9 = slot6.translate and slot6.max_particle * (1 - slot1) or slot6.max_particle * slot1

		if slot9 then
			slot7.main.maxParticles = slot9
		end
	end
end

return slot0_0
