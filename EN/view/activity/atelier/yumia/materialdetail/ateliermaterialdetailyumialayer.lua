slot0 = class("AtelierMaterialDetailYumiaLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "AtelierMaterialYumiaDetailUI"
end

slot0.init = function(slot0)
	slot0:InitCustom()
end

slot0.InitCustom = function(slot0)
	setText(slot0._tf:Find("Window/Text"), i18n("yumia_atelier_tip13"))
	setText(slot0._tf:Find("Window/titleBg/Name"), i18n("yumia_atelier_tip14"))
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("BG"), function ()
		slot0_1:PlayCloseAni()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("Window/titleBg/closeBtn"), function ()
		slot0_1:PlayCloseAni()
	end, SFX_CANCEL)
	slot0_1:UpdateItemDetail()
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.PlayCloseAni = function(slot0_1)
	local slot1_1
	slot1_1 = GetComponent(slot0_1._tf, typeof(Animation))

	slot1_1:Play("Anim_AtelierMaterialYumiaDetailUI_Out")
	pg.UIMgr.GetInstance():LoadingOn(false)

	slot0_1.closeTimer = FrameTimer.New(function ()
		if not slot1_1:IsPlaying("Anim_AtelierMaterialYumiaDetailUI_Out") then
			slot0_1:StopCloseTimer()
			pg.UIMgr.GetInstance():LoadingOff()
			slot0_1:closeView()
		end
	end, 1, -1)

	slot0_1.closeTimer:Start()
end

slot0.StopCloseTimer = function(slot0)
	if slot0.closeTimer then
		slot0.closeTimer:Stop()

		slot0.closeTimer = nil
	end
end

slot0.UpdateItemDetail = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot2_1
	slot1 = slot0_1.contextData.material
	slot4 = slot0_1._tf

	slot0_1:UpdateRyzaItem(slot4:Find("Window/AtelierCommonYumiaItem"), slot1)

	slot3 = slot0_1._tf

	setText(slot3:Find("Window/nameBg/Name"), slot1:GetName())

	slot3 = slot0_1._tf

	setText(slot3:Find("Window/Description/Text"), slot1:GetDesc())

	slot2_1 = slot1:GetSource()
	slot4 = slot0_1._tf

	setScrollText(slot4:Find("Window/sourceBg/mask/sourceText"), slot2_1[1])

	slot5 = slot0_1._tf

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
			if not getProxy(TaskProxy):getTaskVO(slot2_1.taskid) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

				return
			end

			slot0_1:emit(GAME.GO_SCENE, SCENE.TASK, {
				targetId = slot2_1.taskid
			})
		elseif slot2_1.strongholdid then
			slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_STRONGHOLD)

			if not slot0 or slot0:isEnd() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

				return
			end

			slot3 = pg.m02:retrieveMediator(getProxy(ContextProxy):getCurrentContext().mediator.__cname)

			slot3:addSubLayers(Context.New({
				mediator = YoumiyaStrongholdMediator,
				viewComponent = YoumiyaStrongholdLayer
			}))
		end
	end, SFX_PANEL)
end

slot0.UpdateRyzaItem = function(slot0, slot1, slot2)
	AtelierTools.UpdateYumiaItem(slot1, slot2)
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
