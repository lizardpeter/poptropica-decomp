package game.scenes.shrink.bedroomShrunk01.Popups
{
   import flash.display.DisplayObjectContainer;
   import game.scenes.shrink.ShrinkEvents;
   import game.ui.popup.OneShotPopup;
   
   public class DiaryPagePopup extends OneShotPopup
   {
      
      public const CLOSE_DIARY:String = "close_diary";
      
      private var shrink:ShrinkEvents;
      
      public function DiaryPagePopup(container:DisplayObjectContainer = null)
      {
         super(container);
         configData("diary_page.swf","scenes/shrink/bedroomShrunk01/");
      }
      
      override public function loaded() : void
      {
         super.loaded();
         setUp();
      }
      
      private function setUp() : void
      {
         if(shellApi.checkEvent("diary_restored"))
         {
            content.halfPage.visible = false;
         }
         else
         {
            content.fullPage.visible = false;
         }
      }
      
      override public function close(removeOnClose:Boolean = true, onCloseHandler:Function = null) : void
      {
         shellApi.triggerEvent("close_diary");
         if(shellApi.checkEvent("diary_restored"))
         {
            shellApi.triggerEvent("lemon_paper_light",true);
         }
         super.close();
      }
   }
}

