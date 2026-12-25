takeClick.onRollOver = _root.useArrow;
btnClose.onRelease = function()
{
   _root.camera.scene.char.exitRoom(this);
};
btnRetry.onRelease = function()
{
   _root.camera.scene.char.exitRoom(this);
};
if(_root.desc == "Cathedral2")
{
   fldInfo.text = "Mordred was too much for you! Want to try again?";
   btnClose.desc = ["Cathedral1", 974, 2570];
   btnRetry.desc = ["Cathedral2", 30, 760];
}
else if(_root.desc == "Ice3")
{
   fldInfo.text = "You've been iced!\nWant to try again?";
   btnClose.desc = ["Ice2", 895, 635];
   btnRetry.desc = ["Ice3", 176, 800];
}
else if(_root.desc == "Fire3")
{
   fldInfo.text = "You couldn't take the heat! Want to try again?";
   btnClose.desc = ["Fire2", 80, 1734];
   btnRetry.desc = ["Fire3", 1226, 745];
}
else
{
   btnClose.desc = ["Astrozone1", 100, 800];
   btnRetry.desc = ["Astrozone1", 100, 800];
}
