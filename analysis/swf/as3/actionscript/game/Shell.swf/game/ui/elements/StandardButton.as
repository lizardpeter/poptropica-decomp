package game.ui.elements
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   public class StandardButton extends BasicButton
   {
      
      public static const UP:String = "up";
      
      public static const OVER:String = "over";
      
      public static const DOWN:String = "down";
      
      public var label:String;
      
      protected var _state:String;
      
      public function StandardButton()
      {
         super();
      }
      
      public function setPosition(param1:int, param2:int) : void
      {
         super.displayObject.x = param1;
         super.displayObject.y = param2;
      }
      
      public function get state() : String
      {
         return _state;
      }
      
      public function set state(param1:String) : void
      {
         _state = param1;
         MovieClip(super.displayObject).gotoAndStop(_state);
      }
      
      public function overHandler(param1:Event) : void
      {
         if(_state != "down")
         {
            state = "over";
         }
      }
      
      public function downHandler(param1:Event) : void
      {
         state = "down";
      }
      
      public function upHandler(param1:Event) : void
      {
         state = "up";
      }
      
      public function outHandler(param1:Event) : void
      {
         state = "up";
      }
      
      public function clickHandler(param1:Event) : void
      {
      }
   }
}

