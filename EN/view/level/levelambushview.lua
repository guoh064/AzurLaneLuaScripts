slot0 = class("LevelAmbushView", import("..base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "LevelAmbushView"
end

slot0.OnInit = function(slot0)
	slot0:InitData()
	slot0:InitUI()
	setActive(slot0._tf, true)
end

slot0.InitData = function(slot0)
	slot0.chapter = slot0.contextData.chapterVO
	slot0.fleet = slot0.chapter.fleet
	slot0.template = pg.expedition_data_template[slot0.chapter:getChapterCell(slot0.fleet.line.row, slot0.fleet.line.column).attachmentId]
end

slot0.InitUI = function(slot0_1)
	local slot1, slot2, slot4, slot5, slot6
	slot1 = findTF(slot0_1._tf, "window")
	slot2 = findTF(slot0_1._tf, "window/ship/lv/Text")
	slot4 = findTF(slot0_1._tf, "window/evade/rate")
	slot5 = findTF(slot0_1._tf, "window/fight_button")
	slot6 = findTF(slot0_1._tf, "window/dodge_button")

	GetImageSpriteFromAtlasAsync("enemies/" .. slot0_1.template.icon, "", findTF(slot0_1._tf, "window/ship/icon"))
	setText(slot2, slot0_1.template.level)
	setText(slot4, math.floor(slot0_1.chapter:getAmbushDodge(slot0_1.fleet) * 100) .. "%")
	onButton(slot0_1, slot5, function ()
		slot0_1:emit(LevelMediator2.ON_OP, {
			arg1 = 0,
			type = ChapterConst.OpAmbush,
			id = slot0_1.fleet.id
		})
		slot0_1:Destroy()
	end, SFX_UI_WEIGHANCHOR_ATTACK)
	onButton(slot0_1, slot6, function ()
		slot0_1:emit(LevelMediator2.ON_OP, {
			arg1 = 1,
			type = ChapterConst.OpAmbush,
			id = slot0_1.fleet.id
		})
		slot0_1:Destroy()
	end, SFX_UI_WEIGHANCHOR_AVOID)

	slot1.localScale = Vector3(1, 0, 1)

	LeanTween.scaleY(slot1.gameObject, 1, 0.3):setOnComplete(System.Action(slot0_1.onComplete))
end

slot0.OnDestroy = function(slot0)
end

slot0.SetFuncOnComplete = function(slot0, slot1)
	slot0.onComplete = slot1
end

return slot0
