slot0 = class("CheckHotfixCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot3, slot6, slot4_1
	slot2 = slot1:getBody().mediatorName

	if slot2 and (string.find(slot2, "Combat") or string.find(slot2, "Battle")) then
		return
	end

	slot3 = getProxy(SettingsProxy)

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
			local slot1
			pg.UIMgr.GetInstance():LoadingOff()

			slot5_1 = false

			if slot4_1.CurrentVersion.Major < slot0.Major or slot0.Major == slot4_1.CurrentVersion.Major and slot4_1.CurrentVersion.Minor < slot0.Minor or slot0.Major == slot4_1.CurrentVersion.Major and slot0.Minor == slot4_1.CurrentVersion.Minor and slot4_1.CurrentVersion.Build < slot0.Build then
				nowWorld().forceLock = true
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					modal = true,
					locked = true,
					hideNo = true,
					content = i18n("new_version_tip"),
					onYes = function ()
						Application.Quit()
					end,
					onClose = function ()
						Application.Quit()
					end
				})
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
