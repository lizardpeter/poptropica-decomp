package game.scenes.carnival.apothecary
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.hit.Platform;
   import game.components.hit.Wall;
   import game.components.motion.Destination;
   import game.components.timeline.Timeline;
   import game.creators.ui.ButtonCreator;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.ItemGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.carnival.CarnivalEvents;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.SceneUtil;
   
   public class Apothecary extends PlatformerGameScene
   {
      
      private var _events:CarnivalEvents;
      
      private var _ventIndex:int = 0;
      
      private var _lastClickedEntity:Entity;
      
      private var _lastClickedChem:String;
      
      private var _checkingChem:String;
      
      private var _handTruck:Entity;
      
      private var _newspapers:Entity;
      
      private var _reactor:Entity;
      
      private var _poster:Entity;
      
      private var _colaMachine:Entity;
      
      private var _blueChem1:Entity;
      
      private var _blueChem2:Entity;
      
      private var _blueChem3:Entity;
      
      private var _yellowChem1:Entity;
      
      private var _yellowChem2:Entity;
      
      private var _redChem1:Entity;
      
      private var _purpleChem1:Entity;
      
      private var _reactorFormula:String;
      
      private var _currentFormula:Array = [];
      
      private var _formulaFilled:Boolean = false;
      
      private var _saltFormula:Array = ["blueChem1","yellowChem1"];
      
      private var _sugarFormula:Array = ["blueChem2","purpleChem1"];
      
      private var _truthFormula:Array = ["blueChem3","yellowChem2","redChem1"];
      
      private var _reactorHit:Entity;
      
      private var _reactorPlat:Platform;
      
      private var _reactorWaiting:Boolean = false;
      
      private var _reactorActive:Boolean = false;
      
      private var _reactorReady:Boolean = false;
      
      private var _gotProduct:String;
      
      public function Apothecary()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carnival/apothecary/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var ventPlatform:Entity = null;
         var ventWall:Entity = null;
         super.loaded();
         super.shellApi.eventTriggered.add(handleEventTriggered);
         _events = new CarnivalEvents();
         initEntities();
         checkEvents();
         setDepths();
         setListeners();
         super._hitContainer["vent"].mouseEnabled = false;
         super._hitContainer["vent"].mouseChildren = false;
         if(!super.shellApi.checkEvent("opened_vent"))
         {
            if(super.shellApi.sceneManager.previousScene == "game.scenes.carnival.autoRepair::AutoRepair" || Spatial(super.player.get(Spatial)).x > 1700)
            {
               playerInVent();
            }
            else
            {
               super.removeEntity(super.getEntityById("doorAutoRepair"));
               ventPlatform = super.getEntityById("vent");
               ventPlatform.remove(Platform);
               ventWall = super.getEntityById("ventWall");
               ventWall.remove(Wall);
            }
         }
         else
         {
            openVent();
         }
      }
      
      private function setListeners() : void
      {
         if(!super.shellApi.checkEvent("set_night") && !super.shellApi.checkHasItem("medal_carnival"))
         {
            Dialog(super.player.get(Dialog)).start.add(dialogStart);
            Dialog(super.getEntityById("drdan").get(Dialog)).start.add(dialogStart);
         }
      }
      
      private function dialogStart($dialogData:DialogData) : void
      {
         switch($dialogData.id)
         {
            case "helpWithOrder":
               SceneUtil.lockInput(this,true);
               break;
            case "saltWater":
               SceneUtil.lockInput(this,true);
               break;
            case "gotOsmium":
               SceneUtil.lockInput(this,true);
               break;
            case "askLab":
               SceneUtil.lockInput(this,true);
         }
         var _loc2_:String = $dialogData.event;
         if("need_weight" === _loc2_)
         {
            SceneUtil.lockInput(this,true);
         }
      }
      
      private function initEntities() : void
      {
         _reactor = ButtonCreator.createButtonEntity(super._hitContainer["reactor"],this,onReactor);
         _poster = ButtonCreator.createButtonEntity(super._hitContainer["biochemPoster"],this,onPoster);
         _colaMachine = ButtonCreator.createButtonEntity(super._hitContainer["colaMachine"],this,onCola);
         _blueChem1 = ButtonCreator.createButtonEntity(super._hitContainer["blueChem1"],this,onChemical);
         _blueChem2 = ButtonCreator.createButtonEntity(super._hitContainer["blueChem2"],this,onChemical);
         _blueChem3 = ButtonCreator.createButtonEntity(super._hitContainer["blueChem3"],this,onChemical);
         _yellowChem1 = ButtonCreator.createButtonEntity(super._hitContainer["yellowChem1"],this,onChemical);
         _yellowChem2 = ButtonCreator.createButtonEntity(super._hitContainer["yellowChem2"],this,onChemical);
         _redChem1 = ButtonCreator.createButtonEntity(super._hitContainer["redChem1"],this,onChemical);
         _purpleChem1 = ButtonCreator.createButtonEntity(super._hitContainer["purpleChem1"],this,onChemical);
         var entity:Entity = new Entity();
         var audio:Audio = new Audio();
         audio.play("ambient/AMB_freezerRoom.mp3",true,["position"]);
         entity.add(audio);
         entity.add(new Spatial(Spatial(_reactor.get(Spatial)).x,Spatial(_reactor.get(Spatial)).y - 100));
         entity.add(new AudioRange(650,0.2,0.7,Quad.easeIn));
         entity.add(new Id("soundSource2"));
         super.addEntity(entity);
         _reactorHit = super.getEntityById("furnace");
         _reactorPlat = _reactorHit.get(Platform);
      }
      
      private function checkEvents() : void
      {
         if(super.shellApi.checkEvent("gave_salt") || super.shellApi.checkHasItem("salt"))
         {
            super.removeEntity(_blueChem1);
            super.removeEntity(_yellowChem1);
         }
         if(super.shellApi.checkEvent("gave_sugar") || super.shellApi.checkHasItem("sugar"))
         {
            super.removeEntity(_blueChem2);
            super.removeEntity(_purpleChem1);
         }
         if(super.shellApi.checkHasItem("hypnotize_powder") || super.shellApi.checkHasItem("medal_carnival"))
         {
            super.removeEntity(_blueChem3);
            super.removeEntity(_yellowChem2);
            super.removeEntity(_redChem1);
         }
         if(!super.shellApi.checkEvent("set_evening"))
         {
            super._hitContainer["handTruck"].visible = false;
         }
         if(super.shellApi.checkEvent("set_night") || super.shellApi.checkHasItem("medal_carnival"))
         {
            super.removeEntity(super.getEntityById("drdan"));
         }
      }
      
      private function setDepths() : void
      {
         var npc:Entity = null;
         if(!super.shellApi.checkEvent("set_night") && !super.shellApi.checkHasItem("medal_carnival"))
         {
            npc = super.getEntityById("drdan");
            DisplayUtils.moveToOverUnder(super._hitContainer["counter"],Display(npc.get(Display)).displayObject);
            super._hitContainer.setChildIndex(super._hitContainer["handTruck"],super._hitContainer.numChildren - 1);
            super._hitContainer.setChildIndex(super.player.get(Display).displayObject,super._hitContainer.numChildren - 1);
         }
      }
      
      private function onCola($entity:Entity) : void
      {
         CharUtils.moveToTarget(super.player,Spatial(_colaMachine.get(Spatial)).x,Spatial(_colaMachine.get(Spatial)).y,false,getCola);
      }
      
      private function getCola($entity:Entity) : void
      {
         if(!super.shellApi.checkHasItem("cola"))
         {
            if(super.shellApi.checkHasItem("chemical_x_formula"))
            {
               super.shellApi.triggerEvent("soda");
               super.shellApi.getItem("cola",null,true);
            }
            else
            {
               Dialog(super.player.get(Dialog)).sayById("noSoda");
            }
         }
      }
      
      private function readyHandTruck() : void
      {
         _handTruck = ButtonCreator.createButtonEntity(super._hitContainer["handTruck"],this,onHandTruck);
      }
      
      private function onHandTruck($entity:Entity) : void
      {
         CharUtils.moveToTarget(super.player,Spatial(_handTruck.get(Spatial)).x,Spatial(_handTruck.get(Spatial)).y,false,reachedTruck);
      }
      
      private function reachedTruck($entity:Entity) : void
      {
         var popup:OsmiumPopup = null;
         if(!super.shellApi.checkHasItem("vial"))
         {
            popup = super.addChildGroup(new OsmiumPopup(super.overlayContainer)) as OsmiumPopup;
            popup.id = "osmiumPopup";
            popup.gotOsmium.addOnce(getOsmium);
         }
      }
      
      private function getOsmium() : void
      {
         Dialog(super.player.get(Dialog)).sayById("gotOsmium");
      }
      
      public function playerInVent() : void
      {
         _ventIndex = super._hitContainer.getChildIndex(super._hitContainer["vent"]);
         super._hitContainer.setChildIndex(super._hitContainer["vent"],super._hitContainer.numChildren - 1);
         super._hitContainer.setChildIndex(super._hitContainer["newspapers"],super._hitContainer.numChildren - 1);
         Spatial(super.player.get(Spatial)).x = 1780;
         Spatial(super.player.get(Spatial)).y = 180;
         _newspapers = ButtonCreator.createButtonEntity(super._hitContainer["newspapers"],this,onNewspapers);
      }
      
      private function onNewspapers($entity:Entity) : void
      {
         CharUtils.moveToTarget(super.player,Spatial(_newspapers.get(Spatial)).x,Spatial(_newspapers.get(Spatial)).y,false,atNewspapers);
      }
      
      private function atNewspapers($entity:Entity) : void
      {
         SceneUtil.lockInput(this,true);
         Dialog(super.player.get(Dialog)).sayById("newspapers");
      }
      
      private function openVent() : void
      {
         if(_newspapers == null)
         {
            super._hitContainer["newspapers"].visible = false;
         }
         else
         {
            super.removeEntity(_newspapers);
         }
         super._hitContainer["vent"].grill.gotoAndStop(2);
         var ventPlatform:Entity = super.getEntityById("vent");
         ventPlatform.remove(Platform);
         var ventWall:Entity = super.getEntityById("ventWall");
         ventWall.remove(Wall);
         if(_ventIndex != 0)
         {
            super._hitContainer.setChildIndex(super._hitContainer["vent"],_ventIndex);
         }
         super.removeEntity(super.getEntityById("doorAutoRepair"));
         super.shellApi.triggerEvent("opened_vent",true);
      }
      
      private function handleEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var itemGroup:ItemGroup = null;
         var popup:NewspapersPopup = null;
         if(_lastClickedChem == _checkingChem)
         {
            switch(event)
            {
               case "receiveSaltFormula":
                  shellApi.getItem("salt_formula",null,true);
                  SceneUtil.lockInput(this,false);
                  break;
               case "gave_salt":
                  if(super.shellApi.checkHasItem("salt"))
                  {
                     itemGroup = this.getGroupById("itemGroup") as ItemGroup;
                     itemGroup.takeItem("salt","drdan");
                     shellApi.removeItem("salt");
                  }
                  SceneUtil.lockInput(this,false);
                  break;
               case "makeSugar":
                  SceneUtil.lockInput(this,false);
                  break;
               case "removePapers":
                  popup = super.addChildGroup(new NewspapersPopup(super.overlayContainer)) as NewspapersPopup;
                  popup.id = "newspapersPopup";
                  SceneUtil.lockInput(this,false);
                  popup.finishSignal.addOnce(openVent);
                  break;
               case "allowedOsmium":
                  readyHandTruck();
                  SceneUtil.lockInput(this,false);
                  break;
               case "receiveOsmium":
                  SceneUtil.lockInput(this,false);
                  super.shellApi.getItem("vial",null,true);
                  break;
               case "saltReagent":
                  if(shellApi.checkHasItem("salt_formula") && !shellApi.checkHasItem("salt"))
                  {
                     _reactorFormula = "salt";
                     checkChem(_saltFormula);
                  }
                  else
                  {
                     rejectChemical();
                  }
                  break;
               case "sugarReagent":
                  if(shellApi.checkHasItem("sugar_formula") && !shellApi.checkHasItem("sugar") && shellApi.checkEvent("gave_salt"))
                  {
                     _reactorFormula = "sugar";
                     checkChem(_sugarFormula);
                  }
                  else
                  {
                     rejectChemical();
                  }
                  break;
               case "truthReagent":
                  if(shellApi.checkHasItem("hypnotize_formula") && !shellApi.checkHasItem("hypnotize_powder"))
                  {
                     _reactorFormula = "sodiumThiopental";
                     checkChem(_truthFormula);
                  }
                  else
                  {
                     rejectChemical();
                  }
                  break;
               case "enteredChemX":
                  _reactorFormula = "chemX";
                  activateReactor(true);
            }
         }
      }
      
      private function checkChem($formula:Array) : void
      {
         var filled:Boolean = false;
         var filled2:Boolean = false;
         if(!inArray(_lastClickedChem,_currentFormula))
         {
            _currentFormula.push(_lastClickedChem);
            filled = true;
            for each(var chem:String in $formula)
            {
               if(!inArray(chem,_currentFormula))
               {
                  filled = false;
               }
            }
            _formulaFilled = filled;
            _reactorWaiting = true;
            gotoReactor();
         }
         else
         {
            filled2 = true;
            for each(var chem2:String in $formula)
            {
               if(!inArray(chem2,_currentFormula))
               {
                  filled = false;
               }
            }
            if(filled2)
            {
               Dialog(super.player.get(Dialog)).sayById("haveAll");
            }
            else
            {
               Dialog(super.player.get(Dialog)).sayById("alreadyHave");
            }
         }
      }
      
      private function onChemical($entity:Entity) : void
      {
         var spatial:Spatial = null;
         var destination:Destination = null;
         if(!_formulaFilled)
         {
            _lastClickedEntity = $entity;
            _lastClickedChem = Id(_lastClickedEntity.get(Id)).id;
            spatial = _lastClickedEntity.get(Spatial);
            destination = CharUtils.moveToTarget(super.player,spatial.x,spatial.y,false,reachedChem,new Point(30,100));
            destination.ignorePlatformTarget = true;
            destination.validCharStates = new <String>["stand","walk"];
         }
         else
         {
            Dialog(super.player.get(Dialog)).sayById("useReactor");
         }
      }
      
      private function reachedChem($entity:Entity) : void
      {
         Dialog(super.player.get(Dialog)).allowOverwrite = true;
         Dialog(super.player.get(Dialog)).sayById(_lastClickedChem);
         _checkingChem = _lastClickedChem;
      }
      
      private function gotoReactor() : void
      {
         super.removeEntity(_lastClickedEntity);
         SceneUtil.lockInput(this,false);
         super.shellApi.triggerEvent("bottle");
         _reactorHit.remove(Platform);
         CharUtils.moveToTarget(super.player,Spatial(_reactor.get(Spatial)).x,Spatial(_reactor.get(Spatial)).y,false,putInReactor);
      }
      
      private function putInReactor($entity:Entity) : void
      {
         _reactorWaiting = false;
         _reactorHit.add(_reactorPlat);
         if(_formulaFilled)
         {
            Dialog(super.player.get(Dialog)).sayById("haveAll");
            activateReactor(true);
         }
         else
         {
            activateReactor();
         }
      }
      
      private function inArray($obj:*, $array:Array) : Boolean
      {
         var found:Boolean = false;
         for each(var obj in $array)
         {
            if(obj == $obj)
            {
               found = true;
            }
         }
         return found;
      }
      
      private function rejectChemical() : void
      {
         SceneUtil.lockInput(this,false);
         var randInt:int = Math.round(Math.random() * 4) + 1;
         Dialog(super.player.get(Dialog)).sayById("error" + randInt);
      }
      
      private function onPoster($entity:Entity) : void
      {
         var popup:PosterPopup = super.addChildGroup(new PosterPopup(super.overlayContainer)) as PosterPopup;
         popup.id = "posterPopup";
      }
      
      private function onReactor($entity:Entity) : void
      {
         CharUtils.moveToTarget(super.player,Spatial(_reactor.get(Spatial)).x,Spatial(_reactor.get(Spatial)).y,false,checkReactor);
      }
      
      public function testReactor($formula:String = null) : void
      {
         super.shellApi.triggerEvent("powerOn");
         var popup:ReactorPopup = super.addChildGroup(new ReactorPopup(super.overlayContainer,$formula)) as ReactorPopup;
         popup.id = "reactorPopup";
         popup.getProduct.addOnce(waitForReactorClose);
      }
      
      private function getProduct() : void
      {
         switch(_gotProduct)
         {
            case "salt":
               shellApi.getItem("salt",null,true);
               break;
            case "sugar":
               shellApi.getItem("sugar",null,true);
               break;
            case "sodiumThiopental":
               shellApi.getItem("hypnotize_powder",null,true);
               break;
            case "chemX":
               shellApi.getItem("chemical_x",null,true);
               shellApi.removeItem("cola");
               shellApi.removeItem("mushrooms");
               shellApi.removeItem("pickle_juice");
               Dialog(super.player.get(Dialog)).sayById("chemXFinish");
         }
         _currentFormula = [];
         _formulaFilled = false;
         resetReactor();
      }
      
      private function waitForReactorClose($popup:ReactorPopup, $product:String) : void
      {
         resetReactor();
         _gotProduct = $product;
         $popup.popupRemoved.addOnce(getProduct);
      }
      
      private function checkReactor($entity:Entity) : void
      {
         var popup:ReactorPopup = null;
         if(!_reactorWaiting)
         {
            if(_reactorReady)
            {
               super.shellApi.triggerEvent("powerOn");
               popup = super.addChildGroup(new ReactorPopup(super.overlayContainer,_reactorFormula)) as ReactorPopup;
               popup.id = "reactorPopup";
               popup.getProduct.addOnce(waitForReactorClose);
            }
            else if(_reactorActive)
            {
               Dialog(super.player.get(Dialog)).sayById("reactorNotReady2");
            }
            else if(super.shellApi.checkEvent("started_bonus_quest") && super.shellApi.checkHasItem("chemical_x_formula") && super.shellApi.checkHasItem("mushrooms") && super.shellApi.checkHasItem("cola") && super.shellApi.checkHasItem("pickle_juice"))
            {
               Dialog(super.player.get(Dialog)).sayById("chemXReactor");
            }
            else
            {
               Dialog(super.player.get(Dialog)).sayById("reactorNotReady1");
            }
         }
         else
         {
            putInReactor($entity);
         }
      }
      
      private function activateReactor($ready:Boolean = false) : void
      {
         super.shellApi.triggerEvent("addReagent");
         if(!$ready)
         {
            Timeline(_reactor.get(Timeline)).gotoAndStop(1);
            _reactorActive = true;
         }
         else
         {
            Timeline(_reactor.get(Timeline)).gotoAndStop(2);
            super.shellApi.triggerEvent("reactorReady");
            _reactorReady = true;
         }
      }
      
      private function resetReactor() : void
      {
         Timeline(_reactor.get(Timeline)).gotoAndStop(0);
         _reactorActive = false;
         _reactorReady = false;
         _reactorFormula = null;
      }
   }
}

