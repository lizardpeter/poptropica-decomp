package game.scenes.viking
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import game.components.animation.FSMControl;
   import game.components.entity.Dialog;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.entity.character.part.SkinPart;
   import game.components.timeline.Timeline;
   import game.creators.animation.FSMStateCreator;
   import game.creators.entity.AnimationSlotCreator;
   import game.data.animation.entity.character.Overhead;
   import game.data.animation.entity.character.PlacePitcher;
   import game.data.animation.entity.character.PointPistol;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.AudioGroup;
   import game.scene.template.PlatformerGameScene;
   import game.systems.entity.character.states.touch.JumpState;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.GeomUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class VikingScene extends PlatformerGameScene
   {
      
      protected var _audioGroup:AudioGroup;
      
      protected var _events:VikingEvents;
      
      protected var _currentUnderling:Entity;
      
      protected var _finalCup:Boolean;
      
      protected const WALK_SPEED:Number = 300;
      
      protected const NORMAL_SPEED:Number = 800;
      
      protected const CHALICE:String = "viking_chalice";
      
      protected const GOBLET:String = "viking_goblet";
      
      protected const GIANT:String = "giant";
      
      protected const THORLAK:String = "thorlak";
      
      protected const UNDERLING:String = "underling_";
      
      protected var _givingDrink:Boolean = false;
      
      public function VikingScene()
      {
         super();
      }
      
      override public function destroy() : void
      {
         shellApi.eventTriggered.remove(eventTriggered);
         super.destroy();
      }
      
      override public function loaded() : void
      {
         _events = shellApi.islandEvents as VikingEvents;
         if(!_audioGroup)
         {
            _audioGroup = getGroupById("audioGroup") as AudioGroup;
         }
         if(SkinUtils.hasSkinValue(player,"item","viking_goblet"))
         {
            SkinUtils.emptySkinPart(player,"item");
         }
         shellApi.eventTriggered.add(eventTriggered);
         if((shellApi.sceneName == "ThroneRoom" || shellApi.sceneName == "DiningHall") && shellApi.checkEvent("holding_tray"))
         {
            if(shellApi.checkEvent("has_drink_1") || shellApi.checkEvent("has_drink_2") || shellApi.checkEvent("has_drink_3") || shellApi.checkEvent("goblet_placed"))
            {
               equipTray();
            }
            else
            {
               shellApi.removeEvent("holding_tray");
            }
         }
         super.loaded();
      }
      
      protected function eventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
      }
      
      protected function equipTray() : void
      {
         SkinUtils.setSkinPart(player,"item2","viking_tray",false,adjustTraySize);
         Timeline(player.get(Timeline)).handleLabel("step",playDrinkStepSound,false);
      }
      
      public function playDrinkStepSound() : void
      {
         var number:int = GeomUtils.randomInRange(1,4);
         AudioUtils.play(this,"effects/metal_rattle_0" + number + ".mp3");
      }
      
      protected function adjustTraySize(itemPart:SkinPart) : void
      {
         var animationSlot:Entity = null;
         var number:int = 0;
         var tray:Entity = SkinUtils.getSkinPartEntity(player,"item2");
         var fsmControl:FSMControl = player.get(FSMControl);
         fsmControl.removeState("jump");
         var rigAnim:RigAnimation = CharUtils.getRigAnim(player,1);
         if(rigAnim == null)
         {
            animationSlot = AnimationSlotCreator.create(player);
            rigAnim = animationSlot.get(RigAnimation) as RigAnimation;
         }
         rigAnim.next = Overhead;
         rigAnim.addParts("hand1","hand2");
         var motionControl:CharacterMotionControl = player.get(CharacterMotionControl);
         motionControl.maxVelocityX = 300;
         var display:Display = tray.get(Display);
         for(number = 1; number < 4; )
         {
            if(!shellApi.checkEvent("has_drink_" + number))
            {
               display.displayObject["cup" + number].visible = false;
            }
            number++;
         }
         if(!shellApi.checkEvent("goblet_placed"))
         {
            display.displayObject["goblet"].visible = false;
         }
         _finalCup = false;
      }
      
      protected function placeGobletOnTray() : void
      {
         shellApi.completeEvent("goblet_placed");
         var tray:Entity = SkinUtils.getSkinPartEntity(player,"item2");
         var display:Display = tray.get(Display);
         var goblet:MovieClip = display.displayObject.getChildByName("goblet");
         goblet.visible = true;
      }
      
      protected function approachViking(player:Entity, viking:Entity) : void
      {
         SceneUtil.lockInput(this,true);
      }
      
      protected function giveDrink(player:Entity, underling:Entity) : Boolean
      {
         var dialog:Dialog = null;
         var tray:Entity = null;
         var display:Display = null;
         var cupDisplay:DisplayObject = null;
         var number:int = 0;
         var gotDialog:Boolean = false;
         var itemPart:SkinPart = SkinUtils.getSkinPartEntity(underling,"item").get(SkinPart);
         var underlingId:String = underling.get(Id).id;
         var item:String = "viking_chalice";
         if(!_currentUnderling)
         {
            if(itemPart.value != "viking_chalice")
            {
               _currentUnderling = underling;
               tray = SkinUtils.getSkinPartEntity(player,"item2");
               display = tray.get(Display);
               for(number = 1; number < 4; )
               {
                  if(!cupDisplay && shellApi.checkEvent("has_drink_" + number))
                  {
                     cupDisplay = display.displayObject.getChildByName("cup" + number);
                     shellApi.removeEvent("has_drink_" + number);
                     if(number == 3 && !shellApi.checkEvent("goblet_placed"))
                     {
                        shellApi.removeEvent("holding_tray");
                        _finalCup = true;
                     }
                  }
                  number++;
               }
               if(!cupDisplay && shellApi.checkEvent("goblet_placed"))
               {
                  if(underlingId == "thorlak")
                  {
                     cupDisplay = display.displayObject.getChildByName("goblet");
                     shellApi.removeEvent("goblet_placed");
                     item = "viking_goblet";
                     _finalCup = true;
                  }
                  else
                  {
                     dialog = underling.get(Dialog);
                     dialog.sayById("not_that_one");
                     dialog.complete.addOnce(notThatOne);
                     shellApi.removeEvent("holding_tray");
                     shellApi.removeEvent("goblet_placed");
                     gotDialog = true;
                  }
               }
               if(cupDisplay)
               {
                  display.displayObject.removeChild(cupDisplay);
                  SkinUtils.setSkinPart(player,"item",item,false,handGlass);
               }
            }
            else
            {
               dialog = underling.get(Dialog);
               dialog.sayById("thanks");
               gotDialog = true;
            }
         }
         return gotDialog;
      }
      
      private function notThatOne(dialogData:DialogData) : void
      {
         if(shellApi.sceneName != "ThroneRoom")
         {
            SceneUtil.lockInput(this,false);
         }
         hideGobletTray();
      }
      
      protected function hideGobletTray(didNotHandDrink:Boolean = true) : void
      {
         var rigAnim:RigAnimation = CharUtils.getRigAnim(player,1);
         rigAnim.manualEnd = true;
         if(didNotHandDrink)
         {
            rigAnim = CharUtils.getRigAnim(player,2);
            if(!rigAnim)
            {
               rigAnim = CharUtils.getRigAnim(player,1);
            }
            rigAnim.manualEnd = true;
         }
         var motionControl:CharacterMotionControl = player.get(CharacterMotionControl);
         motionControl.maxVelocityX = 800;
         var fsmCreator:FSMStateCreator = new FSMStateCreator();
         fsmCreator.createCharacterState(JumpState,player,"jump");
         SkinUtils.emptySkinPart(player,"item2");
         Timeline(player.get(Timeline)).removeLabelHandler(playDrinkStepSound);
      }
      
      private function handGlass(itemPart:SkinPart) : void
      {
         var motionControl:CharacterMotionControl = null;
         var fsmCreator:FSMStateCreator = null;
         var animationSlot:Entity = null;
         var slot:Number = 2;
         if(_finalCup)
         {
            slot = 1;
            SkinUtils.emptySkinPart(player,"item2");
            motionControl = player.get(CharacterMotionControl);
            motionControl.maxVelocityX = 800;
            fsmCreator = new FSMStateCreator();
            fsmCreator.createCharacterState(JumpState,player,"jump");
            Timeline(player.get(Timeline)).removeLabelHandler(playDrinkStepSound);
         }
         var rigAnim:RigAnimation = CharUtils.getRigAnim(player,slot);
         if(rigAnim == null)
         {
            animationSlot = AnimationSlotCreator.create(player);
            rigAnim = animationSlot.get(RigAnimation) as RigAnimation;
         }
         rigAnim.next = PlacePitcher;
         rigAnim.addParts("hand1");
         var timeline:Timeline = CharUtils.getTimeline(player,slot);
         timeline.handleLabel("trigger",drinkHandler);
      }
      
      private function drinkHandler() : void
      {
         var slot:Number = 2;
         if(_finalCup)
         {
            slot = 1;
         }
         var timeline:Timeline = CharUtils.getTimeline(player,slot);
         timeline.stop();
         _givingDrink = true;
         var id:Id = _currentUnderling.get(Id);
         underlingReachesForDrink();
      }
      
      protected function underlingReachesForDrink() : void
      {
         var animationSlot:Entity = null;
         var id:Id = _currentUnderling.get(Id);
         var slot:Number = 1;
         var rigAnim:RigAnimation = CharUtils.getRigAnim(_currentUnderling,slot);
         if(rigAnim == null)
         {
            animationSlot = AnimationSlotCreator.create(_currentUnderling);
            rigAnim = animationSlot.get(RigAnimation) as RigAnimation;
         }
         rigAnim.next = PointPistol;
         rigAnim.addParts("hand1");
         var timeline:Timeline = CharUtils.getTimeline(_currentUnderling,slot);
         timeline.handleLabel("trigger",grabDrink);
      }
      
      private function grabDrink() : void
      {
         var slot:Number = 2;
         if(_finalCup)
         {
            slot = 1;
         }
         var timeline:Timeline = CharUtils.getTimeline(player,slot);
         timeline.play();
         var id:Id = _currentUnderling.get(Id);
         var item:String = "viking_chalice";
         if(id.id == "thorlak")
         {
            item = "viking_goblet";
         }
         SkinUtils.setSkinPart(_currentUnderling,"item",item,true,underlingHasDrink);
         SkinUtils.emptySkinPart(player,"item");
      }
      
      protected function underlingHasDrink(itemPart:SkinPart) : Entity
      {
         var id:Id = _currentUnderling.get(Id);
         var chalice:Entity = CharUtils.getPart(_currentUnderling,"item");
         var underling:Entity = _currentUnderling;
         _currentUnderling = null;
         return underling;
      }
   }
}

