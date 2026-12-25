package game.scenes.con2.demo
{
   import ash.core.Entity;
   import com.greensock.easing.Bounce;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.hit.Zone;
   import game.components.motion.ShakeMotion;
   import game.components.motion.TargetSpatial;
   import game.components.motion.WaveMotion;
   import game.components.render.DynamicWire;
   import game.components.scene.SceneInteraction;
   import game.components.specialAbility.SpecialAbilityControl;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.animation.entity.character.BigStomp;
   import game.data.specialAbility.character.AddBalloon;
   import game.scenes.con2.shared.Poptropicon2Scene;
   import game.scenes.con2.shared.popups.CardDeck;
   import game.systems.motion.ShakeMotionSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.systems.render.DynamicWireSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class Demo extends Poptropicon2Scene
   {
      
      private var _playing:Boolean = false;
      
      private const NUM_CANS:int = 2;
      
      private const NUM_BALLOONS:int = 2;
      
      private const NUM_NOTES:int = 4;
      
      private const STRING_COLOR:uint = 2243932;
      
      private var postIts:Vector.<Entity> = new Vector.<Entity>();
      
      public function Demo()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/con2/demo/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         addSystem(new WaveMotionSystem());
         addSystem(new DynamicWireSystem());
         addSystem(new ShakeMotionSystem());
         shellApi.eventTriggered.add(onEventTriggered);
         setupDealerDialog();
         setupCans();
         setupBalloons();
         setupBoard();
         super.loaded();
      }
      
      override public function onEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var dealerDialog:Dialog = null;
         var expertDialog:Dialog = null;
         var cardDeckPopup:CardDeck = null;
         if(event == "check_if_played")
         {
            dealerDialog = getEntityById("dealer").get(Dialog);
            if(!shellApi.checkEvent("starter_deck"))
            {
               dealerDialog.sayById("give_starter");
            }
            else
            {
               dealerDialog.sayById("dealer_teach");
            }
         }
         if(event == "give_deck")
         {
            dealerDialog = getEntityById("dealer").get(Dialog);
            super.addCardToDeck("card_deck",Command.create(dealerDialog.sayById,"dealer_teach"));
            shellApi.completeEvent("starter_deck");
            expertDialog = getEntityById("expert").get(Dialog);
            expertDialog.current = expertDialog.getDialog("starter_deck");
         }
         if(event == "open_deck")
         {
            cardDeckPopup = new CardDeck(super.overlayContainer);
            cardDeckPopup.removed.addOnce(onForcedDeckClosed);
            super.addChildGroup(cardDeckPopup);
         }
         super.onEventTriggered(event,save,init,removeEvent);
      }
      
      private function setupDealerDialog() : void
      {
         var dealer:Entity = super.getEntityById("dealer");
         var dialog:Dialog = dealer.get(Dialog);
         if(!shellApi.checkEvent("starter_deck"))
         {
            dialog.current = dialog.getDialog("new_player");
         }
         else
         {
            dialog.current = dialog.getDialog("starter_deck");
         }
      }
      
      private function setupCans() : void
      {
         var i:int = 0;
         var can:Entity = null;
         for(i = 1; i <= 2; )
         {
            can = EntityUtils.createSpatialEntity(this,_hitContainer["can" + i]);
            can = TimelineUtils.convertClip(_hitContainer["can" + i],this,can);
            InteractionCreator.addToEntity(can,["click"]);
            can.get(Interaction).click.add(clickedCan);
            ToolTipCreator.addToEntity(can);
            i++;
         }
      }
      
      private function setupBalloons() : void
      {
         var i:int = 0;
         var balloon:Entity = null;
         var sceneInteraction:SceneInteraction = null;
         var rad:Number = NaN;
         var waveMotion:WaveMotion = null;
         var end:Entity = null;
         var targetSpatial:TargetSpatial = null;
         for(i = 1; i <= 2; )
         {
            balloon = EntityUtils.createSpatialEntity(this,_hitContainer["balloon" + i]);
            InteractionCreator.addToEntity(balloon,["click"]);
            sceneInteraction = new SceneInteraction();
            sceneInteraction.validCharStates = new <String>["stand"];
            sceneInteraction.minTargetDelta = new Point(25,200);
            sceneInteraction.offsetY += 350;
            balloon.add(sceneInteraction);
            ToolTipCreator.addToEntity(balloon);
            rad = 0;
            if(i % 2 == 0)
            {
               rad = 3.141592653589793 / 2;
            }
            waveMotion = new WaveMotion();
            waveMotion.add(new WaveMotionData("y",2,0.03,"sin",rad));
            waveMotion.add(new WaveMotionData("x",5,0.05,"sin",rad));
            waveMotion.add(new WaveMotionData("rotation",8,0.01,"sin",rad));
            balloon.add(waveMotion);
            balloon.add(new SpatialAddition());
            end = EntityUtils.createSpatialEntity(this,_hitContainer["balloonEnd" + i]);
            targetSpatial = new TargetSpatial(balloon.get(Spatial));
            targetSpatial.addition = balloon.get(SpatialAddition);
            end.add(targetSpatial);
            end.add(new DynamicWire(210,2243932,0,3,0));
            sceneInteraction.reached.add(Command.create(clickedBalloon,end));
            i++;
         }
      }
      
      private function setupBoard() : void
      {
         var i:int = 0;
         var j:int = 0;
         var marker:Entity = null;
         var markerZone:Entity = null;
         var board:Entity = EntityUtils.createMovingEntity(this,_hitContainer["board"]);
         board.add(new SpatialAddition());
         var interaction:Interaction = InteractionCreator.addToEntity(board,["click"]);
         interaction.click.add(boardClicked);
         ToolTipCreator.addToEntity(board);
         if(this.checkHasCard("dirt_claude"))
         {
            for(i = 1; i <= 4; )
            {
               _hitContainer.removeChild(_hitContainer["note" + i]);
               i++;
            }
            removeEntity(getEntityById("markerZone"));
            _hitContainer.removeChild(_hitContainer["marker"]);
            _hitContainer.removeChild(_hitContainer["card"]);
         }
         else
         {
            j = 1;
            while(j <= 4)
            {
               postIts.push(EntityUtils.createMovingEntity(this,_hitContainer["note" + j]));
               j++;
            }
            marker = EntityUtils.createMovingEntity(this,_hitContainer["marker"]);
            markerZone = getEntityById("markerZone");
            Zone(markerZone.get(Zone)).inside.add(Command.create(markerDrop,marker,board));
         }
      }
      
      private function clickedCan(can:Entity) : void
      {
         shellApi.triggerEvent("soda_fizzle");
         can.get(Timeline).gotoAndPlay("fizzle");
      }
      
      private function markerDrop(zoneId:String, playerId:String, marker:Entity, board:Entity) : void
      {
         var zoneEntity:Entity = null;
         if(player.get(Motion).velocity.y == 0)
         {
            zoneEntity = getEntityById(zoneId);
            zoneEntity.get(Zone).inside.removeAll();
            removeEntity(zoneEntity,true);
            board.add(new ShakeMotion(new RectangleZone(-2,-2,2,2)));
            SceneUtil.addTimedEvent(this,new TimedEvent(0.25,1,Command.create(stopBoardMoveMarker,board,marker)));
         }
      }
      
      private function boardClicked(board:Entity) : void
      {
         CharUtils.setAnim(player,BigStomp);
         CharUtils.getTimeline(player).handleLabel("sumoStomp",Command.create(hitBoard,board));
      }
      
      private function hitBoard(board:Entity) : void
      {
         board.add(new ShakeMotion(new RectangleZone(-2,-2,2,2)));
         SceneUtil.addTimedEvent(this,new TimedEvent(0.35,1,Command.create(stopBoardShake,board)));
         shellApi.triggerEvent("shake_board");
      }
      
      private function stopBoardMoveMarker(board:Entity, marker:Entity) : void
      {
         board.remove(ShakeMotion);
         var markerMotion:Motion = marker.get(Motion);
         TweenUtils.globalTo(this,marker.get(Spatial),1,{
            "y":390,
            "rotation":180,
            "ease":Bounce.easeOut
         });
         SceneUtil.addTimedEvent(this,new TimedEvent(0.4,2,markerLanded));
      }
      
      private function markerLanded() : void
      {
         shellApi.triggerEvent("marker_fell");
      }
      
      private function stopBoardShake(board:Entity) : void
      {
         var currentNote:Entity = null;
         var card:Entity = null;
         var sceneInteraction:SceneInteraction = null;
         board.remove(ShakeMotion);
         if(postIts.length > 0)
         {
            currentNote = postIts[0];
            postIts.shift();
            currentNote.get(Motion).acceleration.y = 120;
            TweenUtils.globalTo(this,currentNote.get(Display),1,{
               "alpha":0,
               "onComplete":postItGone,
               "onCompleteParams":[currentNote]
            },"noteFall",0.5);
            shellApi.triggerEvent("paper_fall");
            if(postIts.length == 0)
            {
               EntityUtils.removeInteraction(board);
               card = EntityUtils.createSpatialEntity(this,_hitContainer["card"]);
               InteractionCreator.addToEntity(card,["click"]);
               ToolTipCreator.addToEntity(card);
               sceneInteraction = new SceneInteraction();
               sceneInteraction.reached.addOnce(getCard);
               card.add(sceneInteraction);
            }
         }
      }
      
      private function getCard(player:Entity, card:Entity) : void
      {
         this.addCardToDeck("dirt_claude");
         removeEntity(card);
      }
      
      private function postItGone(postIt:Entity) : void
      {
         removeEntity(postIt,true);
      }
      
      private function clickedBalloon(player:Entity, balloon:Entity, string:Entity) : void
      {
         var control:SpecialAbilityControl = player.get(SpecialAbilityControl);
         if(control)
         {
            control.removeSpecialByClass(AddBalloon);
         }
         shellApi.triggerEvent("grab_balloon");
         shellApi.specialAbilityManager.addSpecialAbilityById(this.player,"balloon_con2",true);
         removeEntity(balloon);
         removeEntity(string);
      }
      
      public function testCard() : void
      {
         this.cardGameComplete("expert","omegon",true);
      }
      
      override protected function cardGameComplete(opponentId:String, reward:String, won:Boolean, onCardReceived:Function = null, lockInput:Boolean = false) : void
      {
         var method:Function = null;
         var dialog:Dialog = null;
         if(opponentId == "expert")
         {
            dialog = getEntityById("expert").get(Dialog);
            if(won)
            {
               method = Command.create(snapPhoto,"omegon_body_photo",wonOmegon);
            }
            else
            {
               dialog.sayById("won");
            }
            super.cardGameComplete(opponentId,reward,won,method,true);
         }
         else if(opponentId == "dealer")
         {
            method = explainDeck;
            super.cardGameComplete(opponentId,reward,won,method,true);
         }
      }
      
      private function explainDeck() : void
      {
         var dialog:Dialog = getEntityById("dealer").get(Dialog);
         dialog.sayById("won_card");
      }
      
      private function onForcedDeckClosed(... args) : void
      {
         super.returnControls();
         var dialog:Dialog = getEntityById("dealer").get(Dialog);
         dialog.sayById("deck_closed");
      }
      
      private function wonOmegon(... args) : void
      {
         super.returnControls();
         var dialog:Dialog = getEntityById("expert").get(Dialog);
         dialog.sayById("lost");
         dialog.current = dialog.getDialog("omegon_body_photo");
      }
   }
}

