function chooseEvent()
{
   _root.camera.scene.char.loadScene(this.desc[0], this.desc[1], this.desc[2], _root.island);
}
btn1.desc = ["Archery", 820, 450];
btn2.desc = ["Diving", 352, 260];
btn3.desc = ["Hurdles", 230, 442];
btn4.desc = ["Javelin", 256, 573];
btn5.desc = ["LongJump", 378, 930];
btn6.desc = ["PoleVault", 134, 1150];
btn7.desc = ["WeightLift", 870, 1495];
btn8.desc = ["Shotput", 512, 705];
btn9.desc = ["TripleJump", 126, 780];
btnEventNames = ["tribal_archeryCompleted", "tribal_divingCompleted", "tribal_hurdlesCompleted", "tribal_javelinCompleted", "tribal_longJumpCompleted", "tribal_poleVaultCompleted", "tribal_powerLiftingCompleted", "tribal_shotPutCompleted", "tribal_tripleJumpCompleted"];
for(i = 1; i <= 9; i++)
{
   btn = this["btn" + i];
   ic = this["icon" + i];
   btnEventName = btnEventNames[i - 1];
   if(notMember && i != 8)
   {
      btn._visible = false;
      ic._alpha = 40;
   }
   else if(_root.avatar.checkEvent(btnEventName))
   {
      btn._visible = false;
      ic._alpha = 30;
      completedClip = attachMovie("Completed", "completedClip" + getNextHighestDepth(), getNextHighestDepth());
      completedClip._x = ic._x;
      completedClip._y = ic._y;
   }
   else
   {
      btn.onRollOver = _root.useArrow;
      btn.onRelease = chooseEvent;
   }
}
