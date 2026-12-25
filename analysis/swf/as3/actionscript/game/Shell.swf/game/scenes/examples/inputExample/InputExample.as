package game.scenes.examples.inputExample
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.components.input.Input;
   import game.components.motion.FollowTarget;
   import game.components.motion.RadiusControl;
   import game.components.motion.RotateControl;
   import game.components.motion.TargetSpatial;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.scene.template.PlatformerGameScene;
   import game.systems.motion.RadiusToTargetSystem;
   import game.systems.motion.RotateToTargetSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   
   public class InputExample extends PlatformerGameScene
   {
      
      private var _inputDownLight:MovieClip;
      
      private var _inputLockLight:MovieClip;
      
      private var _cursorEntity:Entity;
      
      private var _cubeEntity:Entity;
      
      private var _eyesFollowingTarget:Boolean = false;
      
      public function InputExample()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/inputExample/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         setupExamples();
         super.loaded();
      }
      
      private function setupExamples() : void
      {
         var btnClip:MovieClip = null;
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",20,14017023);
         listenForInput();
         btnClip = MovieClip(super._hitContainer).btn1;
         ButtonCreator.createButtonEntity(btnClip,this);
         ButtonCreator.addLabel(btnClip,"Input Down",labelFormat,"centered");
         _inputDownLight = MovieClip(super._hitContainer).lightGreen1;
         _inputDownLight.gotoAndStop(1);
         btnClip = MovieClip(super._hitContainer).btn2;
         ButtonCreator.createButtonEntity(btnClip,this,lockInput);
         ButtonCreator.addLabel(btnClip,"Lock Input",labelFormat,"centered");
         _inputLockLight = MovieClip(super._hitContainer).lightGreen2;
         _inputLockLight.gotoAndStop(1);
         btnClip = MovieClip(super._hitContainer).btn3;
         ButtonCreator.createButtonEntity(btnClip,this,simpleCursor);
         ButtonCreator.addLabel(btnClip,"Simple Cursor",labelFormat,"centered");
         targetingInput();
         createDraggableEntity();
         btnClip = MovieClip(super._hitContainer).btn4;
         ButtonCreator.createButtonEntity(btnClip,this,eyesFollowTarget);
         ButtonCreator.addLabel(btnClip,"Eyes Follow",labelFormat,"centered");
      }
      
      private function listenForInput() : void
      {
         var inputEntity:Entity = shellApi.inputEntity;
         var input:Input = inputEntity.get(Input) as Input;
         input.inputDown.add(onInputDown);
         input.inputUp.add(onInputUp);
         input = SceneUtil.getInput(this);
      }
      
      private function onInputDown(input:Input) : void
      {
         _inputDownLight.gotoAndStop(2);
      }
      
      private function onInputUp(input:Input) : void
      {
         _inputDownLight.gotoAndStop(1);
      }
      
      private function lockInput(button:Entity) : void
      {
         var input:Input = SceneUtil.getInput(this);
         input.lockInput = true;
         _inputLockLight.gotoAndStop(2);
         SceneUtil.lockInput(this,true);
         SceneUtil.addTimedEvent(this,new TimedEvent(5,1,unlockInput));
      }
      
      private function unlockInput() : void
      {
         SceneUtil.lockInput(this,false);
         _inputLockLight.gotoAndStop(1);
      }
      
      private function simpleCursor(button:Entity) : void
      {
         var clip:Sprite = null;
         var inputSpatial:Spatial = null;
         var followTarget:FollowTarget = null;
         if(_cursorEntity == null)
         {
            clip = new Sprite();
            clip.graphics.beginFill(16711680);
            clip.graphics.drawCircle(0,0,20);
            clip.mouseEnabled = false;
            _cursorEntity = EntityUtils.createSpatialEntity(this,clip,super._hitContainer);
            inputSpatial = shellApi.inputEntity.get(Spatial);
            followTarget = new FollowTarget();
            followTarget.target = inputSpatial;
            followTarget.rate = 1;
            followTarget.applyCameraOffset = true;
            _cursorEntity.add(followTarget);
         }
         else
         {
            super.removeEntity(_cursorEntity);
            _cursorEntity = null;
         }
      }
      
      private function targetingInput() : void
      {
         var dialCenter:Point = new Point(1600,750);
         var dialBase:Sprite = new Sprite();
         dialBase.graphics.beginFill(0);
         dialBase.graphics.drawCircle(0,0,10);
         dialBase.mouseEnabled = false;
         dialBase.x = dialCenter.x;
         dialBase.y = dialCenter.y;
         super._hitContainer.addChild(dialBase);
         var dialClip:Sprite = new Sprite();
         dialClip.graphics.beginFill(16777215);
         dialClip.graphics.drawRect(0,-3,50,6);
         dialClip.mouseEnabled = false;
         var dialEntity:Entity = EntityUtils.createSpatialEntity(this,dialClip,super._hitContainer);
         EntityUtils.position(dialEntity,dialCenter.x,dialCenter.y);
         var targetSpatial:TargetSpatial = new TargetSpatial(shellApi.inputEntity.get(Spatial));
         dialEntity.add(targetSpatial);
         var rotateControl:RotateControl = new RotateControl();
         rotateControl.targetInLocal = true;
         dialEntity.add(rotateControl);
         this.addSystem(new RotateToTargetSystem());
         var areaRadius:int = 30;
         var dotRadius:int = 10;
         var center:Point = new Point(1700,750);
         var circleArea:Sprite = new Sprite();
         circleArea.graphics.lineStyle(1,0);
         circleArea.graphics.beginFill(16777215);
         circleArea.graphics.drawCircle(0,0,areaRadius);
         circleArea.mouseEnabled = false;
         circleArea.x = center.x;
         circleArea.y = center.y;
         super._hitContainer.addChild(circleArea);
         var dot:Sprite = new Sprite();
         dot.graphics.beginFill(0);
         dot.graphics.drawCircle(0,0,dotRadius);
         dot.mouseEnabled = false;
         var dotEntity:Entity = EntityUtils.createSpatialEntity(this,dot,super._hitContainer);
         dotEntity.add(EntityUtils.createTargetSpatial(shellApi.inputEntity));
         var radiusControl:RadiusControl = new RadiusControl(areaRadius - dotRadius / 2,center.x,center.y);
         radiusControl.cameraOffset = true;
         dotEntity.add(radiusControl);
         this.addSystem(new RadiusToTargetSystem());
      }
      
      private function createDraggableEntity() : void
      {
         var cubeClip:MovieClip = MovieClip(super._hitContainer).companionCube;
         _cubeEntity = new Entity();
         _cubeEntity.add(new Display(cubeClip));
         _cubeEntity.add(new Spatial());
         InteractionCreator.addToEntity(_cubeEntity,["down","up"]);
         Interaction(_cubeEntity.get(Interaction)).down.add(draggableDown);
         Interaction(_cubeEntity.get(Interaction)).up.add(draggableUp);
         super.addEntity(_cubeEntity);
      }
      
      private function draggableDown(entity:Entity) : void
      {
         var followTarget:FollowTarget = new FollowTarget();
         followTarget.target = shellApi.inputEntity.get(Spatial);
         followTarget.rate = 1;
         followTarget.applyCameraOffset = true;
         entity.add(followTarget);
      }
      
      private function draggableUp(entity:Entity) : void
      {
         entity.remove(FollowTarget);
      }
      
      private function eyesFollowTarget(... args) : void
      {
         if(!_eyesFollowingTarget)
         {
            CharUtils.eyesFollowTarget(super.player,_cubeEntity);
            _eyesFollowingTarget = true;
         }
         else
         {
            CharUtils.eyesFollowMouse(super.player);
            _eyesFollowingTarget = false;
         }
      }
   }
}

