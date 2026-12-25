package game.scenes.con3.shared
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.motion.FollowTarget;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.scene.hit.MovingHitData;
   import game.data.specialAbility.islands.poptropicon.PowerGlove;
   import game.scene.template.AudioGroup;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   
   public class ElectricPulseGroup extends Group
   {
      
      private const LIFT:String = "lift";
      
      private const OFF:String = "off";
      
      private const PANEL:String = "panel";
      
      private var _panelSequence:BitmapSequence;
      
      public function ElectricPulseGroup()
      {
         super();
      }
      
      override public function destroy() : void
      {
         if(_panelSequence)
         {
            _panelSequence.destroy();
            _panelSequence = null;
         }
         super.destroy();
      }
      
      public function createPanels(panelClip:MovieClip, group:Group, container:DisplayObjectContainer, pulseHandler:Function, tabResponderName:String = null, liftResponderName:String = null, endMovementFunction:Function = null) : void
      {
         var clip:DisplayObject = null;
         var controller:Entity = null;
         var gauntletController:GauntletControllerComponent = null;
         var followTarget:FollowTarget = null;
         var gauntletResponder:GauntletResponder = null;
         var interaction:Interaction = null;
         var motion:Motion = null;
         var movingHitData:MovingHitData = null;
         var number:String = null;
         var responder:Entity = null;
         var spatial:Spatial = null;
         var controllerSpatial:Spatial = null;
         var index:int = 0;
         var timeline:Timeline = null;
         var audioGroup:AudioGroup = group.getGroupById("audioGroup") as AudioGroup;
         for(index = container.numChildren - 1; index > -1; )
         {
            clip = container.getChildAt(index);
            if(clip.name.indexOf("panel") > -1)
            {
               number = clip.name.substr(clip.name.length - 1);
               controller = EntityUtils.createSpatialEntity(group,clip);
               if(!_panelSequence)
               {
                  _panelSequence = BitmapTimelineCreator.createSequence(panelClip,group,PerformanceUtils.defaultBitmapQuality + 0.3);
               }
               BitmapTimelineCreator.convertToBitmapTimeline(controller,clip as MovieClip,true,_panelSequence);
               controller.add(new Id(clip.name));
               timeline = controller.get(Timeline);
               timeline.gotoAndStop("off");
               audioGroup.addAudioToEntity(controller);
               if(controller.has(Audio))
               {
                  controller.add(new AudioRange(600));
               }
               ToolTipCreator.addToEntity(controller);
               interaction = InteractionCreator.addToEntity(controller,["click"]);
               gauntletResponder = new GauntletResponder();
               gauntletResponder.offset = new Point(clip.width / 2,0);
               gauntletController = new GauntletControllerComponent();
               if(liftResponderName || tabResponderName)
               {
                  if(clip.name.indexOf("lift") > -1)
                  {
                     responder = group.getEntityById(liftResponderName + number);
                     spatial = responder.get(Spatial);
                     controllerSpatial = controller.get(Spatial);
                     followTarget = new FollowTarget(spatial);
                     followTarget.offset = new Point(0,-controllerSpatial.height / 4);
                     controller.add(followTarget);
                     if(controller.get(Sleep))
                     {
                        Sleep(controller.get(Sleep)).ignoreOffscreenSleep = true;
                     }
                     gauntletResponder.offset.y = -100;
                  }
                  else
                  {
                     responder = group.getEntityById(tabResponderName + number);
                     spatial = responder.get(Spatial);
                  }
                  interaction.click.add(Command.create(moveToPanel,responder));
                  gauntletResponder.endPoint = new Point(spatial.x,spatial.y);
                  gauntletResponder.handler = Command.create(pulseHandler,responder);
                  responder.add(gauntletResponder);
                  audioGroup.addAudioToEntity(responder);
                  if(responder.has(Audio))
                  {
                     responder.add(new AudioRange(600));
                  }
                  gauntletController.responder = responder;
                  controller.add(gauntletController);
                  if(Boolean(endMovementFunction))
                  {
                     movingHitData = responder.get(MovingHitData);
                     movingHitData.reachedPoint.add(Command.create(endMovementFunction,controller,responder));
                     motion = responder.get(Motion);
                     motion.maxVelocity = new Point(0,0);
                  }
               }
            }
            index--;
         }
      }
      
      private function moveToPanel(controller:Entity, responder:Entity) : void
      {
         var gauntlets:Gauntlets = null;
         var dialog:Dialog = null;
         if(CharUtils.hasSpecialAbility(shellApi.player,PowerGlove))
         {
            gauntlets = shellApi.player.get(Gauntlets);
            gauntlets.controller = controller;
            gauntlets.responder = responder;
            CharUtils.triggerSpecialAbility(shellApi.player);
         }
         else
         {
            dialog = shellApi.player.get(Dialog);
            dialog.sayById("no_power");
         }
      }
   }
}

