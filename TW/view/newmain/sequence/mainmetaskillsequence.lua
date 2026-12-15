slot0 = class("MainMetaSkillSequence")

slot0.Execute = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot8, slot6_1
	slot1 = slot1 or function ()
	end
	slot2 = getProxy(MetaCharacterProxy)

	if not slot2 then
		slot1()

		return
	end

	slot3 = getProxy(ChapterProxy)
	slot4 = slot3:getActiveChapter()
	slot5 = nil

	if slot4 then
		slot5 = slot3:GetChapterAutoFlag(slot4.id) == 1
	end

	if slot5 then
		slot1()

		return
	end

	slot6_1 = slot2:getMetaSkillLevelMaxInfoList()

	if slot6_1 and #slot6_1 > 0 then
		slot8 = pg.MsgboxMgr.GetInstance()

		slot8:ShowMsgBox({
			content = i18n("meta_skill_maxtip", slot0:GetShipName(slot6_1)),
			onYes = function ()
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.METACHARACTER, {
					autoOpenTactics = true,
					autoOpenShipConfigID = slot6_1[1].metaShipVO.configId
				})
			end,
			onClose = slot1
		})
	else
		slot1()
	end

	slot2:clearMetaSkillLevelMaxInfoList()
end

slot0.GetShipName = function(slot0, slot1)
	local slot2, slot10
	slot2 = ""

	for slot6, slot7 in ipairs(slot1) do
		slot9 = slot7.metaSkillID
		slot10 = setColorStr(slot7.metaShipVO:getName(), COLOR_GREEN)
		slot2 = slot6 < #slot1 and slot2 .. slot10 .. "、" or slot2 .. slot10
	end

	return slot2
end

return slot0
