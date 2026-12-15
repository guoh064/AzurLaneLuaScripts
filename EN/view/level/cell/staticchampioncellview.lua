local slot0_0, slot1_0, slot2_0
slot0_0 = import(".StaticCellView")
slot1_0 = import(".ChampionCellView")
slot2_0 = class("StaticChampionCellView", DecorateClass(slot0_0, slot1_0))

slot2_0.Ctor = function(slot0, slot1)
	slot0_0.Ctor(slot0, slot1)
	slot1_0.Ctor(slot0)
end

slot2_0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityEnemy
end

slot2_0.InitChampionCellTransform = function(slot0)
	slot1_0.InitChampionCellTransform(slot0)

	slot0.textLV = slot0.tf:Find("lv/Text")
	slot0.tfBossIcon = slot0.tf:Find("titleContain/bg_boss")
	slot0.tfEffectFoundBoss = slot0.tf:Find("effect_found_boss")
end

slot2_0.Update = function(slot0_1)
	local slot3, slot4, slot1_1, slot2_1
	slot1_1 = slot0_1.info
	slot2_1 = slot0_1.config
	slot3 = slot1_1.trait ~= ChapterConst.TraitLurk

	if ChapterConst.IsEnemyAttach(slot1_1.attachment) and slot1_1.flag == ChapterConst.CellFlagActive and slot0_1.chapter:existFleet(FleetType.Transport, slot1_1.row, slot1_1.column) then
		slot3 = false
	end

	if not IsNil(slot0_1.go) then
		setActive(slot0_1.go, slot3)
	end

	if not slot3 then
		return
	end

	if IsNil(slot0_1.go) then
		if slot0_1.requestMain then
			slot0_1:GetLoader():CancelRequest(slot0_1.requestMain)

			slot0_1.requestMain = nil
		end

		slot4 = slot0_1:GetLoader()
		slot0_1.requestMain = slot4:GetPrefab("leveluiview/Tpl_StaticChampion", "Tpl_StaticChampion", true, function (slot0)
			slot0.name = "enemy_" .. slot1_1.attachmentId
			slot0_1.go = slot0
			slot0_1.tf = tf(slot0)

			setParent(slot0, slot0_1.parent)
			slot0_1:OverrideCanvas()
			slot0_1:ResetCanvasOrder()
			setAnchoredPosition(slot0_1.tf, Vector2.zero)
			slot0_1:InitChampionCellTransform()
			slot2_0.StartEggCellView(slot0_1, slot2_1)
			SpineCellView.SetAction(slot0_1, ChapterConst.ShipIdleAction)
			slot1_0.LoadSpine(slot0_1, slot2_1.icon, slot2_1.scale, slot2_1.effect_prefab)
			slot0_1:Update()
		end)

		return
	end

	slot0_1:UpdateChampionCell(slot0_1.chapter, slot1_1)
end

slot2_0.UpdateChampionCell = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot10
	slot4 = slot2.trait ~= ChapterConst.TraitLurk and slot2.flag == ChapterConst.CellFlagActive and not slot1:existFleet(FleetType.Transport, slot2.row, slot2.column)
	slot5 = slot1:existEnemy(ChapterConst.SubjectChampion, slot2.row, slot2.column)
	slot8 = slot4 and slot5

	setActive(slot0.tfFighting, slot8)
	setActive(slot0.tfDamageCount, slot4 and slot2.data > 0)

	slot6 = slot2.trait == ChapterConst.TraitVirgin
	slot7 = ChapterConst.IsBossCell(slot2)
	slot10 = slot6 and not slot7

	setActive(slot0.tfEffectFound, slot10)
	setActive(slot0.tfEffectFoundBoss, slot6 and slot7)

	if slot6 then
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_WEIGHANCHOR_ENEMY)
	end

	slot0.tfShadow.localEulerAngles = Vector3(slot1.theme.angle, 0, 0)

	if slot4 then
		EnemyCellView.RefreshEnemyTplIcons(slot0, slot0.config, slot1)
	end

	slot0:SetActive(slot4)
	existCall(slot3)
end

slot2_0.StartEggCellView = function(slot0, slot1, slot2)
	if ChapterConst.EnemySize[slot1.type] == 99 then
		setActive(slot0.tfBossIcon, true)
		slot0:GetLoader():GetImageSprite("ui/share/ship_gizmos_atlas", "enemy_boss", slot0.tfBossIcon)
	elseif ChapterConst.EnemySize[slot1.type] == 98 then
		setActive(slot0.tfBossIcon, true)
		slot0:GetLoader():GetImageSprite("ui/share/ship_gizmos_atlas", "enemy_elite", slot0.tfBossIcon)
	else
		setActive(slot0.tfBossIcon, false)
	end

	slot0.tfBossIcon.localScale = Vector3(0.5, 0.5, 1)
	slot0.tfBossIcon.anchoredPosition = Vector2(61.1, -30.6)

	setText(slot0.textLV, slot1.level)
	existCall(slot2)
end

slot2_0.Clear = function(slot0)
	if slot0.requestMain then
		slot0:GetLoader():CancelRequest(slot0.requestMain)

		slot0.requestMain = nil
	end

	slot1_0.Clear(slot0)
	slot0_0.Clear(slot0)
end

return slot2_0
