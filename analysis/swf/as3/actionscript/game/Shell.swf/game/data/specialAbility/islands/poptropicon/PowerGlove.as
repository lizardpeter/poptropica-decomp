package game.data.specialAbility.islands.poptropicon
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import fl.motion.easing.Quadratic;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.Emitter;
   import game.components.entity.Dialog;
   import game.components.entity.character.Rig;
   import game.components.entity.character.part.PartLayer;
   import game.components.hit.EntityIdList;
   import game.components.motion.Destination;
   import game.components.timeline.Timeline;
   import game.components.ui.Button;
   import game.creators.entity.EmitterCreator;
   import game.data.animation.entity.character.Sword;
   import game.data.scene.characterDialog.DialogData;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scenes.con3.shared.GauntletControllerNode;
   import game.scenes.con3.shared.GauntletResponder;
   import game.scenes.con3.shared.Gauntlets;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Blast;
   import org.flintparticles.common.counters.Pulse;
   import org.flintparticles.common.counters.ZeroCounter;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.displayObjects.Ring;
   import org.flintparticles.common.initializers.BitmapImage;
   import org.flintparticles.common.initializers.ColorInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.MutualGravity;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.DiscZone;
   
   public class PowerGlove extends SpecialAbility
   {
      
      private const TRIGGER:String = "trigger";
      
      private var _charged:Boolean;
      
      private var blast:String;
      
      private var _gauntlets:Gauntlets;
      
      private var _gloveFront:Entity;
      
      private var _gloveBack:Entity;
      
      public function PowerGlove()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         super.init(node);
         _gauntlets = new Gauntlets();
         super.entity.add(_gauntlets);
         SkinUtils.setSkinPart(super.entity,"item2","poptropicon_goldface_back",true,setupRig);
      }
      
      private function setupRig(... args) : void
      {
         var button:Button = null;
         var rig:Rig = super.entity.get(Rig);
         _gloveFront = rig.getPart("item");
         _gloveBack = rig.getPart("item2");
         var gauntletButton:Entity = super.group.getEntityById("gauntletsButton");
         if(gauntletButton)
         {
            button = gauntletButton.get(Button);
            button.isSelected = true;
         }
         _charged = super.shellApi.checkEvent("weapons_powered_up");
         setupPowered(new <Display>[_gloveFront.get(Display),_gloveBack.get(Display)]);
      }
      
      private function setupPowered(displays:Vector.<Display>) : void
      {
         var clip:MovieClip = null;
         for each(var display:Display in displays)
         {
            clip = display.displayObject;
            if(_charged)
            {
               clip["normal"].alpha = 0;
               clip["glow"].alpha = 0;
            }
            else
            {
               clip["powered"].alpha = 0;
               clip["powered_glow"].alpha = 0;
            }
         }
         addGlow(_gloveFront,"glow_front");
         addGlow(_gloveBack,"glow_back");
      }
      
      private function addGlow(glove:Entity, name:String) : void
      {
         var clip:MovieClip = null;
         var glow:Entity = null;
         var partLayer:PartLayer = null;
         var gloveDisplay:MovieClip = glove.get(Display).displayObject as MovieClip;
         var armPart:String = name.indexOf("front") > 0 ? "arm1" : "arm2";
         clip = _charged ? gloveDisplay["powered_glow"] : gloveDisplay["glow"];
         partLayer = glove.get(PartLayer);
         if(super.shellApi.checkEvent("gauntlets_charged"))
         {
            if(clip && PerformanceUtils.qualityLevel > 60)
            {
               glow = EntityUtils.createSpatialEntity(super.entity.group,clip);
               glow.add(new Tween()).add(new Id(name));
               growGlow(glow);
            }
            if(name.indexOf("front") > 0)
            {
               addEmitter(glove);
            }
         }
         else
         {
            clip.alpha = 0;
         }
         partLayer.setInsert(armPart);
      }
      
      private function addEmitter(glove:Entity) : void
      {
         var maxSize:Number = NaN;
         var velocity:Number = NaN;
         var time:Number = NaN;
         var emitterEntity:Entity = null;
         var bitmapData:BitmapData = null;
         if(super.shellApi.checkEvent("weapons_powered_up"))
         {
            maxSize = 6;
            velocity = 2;
            time = 1;
            blast = "electrical_impact_01.mp3";
         }
         else
         {
            maxSize = 3;
            velocity = 1;
            time = 0.5;
            blast = "electric_zap_03.mp3";
         }
         var emitter2D:Emitter2D = new Emitter2D();
         var display:Display = super.entity.get(Display);
         var gloveDisplay:Display = _gloveFront.get(Display);
         bitmapData = BitmapUtils.createBitmapData(new Blob(12));
         emitter2D = new Emitter2D();
         emitter2D.counter = new ZeroCounter();
         emitter2D.addInitializer(new BitmapImage(bitmapData,true,20 * PerformanceUtils.defaultBitmapQuality));
         emitter2D.addInitializer(new ColorInit(26367,7388927));
         emitter2D.addInitializer(new Position(new DiscZone(new Point(0,0),5,5)));
         emitter2D.addInitializer(new Lifetime(0.5));
         emitter2D.addInitializer(new Velocity(new DiscZone(new Point(0,0),100,100)));
         emitter2D.addAction(new MutualGravity(1,10,1));
         emitter2D.addAction(new RandomDrift(velocity * 50,velocity * 50));
         emitter2D.addAction(new Fade(0.75,1));
         emitter2D.addAction(new ScaleImage(1,0.5));
         emitter2D.addAction(new Age());
         emitter2D.addAction(new Move());
         EmitterCreator.create(super.group,gloveDisplay.displayObject.sparks,emitter2D,0,0,null,"blastEmitter");
         emitter2D = new Emitter2D();
         emitter2D.counter = new ZeroCounter();
         emitter2D.addInitializer(new ImageClass(Ring,[11,12],true,5));
         emitter2D.addInitializer(new ColorInit(26367,7388927));
         emitter2D.addInitializer(new Position(new DiscZone(new Point(0,0),0,0)));
         emitter2D.addInitializer(new Lifetime(time));
         emitter2D.addAction(new Fade(0.75,0.5));
         emitter2D.addAction(new ScaleImage(0.1,maxSize));
         emitter2D.addAction(new Age());
         emitter2D.addAction(new Move());
         emitterEntity = EmitterCreator.create(super.group,display.container,emitter2D,0,0,null,"ringEmitter");
      }
      
      private function shrinkGlow(glow:Entity) : void
      {
         var tween:Tween = glow.get(Tween);
         var spatial:Spatial = glow.get(Spatial);
         tween.to(spatial,2,{
            "scale":1,
            "ease":Quadratic.easeIn,
            "onComplete":growGlow,
            "onCompleteParams":[glow]
         });
      }
      
      private function growGlow(glow:Entity) : void
      {
         var tween:Tween = glow.get(Tween);
         var spatial:Spatial = glow.get(Spatial);
         tween.to(spatial,2,{
            "scale":2.5,
            "ease":Quadratic.easeOut,
            "onComplete":shrinkGlow,
            "onCompleteParams":[glow]
         });
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var gauntletResponder:GauntletResponder = null;
         var motion:Motion = null;
         var spatial:Spatial = null;
         var charSpatial:Spatial = null;
         var offsetX:Number = NaN;
         var offsetY:Number = NaN;
         var destination:Destination = null;
         var dialog:Dialog = null;
         if(super.shellApi.checkEvent("gauntlets_charged"))
         {
            if(_gauntlets.responder)
            {
               gauntletResponder = _gauntlets.responder.get(GauntletResponder);
               motion = _gauntlets.responder.get(Motion);
               if(motion)
               {
                  if(motion.velocity.y == 0)
                  {
                     spatial = _gauntlets.controller.get(Spatial);
                     charSpatial = node.entity.get(Spatial);
                     offsetX = spatial.x < charSpatial.x ? gauntletResponder.offset.x : -gauntletResponder.offset.x;
                     offsetY = gauntletResponder.offset.y;
                     destination = CharUtils.moveToTarget(node.entity,spatial.x + offsetX,spatial.y + offsetY,false,usePowerGloves);
                     destination.validCharStates = new <String>["stand"];
                  }
                  else
                  {
                     _gauntlets.controller = null;
                     _gauntlets.responder = null;
                  }
               }
            }
            else
            {
               usePowerGloves();
            }
         }
         else
         {
            dialog = node.entity.get(Dialog);
            dialog.say("nice_gloves");
         }
      }
      
      private function usePowerGloves(character:Entity = null) : void
      {
         var spatial:Spatial = null;
         var gauntletControllerNode:GauntletControllerNode = null;
         var gauntletControllerNodes:NodeList = null;
         var entityList:EntityIdList = null;
         var nodeId:Id = null;
         var name:String = null;
         var timeline:Timeline = null;
         var charSpatial:Spatial = super.entity.get(Spatial);
         if(_gauntlets.controller)
         {
            spatial = _gauntlets.controller.get(Spatial);
            if(charSpatial.x < spatial.x)
            {
               CharUtils.setDirection(super.entity,true);
            }
            else
            {
               CharUtils.setDirection(super.entity,false);
            }
         }
         if(CharUtils.getStateType(super.entity) == "stand")
         {
            if(!_gauntlets.controller)
            {
               gauntletControllerNodes = super.group.systemManager.getNodeList(GauntletControllerNode);
               gauntletControllerNode = gauntletControllerNodes.head;
               while(gauntletControllerNode)
               {
                  if(!_gauntlets.controller)
                  {
                     spatial = gauntletControllerNode.spatial;
                     if((charSpatial.scaleX > 0 && 0 < charSpatial.x - spatial.x && charSpatial.x - spatial.x < 100 || charSpatial.scaleX < 0 && 0 < spatial.x - charSpatial.x && spatial.x - charSpatial.x < 100) && Math.abs(charSpatial.y - spatial.y) < 80)
                     {
                        _gauntlets.controller = gauntletControllerNode.entity;
                        _gauntlets.responder = gauntletControllerNode.gauntletController.responder;
                     }
                  }
                  gauntletControllerNode = gauntletControllerNode.next;
               }
            }
            if(!_gauntlets.controller)
            {
               gauntletControllerNode = gauntletControllerNodes.head;
               while(gauntletControllerNode)
               {
                  entityList = gauntletControllerNode.gauntletController.responder.get(EntityIdList);
                  if(entityList)
                  {
                     nodeId = super.entity.get(Id);
                     for each(name in entityList.entities)
                     {
                        if(nodeId.id == name)
                        {
                           _gauntlets.controller = gauntletControllerNode.entity;
                           _gauntlets.responder = gauntletControllerNode.gauntletController.responder;
                        }
                     }
                  }
                  gauntletControllerNode = gauntletControllerNode.next;
               }
            }
            SceneUtil.lockInput(super.group);
            CharUtils.setAnim(super.entity,Sword);
            timeline = super.entity.get(Timeline);
            timeline.handleLabel("fire",firePulse);
            timeline.handleLabel("hold",togglePanel);
            timeline.handleLabel("ending",resetGauntletTargets);
         }
      }
      
      private function firePulse() : void
      {
         var emitter:Emitter = null;
         var display:Display = null;
         var gloveDisplay:Display = null;
         var handPoint:Point = null;
         var spatial:Spatial = null;
         var emitterEntity:Entity = super.group.getEntityById("blastEmitter");
         if(emitterEntity)
         {
            emitter = emitterEntity.get(Emitter);
            emitter.emitter.counter = new Blast(20);
            emitter.start = true;
            emitterEntity = super.group.getEntityById("ringEmitter");
            display = super.entity.get(Display);
            gloveDisplay = _gloveFront.get(Display);
            handPoint = DisplayUtils.localToLocal(gloveDisplay.displayObject.sparks,display.container);
            spatial = emitterEntity.get(Spatial);
            spatial.x = handPoint.x;
            spatial.y = handPoint.y;
            Display(super.entity.get(Display)).moveToFront();
            emitter = emitterEntity.get(Emitter);
            emitter.emitter.counter = new Pulse(0.25,1);
            emitter.start = true;
            AudioUtils.play(super.group,"effects/" + blast);
         }
      }
      
      private function togglePanel() : void
      {
         var timeline:Timeline = null;
         var gauntletResponder:GauntletResponder = null;
         var emitter:Emitter = null;
         var emitterEntity:Entity = super.group.getEntityById("ringEmitter");
         if(emitterEntity)
         {
            if(_gauntlets.responder)
            {
               timeline = _gauntlets.controller.get(Timeline);
               timeline.gotoAndStop("on");
               toggleAudio();
               gauntletResponder = _gauntlets.responder.get(GauntletResponder);
               gauntletResponder.handler();
            }
            else
            {
               _gauntlets.fired.dispatch();
            }
            emitter = emitterEntity.get(Emitter);
            emitter.emitter.counter = new ZeroCounter();
         }
      }
      
      public function chargeUp() : void
      {
         addGlow(_gloveFront,"glow_front");
         addGlow(_gloveBack,"glow_back");
         firePulse();
         var timeline:Timeline = super.entity.get(Timeline);
         timeline.handleLabel("ending",togglePanel);
         var dialog:Dialog = super.entity.get(Dialog);
         dialog.say("got_power");
         dialog.complete.addOnce(chargeComplete);
      }
      
      private function chargeComplete(dialogData:DialogData) : void
      {
         SceneUtil.lockInput(super.group,false);
      }
      
      private function toggleAudio() : void
      {
         var audio:Audio = null;
         if(_gauntlets.controller && _gauntlets.controller.get(Audio))
         {
            audio = _gauntlets.controller.get(Audio);
            audio.playCurrentAction("trigger");
         }
         if(_gauntlets.responder && _gauntlets.responder.get(Audio))
         {
            audio = _gauntlets.responder.get(Audio);
            audio.playCurrentAction("trigger");
         }
      }
      
      private function resetGauntletTargets() : void
      {
         SceneUtil.lockInput(super.group,false);
         _gauntlets.controller = null;
         _gauntlets.responder = null;
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         var partLayer:PartLayer = null;
         var button:Button = null;
         if(_gloveFront)
         {
            partLayer = _gloveFront.get(PartLayer);
            if(partLayer)
            {
               partLayer.setInsert("arm1",false);
            }
            partLayer = _gloveBack.get(PartLayer);
            if(partLayer)
            {
               partLayer.setInsert("arm2",false);
            }
            SkinUtils.emptySkinPart(node.entity,"item2");
            node.entity.remove(Gauntlets);
            node.entity.group.removeEntity(super.group.getEntityById("blastEmitter"));
            node.entity.group.removeEntity(super.group.getEntityById("ringEmitter"));
            node.entity.group.removeEntity(super.group.getEntityById("glow_front"));
            node.entity.group.removeEntity(super.group.getEntityById("glow_back"));
         }
         var gauntletButton:Entity = super.group.getEntityById("gauntletsButton");
         if(gauntletButton)
         {
            button = gauntletButton.get(Button);
            button.isSelected = false;
         }
      }
   }
}

