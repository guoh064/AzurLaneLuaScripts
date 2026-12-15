local slot0_0
slot0_0 = class("InstagramOfficialAccountsItem", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0)
	slot0.uiTip = slot0._tf:Find("tip")
	slot0.uiNameText = slot0._tf:Find("name")
end

slot0_0.SetData = function(slot0, slot1)
	slot0.id = slot1

	slot0:RefreshUI()
end

slot0_0.RefreshUI = function(slot0)
	setText(slot0.uiNameText, shortenString(HXSet.hxLan(getProxy(InstagramProxy):GetOfficialAccounts()[slot0.id]:getConfig("title")), 26))
	slot0:RefreshTip()
end

slot0_0.RefreshTip = function(slot0)
	local slot2
	slot2 = getProxy(InstagramProxy):GetOfficialAccounts()[slot0.id]

	if slot2 then
		setActive(slot0.uiTip, slot2:ShouldShowTip())
	end
end

slot0_0.willExit = function(slot0)
	slot0:detach()
end

return slot0_0
