local slot2, slot0_0, slot1_0
slot0_0 = import(".EnemyCellView")
slot1_0 = import(".SpineCellView")
slot2 = class("ChampionCellView", DecorateClass(slot0_0, slot1_0))

slot2.Ctor = function(slot0)
	slot0_0.Ctor(slot0)
	slot1_0.Ctor(slot0)

	slot0.autoLoader = AutoLoader.New()
end

slot2.InitChampionCellTransform = function(slot0)
	slot1_0.InitCellTransform(slot0)

	slot0.tfEffectFound = slot0.tf:Find("effect_found")
	slot0.tfFighting = slot0.tf:Find("fighting")

	setText(findTF(slot0.tfFighting, "Text"), i18n("ui_word_levelui2_inevent"))

	slot0.tfDamageCount = slot0.tf:Find("damage_count")
	slot0.tfBufficons = slot0.tf:Find("random_buff_container")
end

slot2.UpdateChampionCell = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot8
	slot4 = slot2.trait ~= ChapterConst.TraitLurk and slot2.flag == ChapterConst.CellFlagActive and not slot1:existFleet(FleetType.Transport, slot2.row, slot2.column)
	slot5 = slot1:existEnemy(ChapterConst.SubjectChampion, slot2.row, slot2.column)
	slot8 = slot4 and slot5

	setActive(slot0.tfFighting, slot8)

	slot8 = slot4 and slot2.trait == ChapterConst.TraitVirgin

	setActive(slot0.tfEffectFound, slot8)
	setActive(slot0.tfDamageCount, slot4 and slot2.data > 0)
	setActive(slot0.tf:Find("huoqiubaozha"), false)

	if slot2.trait == ChapterConst.TraitVirgin then
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_WEIGHANCHOR_ENEMY)
	end

	slot0.tfShadow.localEulerAngles = Vector3(slot1.theme.angle, 0, 0)

	if slot4 then
		slot0_0.RefreshEnemyTplIcons(slot0, slot2:getConfigTable(), slot1)
	end

	slot0:SetActive(slot4)
	existCall(slot3)
end

slot2.LoadSpine = function(slot0_1, slot1, slot2, slot3_1, slot4_1)
	slot1_0.LoadSpine(slot0_1, slot1, slot2, nil, function ()
		existCall(slot4_1)
		slot0_1:LoadExtraEffects(slot3_1)
	end)
end

slot2.LoadExtraEffects = function(slot0_1, slot1)
	local slot3
	if slot1 and #slot1 > 0 then
		local slot2_1
		slot2_1 = "effect/" .. slot1
		slot3 = slot0_1.autoLoader

		slot3:LoadPrefab(slot2_1, slot1, function (slot0)
			slot0_1._extraEffectList[slot2_1] = slot0

			setParent(slot0, slot0_1.tf, false)

			slot0.transform.localScale = slot0.transform.localScale

			slot0_1:ResetCanvasOrder()
		end)
	end
end

slot2.Clear = function(slot0)
	slot1_0.ClearSpine(slot0)
	slot0_0.Clear(slot0)

	if slot0.autoLoader then
		slot0.autoLoader:ClearRequests()
	end
end

return slot2
