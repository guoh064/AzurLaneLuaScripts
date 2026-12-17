local slot0, slot1_0
slot0 = class("CheckHotfixCommand", pm.SimpleCommand)

slot1_0 = function()
	local slot1, slot2, slot3, slot0_1
	slot0_1 = getProxy(SettingsProxy)

	slot1 = function()
		slot0_1.newVersionKickFlag = nil

		Application.Quit()
	end

	slot2 = nowWorld()

	if slot2 then
		slot2.forceLock = true
	end

	slot3 = pg.MsgboxMgr.GetInstance()

	slot3:ShowMsgBox({
		modal = true,
		locked = true,
		hideNo = true,
		content = i18n("new_version_tip"),
		onYes = slot1,
		onClose = slot1
	})
end

slot0.execute = function(slot0, slot1)
	local slot2, slot3, slot6, slot4_1
	slot2 = slot1:getBody().mediatorName

	if slot2 and (string.find(slot2, "Combat") or string.find(slot2, "Battle")) then
		return
	end

	slot3 = getProxy(SettingsProxy)

	if slot3.newVersionKickFlag then
		originalPrint("new version kick on scene switch: " .. tostring(slot2))
		slot1_0()

		return
	end

	if PLATFORM_CODE == PLATFORM_US and VersionMgr.Inst:OnProxyUsing() then
		return
	end

	slot4_1 = BundleWizard.Inst:GetGroupMgr("DEFAULT_RES")

	if slot4_1.CurrentVersion.Major > 0 and (not slot3.lastRequestVersionTime or Time.realtimeSinceStartup - slot3.lastRequestVersionTime > 1800) then
		local slot5_1
		slot3.lastRequestVersionTime = Time.realtimeSinceStartup
		slot5_1 = pg.UIMgr.GetInstance()

		slot5_1:LoadingOn()

		slot5_1 = true
		slot6 = VersionMgr.Inst

		slot6:FetchVersion(function (slot0)
			pg.UIMgr.GetInstance():LoadingOff()

			slot5_1 = false

			if slot4_1.CurrentVersion.Major < slot0.Major or slot0.Major == slot4_1.CurrentVersion.Major and slot4_1.CurrentVersion.Minor < slot0.Minor or slot0.Major == slot4_1.CurrentVersion.Major and slot0.Minor == slot4_1.CurrentVersion.Minor and slot4_1.CurrentVersion.Build < slot0.Build then
				slot1_0()
			end
		end)
		LeanTween.delayedCall(3, System.Action(function ()
			if slot5_1 then
				pg.UIMgr.GetInstance():LoadingOff()
			end
		end))
	end

	if slot2 and string.find(slot2, "LoginMediator") then
		slot3.lastRequestVersionTime = nil
	end
end

return slot0
