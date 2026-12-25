package game.scenes.deepDive1.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import game.components.motion.RotateControl;
   import game.components.motion.TargetSpatial;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.data.motion.time.FixedTimestep;
   import game.scenes.deepDive1.shared.components.Filmable;
   import game.scenes.deepDive1.shared.components.SubCamera;
   import game.scenes.deepDive1.shared.nodes.FilmableNode;
   import game.scenes.deepDive1.shared.nodes.SubCameraNode;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   
   public class SubCameraSystem extends System
   {
      
      private const LIGHT_DURATION:Number = 3;
      
      private var _filmableNodes:NodeList;
      
      private var _subCameraNode:SubCameraNode;
      
      private var _activeFilmable:FilmableNode;
      
      private var _currentCount:Number = 0;
      
      private var _step:Number = 0;
      
      private var _timePerStep:Number;
      
      private var _flashTime:Number = 0;
      
      private var _flashCount:Number = 0;
      
      private var _lightDuration:Number = 0;
      
      public function SubCameraSystem()
      {
         super();
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _subCameraNode = systemManager.getNodeList(SubCameraNode).head;
         _filmableNodes = systemManager.getNodeList(FilmableNode);
         super.addToEngine(systemManager);
      }
      
      override public function update(time:Number) : void
      {
         var subCamera:SubCamera = null;
         var color:uint = 0;
         var colorString:String = null;
         var filmable:Filmable = null;
         var node:FilmableNode = null;
         var sceneInteraction:SceneInteraction = null;
         var targetSpatial:Spatial = null;
         var rotateControl:RotateControl = null;
         var target:TargetSpatial = null;
         if(_subCameraNode == null)
         {
            _subCameraNode = super.systemManager.getNodeList(SubCameraNode).head;
         }
         if(_activeFilmable != null)
         {
            updateActive(time);
         }
         else if(_subCameraNode != null)
         {
            subCamera = _subCameraNode.subCamera;
            if(subCamera.flashColor != null)
            {
               _flashTime += time;
               if(_flashCount == subCamera.numberOfFlashes)
               {
                  subCamera.flashColor = null;
                  return;
               }
               colorString = subCamera.flashColor;
               if(subCamera.flashColor == "red")
               {
                  color = 16711680;
               }
               else if(subCamera.flashColor == "green")
               {
                  color = 65280;
               }
               if(_flashTime >= 0.25)
               {
                  _flashCount++;
                  if(_flashCount % 2 == 0)
                  {
                     color = subCamera.originalColor;
                     colorString = "gray";
                  }
                  _flashTime = 0;
                  subCamera.changeAllLightColors(color);
                  subCamera.changeTopLight(colorString);
               }
               return;
            }
            node = _filmableNodes.head;
            while(node)
            {
               filmable = node.filmable;
               if(filmable.attemptFilm)
               {
                  sceneInteraction = node.sceneInteraction;
                  targetSpatial = node.spatial;
                  if(!checkInRange(targetSpatial))
                  {
                     _lightDuration = 3;
                     subCamera.changeAllLightColors(16776960);
                     subCamera.topLight.get(Timeline).gotoAndStop("gray");
                     sceneInteraction.approach = true;
                     sceneInteraction.activated = true;
                     sceneInteraction.reached.addOnce(filmable.onPress);
                     filmable.state = "film_range";
                  }
                  else
                  {
                     sceneInteraction.approach = false;
                     sceneInteraction.activated = false;
                     sceneInteraction.reached.remove(filmable.onPress);
                     forceFace(node.spatial);
                     if(!filmable.isFilmable)
                     {
                        _lightDuration = 3;
                        subCamera.changeAllLightColors(16711680);
                        subCamera.changeTopLight("red");
                        filmable.state = "film_block";
                     }
                     else if(filmable.captured)
                     {
                        _lightDuration = 3;
                        subCamera.changeAllLightColors(16776960);
                        subCamera.changeTopLight("gray");
                        filmable.state = "film_complete";
                     }
                     else
                     {
                        subCamera.topLight.get(Timeline).gotoAndStop("green");
                        subCamera.changeBack();
                        subCamera.iris.get(Timeline).gotoAndPlay("open");
                        EntityUtils.visible(subCamera.lightBeamR,true);
                        EntityUtils.visible(subCamera.lightBeamL,true);
                        rotateControl = new RotateControl();
                        rotateControl.origin = _subCameraNode.spatial;
                        rotateControl.fromTargetToOrigin = false;
                        rotateControl.targetInLocal = false;
                        target = new TargetSpatial(targetSpatial);
                        subCamera.lightBeamR.add(rotateControl);
                        subCamera.lightBeamR.add(target);
                        subCamera.lightBeamL.add(rotateControl);
                        subCamera.lightBeamL.add(target);
                        filmable.activated = true;
                        _activeFilmable = node;
                        _timePerStep = node.filmable.cameraTime / subCamera.lights.length;
                        _currentCount = 0;
                        _step = 0;
                        filmable.state = "film_start";
                     }
                  }
                  filmable.attemptFilm = false;
                  filmable.stateSignal.dispatch(node.entity);
               }
               node = node.next;
            }
            _lightDuration -= time;
            if(_lightDuration <= 0)
            {
               subCamera.changeAllLightColors(subCamera.originalColor);
               subCamera.changeTopLight("gray");
            }
         }
      }
      
      private function updateActive(time:Number) : void
      {
         var reverse:Boolean = false;
         var filmable:Filmable = _activeFilmable.filmable;
         if(filmable.isFilmable)
         {
            if(checkFacing(_subCameraNode.spatial))
            {
               if(checkInRange(_activeFilmable.spatial))
               {
                  _currentCount += time;
                  if(_currentCount >= _timePerStep)
                  {
                     _step++;
                     if(_step > _subCameraNode.subCamera.lights.length)
                     {
                        filmable.captured = true;
                        filmable.state = "film_complete";
                        filmable.stateSignal.dispatch(_activeFilmable.entity);
                        resetActive();
                     }
                     else
                     {
                        _currentCount = 0;
                        reverse = _subCameraNode.spatial.scaleX < 0;
                        _subCameraNode.subCamera.changeLight(_step - 1,65280,reverse);
                     }
                  }
                  return;
               }
            }
         }
         filmable.state = "film_stop";
         filmable.stateSignal.dispatch(_activeFilmable.entity);
         resetActive();
      }
      
      public function resetActive() : void
      {
         _activeFilmable.filmable.activated = false;
         _activeFilmable = null;
         _currentCount = 0;
         _step = 0;
         var subCamera:SubCamera = _subCameraNode.subCamera;
         subCamera.changeAllLightColors(_subCameraNode.subCamera.originalColor);
         subCamera.iris.get(Timeline).gotoAndPlay("close");
         subCamera.topLight.get(Timeline).gotoAndStop("gray");
         subCamera.lightBeamR.remove(RotateControl);
         subCamera.lightBeamR.remove(TargetSpatial);
         subCamera.lightBeamL.remove(RotateControl);
         subCamera.lightBeamL.remove(TargetSpatial);
         EntityUtils.visible(subCamera.lightBeamR,false);
         EntityUtils.visible(subCamera.lightBeamL,false);
      }
      
      public function checkFacing(targetSpatial:Spatial) : Boolean
      {
         var cameraSpatial:Spatial = _subCameraNode.spatial;
         if(cameraSpatial.scaleX > 0)
         {
            if(targetSpatial.x > cameraSpatial.x)
            {
               return false;
            }
         }
         else if(cameraSpatial.x > targetSpatial.x)
         {
            return false;
         }
         return true;
      }
      
      public function forceFace(targetSpatial:Spatial) : void
      {
         if(!checkFacing(targetSpatial))
         {
            _subCameraNode.spatial.scaleX *= -1;
         }
      }
      
      public function checkInRange(targetSpatial:Spatial) : Boolean
      {
         var facingLeft:Boolean = false;
         var degrees:Number = NaN;
         var cameraSpatial:Spatial = _subCameraNode.spatial;
         var distance:Number = GeomUtils.dist(targetSpatial.x,targetSpatial.y,cameraSpatial.x,cameraSpatial.y);
         if(distance > _subCameraNode.subCamera.distanceMin + targetSpatial.width / 2 && distance < _subCameraNode.subCamera.distanceMax)
         {
            forceFace(targetSpatial);
            facingLeft = cameraSpatial.scaleX > 0;
            degrees = Math.abs(GeomUtils.degreesBetween(targetSpatial.x,targetSpatial.y,cameraSpatial.x,cameraSpatial.y));
            if(facingLeft)
            {
               return 180 - degrees < _subCameraNode.subCamera.angle;
            }
            return degrees < _subCameraNode.subCamera.angle;
         }
         return false;
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         _filmableNodes = null;
         _activeFilmable = null;
         _subCameraNode = null;
         systemManager.releaseNodeList(Filmable);
         systemManager.releaseNodeList(SubCameraNode);
         super.removeFromEngine(systemManager);
      }
   }
}

