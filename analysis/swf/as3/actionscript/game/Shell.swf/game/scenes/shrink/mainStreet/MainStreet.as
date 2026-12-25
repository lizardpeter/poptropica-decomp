package game.scenes.shrink.mainStreet
{
   import ash.core.Entity;
   import com.greensock.easing.Linear;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.data.AudioWrapper;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import game.components.entity.OriginPoint;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.hit.EntityIdList;
   import game.components.hit.HitTest;
   import game.components.hit.Platform;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.shrink.ShrinkEvents;
   import game.scenes.shrink.bedroomShrunk02.BedroomShrunk02;
   import game.scenes.shrink.mainStreet.StreamerSystem.Streamer;
   import game.scenes.shrink.mainStreet.StreamerSystem.StreamerSystem;
   import game.scenes.shrink.mainStreet.StretchSwingSystem.StretchSwing;
   import game.scenes.shrink.mainStreet.StretchSwingSystem.StretchSwingSystem;
   import game.scenes.shrink.silvaOfficeShrunk02.SilvaOfficeShrunk02;
   import game.systems.hit.HitTestSystem;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   
   public class MainStreet extends PlatformerGameScene
   {
      
      private var _events:ShrinkEvents;
      
      private const JUMP_MULTIPLIER:Number = 1.25;
      
      private const INTRO:String = "Avenue_A_Intro.mp3";
      
      private const MAIN_THEME:String = "Avenue_A.mp3";
      
      private var introWrapper:AudioWrapper;
      
      public function MainStreet()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/shrink/mainStreet/";
         super.init(container);
      }
      
      override public function load() : void
      {
         if(PlatformUtils.inBrowser)
         {
            if(shellApi.checkEvent("shrunk") && !shellApi.checkEvent("shrunk_silva"))
            {
               if(shellApi.checkEvent("in_silvas_office"))
               {
                  shellApi.loadScene(SilvaOfficeShrunk02);
               }
               else
               {
                  shellApi.loadScene(BedroomShrunk02);
               }
               return;
            }
         }
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _events = events as ShrinkEvents;
         addSystem(new StretchSwingSystem());
         addSystem(new HitTestSystem());
         if(!PlatformUtils.isMobileOS)
         {
            setUpFlies();
            setUpStreamer();
         }
         setUpSwings();
         setUpSlide();
         setUpThemeMusic();
      }
      
      override public function destroy() : void
      {
         if(introWrapper != null)
         {
            introWrapper.complete.removeAll();
            introWrapper = null;
         }
         super.destroy();
      }
      
      private function setUpThemeMusic() : void
      {
         var audio:Audio = null;
         if(!shellApi.checkEvent("intro_played"))
         {
            shellApi.completeEvent("intro_played");
            audio = AudioUtils.getAudio(this,"sceneSound");
            introWrapper = audio.play("music/" + "Avenue_A_Intro.mp3");
            introWrapper.complete.addOnce(completeHandler);
         }
      }
      
      private function completeHandler() : void
      {
         var audio:Audio = AudioUtils.getAudio(this,"sceneSound");
         if(audio)
         {
            audio.play("music/" + "Avenue_A.mp3",true);
         }
      }
      
      private function setUpSlide() : void
      {
         var entity:Entity = getEntityById("slide2");
         entity.add(new HitTest(onSlide,false,leaveSlide));
         entity = getEntityById("slide1");
         entity.add(new HitTest(onSlide));
      }
      
      private function onSlide(entity:Entity, id:String) : void
      {
         var char:Entity = getEntityById(id);
         var control:CharacterMotionControl = char.get(CharacterMotionControl);
         if(control != null)
         {
            control.allowAutoTarget = false;
            if(Motion(char.get(Motion)).velocity.x <= 0)
            {
               CharUtils.setDirection(char,false);
            }
         }
      }
      
      private function leaveSlide(entity:Entity, id:String) : void
      {
         var hitEntity:Entity = getEntityById(id);
         var motion:Motion = hitEntity.get(Motion);
         if(motion != null)
         {
            if(motion.velocity.x < -400)
            {
               motion.velocity.x = -500;
               motion.velocity.y = motion.velocity.x * 1.25;
               motion.acceleration.setTo(0,0);
               AudioUtils.play(this,"effects/whoosh_08.mp3");
            }
         }
      }
      
      private function setUpStreamer() : void
      {
         var clip:MovieClip = _hitContainer["streamer"];
         addSystem(new StreamerSystem());
         var streamer:Entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         streamer.add(new Tween());
         streamer.add(new Streamer(clip,90,shellApi.inputEntity.get(Spatial),true,2,7.5,1.25,15,10));
         Streamer(streamer.get(Streamer)).clampPositive = true;
         var audioRange:AudioRange = new AudioRange(1000,0.5,1,Quad.easeIn);
         streamer.add(new Audio()).add(new Id("streamer")).add(audioRange);
         Audio(streamer.get(Audio)).play("effects/flag_flapping_01.mp3",true,"position");
      }
      
      private function setUpSwings() : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var swing:Entity = null;
         var swingHitClip:MovieClip = null;
         var swingHit:Entity = null;
         for(i = 1; i <= 2; )
         {
            clip = _hitContainer["swing" + i];
            swing = EntityUtils.createSpatialEntity(this,clip);
            swing.add(new Tween());
            swingHitClip = _hitContainer["swingHit" + i];
            swingHit = EntityUtils.createSpatialEntity(this,swingHitClip);
            swingHit.add(new Platform());
            swingHit.add(new EntityIdList());
            swing.add(new StretchSwing(swingHit,1.05,"metal_chains_01.mp3"));
            i++;
         }
      }
      
      private function setUpFlies() : void
      {
         var i:int = 0;
         var clip:Shape = null;
         var fly:Entity = null;
         var flyPos:Spatial = null;
         var basePosition:Rectangle = new Rectangle(250,1350,25,25);
         var sprite:Sprite = new Sprite();
         sprite.x = basePosition.x + basePosition.width / 2;
         sprite.y = basePosition.y + basePosition.height / 2;
         var audioEntity:Entity = EntityUtils.createSpatialEntity(this,sprite,_hitContainer);
         audioEntity.add(new Audio()).add(new AudioRange(1000,0,1,Quad.easeOut));
         Audio(audioEntity.get(Audio)).play("effects/insect_flies_02_loop.mp3",true,"position");
         for(i = 1; i <= 4; )
         {
            clip = new Shape();
            clip.graphics.beginFill(0,1);
            clip.graphics.drawCircle(0,0,2);
            clip.graphics.endFill();
            fly = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
            flyPos = fly.get(Spatial);
            flyPos.x = basePosition.x + Math.random() * basePosition.width;
            flyPos.y = basePosition.y + Math.random() * basePosition.height;
            fly.add(new OriginPoint(flyPos.x,flyPos.y));
            fly.add(new Tween());
            moveFly(fly);
            i++;
         }
      }
      
      private function moveFly(fly:Entity) : void
      {
         var origin:OriginPoint = fly.get(OriginPoint);
         var targetX:Number = (Math.random() - 0.5) * 250 + origin.x;
         var targetY:Number = (Math.random() - 0.5) * 100 + origin.y;
         var time:Number = Math.random() * 0.25 + 0.5;
         var tween:Tween = fly.get(Tween);
         tween.to(fly.get(Spatial),time,{
            "x":targetX,
            "y":targetY,
            "ease":Linear.easeInOut,
            "onComplete":moveFly,
            "onCompleteParams":[fly]
         });
      }
   }
}

