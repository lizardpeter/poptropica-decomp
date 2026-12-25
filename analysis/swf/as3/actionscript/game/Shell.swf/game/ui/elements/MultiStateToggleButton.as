package game.ui.elements
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import game.util.MovieClipUtils;
   import game.util.PlatformUtils;
   
   public class MultiStateToggleButton extends MultiStateButton
   {
      
      public static const SELECTED_UP:String = "selectedUp";
      
      public static const SELECTED_OVER:String = "selectedOver";
      
      public static const SELECTED_DOWN:String = "selectedDown";
      
      public static const SELECTED_DISABLED:String = "selectedDisabled";
      
      protected var selectedPressAction:Function;
      
      protected var groupMember:Boolean = false;
      
      public function MultiStateToggleButton(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override public function set selected(param1:Boolean) : void
      {
         depressed = param1;
         state = param1 ? "selectedUp" : "up";
      }
      
      public function set activated(param1:Boolean) : void
      {
         if(param1)
         {
            state = selected ? "selectedUp" : "up";
         }
         else
         {
            state = "disabled";
         }
      }
      
      public function get grouped() : Boolean
      {
         return groupMember;
      }
      
      public function set grouped(param1:Boolean) : void
      {
         groupMember = param1;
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
            case "over":
            case "selectedOver":
            case "up":
            case "selectedUp":
            case "down":
            case "selectedDown":
            case "disabled":
               showState(param1);
               break;
            default:
               trace("MultiStateToggleButton can\'t show unknown state:",param1);
         }
         if("disabled" == param1)
         {
            _state = selected ? "selectedDisabled" : "disabled";
         }
         else
         {
            _state = param1;
         }
         enabled = param1 != "disabled";
         displayObject.mouseEnabled = enabled;
      }
      
      override public function overHandler(param1:Event) : void
      {
         if(enabled)
         {
            state = selected ? "selectedOver" : "over";
         }
      }
      
      override public function outHandler(param1:Event) : void
      {
         if(enabled)
         {
            state = selected ? "selectedUp" : "up";
         }
      }
      
      override public function downHandler(param1:Event) : void
      {
         if(enabled)
         {
            state = selected ? "down" : "selectedDown";
         }
      }
      
      override public function upHandler(param1:Event) : void
      {
         if(enabled)
         {
            if(!grouped)
            {
               selected = !selected;
            }
            if(PlatformUtils.isMobileOS)
            {
               outHandler(null);
            }
            else
            {
               state = selected ? "selectedOver" : "over";
            }
         }
      }
      
      override protected function showState(param1:String) : void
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
               (displayObject as MovieClip).gotoAndStop(selected ? "selectedDisabled" : "disabled");
            }
            else
            {
               displayObject.alpha = 0.5;
            }
         }
         else
         {
            displayObject.alpha = 1;
            if(MovieClipUtils.hasLabel(displayObject as MovieClip,param1))
            {
               (displayObject as MovieClip).gotoAndStop(param1);
            }
         }
      }
   }
}

