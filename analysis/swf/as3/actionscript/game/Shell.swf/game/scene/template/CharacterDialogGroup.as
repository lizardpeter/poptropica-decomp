package game.scene.template
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.utils.Dictionary;
   import game.components.entity.Dialog;
   import game.data.scene.characterDialog.Conversation;
   import game.data.scene.characterDialog.DialogData;
   import game.data.scene.characterDialog.DialogParser;
   import game.data.scene.characterDialog.DialogTriggerEvent;
   import game.managers.TextManager;
   import game.systems.entity.character.CharacterDialogSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.scene.SceneDialogSystem;
   import game.systems.ui.WordBalloonSystem;
   import game.ui.characterDialog.DialogTriggerDelegate;
   import game.ui.popup.Popup;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import game.util.SkinUtils;
   
   public class CharacterDialogGroup extends Group implements DialogTriggerDelegate
   {
      
      public static const GROUP_ID:String = "characterDialogGroup";
      
      public var allDialogData:Dictionary;
      
      private var _dialogContainer:DisplayObjectContainer;
      
      public function CharacterDialogGroup()
      {
         super();
         super.id = "characterDialogGroup";
      }
      
      override public function destroy() : void
      {
         shellApi.languageChanged.remove(updateLanguage);
         _dialogContainer = null;
         super.destroy();
      }
      
      public function setupGroup(param1:DisplayGroup, param2:XML, param3:DisplayObjectContainer) : void
      {
         _dialogContainer = param3;
         param1.addChildGroup(this);
         var _loc4_:CharacterDialogSystem = new CharacterDialogSystem();
         _loc4_.defaultDialogContainer = param3;
         _loc4_.cameraLimits = param1 is Scene ? Scene(param1).sceneData.cameraLimits : null;
         param1.addSystem(_loc4_,2);
         param1.addSystem(new SceneDialogSystem(),2);
         param1.addSystem(new WordBalloonSystem(),2);
         param1.addSystem(new FollowTargetSystem(),10);
         addAllDialog(param2);
         var _loc5_:WordBalloonSystem = super.parent.getSystem(WordBalloonSystem) as WordBalloonSystem;
         _loc5_.dialogTriggerDelegate = this;
         shellApi.languageChanged.add(updateLanguage);
      }
      
      public function addAllDialog(param1:XML, param2:Boolean = false) : void
      {
         var _loc8_:DialogParser = null;
         var _loc9_:Conversation = null;
         var _loc7_:Dictionary = null;
         var _loc10_:Entity = null;
         var _loc6_:String = null;
         var _loc5_:int = 0;
         var _loc3_:TextManager = TextManager(shellApi.getManager(TextManager));
         if(param1 != null)
         {
            _loc8_ = new DialogParser(this);
            _loc7_ = _loc8_.parse(param1);
            if(_loc7_ != null)
            {
               for(_loc6_ in _loc7_)
               {
                  for(var _loc4_:String in _loc7_[_loc6_])
                  {
                     if(_loc7_[_loc6_][_loc4_] is Conversation)
                     {
                        _loc9_ = _loc7_[_loc6_][_loc4_];
                        _loc5_ = 0;
                        while(_loc5_ < _loc9_.questions.length)
                        {
                           if(_loc9_.questions[_loc5_].question.style != null)
                           {
                              _loc9_.questions[_loc5_].question.textStyleData = _loc3_.getStyleData("dialog",_loc9_.questions[_loc5_].question.style);
                           }
                           else
                           {
                              _loc9_.questions[_loc5_].question.textStyleData = _loc3_.getStyleData("dialog","default");
                           }
                           if(_loc9_.questions[_loc5_].answer)
                           {
                              if(_loc9_.questions[_loc5_].answer.style != null)
                              {
                                 _loc9_.questions[_loc5_].answer.textStyleData = _loc3_.getStyleData("dialog",_loc9_.questions[_loc5_].answer.style);
                              }
                              else
                              {
                                 _loc9_.questions[_loc5_].answer.textStyleData = _loc3_.getStyleData("dialog","default");
                              }
                           }
                           _loc5_++;
                        }
                     }
                     else if(_loc7_[_loc6_][_loc4_].hasOwnProperty("style") && _loc7_[_loc6_][_loc4_].style != null)
                     {
                        _loc7_[_loc6_][_loc4_].textStyleData = _loc3_.getStyleData("dialog",_loc7_[_loc6_][_loc4_].style);
                     }
                     else
                     {
                        _loc7_[_loc6_][_loc4_].textStyleData = _loc3_.getStyleData("dialog","default");
                     }
                  }
                  _loc10_ = super.parent.getEntityById(_loc6_);
                  if(_loc10_ != null)
                  {
                     addDialog(_loc10_,_loc7_[_loc6_]);
                  }
                  if(param2)
                  {
                     if(this.allDialogData != null)
                     {
                        this.allDialogData[_loc6_] = _loc7_[_loc6_];
                     }
                  }
               }
               if(this.allDialogData == null)
               {
                  this.allDialogData = _loc7_;
               }
            }
         }
      }
      
      private function updateLanguage(param1:XML) : void
      {
         addAllDialog(param1);
      }
      
      private function addDialog(param1:Entity, param2:Dictionary) : void
      {
         var _loc3_:Dialog = param1.get(Dialog);
         if(_loc3_ == null)
         {
            _loc3_ = new Dialog();
            param1.add(_loc3_);
         }
         _loc3_.allDialog = param2;
         super.shellApi.setupEventTrigger(_loc3_);
      }
      
      public function assignDialog(param1:Entity, param2:String = "") : void
      {
         var _loc5_:Id = null;
         var _loc3_:Dialog = null;
         if(!DataUtils.validString(param2))
         {
            _loc5_ = param1.get(Id);
            if(_loc5_)
            {
               param2 = _loc5_.id;
            }
            else
            {
               param2 = param1.name;
            }
         }
         var _loc4_:Dictionary = this.allDialogData[param2];
         if(_loc4_)
         {
            _loc3_ = param1.get(Dialog);
            if(_loc3_ == null)
            {
               _loc3_ = new Dialog();
               param1.add(_loc3_);
            }
            _loc3_.allDialog = _loc4_;
            super.shellApi.setupEventTrigger(_loc3_);
         }
      }
      
      public function handleDialogTriggerEvent(param1:DialogData) : void
      {
         var _loc8_:String = null;
         var _loc12_:String = null;
         var _loc5_:String = null;
         var _loc7_:int = 0;
         var _loc6_:Class = null;
         var _loc10_:Popup = null;
         var _loc4_:String = null;
         var _loc14_:String = null;
         var _loc13_:DialogTriggerEvent = param1.triggerEvent;
         var _loc15_:String = _loc13_.event;
         var _loc9_:Array = _loc13_.args;
         var _loc2_:Boolean = true;
         var _loc3_:ItemGroup = super.getGroupById("itemGroup") as ItemGroup;
         var _loc11_:Function = _loc13_.triggerFirst ? Command.create(startDialog,param1) : null;
         switch(_loc15_)
         {
            case "giveItem":
               _loc7_ = 0;
               _loc8_ = _loc9_[_loc7_];
               while(_loc8_ != null)
               {
                  if(!super.shellApi.checkItemEvent(_loc8_,true))
                  {
                     param1.waitingToStart = _loc13_.triggerFirst;
                     super.shellApi.getItem(_loc8_,null,true,_loc11_);
                  }
                  _loc8_ = _loc9_[++_loc7_];
               }
               break;
            case "takeItem":
               _loc12_ = _loc9_[0];
               _loc5_ = _loc9_[1];
               if(_loc9_[2] != null)
               {
                  _loc2_ = _loc9_[2] == "true";
               }
               if(super.shellApi.checkHasItem(_loc12_))
               {
                  if(_loc2_)
                  {
                     super.shellApi.removeItem(_loc12_);
                  }
                  if(_loc3_)
                  {
                     param1.waitingToStart = _loc13_.triggerFirst;
                     _loc3_.takeItem(_loc12_,_loc5_,"",null,_loc11_);
                  }
               }
               break;
            case "exchangeItems":
               _loc12_ = _loc9_[0];
               _loc8_ = _loc9_[1];
               if(super.shellApi.checkHasItem(_loc12_))
               {
                  super.shellApi.removeItem(_loc12_);
               }
               if(!super.shellApi.checkItemEvent(_loc8_))
               {
                  param1.waitingToStart = _loc13_.triggerFirst;
                  super.shellApi.getItem(_loc8_,null,true,_loc11_);
               }
               break;
            case "completeEvent":
               super.shellApi.completeEvent(_loc9_[0],_loc9_[1]);
               break;
            case "triggerEvent":
               super.shellApi.triggerEvent(_loc9_[0],DataUtils.getBoolean(_loc9_[1]));
               if(_loc9_[1] == "true")
               {
                  shellApi.track(_loc9_[0]);
               }
               break;
            case "openPopup":
               _loc6_ = ClassUtils.getClassByName(_loc9_[0]);
               _loc9_.shift();
               param1.waitingToStart = _loc13_.triggerFirst;
               _loc10_ = new _loc6_(super.shellApi.sceneManager.currentScene.overlayContainer,_loc9_) as Popup;
               _loc10_.popupRemoved.addOnce(_loc11_);
               super.shellApi.sceneManager.currentScene.addChildGroup(_loc10_);
               break;
            case "applyPart":
               _loc4_ = String(_loc9_[0]);
               _loc14_ = String(_loc9_[1]);
               SkinUtils.getSkinPart(super.shellApi.player,_loc4_).setValue(_loc14_);
         }
      }
      
      private function startDialog(param1:DialogData, ... rest) : void
      {
         param1.waitingToStart = false;
      }
   }
}

