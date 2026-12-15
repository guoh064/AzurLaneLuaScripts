local slot0_0
slot0_0 = class("ShadowCityMedalDetailPanel", import("view.mediaCollection.album.MedalDetailPanel"))

slot0_0.InitUI = function(slot0)
	slot0_0.super.InitUI(slot0)

	slot0._stateBg = findTF(slot0._tf, "state_bg")
	slot0._progressText = findTF(slot0._tf, "progress/unlock/label")
	slot0._progressLockText = findTF(slot0._tf, "progress/lock/label")

	setText(slot0._progressLockText, i18n("word_lock"))
end

slot0_0.UpdateMedal = function(slot0)
	local slot2
	slot0_0.super.UpdateMedal(slot0)
	SetActive(slot0._stateBg, slot0._medalGroup:GetMedalGroupState() ~= ActivityMedalGroup.STATE_ACTIVE)

	slot2 = findTF(slot0._tf, "progress/unlock")

	if slot2 then
		SetActive(slot2, slot0._medal.timeStamp)
	end
end

return slot0_0
