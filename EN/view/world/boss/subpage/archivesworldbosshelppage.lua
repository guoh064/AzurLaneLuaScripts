local slot0_0
slot0_0 = class("ArchivesWorldBossHelpPage", import(".WorldBossHelpPage"))

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)
	setActive(slot0.worldBtn, false)
end

return slot0_0
