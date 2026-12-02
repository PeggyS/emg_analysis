function cm = definePatchCM(h_fig, h_patch)
%define the context menu for patches

cm = uicontextmenu(h_fig);
uimenu(cm, "Text", "Delete", "MenuSelectedFcn", @deletePatch, "UserData", h_patch)

end

function deletePatch(src, event)
h_patch = src.UserData;
delete(h_patch)
end