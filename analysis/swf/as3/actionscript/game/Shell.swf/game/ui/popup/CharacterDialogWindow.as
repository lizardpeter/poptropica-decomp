package game.ui.popup
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.Talk;
   import game.components.scene.SceneInteraction;
   import game.components.ui.ToolTip;
   import game.creators.ui.WordBalloonCreator;
   import game.data.TimedEvent;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.CharacterDialogGroup;
   import game.scene.template.CharacterGroup;
   import game.util.DataUtils;
   import game.util.SceneUtil;
   import org.osflash.signals.Signal;
   
   public class CharacterDialogWindow extends Popup
   {
      
      public var messageComplete:Signal;
      
      private var _currentDialogEvent:String;
      
      private var _closeOnComplete:Boolean = false;
      
      private var _removeOnComplete:Boolean = false;
      
      private var _characterDialogGroup:CharacterDialogGroup;
      
      public var useLocalDialog:Boolean = true;
      
      public var useLocalNpcs:Boolean = true;
      
      public var dataPrefix:String = "";
      
      protected var allDialogData:Dictionary;
      
      private var _charEntity:Entity;
      
      private var _textField:TextField;
      
      private const TALK_DELAY:int = 90;
      
      private var _dialogTimedEvent:TimedEvent;
      
      public function CharacterDialogWindow(param1:DisplayObjectContainer = null)
      {
         super(param1);
         this.messageComplete = new Signal();
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.init(param1);
         super._defaultCursor = null;
         load();
      }
      
      public function configData(param1:String = "", param2:String = "", param3:Boolean = true, param4:Boolean = true) : void
      {
         super.groupPrefix = param1;
         super.screenAsset = param2;
         this.useLocalNpcs = param3;
         this.useLocalDialog = param4;
      }
      
      override public function destroy() : void
      {
         _characterDialogGroup = null;
         _charEntity = null;
         _currentDialogEvent = null;
         _dialogTimedEvent = null;
         _textField = null;
         SceneUtil.getDialogComplete(this).remove(onDialogComplete);
         super.destroy();
      }
      
      override public function load() : void
      {
         var _loc1_:Array = [];
         if(DataUtils.validString(super.screenAsset))
         {
            _loc1_.push(super.screenAsset);
         }
         if(this.useLocalNpcs)
         {
            _loc1_.push("npcs.xml");
         }
         if(this.useLocalDialog)
         {
            _loc1_.push("dialog.xml");
         }
         if(_loc1_.length > 0)
         {
            super.shellApi.fileLoadComplete.addOnce(loaded);
            super.loadFiles(_loc1_);
         }
         else
         {
            loaded();
         }
      }
      
      override public function loaded() : void
      {
         super.preparePopup();
         var _loc1_:CharacterGroup = new CharacterGroup();
         _loc1_.addToolTips = false;
         var _loc2_:DisplayObjectContainer = super.groupContainer;
         if(super.screen)
         {
            _loc2_ = super.screen;
            super.screen.mouseChildren = false;
            super.screen.mouseEnabled = false;
         }
         if(this.useLocalNpcs)
         {
            _loc1_.setupGroup(this,_loc2_,super.getData("npcs.xml"),onCharactersLoaded);
         }
         if(this.useLocalDialog)
         {
            _characterDialogGroup = new CharacterDialogGroup();
            _characterDialogGroup.setupGroup(this,super.getData("dialog.xml"),_loc2_);
         }
         else
         {
            _characterDialogGroup = super.parent.getGroupById("characterDialogGroup") as CharacterDialogGroup;
            if(_characterDialogGroup == null)
            {
               _characterDialogGroup = new CharacterDialogGroup();
               _characterDialogGroup.setupGroup(shellApi.currentScene,shellApi.currentScene.getData(shellApi.currentScene.groupPrefix + "dialog.xml"),_loc2_);
            }
         }
         this.allDialogData = _characterDialogGroup.allDialogData;
         SceneUtil.getDialogComplete(this).add(onDialogComplete);
      }
      
      protected function onCharactersLoaded() : void
      {
         super.groupContainer.mouseChildren = false;
         super.groupContainer.mouseEnabled = false;
         super.container.mouseEnabled = false;
         super.groupReady();
      }
      
      public function adjustChar(param1:String, param2:DisplayObjectContainer = null, param3:Point = null, param4:Number = NaN, param5:Boolean = true) : void
      {
         var _loc6_:Sleep = null;
         _charEntity = super.getEntityById(param1);
         if(_charEntity == null)
         {
            return;
         }
         if(param2)
         {
            Display(_charEntity.get(Display)).setContainer(param2);
         }
         else
         {
            Display(_charEntity.get(Display)).setContainer(super.screen);
         }
         var _loc7_:Spatial = _charEntity.get(Spatial);
         if(param3)
         {
            _loc7_.x = param3.x;
            _loc7_.y = param3.y;
         }
         if(!isNaN(param4))
         {
            _loc7_.scale = param4;
         }
         if(param5)
         {
            _loc6_ = _charEntity.get(Sleep);
            if(_loc6_ == null)
            {
               _loc6_ = new Sleep();
               _charEntity.add(_loc6_);
            }
            _loc6_.sleeping = true;
            _loc6_.ignoreOffscreenSleep = true;
         }
         _characterDialogGroup.assignDialog(_charEntity);
         _charEntity.remove(Interaction);
         _charEntity.remove(ToolTip);
         _charEntity.remove(SceneInteraction);
      }
      
      public function assignTextField(param1:TextField = null, param2:DisplayObjectContainer = null, param3:Point = null) : void
      {
         if(param1)
         {
            _textField = param1;
         }
         if(_textField)
         {
            if(param2)
            {
               param2.addChild(_textField);
            }
            if(param3)
            {
               _textField.x = param3.x;
               _textField.y = param3.y;
            }
         }
      }
      
      public function playMessage(param1:String, param2:Boolean = true, param3:Boolean = false, param4:Boolean = false) : void
      {
         var _loc5_:Dialog = null;
         var _loc6_:DialogData = null;
         if(_textField)
         {
            if(_charEntity)
            {
               Sleep(_charEntity.get(Sleep)).sleeping = false;
               _loc5_ = _charEntity.get(Dialog) as Dialog;
               _loc6_ = DialogData(_loc5_.getDialog(param1));
               if(_loc6_ == null)
               {
                  closeMessage();
                  return;
               }
            }
            _textField.text = "";
            _currentDialogEvent = param1;
            _closeOnComplete = param3;
            _removeOnComplete = param4;
            if(param2 && !super.isOpened)
            {
               openTransition();
            }
            else
            {
               triggerDialogue();
            }
         }
      }
      
      protected function openTransition() : void
      {
         if(!super.isOpened)
         {
            super.open(triggerDialogue);
         }
         else
         {
            triggerDialogue();
         }
      }
      
      protected function closeTransition() : void
      {
         if(super.isOpened)
         {
            super.close(_removeOnComplete,messageClose);
         }
         else
         {
            messageClose();
            if(_removeOnComplete)
            {
               super.remove();
            }
         }
      }
      
      protected function triggerDialogue() : void
      {
         var _loc1_:Dialog = null;
         var _loc2_:DialogData = null;
         var _loc3_:Talk = null;
         if(_charEntity)
         {
            Sleep(_charEntity.get(Sleep)).sleeping = false;
            _loc1_ = _charEntity.get(Dialog) as Dialog;
            _loc1_.allowOverwrite = true;
            _loc2_ = DialogData(_loc1_.getDialog(_currentDialogEvent));
            _loc3_ = _charEntity.get(Talk);
            if(_loc3_ != null)
            {
               _loc3_.isStart = true;
            }
            showDialog(_loc2_);
         }
      }
      
      protected function showDialog(param1:DialogData) : void
      {
         if(_dialogTimedEvent != null)
         {
            _dialogTimedEvent.stop();
         }
         _textField.htmlText = param1.dialog;
         var _loc2_:Number = param1.timeOverride;
         if(isNaN(_loc2_))
         {
            _loc2_ = WordBalloonCreator.getDialogTime(param1.dialog,super.shellApi.profileManager.active.dialogSpeed);
         }
         _dialogTimedEvent = SceneUtil.addTimedEvent(this,new TimedEvent(_loc2_,1,Command.create(onDialogComplete,param1)));
      }
      
      protected function onDialogComplete(param1:DialogData = null) : void
      {
         var _loc2_:Talk = null;
         if(_charEntity != null)
         {
            _loc2_ = _charEntity.get(Talk);
            if(_loc2_ != null)
            {
               _loc2_.isEnd = true;
            }
         }
         if(param1.link != null)
         {
            playMessage(param1.link,false,true);
         }
         else
         {
            closeMessage();
         }
      }
      
      protected function closeMessage() : void
      {
         _textField.text = "";
         if(_removeOnComplete || _closeOnComplete)
         {
            closeTransition();
         }
         else
         {
            messageClose(true);
         }
      }
      
      protected function messageClose(param1:Boolean = true) : void
      {
         var _loc2_:Sleep = null;
         if(param1)
         {
            if(_charEntity != null)
            {
               _loc2_ = _charEntity.get(Sleep);
               if(_loc2_ == null)
               {
                  _loc2_ = new Sleep();
                  _charEntity.add(_loc2_);
               }
               _loc2_.sleeping = true;
            }
         }
         this.messageComplete.dispatch();
      }
      
      public function get charEntity() : Entity
      {
         return _charEntity;
      }
      
      public function set charEntity(param1:Entity) : void
      {
         _charEntity = param1;
      }
      
      public function get textField() : TextField
      {
         return _textField;
      }
      
      public function set textField(param1:TextField) : void
      {
         _textField = param1;
      }
      
      public function get currentDialogEvent() : String
      {
         return _currentDialogEvent;
      }
      
      public function set currentDialogEvent(param1:String) : void
      {
         _currentDialogEvent = param1;
      }
   }
}

