btnUse.onRelease = function()
{
   _root.manualSay(_root.camera.scene.char, "The bag is\nout of wind.");
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
