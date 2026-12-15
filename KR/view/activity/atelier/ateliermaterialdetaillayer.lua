local slot0, slot1_0
slot0 = class("AtelierMaterialDetailLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "AtelierMaterialDetailUI"
end

slot0.init = function(slot0)
	slot0.layerItemDetail = slot0._tf
	slot0.loader = AutoLoader.New()
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.layerItemDetail:Find("BG"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.layerItemDetail:Find("Window/Close"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	slot0_1:UpdateItemDetail()
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.layerItemDetail)
end

slot0.UpdateItemDetail = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot2_1
	slot1 = slot0_1.contextData.material
	slot4 = slot0_1.layerItemDetail

	slot0_1:UpdateRyzaItem(slot4:Find("Window/IconBG"), slot1)

	slot3 = slot0_1.layerItemDetail

	setText(slot3:Find("Window/Name"), slot1:GetName())

	slot3 = slot0_1.layerItemDetail

	setText(slot3:Find("Window/Description/Text"), slot1:GetDesc())

	slot2_1 = slot1:GetSource()
	slot4 = slot0_1.layerItemDetail

	setText(slot4:Find("Window/Source"), slot2_1[1])

	slot5 = slot0_1.layerItemDetail

	onButton(slot0_1, slot5:Find("Window/Go"), function ()
		local slot0, slot1, slot2, slot3, slot4
		if slot2_1.chapterid then
			slot0 = getProxy(ChapterProxy):getChapterById(slot2_1.chapterid)
			slot1 = getProxy(ChapterProxy):getMapById(slot0:getConfig("map"))
			slot2 = getProxy(ActivityProxy):getActivityByType(slot1:getConfig("on_activity"))

			if not slot2 or slot2:isEnd() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

				return
			end

			slot3, slot4 = slot1:isUnlock()

			if not slot3 then
				pg.TipsMgr.GetInstance():ShowTips(slot4)

				return
			end

			if not slot0:isUnlock() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("battle_levelScene_chapter_lock"))

				return
			end

			slot0_1:emit(GAME.GO_SCENE, SCENE.LEVEL, {
				openChapterId = slot2_1.chapterid,
				chapterId = slot2_1.chapterid,
				mapIdx = slot1.id
			})
		elseif slot2_1.recipeid then
			slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)

			if not slot0 or slot0:isEnd() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

				return
			end

			slot1 = slot0:GetFormulas()[slot2_1.recipeid]

			if slot1:GetType() ~= AtelierFormula.TYPE.TOOL and not slot0:IsCompleteAllTools(slot1:getConfig("version")) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_tip_unlock_all_tools"))

				return
			end

			if not slot1:IsAvaliable() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_tip_composite_invalid"))

				return
			end

			slot0_1:emit(AtelierMaterialDetailMediator.GO_RECIPE, slot2_1.recipeid)
		elseif slot2_1.taskid then
			slot0 = getProxy(ActivityProxy):getActivityById(ActivityConst.RYZA_TASK)

			if not slot0 or slot0:isEnd() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

				return
			end

			slot0_1:emit(GAME.GO_SCENE, SCENE.CORE_ACTIVITY, {
				coreName = slot0:getConfig("page_core"),
				id = slot0.id
			})
		end
	end, SFX_PANEL)
end

slot1_0 = "ui/AtelierCommonUI_atlas"

slot0.UpdateRyzaItem = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = "icon_frame_" .. slot2:GetRarity()

	if slot3 then
		slot4 = slot4 .. "_small"
	end

	slot0.loader:GetSpriteQuiet(slot1_0, slot4, slot1)
	slot0.loader:GetSpriteQuiet(slot2:GetIconPath(), "", slot1:Find("Icon"))

	if not IsNil(slot1:Find("Lv")) then
		setText(slot1:Find("Lv/Text"), slot2:GetLevel())
	end

	slot5 = slot2:GetProps()

	for slot10, slot11 in ipairs(CustomIndexLayer.Clone2Full(slot1:Find("List"), #slot5)) do
		slot0.loader:GetSpriteQuiet(slot1_0, "element_" .. AtelierFormulaCircle.ELEMENT_NAME[slot5[slot10]], slot11)
	end

	if not IsNil(slot1:Find("Text")) then
		setText(slot1:Find("Text"), slot2.count or "")
	end
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.layerItemDetail)
	slot0.loader:Clear()
end

return slot0
