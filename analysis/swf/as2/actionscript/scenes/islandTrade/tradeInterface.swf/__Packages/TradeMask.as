class TradeMask
{
   static var Inst;
   static var Lock;
   function TradeMask()
   {
   }
   static function Init(mc)
   {
      Inst = mc;
      mc._visible = false;
      mc.onRollOver = _root.useArrow;
      Lock = 0;
   }
   static function DoShow()
   {
      if(Inst._visible == false)
      {
         Inst._visible = true;
         _root.pauseGame();
         _root.camera.scene.pauseGame();
      }
      Lock++;
   }
   static function DoHide()
   {
      Lock--;
      if(Lock <= 0)
      {
         _root.camera.scene.resumeGame();
         _root.unPauseGame();
         Inst._visible = false;
         Lock = 0;
      }
   }
}
