package game.scenes.custom
{
   import flash.display.DisplayObjectContainer;
   
   public class AdStartQuestPopup extends AdStartPopup
   {
      
      public function AdStartQuestPopup()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         _gameType = "Quest";
         super.init(container);
      }
   }
}

