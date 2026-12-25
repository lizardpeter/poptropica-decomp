if(_root.avatar.checkEvent("shrink_readBlankPaper"))
{
   btnUse._visible = false;
}
else
{
   btnExamine._visible = false;
   secretMessage._visible = false;
}
btnUse.onRelease = function()
{
   if(_root.desc == "BedroomShrunk01")
   {
      _root.camera.scene.useBlankPaper();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "Why would I use\nthe paper here?");
   }
   _root.closePopup();
};
btnExamine.onRelease = function()
{
   _root.popup("Shrink/blankPaper.swf", true);
};
interactive = true;
