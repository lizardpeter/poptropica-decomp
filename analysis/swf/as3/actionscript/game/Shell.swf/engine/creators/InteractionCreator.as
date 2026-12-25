package engine.creators
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import flash.display.DisplayObjectContainer;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import game.ui.elements.UIElement;
   import org.osflash.signals.Signal;
   import org.osflash.signals.natives.NativeSignal;
   
   public class InteractionCreator
   {
      
      public static const UP:String = "up";
      
      public static const DOWN:String = "down";
      
      public static const OVER:String = "over";
      
      public static const CLICK:String = "click";
      
      public static const MOVE:String = "move";
      
      public static const OUT:String = "out";
      
      public static const RELEASE_OUT:String = "releaseOutside";
      
      public static const KEY_UP:String = "keyUp";
      
      public static const KEY_DOWN:String = "keyDown";
      
      private static const ALL:Vector.<String> = new <String>["up","down","over","click","move","out","releaseOutside","keyUp","keyDown"];
      
      public function InteractionCreator()
      {
         super();
      }
      
      public static function create(param1:DisplayObjectContainer, param2:String) : NativeSignal
      {
         var _loc3_:NativeSignal = null;
         switch(param2)
         {
            case "up":
               _loc3_ = new NativeSignal(param1,"mouseUp",MouseEvent);
               break;
            case "down":
               _loc3_ = new NativeSignal(param1,"mouseDown",MouseEvent);
               break;
            case "over":
               _loc3_ = new NativeSignal(param1,"mouseOver",MouseEvent);
               break;
            case "click":
               _loc3_ = new NativeSignal(param1,"click",MouseEvent);
               break;
            case "move":
               _loc3_ = new NativeSignal(param1,"mouseMove",MouseEvent);
               break;
            case "out":
               _loc3_ = new NativeSignal(param1,"mouseOut",MouseEvent);
               break;
            case "releaseOutside":
               _loc3_ = new NativeSignal(param1,"releaseOutside",MouseEvent);
               break;
            case "keyUp":
               _loc3_ = new NativeSignal(param1.stage,"keyUp",KeyboardEvent);
               break;
            case "keyDown":
               _loc3_ = new NativeSignal(param1.stage,"keyDown",KeyboardEvent);
         }
         return _loc3_;
      }
      
      public static function addToUIElement(param1:UIElement, param2:Array = null) : UIElement
      {
         var _loc3_:String = null;
         var _loc4_:Number = NaN;
         if(param2 == null)
         {
            param2 = new Array("click","down","up","over","out");
         }
         _loc4_ = 0;
         while(_loc4_ < param2.length)
         {
            _loc3_ = param2[_loc4_];
            param1[_loc3_] = InteractionCreator.create(param1.displayObject,_loc3_);
            _loc4_++;
         }
         return param1;
      }
      
      public static function addToComponent(param1:DisplayObjectContainer, param2:Array, param3:Interaction) : Interaction
      {
         var _loc5_:String = null;
         var _loc4_:NativeSignal = null;
         var _loc6_:Signal = null;
         var _loc7_:Number = NaN;
         _loc7_ = 0;
         while(_loc7_ < param2.length)
         {
            _loc5_ = param2[_loc7_];
            _loc4_ = InteractionCreator.create(param1,_loc5_);
            _loc6_ = new Signal(Entity);
            _loc4_.add(param3[_loc5_ + "Handler"]);
            param3[_loc5_] = _loc6_;
            param3[_loc5_ + "Native"] = _loc4_;
            _loc7_++;
         }
         return param3;
      }
      
      public static function addToEntity(param1:Entity, param2:Array, param3:DisplayObjectContainer = null) : Interaction
      {
         var _loc4_:Display = null;
         var _loc5_:Interaction = null;
         if(param3 == null)
         {
            _loc4_ = param1.get(Display);
            if(!_loc4_)
            {
               trace("Error :: InteractionCreator :: addToEntity :: Entity must have a Display component.");
               return null;
            }
            param3 = _loc4_.displayObject;
            _loc4_.interactive = true;
         }
         if(param3 != null)
         {
            param3.mouseEnabled = true;
            _loc5_ = new Interaction();
            addToComponent(param3,param2,_loc5_);
            param1.add(_loc5_);
            return _loc5_;
         }
         return null;
      }
      
      public static function refresh(param1:Entity, param2:DisplayObjectContainer = null) : void
      {
         var _loc5_:Display = null;
         var _loc4_:String = null;
         var _loc3_:NativeSignal = null;
         var _loc7_:* = null;
         var _loc8_:int = 0;
         var _loc6_:Interaction = param1.get(Interaction);
         if(_loc6_)
         {
            if(param2 == null)
            {
               _loc5_ = param1.get(Display);
               if(!_loc5_)
               {
                  trace("Error :: InteractionCreator :: addToEntity :: Entity must have a Display component.");
                  return;
               }
               param2 = _loc5_.displayObject;
               _loc5_.interactive = true;
            }
            if(param2 != null)
            {
               param2.mouseEnabled = true;
               _loc8_ = 0;
               while(_loc8_ < ALL.length)
               {
                  _loc4_ = ALL[_loc8_];
                  _loc3_ = _loc6_[_loc4_ + "Native"] as NativeSignal;
                  if(_loc3_)
                  {
                     _loc3_.removeAll();
                     _loc3_ = InteractionCreator.create(param2,_loc4_);
                     _loc3_.add(_loc6_[_loc4_ + "Handler"]);
                  }
                  _loc8_++;
               }
            }
         }
      }
   }
}

