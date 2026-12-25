package game.scenes.timmy.shared.popups
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.ui.popup.HandBookPopup;
   import game.util.DisplayUtils;
   import game.util.PerformanceUtils;
   
   public class DetectiveLogPopup extends HandBookPopup
   {
      
      private const FOREGROUND:String = "foreground";
      
      private const OFFSET_X:Number = 13;
      
      public function DetectiveLogPopup(container:DisplayObjectContainer = null)
      {
         super(container);
         this._ringed = true;
      }
      
      override protected function setupPages() : void
      {
         var pageNum:uint = 0;
         var page:Entity = null;
         super.setupPages();
         if(PerformanceUtils.qualityLevel <= 50)
         {
            pageNum = 1;
            pageNum;
            while(pageNum <= _totalPages)
            {
               page = getEntityById("page" + pageNum);
               if(page)
               {
                  Spatial(page.get(Spatial)).x = Spatial(page.get(Spatial)).x + 13;
               }
               pageNum++;
            }
         }
      }
      
      override protected function pageFlip(entity:Entity, handler:Function = null) : void
      {
         super.pageFlip(entity,handler);
         var contents:MovieClip = super.screen.contents as MovieClip;
         if(PerformanceUtils.qualityLevel <= 50)
         {
            DisplayUtils.moveToTop(contents.getChildByName("foreground"));
         }
      }
      
      override protected function openCover(entity:Entity, other:Entity, opening:Boolean, isPage:Boolean = false, handler:Function = null) : void
      {
         super.openCover(entity,other,opening,isPage,handler);
         var contents:MovieClip = super.screen.contents as MovieClip;
         DisplayUtils.moveToTop(contents.getChildByName("foreground"));
      }
   }
}

