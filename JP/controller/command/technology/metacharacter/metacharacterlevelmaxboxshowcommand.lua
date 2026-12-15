slot0 = class("MetaCharacterLevelMaxBoxShowCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot4, slot5, slot6, slot8, slot9, slot15, slot16, slot2_1, slot7_1
	slot2_1 = slot1:getBody()
	slot3 = getProxy(MetaCharacterProxy)

	if not slot3 then
		return
	end

	slot4 = getProxy(ChapterProxy)
	slot5 = slot4:getActiveChapter()
	slot6 = nil

	if slot5 then
		slot6 = slot4:GetChapterAutoFlag(slot5.id) == 1
	end

	if slot6 then
		return
	end

	slot7_1 = slot3:getMetaSkillLevelMaxInfoList()

	if slot7_1 and #slot7_1 > 0 then
		slot8 = ""

		for slot12, slot13 in ipairs(slot7_1) do
			slot15 = slot13.metaSkillID
			slot16 = setColorStr(slot13.metaShipVO:getName(), COLOR_GREEN)
			slot8 = slot12 < #slot7_1 and slot8 .. slot16 .. "、" or slot8 .. slot16
		end

		slot9 = pg.MsgboxMgr.GetInstance()

		slot9:ShowMsgBox({
			content = i18n("meta_skill_maxtip", slot8),
			onYes = function ()
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.METACHARACTER, {
					autoOpenTactics = true,
					autoOpenShipConfigID = slot7_1[1].metaShipVO.configId
				})
			end,
			onClose = function ()
				if slot2_1.closeFunc then
					slot2_1.closeFunc()
				end
			end
		})
	end

	slot3:clearMetaSkillLevelMaxInfoList()
end

return slot0
