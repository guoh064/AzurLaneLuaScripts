local slot0_0
pg = pg or {}
slot0_0 = pg
this = {}
slot0_0.SpineCharCustomInfo = this
this.char_material_default_alpha = {}

this.GetCharMaterial = function(slot0)
	local slot1
	slot1 = nil

	if table.contains(slot0_0.SpineCharCustomInfo.char_material_default_alpha, slot0) then
		slot1 = LoadAny("spinematerials", "CharDefaultAlpha", typeof(Material))
		slot1.name = "SkeletonGraphicDefault"
	end

	return slot1
end
