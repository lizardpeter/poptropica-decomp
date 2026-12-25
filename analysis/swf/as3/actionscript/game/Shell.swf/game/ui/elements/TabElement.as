package game.ui.elements
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import game.components.timeline.Timeline;
   
   public class TabElement
   {
      
      public var displayObject:DisplayObjectContainer;
      
      public var index:uint;
      
      public var buttonEntity:Entity;
      
      public var id:String;
      
      public var title:String;
      
      protected const OPEN:String = "open";
      
      protected const CLOSE:String = "close";
      
      protected const OPENED:String = "opened";
      
      protected const CLOSED:String = "closed";
      
      public function TabElement(param1:String = "", param2:String = "")
      {
         super();
         this.id = param1;
         this.title = param2;
      }
      
      public function init() : void
      {
      }
      
      public function setOpened(param1:Boolean = false) : void
      {
         if(param1)
         {
            Timeline(buttonEntity.get(Timeline)).gotoAndStop("opened");
         }
         else
         {
            Timeline(buttonEntity.get(Timeline)).gotoAndStop("closed");
         }
      }
      
      public function open(param1:Function = null) : void
      {
         var _loc2_:Timeline = buttonEntity.get(Timeline);
         _loc2_.gotoAndPlay("open");
         if(param1 != null)
         {
            _loc2_.handleLabel("opened",param1);
         }
      }
      
      public function close(param1:Function = null) : void
      {
         var _loc2_:Timeline = buttonEntity.get(Timeline);
         _loc2_.gotoAndPlay("close");
         if(param1 != null)
         {
            _loc2_.handleLabel("opened",param1);
         }
      }
   }
}

