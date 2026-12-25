package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.utils.Dictionary;
   import game.components.entity.character.part.SkinPart;
   import game.components.timeline.Timeline;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.CharacterGroup;
   import game.systems.actionChain.ActionCommand;
   import game.ui.elements.ConfirmationDialogBox;
   import game.util.CharUtils;
   import game.util.SkinUtils;
   
   public class SetSkinAction extends ActionCommand
   {
      
      private var partType:String;
      
      private var partId:*;
      
      private var permanent:Boolean;
      
      private var waitForLoad:Boolean;
      
      private var revert:Boolean = false;
      
      private var _charType:String;
      
      private var _oldParts:Dictionary = new Dictionary();
      
      private var _callback:Function;
      
      private var _counter:int = 0;
      
      public function SetSkinAction(param1:*, param2:String, param3:*, param4:Boolean = false, param5:Boolean = false, param6:Boolean = false)
      {
         super();
         if(param1 is Entity)
         {
            this.entity = param1;
         }
         else if(param1 is String)
         {
            _charType = param1;
         }
         this.partType = param2;
         this.partId = param3;
         this.permanent = param4;
         this.waitForLoad = param5;
         this.revert = param6;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc8_:Vector.<Entity> = undefined;
         var _loc12_:String = null;
         var _loc6_:* = undefined;
         var _loc9_:int = 0;
         var _loc14_:Array = null;
         var _loc13_:Array = null;
         var _loc7_:String = null;
         var _loc4_:Array = null;
         var _loc10_:int = 0;
         var _loc5_:* = undefined;
         _callback = param1;
         _counter = 0;
         if(_charType)
         {
            _loc12_ = param2.shellApi.island;
            if(_loc12_ == "con1" || _loc12_ == "con2" || _loc12_ == "con3")
            {
               showBlockDialog(param2);
               param1();
               return;
            }
            _loc8_ = CharacterGroup(param2.getGroupById("characterGroup")).getNPCs(_charType);
         }
         else
         {
            if(!entity)
            {
               param1();
               return;
            }
            _loc8_ = new <Entity>[entity];
         }
         if(partId is String)
         {
            _loc9_ = int(partId.indexOf("|"));
            if(_loc9_ != -1)
            {
               _loc14_ = [];
               _loc13_ = [];
               _loc7_ = partId.substr(2,_loc9_ - 2);
               if(_loc7_ != "")
               {
                  _loc14_ = _loc7_.split(",");
               }
               _loc7_ = partId.substr(_loc9_ + 3);
               _loc13_ = _loc7_.split(",");
            }
            else if(partId.indexOf(",") != -1)
            {
               _loc4_ = partId.split(",");
               _loc10_ = Math.floor(_loc4_.length * Math.random());
               _loc6_ = _loc4_[_loc10_];
            }
            else
            {
               _loc6_ = partId;
            }
         }
         else
         {
            _loc6_ = partId;
         }
         for each(var _loc11_:Entity in _loc8_)
         {
            _counter = _counter + 1;
            _loc5_ = _loc6_;
            if(_loc6_ == null)
            {
               if(SkinUtils.getLook(_loc11_).getValue("gender") == "male")
               {
                  if(_loc14_.length == 0)
                  {
                     completeAction();
                     continue;
                  }
                  _loc5_ = getRandomGenderPart(_loc11_,_loc14_);
               }
               else
               {
                  if(_loc13_.length == 0)
                  {
                     completeAction();
                     continue;
                  }
                  _loc5_ = getRandomGenderPart(_loc11_,_loc13_);
               }
            }
            _oldParts[_loc11_] = SkinUtils.getLook(_loc11_,false).getValue(partType);
            if(waitForLoad)
            {
               if(!checkRevert(_loc11_))
               {
                  SkinUtils.setSkinPart(_loc11_,partType,_loc5_,permanent,Command.create(loadedSkinPart,_loc11_));
               }
            }
            else
            {
               if(!checkRevert(_loc11_))
               {
                  SkinUtils.setSkinPart(_loc11_,partType,_loc5_,permanent);
               }
               completeAction();
            }
         }
      }
      
      private function getRandomGenderPart(param1:Entity, param2:Array) : String
      {
         var _loc3_:int = -1;
         if(param1.get(Display).displayObject.arrayIndex != null)
         {
            _loc3_ = int(param1.get(Display).displayObject.arrayIndex);
         }
         if(_loc3_ == -1)
         {
            _loc3_ = Math.floor(param2.length * Math.random());
            param1.get(Display).displayObject.arrayIndex = _loc3_;
         }
         if(_loc3_ > param2.length - 1)
         {
            _loc3_ = param2.length - 1;
         }
         return param2[_loc3_];
      }
      
      private function checkRevert(param1:Entity) : Boolean
      {
         var _loc2_:Entity = null;
         if(revert && _oldParts[param1] == partId)
         {
            _loc2_ = SkinUtils.getSkinPartEntity(param1,partType);
            if(_loc2_)
            {
               SkinPart(_loc2_.get(SkinPart)).revertValue();
            }
            return true;
         }
         return false;
      }
      
      private function showBlockDialog(param1:Group) : void
      {
         var _loc2_:ConfirmationDialogBox = null;
         var _loc3_:String = "BlockAbility";
         if(param1.getGroupById(_loc3_) == null)
         {
            _loc2_ = new ConfirmationDialogBox(1,"This feature cannot be used on this island.");
            _loc2_.id = _loc3_;
            _loc2_ = ConfirmationDialogBox(param1.addChildGroup(_loc2_));
            _loc2_.darkenBackground = true;
            _loc2_.pauseParent = false;
            _loc2_.init(Scene(param1).overlayContainer);
         }
      }
      
      private function loadedSkinPart(param1:SkinPart, param2:Entity) : void
      {
         completeAction();
         var _loc3_:Timeline = CharUtils.getPart(param2,partType).get(Timeline);
         if(_loc3_)
         {
            _loc3_.handleLabel("ending",Command.create(doneAnim,param2));
         }
      }
      
      private function doneAnim(param1:Entity) : void
      {
         if(!_oldParts[param1])
         {
            SkinUtils.emptySkinPart(param1,partType);
         }
         else
         {
            SkinUtils.setSkinPart(param1,partType,_oldParts[param1]);
         }
      }
      
      private function completeAction() : void
      {
         _counter = _counter - 1;
         if(_counter == 0)
         {
            _callback();
         }
      }
   }
}

