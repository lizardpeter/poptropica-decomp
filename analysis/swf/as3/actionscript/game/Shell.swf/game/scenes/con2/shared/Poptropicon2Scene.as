package game.scenes.con2.shared
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import game.components.entity.Sleep;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.PointItem;
   import game.scene.template.AudioGroup;
   import game.scene.template.ItemGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.con2.Con2Events;
   import game.scenes.con2.shared.cardGame.CardGame;
   import game.scenes.con2.shared.popups.Phone;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   
   public class Poptropicon2Scene extends PlatformerGameScene
   {
      
      private const MAIN_THEME:String = "poptropicon2_main_theme.mp3";
      
      private const STARTER_DECK_STRING:String = "world_guy,mutton_chops,mutton_chops,meow_bot,meow_bot,meow_bot,hench_bot,hench_bot,hench_bot,hench_bot";
      
      private var _flashFinished:Signal;
      
      private var _photoEvent:String;
      
      private var FOUND:String = "found_";
      
      private var CLEAR_DECK:String = "clear_deck";
      
      private var DEFEAT:String = "defeat_";
      
      private var rewards:Dictionary;
      
      public var cardManager:CCGCardManager;
      
      private var _cellFlashEntity:Entity;
      
      private const PHONE:String = "mk_lead_designer01";
      
      private const CELL_FLASH_DYNAMIC_PATH:String = "scenes/con2/shared/cell_flash.swf";
      
      private const CAMERA_FLASH:String = "camera_01.mp3";
      
      protected var _audioGroup:AudioGroup;
      
      protected var _events:Con2Events;
      
      public function Poptropicon2Scene()
      {
         super();
         rewards = new Dictionary();
         rewards["expert"] = "omegon";
         rewards["card2"] = "elf_archer";
         rewards["hippie"] = "gold_face";
         rewards["dealer"] = "world_guy";
      }
      
      override public function load() : void
      {
         cardManager = shellApi.getManager(CCGCardManager) as CCGCardManager;
         if(!cardManager)
         {
            cardManager = shellApi.addManager(new CCGCardManager(),CCGCardManager) as CCGCardManager;
         }
         trace("con2Scene :: check for card deck item, if has, make sure deck data is available.");
         if(shellApi.checkHasItem("card_deck"))
         {
            trace("con2Scene :: create deck data.");
            cardManager.createDeckData(super.load,shellApi.island);
         }
         else
         {
            super.load();
         }
      }
      
      override public function loaded() : void
      {
         _audioGroup = getGroupById("audioGroup") as AudioGroup;
         _events = shellApi.islandEvents as Con2Events;
         shellApi.eventTriggered.add(onEventTriggered);
         if(shellApi.checkHasItem("cell_phone"))
         {
            shellApi.loadFile(shellApi.assetPrefix + "scenes/con2/shared/cell_flash.swf",createCellFlash);
         }
         super.loaded();
      }
      
      public function onEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event.indexOf("play_") == 0)
         {
            openCardGamePopup(event.substring("play_".length));
         }
         else if(event.indexOf(FOUND) == 0)
         {
            addCardToDeck(event.substr(FOUND.length));
         }
         else if(event == CLEAR_DECK)
         {
            clearDeck();
         }
         else if(event.indexOf(DEFEAT) == 0)
         {
            autoDefeat(event.substr(DEFEAT.length));
         }
      }
      
      private function autoDefeat(npcId:String) : void
      {
         cardGameComplete(npcId,rewards[npcId],true);
      }
      
      private function openCardGamePopup(cardPlayer:String) : void
      {
         var cardGame:CardGame = new CardGame(overlayContainer,cardPlayer,shellApi.island);
         cardGame.gameComplete.add(cardGameComplete);
         addChildGroup(cardGame);
      }
      
      protected function cardGameComplete(opponentId:String, reward:String, won:Boolean, onCardReceived:Function = null, lockInput:Boolean = false) : void
      {
         trace(opponentId + " " + reward + " " + won);
         var opponent:Entity = getEntityById(opponentId);
         if(won && reward != null)
         {
            if(!shellApi.checkEvent("defeated_" + opponentId))
            {
               if(lockInput)
               {
                  SceneUtil.lockInput(this);
               }
               addCardToDeck(reward,onCardReceived);
               shellApi.triggerEvent("defeated_" + opponentId,true);
            }
         }
      }
      
      private function clearDeck() : void
      {
         cardManager.updateDeck("",shellApi.island);
         shellApi.removeEvent("starter_deck");
         shellApi.removeItem("card_deck");
      }
      
      protected function addCardToDeck(cardId:String, onCompleteHandler:Function = null) : void
      {
         if(!shellApi.checkHasItem("card_deck"))
         {
            shellApi.getItem("card_deck");
         }
         var newCardString:String = cardId == "card_deck" ? "world_guy,mutton_chops,mutton_chops,meow_bot,meow_bot,meow_bot,hench_bot,hench_bot,hench_bot,hench_bot" : cardId;
         cardManager.addCardToDeck(newCardString,shellApi.island);
         var itemGroup:ItemGroup = getGroupById("itemGroup") as ItemGroup;
         itemGroup.showItem(cardId,shellApi.island,null,onCompleteHandler);
      }
      
      protected function checkHasCard(cardId:String) : Boolean
      {
         return cardManager.hasCard(cardId,shellApi.island);
      }
      
      private function createCellFlash(clip:MovieClip) : void
      {
         _cellFlashEntity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         _cellFlashEntity.add(new Sleep(true,true));
         TimelineUtils.convertClip(clip.flashAnim,this,_cellFlashEntity,null,false);
      }
      
      protected function snapPhoto(event:String, handler:Function) : void
      {
         SkinUtils.setSkinPart(player,"item","mk_lead_designer01");
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,bufferTimeOver));
         _flashFinished = new Signal();
         _flashFinished.addOnce(handler);
         _photoEvent = event;
      }
      
      private function bufferTimeOver() : void
      {
         CharUtils.setAnim(player,PointItem);
         var timeline:Timeline = player.get(Timeline);
         timeline.handleLabel("pointing",flashCamera);
         timeline.handleLabel("ending",launchPhonePopup);
      }
      
      private function flashCamera() : void
      {
         var spatial:Spatial = null;
         var sleep:Sleep = null;
         var timeline:Timeline = player.get(Timeline);
         timeline.paused = true;
         var cellPhone:Entity = SkinUtils.getSkinPartEntity(player,"item");
         var cellSpatial:Spatial = cellPhone.get(Spatial);
         var playerSpatial:Spatial = player.get(Spatial);
         if(_cellFlashEntity != null)
         {
            spatial = _cellFlashEntity.get(Spatial);
            if(playerSpatial.scaleX < 0)
            {
               cellSpatial.x *= -1;
            }
            spatial.x = playerSpatial.x + cellSpatial.x * 0.36;
            spatial.y = playerSpatial.y + cellSpatial.y * 0.36;
            sleep = _cellFlashEntity.get(Sleep);
            sleep.sleeping = false;
            timeline = _cellFlashEntity.get(Timeline);
            timeline.gotoAndPlay("home");
            timeline.handleLabel("complete",endFlash);
         }
         else
         {
            endFlash();
         }
         AudioUtils.play(this,"effects/" + "camera_01.mp3");
      }
      
      private function endFlash() : void
      {
         var sleep:Sleep = null;
         var timeline:Timeline = player.get(Timeline);
         timeline.paused = false;
         if(_cellFlashEntity != null)
         {
            sleep = _cellFlashEntity.get(Sleep);
            sleep.sleeping = true;
            timeline = _cellFlashEntity.get(Timeline);
            timeline.stop();
         }
      }
      
      private function launchPhonePopup() : void
      {
         shellApi.completeEvent(_photoEvent);
         SceneUtil.lockInput(this,false);
         var phone:Phone = super.addChildGroup(new Phone(overlayContainer)) as Phone;
         phone.closeClicked.addOnce(getPhoto);
      }
      
      private function getPhoto(phone:Phone) : void
      {
         SkinUtils.setSkinPart(player,"item","empty");
         _flashFinished.dispatch();
      }
      
      protected function returnControls(... args) : void
      {
         SceneUtil.lockInput(this,false);
         SceneUtil.setCameraTarget(this,player);
      }
   }
}

