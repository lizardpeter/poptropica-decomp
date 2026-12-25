package game.ui.card
{
   import engine.group.DisplayGroup;
   import flash.display.DisplayObjectContainer;
   import game.components.ui.CardItem;
   import game.data.display.BitmapWrapper;
   import org.osflash.signals.Signal;
   
   public class CardContentView extends DisplayGroup
   {
      
      public var contentLoaded:Signal;
      
      public var canRefresh:Boolean = false;
      
      public var loadingWrapper:BitmapWrapper;
      
      public function CardContentView(param1:DisplayObjectContainer = null)
      {
         super(param1);
         contentLoaded = new Signal();
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.init(param1);
      }
      
      override public function destroy() : void
      {
         if(loadingWrapper)
         {
            loadingWrapper = null;
         }
         super.destroy();
      }
      
      public function create(param1:CardItem, param2:Function = null) : void
      {
      }
      
      public function refresh(param1:CardItem, param2:Function = null) : void
      {
      }
      
      public function start() : void
      {
      }
      
      public function stop() : void
      {
      }
      
      public function update(param1:CardItem) : void
      {
      }
      
      public function bitmapSourceVisible(param1:Boolean = true) : void
      {
      }
   }
}

