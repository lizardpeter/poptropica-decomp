package game.ui.elements
{
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   import flash.events.Event;
   import game.creators.ui.ButtonCreator;
   import game.data.ui.ButtonSpec;
   
   public class MultiStateButton extends StandardButton
   {
      
      public static const INIT:String = "init";
      
      public static const DISABLED:String = "disabled";
      
      protected var enabled:Boolean = true;
      
      protected var depressed:Boolean = false;
      
      protected var frameLabels:Vector.<String>;
      
      public function MultiStateButton(param1:MovieClip = null)
      {
         super();
         frameLabels = new Vector.<String>(0);
         this.faces = param1;
         state = "init";
      }
      
      public static function instanceFromButtonSpec(param1:ButtonSpec) : MultiStateButton
      {
         var _loc2_:MultiStateButton = ButtonCreator.createMultiStateButton(param1.displayObjectContainer,param1.clickHandler,param1.container,param1.parentGroup,param1.interactions);
         if(param1.pressAction != null)
         {
            BasicButton.addPressAction(_loc2_,param1.pressAction);
         }
         return _loc2_;
      }
      
      public function get faces() : MovieClip
      {
         return displayObject as MovieClip;
      }
      
      public function set faces(param1:MovieClip) : void
      {
         if(null == param1)
         {
            return;
         }
         displayObject = param1;
         param1.mouseChildren = false;
         for each(var _loc2_:FrameLabel in param1.currentLabels)
         {
            frameLabels.push(_loc2_.name);
         }
         state = "up";
      }
      
      public function get selected() : Boolean
      {
         return depressed;
      }
      
      public function set selected(param1:Boolean) : void
      {
         depressed = param1;
         state = param1 ? "over" : "up";
      }
      
      override public function set state(param1:String) : void
      {
         if(param1 == _state)
         {
            return;
         }
         switch(param1)
         {
            case "init":
               _state = "init";
               return;
            case "disabled":
            case "up":
            case "over":
            case "down":
               showState(param1);
               break;
            default:
               trace("MultiStateButton can\'t show unknown state:",param1);
         }
         _state = param1;
         enabled = param1 != "disabled" && param1 != "init";
         displayObject.mouseEnabled = enabled;
      }
      
      override public function overHandler(param1:Event) : void
      {
         if(enabled)
         {
            state = "over";
         }
      }
      
      override public function outHandler(param1:Event) : void
      {
         if(enabled)
         {
            state = "up";
         }
      }
      
      override public function downHandler(param1:Event) : void
      {
         if(enabled)
         {
            state = "down";
         }
      }
      
      override public function upHandler(param1:Event) : void
      {
         if(enabled)
         {
            state = "over";
         }
      }
      
      protected function showState(param1:String) : void
      {
         var _loc2_:Boolean = false;
         if(param1 == "init")
         {
            return;
         }
         if("disabled" == param1)
         {
            _loc2_ = frameLabels.indexOf("disabled") > -1;
            if(_loc2_)
            {
               (displayObject as MovieClip).gotoAndStop(param1);
            }
            else
            {
               displayObject.alpha = 0.5;
            }
         }
         else
         {
            displayObject.alpha = 1;
            (displayObject as MovieClip).gotoAndStop(param1);
         }
      }
   }
}

