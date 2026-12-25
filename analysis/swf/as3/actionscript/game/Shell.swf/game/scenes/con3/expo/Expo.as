package game.scenes.con3.expo
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.group.TransportGroup;
   import flash.display.DisplayObjectContainer;
   import game.components.entity.character.CharacterMotionControl;
   import game.data.TimedEvent;
   import game.data.comm.PopResponse;
   import game.scene.template.ItemGroup;
   import game.scenes.con3.Con3Scene;
   import game.scenes.con3.shared.PortalGroup;
   import game.systems.actionChain.ActionChain;
   import game.systems.actionChain.actions.PanAction;
   import game.systems.actionChain.actions.TalkAction;
   import game.ui.popup.IslandEndingPopup;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   
   public class Expo extends Con3Scene
   {
      
      private var _transportGroup:TransportGroup;
      
      private var _portalGroup:PortalGroup;
      
      public function Expo()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/con3/expo/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         EntityUtils.position(player,677,845);
         CharUtils.setDirection(player,true);
         if(!shellApi.checkEvent("hasItem_" + "medal_con3"))
         {
            _portalGroup = addChildGroup(new PortalGroup()) as PortalGroup;
            _portalGroup.createPortal(this,_hitContainer);
            SceneUtil.lockInput(this,true);
            CharUtils.lockControls(player);
            (player.get(CharacterMotionControl) as CharacterMotionControl).gravity = 0;
            (player.get(Motion) as Motion).zeroMotion();
            EntityUtils.position(player,677,680);
            Display(player.get(Display)).alpha = 0;
            Display(player.get(Display)).visible = true;
            SceneUtil.addTimedEvent(this,new TimedEvent(1,1,teleportIn));
         }
         else
         {
            _hitContainer.removeChild(_hitContainer["portal"]);
         }
      }
      
      private function teleportIn() : void
      {
         _transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
         _portalGroup.portalTransitionIn(transportInCharacter,startEndSequence,"player_through_portal");
      }
      
      private function transportInCharacter() : void
      {
         _transportGroup.transportIn(player,false,0.3,addPlayerGravity);
      }
      
      private function addPlayerGravity() : void
      {
         (player.get(CharacterMotionControl) as CharacterMotionControl).gravity = MotionUtils.GRAVITY / 2;
         shellApi.completeEvent("player_through_portal");
      }
      
      private function startEndSequence(... p) : void
      {
         var leader:Entity = getEntityById("leader");
         var wizard:Entity = getEntityById("wizard");
         var fan:Entity = getEntityById("fan");
         var actions:ActionChain = new ActionChain(this);
         actions.lockInput = true;
         actions.addAction(new PanAction(wizard,0.05));
         actions.addAction(new TalkAction(wizard,"best"));
         actions.addAction(new TalkAction(fan,"top"));
         actions.addAction(new TalkAction(leader,"sorry"));
         actions.addAction(new PanAction(player));
         actions.execute(getMedal);
      }
      
      private function getMedal(... p) : void
      {
         (player.get(CharacterMotionControl) as CharacterMotionControl).gravity = MotionUtils.GRAVITY;
         var itemGroup:ItemGroup = super.getGroupById("itemGroup") as ItemGroup;
         itemGroup.showAndGetItem("medal_con3");
         SceneUtil.addTimedEvent(this,new TimedEvent(1.1,1,medallionReceived));
      }
      
      private function medallionReceived() : void
      {
         shellApi.completedIsland("",showFinalPopup);
      }
      
      private function showFinalPopup(response:PopResponse) : void
      {
         SceneUtil.lockInput(this,false,false);
         CharUtils.lockControls(player,false,false);
         var islandEndPopup:IslandEndingPopup = new IslandEndingPopup(this.overlayContainer);
         islandEndPopup.closeButtonInclude = true;
         this.addChildGroup(islandEndPopup);
      }
   }
}

