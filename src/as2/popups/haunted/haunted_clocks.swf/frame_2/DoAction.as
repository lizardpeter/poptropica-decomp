function checkHand(clip)
{
   if(Math.abs(clip._rotation - 90) < 20)
   {
      return true;
   }
   else
   {
      return false;
   }
}
clock2.hand2._rotation += 180;
onEnterFrame = function()
{
   clock1.speed = (0 - (_xmouse - (stageWidth + 50))) / 50;
   clock2.speed = (_xmouse - -50) / 50;
   clock1.moveHands();
   clock2.moveHands();
   if(checkHand(clock1.hand1) && checkHand(clock1.hand2))
   {
      if(!clock1.springing)
      {
         clock1.showSkull();
      }
   }
   if(checkHand(clock2.hand1) && checkHand(clock2.hand2))
   {
      if(!clock2.springing)
      {
         clock2.showSkull();
      }
   }
   if(checkHand(clock1.hand1) && checkHand(clock1.hand2) && checkHand(clock2.hand1) && checkHand(clock2.hand2))
   {
      clock1.hand1._rotation = 90;
      clock1.hand2._rotation = 90;
      clock2.hand1._rotation = 90;
      clock2.hand2._rotation = 90;
      _root.popupBack.btnClose._visible = false;
      wait = 0;
      _root.pointer.gotoAndStop("loading");
      onEnterFrame = function()
      {
         wait++;
         if(wait > 120)
         {
            delete onEnterFrame;
            _root.camera.scene.showLantern();
            _root.popupBack.btnClose.onRelease();
         }
      };
   }
};
