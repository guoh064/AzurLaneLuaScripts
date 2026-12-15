local slot1_0
slot1_0 = class("MacroCommand", import("..observer.Notifier"))

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)

	slot0.subCommands = {}

	slot0:initializeMacroCommand()
end

slot1_0.initializeMacroCommand = function(slot0)
end

slot1_0.addSubCommand = function(slot0, slot1)
	table.insert(slot0.subCommands, slot1)
end

slot1_0.execute = function(slot0, slot1)
	while #slot0.subCommands > 0 do
		slot3 = table.remove(slot0.subCommands, 1).New()

		slot3:initializeNotifier(slot0.multitonKey)
		slot3:execute(slot1)
	end
end

return slot1_0
