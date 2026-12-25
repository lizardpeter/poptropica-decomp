class TradeMask
{
   function TradeMask()
   {
   }
   static function Init(mc)
   {
      TradeMask.Inst = mc;
      mc._visible = false;
      mc.onRollOver = _root.useArrow;
      TradeMask.Lock = 0;
   }
   static function DoShow()
   {
      if(TradeMask.Inst._visible == false)
      {
         TradeMask.Inst._visible = true;
         _root.pauseGame();
         _root.camera.scene.pauseGame();
      }
      TradeMask.Lock++;
   }
   static function DoHide()
   {
      TradeMask.Lock--;
      if(TradeMask.Lock <= 0)
      {
         _root.camera.scene.resumeGame();
         _root.unPauseGame();
         TradeMask.Inst._visible = false;
         TradeMask.Lock = 0;
      }
   }
}
