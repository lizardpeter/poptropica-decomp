package game.scenes.shrink.trashCan
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.components.entity.Sleep;
   import game.components.motion.FollowTarget;
   import game.creators.ui.ButtonCreator;
   import game.scenes.shrink.ShrinkEvents;
   import game.scenes.shrink.shared.groups.ShrinkScene;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   
   public class TrashCan extends ShrinkScene
   {
      
      private var shrink:ShrinkEvents;
      
      private var cameraTarget:Entity;
      
      private const EYE:String = "eye.swf";
      
      private const RESTART_BUTTON:String = "restart.swf";
      
      private var _lookingAround:Boolean = false;
      
      public function TrashCan()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/shrink/trashCan/";
         super.init(container);
      }
      
      private function setUpEye() : void
      {
         var clip:MovieClip = getAsset("eye.swf");
         clip.x = clip.width;
         clip.y = shellApi.viewportHeight - clip.height;
         var eye:Entity = ButtonCreator.createButtonEntity(clip,this,clickEye,overlayContainer,null,null,null,true);
         cameraTarget = EntityUtils.createSpatialEntity(this,new Sprite(),_hitContainer);
         cameraTarget.add(new FollowTarget(shellApi.inputEntity.get(Spatial),0.1,true));
      }
      
      private function clickEye(eye:Entity) : void
      {
         _lookingAround = !_lookingAround;
         followTarget(_lookingAround);
      }
      
      private function followTarget(follow:Boolean) : void
      {
         if(follow)
         {
            CharUtils.lockControls(this.player,true,false);
            this.shellApi.defaultCursor = "target";
            SceneUtil.setCameraTarget(this,cameraTarget);
         }
         else
         {
            CharUtils.lockControls(this.player,false,false);
            this.shellApi.defaultCursor = "navigationArrow";
            SceneUtil.setCameraTarget(this,player);
         }
      }
      
      override public function loaded() : void
      {
         shrink = events as ShrinkEvents;
         addChildGroup(new TrashGroup(_hitContainer,this));
         setUpEye();
         setUpRestartButton();
         getEntityById("block4").remove(Sleep);
         super.loaded();
      }
      
      private function setUpRestartButton() : void
      {
         var clip:MovieClip = getAsset("restart.swf");
         clip.x = clip.width + 25;
         clip.y = shellApi.viewportHeight - clip.height;
         var restartButton:Entity = ButtonCreator.createButtonEntity(clip,this,restart,overlayContainer,null,null,true,true);
      }
      
      private function restart(entity:*) : void
      {
         shellApi.loadScene(TrashCan);
      }
   }
}

