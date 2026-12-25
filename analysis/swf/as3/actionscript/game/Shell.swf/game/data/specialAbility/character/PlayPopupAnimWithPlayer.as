package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.data.animation.entity.character.Run;
   import game.data.animation.entity.character.Walk;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.CharacterGroup;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   
   public class PlayPopupAnimWithPlayer extends PlayPopupAnim
   {
      
      public var _pack:String;
      
      public var _npcXOffSet:Number = 0;
      
      public var _npcYOffSet:Number = 0;
      
      private var _npcPlayer:Entity;
      
      private var _dirContent:Number = 1;
      
      private var _charGroup:CharacterGroup;
      
      private var _playerSpatial:Spatial;
      
      public function PlayPopupAnimWithPlayer()
      {
         super();
      }
      
      override protected function doActivate() : void
      {
         super.setActive(true);
         if(_lockInput)
         {
            SceneUtil.lockInput(super.group,true);
         }
         _charGroup = CharacterGroup(super.group.getGroupById("characterGroup"));
         _playerSpatial = super.entity.get(Spatial);
         _npcPlayer = _charGroup.createNpcPlayer(onCharLoaded,null,new Point(0,0));
         if(_playerSpatial.scaleX < 0)
         {
            _npcPlayer.get(Spatial).scaleX = -1;
            _dirContent = -1;
         }
         else
         {
            _dirContent = 1;
         }
      }
      
      private function onCharLoaded(charEntity:Entity = null) : void
      {
         var lookAspect:LookAspectData = null;
         var lookData:LookData = null;
         super.entity.get(Display).visible = false;
         if(_pack != null)
         {
            lookAspect = new LookAspectData("pack",_pack);
            lookData = new LookData();
            lookData.applyAspect(lookAspect);
            SkinUtils.applyLook(_npcPlayer,lookData,false);
         }
         super.loadPopup();
      }
      
      override protected function loadPopupComplete(clip:MovieClip) : void
      {
         super.loadPopupComplete(clip);
         SceneUtil.showHud(super.shellApi.currentScene,false);
         TimelineUtils.onLabel(_timeline,"invisible",setInvisible);
         TimelineUtils.onLabel(_timeline,"visible",setVisible);
         TimelineUtils.onLabel(_timeline,"stateWalk",setWalk);
         TimelineUtils.onLabel(_timeline,"stateRun",setRun);
         TimelineUtils.onLabel(_timeline,"faceRight",faceRight);
      }
      
      private function setInvisible() : void
      {
         _npcPlayer.get(Display).visible = false;
      }
      
      private function setVisible() : void
      {
         _npcPlayer.get(Display).visible = true;
      }
      
      private function setWalk() : void
      {
         CharUtils.setAnim(_npcPlayer,Walk);
      }
      
      private function setRun() : void
      {
         CharUtils.setAnim(_npcPlayer,Run);
      }
      
      private function faceRight() : void
      {
         if(_npcPlayer.get(Spatial).scaleX > 0)
         {
            _npcPlayer.get(Spatial).scaleX = _npcPlayer.get(Spatial).scaleX * -1;
         }
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var playerInstance:MovieClip = null;
         if(_npcPlayer && _popupClip)
         {
            playerInstance = _popupClip.content.playerInstance;
            _npcPlayer.get(Spatial).x = _playerSpatial.x + playerInstance.x + _npcXOffSet;
            _npcPlayer.get(Spatial).y = _playerSpatial.y + playerInstance.y + _npcYOffSet;
            _npcPlayer.get(Spatial).rotation = playerInstance.rotation;
         }
      }
      
      override protected function endPopupAnim() : void
      {
         SceneUtil.showHud(super.shellApi.currentScene,true);
         super.endPopupAnim();
         super.entity.get(Display).visible = true;
         _charGroup.removeEntity(_npcPlayer);
         _npcPlayer = null;
      }
   }
}

