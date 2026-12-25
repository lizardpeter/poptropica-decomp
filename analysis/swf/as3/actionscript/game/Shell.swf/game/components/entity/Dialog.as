package game.components.entity
{
   import ash.core.Component;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.data.scene.characterDialog.DialogData;
   import org.osflash.signals.Signal;
   
   public class Dialog extends Component
   {
      
      public static const MIN_DIALOG_SPEED:Number = 0.5;
      
      public static const DEFAULT_DIALOG_SPEED:Number = 2;
      
      public static const MAX_DIALOG_SPEED:Number = 3;
      
      public var allDialog:Dictionary;
      
      public var current:*;
      
      public var complete:Signal = new Signal(DialogData);
      
      public var start:Signal = new Signal(DialogData);
      
      public var speaking:Boolean = false;
      
      public var faceSpeaker:Boolean = true;
      
      public var dialogPositionPercents:Point;
      
      public var allowOverwrite:Boolean = false;
      
      public var initiated:Boolean = false;
      
      public var blockTriggerEvents:Boolean = false;
      
      public var stoppedToListen:Boolean;
      
      private var _container:DisplayObjectContainer;
      
      public var _sayCurrent:Boolean = false;
      
      public var _manualSay:*;
      
      private var _removedEvent:String;
      
      private var _balloonPath:String = "ui/elements/wordBalloon.swf";
      
      public function Dialog()
      {
         super();
      }
      
      override public function destroy() : void
      {
         complete.removeAll();
         start.removeAll();
         super.destroy();
      }
      
      public function get container() : DisplayObjectContainer
      {
         return this._container;
      }
      
      public function set container(param1:DisplayObjectContainer) : void
      {
         this._container = param1;
      }
      
      public function eventTriggered(param1:String, param2:Boolean = true, param3:Boolean = false, param4:String = null) : void
      {
         var _loc5_:* = undefined;
         if(this.allDialog != null && !blockTriggerEvents)
         {
            _loc5_ = this.allDialog[param1];
            if(_loc5_ != null)
            {
               if(param2)
               {
                  if(this.current)
                  {
                     if(param4 == null || param4 == this.current.event || _removedEvent != null && _removedEvent != _loc5_.event)
                     {
                        if(param4 != null)
                        {
                           if(param4 == this.current.event)
                           {
                              _removedEvent = param4;
                           }
                        }
                        if(!param3 || param3 && _loc5_.triggeredByEvent != param1)
                        {
                           this.current = _loc5_;
                        }
                     }
                  }
                  else if(!param3 || param3 && _loc5_.triggeredByEvent != param1)
                  {
                     this.current = _loc5_;
                  }
                  if(param4 == null)
                  {
                     _removedEvent = null;
                  }
               }
               if(_loc5_.triggeredByEvent == param1 && param4 == null && !param3)
               {
                  if(param2)
                  {
                     _sayCurrent = true;
                  }
                  else
                  {
                     _manualSay = _loc5_;
                  }
               }
            }
         }
      }
      
      public function set balloonPath(param1:String) : void
      {
         _balloonPath = param1;
      }
      
      public function get balloonPath() : String
      {
         return _balloonPath;
      }
      
      public function getDialog(param1:String) : *
      {
         if(this.allDialog != null)
         {
            return this.allDialog[param1];
         }
         return null;
      }
      
      public function say(param1:*) : void
      {
         _manualSay = param1;
      }
      
      public function sayCurrent() : void
      {
         _sayCurrent = true;
      }
      
      public function sayById(param1:String) : void
      {
         _manualSay = getDialog(param1);
      }
      
      public function setCurrentById(param1:String) : void
      {
         this.current = getDialog(param1);
      }
      
      public function replaceKeyword(param1:String, param2:String) : void
      {
         var _loc3_:* = undefined;
         for(var _loc4_:String in this.allDialog)
         {
            _loc3_ = this.allDialog[_loc4_];
            if(_loc3_ is DialogData)
            {
               DialogData(_loc3_).dialog = DialogData(_loc3_).dialog.replace(param1,param2);
            }
            else if(_loc3_ is String)
            {
               this.allDialog[_loc4_] = String(_loc3_).replace(param1,param2);
            }
         }
      }
   }
}

