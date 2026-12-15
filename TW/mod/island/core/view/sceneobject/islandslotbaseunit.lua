local slot0_0
slot0_0 = class("IslandSlotBaseUnit", import(".IslandSceneUnit"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)
end

slot0_0.GetHudInfo = function(slot0)
	return {
		needShowHud = true
	}
end

slot0_0.LoadSceneItemRes = function(slot0, slot1, slot2)
	slot0:GetPoolMgr():GetSceneProductItem(slot1, slot2)
end

slot0_0.UnLoadSceneItemRes = function(slot0, slot1, slot2)
	slot0:GetPoolMgr():ReturnSceneProductItem(slot1, slot2)
end

slot0_0.LoadSceneEffectItemRes = function(slot0, slot1, slot2)
	slot0:GetPoolMgr():GetSceneProductEffect(slot1, slot2)
end

slot0_0.UnLoadSceneEffecttemRes = function(slot0, slot1, slot2)
	slot0:GetPoolMgr():ReturnSceneProductEffect(slot1, slot2)
end

return slot0_0
