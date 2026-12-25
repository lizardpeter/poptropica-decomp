stop();
romeroBio._visible = _root.avatar.checkEvent("zombie_givenQuest");
romeroLogin._visible = _root.avatar.checkEvent("zombie_gotRomeroPass");
romeroReceipt._visible = _root.avatar.checkEvent("zombie_gotRomeroReceipt");
if(_root.avatar.FunBrain_so.data.zombieClueFrame == 2 || _root.avatar.FunBrain_so.data.zombieClueFrame == 3)
{
   _root.avatar.FunBrain_so.data.zombieClueFrame = 1;
}
