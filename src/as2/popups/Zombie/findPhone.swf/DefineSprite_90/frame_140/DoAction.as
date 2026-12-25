stop();
if(!_root.avatar.checkEvent("zombie_unlockedBunker"))
{
   unlockMC._visible = true;
   magicDoor.gotoAndPlay("showLock");
}
else
{
   _parent._parent._parent.showCamera();
}
