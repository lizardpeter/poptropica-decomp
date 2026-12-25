package game.scenes.deepDive3.shared
{
   import ash.core.Entity;
   import engine.components.Tween;
   import engine.group.Group;
   import game.components.render.Light;
   import game.components.render.LightOverlay;
   import game.scenes.deepDive1.shared.SubScene;
   import game.scenes.deepDive3.DeepDive3Events;
   import game.util.AudioUtils;
   
   public class SubsceneLightingGroup extends Group
   {
      
      public static const GROUP_ID:String = "subsceneLightingGroup";
      
      public var lightOverlayEntity:Entity;
      
      public var playerLight:Light;
      
      public var lightOverlay:LightOverlay;
      
      private var _events3:DeepDive3Events;
      
      private var _scene:SubScene;
      
      private var _defaultColor:uint;
      
      private var _defaultDarkAlpha:Number;
      
      private var _defaultLightAlpha:Number;
      
      public function SubsceneLightingGroup(scene:SubScene)
      {
         super();
         _scene = scene;
         this.id = "subsceneLightingGroup";
      }
      
      public static function startLights(lightOverlayEntity:Entity) : void
      {
         var myColor:Object;
         var applyColor:* = function():void
         {
            lightOverlay.color = myColor.hex;
         };
         var tween:Tween = lightOverlayEntity.get(Tween);
         var lightOverlay:LightOverlay = lightOverlayEntity.get(LightOverlay);
         if(!tween)
         {
            tween = new Tween();
            lightOverlayEntity.add(tween);
         }
         tween.to(lightOverlay,1,{
            "darkAlpha":0.8,
            "yoyo":true,
            "repeat":-1
         });
         myColor = {"hex":lightOverlay.color};
         tween.to(myColor,1,{
            "hexColors":{"hex":4849766},
            "onUpdate":applyColor,
            "yoyo":true,
            "repeat":-1
         });
      }
      
      override public function added() : void
      {
         if(super.shellApi.checkEvent("stage_2_active"))
         {
            lightOverlayEntity = _scene.addLight(super.shellApi.player,400,0.2,true,false,51,51);
         }
         else if(super.shellApi.checkEvent("stage_1_active"))
         {
            lightOverlayEntity = _scene.addLight(super.shellApi.player,400,0.7,true,false,4849766,4849766);
         }
         else
         {
            lightOverlayEntity = _scene.addLight(super.shellApi.player,400,0.9,true,false,51,51);
         }
         lightOverlay = lightOverlayEntity.get(LightOverlay);
         playerLight = super.shellApi.player.get(Light);
         _defaultColor = lightOverlay.color;
         _defaultDarkAlpha = playerLight.darkAlpha;
         _defaultLightAlpha = playerLight.lightAlpha;
      }
      
      public function tweenLightColor($color:uint = 255, $duration:Number = 1, $yoyo:Boolean = false, $completeHandler:Function = null, $loop:Boolean = false) : void
      {
         var tween:Tween;
         var myColor:Object;
         var applyColor:* = function():void
         {
            lightOverlay.color = myColor.hex;
            playerLight.color = myColor.hex;
            playerLight.color2 = myColor.hex;
         };
         if(!lightOverlayEntity.get(Tween))
         {
            lightOverlayEntity.add(new Tween());
         }
         tween = lightOverlayEntity.get(Tween);
         myColor = {"hex":lightOverlay.color};
         if(!$loop)
         {
            tween.to(myColor,$duration,{
               "hexColors":{"hex":$color},
               "onUpdate":applyColor,
               "yoyo":$yoyo,
               "onComplete":$completeHandler
            });
         }
         else
         {
            tween.to(myColor,$duration,{
               "hexColors":{"hex":$color},
               "onUpdate":applyColor,
               "yoyo":$yoyo,
               "repeat":-1,
               "onComplete":$completeHandler
            });
         }
      }
      
      public function tweenLightAlpha($darkAlpha:Number, $lightAlpha:Number = 0, $duration:Number = 1, $yoyo:Boolean = false, $completeHandler:Function = null, $loop:Boolean = false) : void
      {
         if(!lightOverlayEntity.get(Tween))
         {
            lightOverlayEntity.add(new Tween());
         }
         var tween:Tween = lightOverlayEntity.get(Tween);
         if(!$loop)
         {
            tween.to(lightOverlay,$duration,{
               "darkAlpha":$darkAlpha,
               "yoyo":$yoyo
            });
            tween.to(playerLight,$duration,{
               "darkAlpha":$darkAlpha,
               "lightAlpha":$lightAlpha,
               "yoyo":$yoyo,
               "onComplete":$completeHandler
            });
         }
         else
         {
            tween.to(lightOverlay,$duration,{
               "darkAlpha":$darkAlpha,
               "yoyo":$yoyo,
               "repeat":-1
            });
            tween.to(playerLight,$duration,{
               "darkAlpha":$darkAlpha,
               "lightAlpha":$lightAlpha,
               "yoyo":$yoyo,
               "repeat":-1,
               "onComplete":$completeHandler
            });
         }
      }
      
      public function updateToStage1($completeHandler:Function = null) : void
      {
         AudioUtils.play(this,"effects/power_on_07.mp3",0.7);
         tweenLightColor(4849766,2,false,$completeHandler);
         tweenLightAlpha(0.7);
      }
      
      public function updateToStage2($completeHandler:Function = null) : void
      {
         AudioUtils.play(this,"effects/power_on_07.mp3",0.7);
         tweenLightColor(51,2,false,$completeHandler);
         tweenLightAlpha(0.2);
      }
      
      public function flickerLights($completeHandler:Function = null) : void
      {
         if(!lightOverlayEntity.get(Tween))
         {
            lightOverlayEntity.add(new Tween());
         }
         var tween:Tween = lightOverlayEntity.get(Tween);
         tween.to(lightOverlay,0.3,{
            "darkAlpha":0.4,
            "yoyo":true,
            "repeat":1
         });
         tween.to(playerLight,0.3,{
            "darkAlpha":0.4,
            "lightAlpha":0.4,
            "yoyo":true,
            "repeat":1,
            "onComplete":$completeHandler
         });
      }
      
      public function activateMemoryModule() : void
      {
         AudioUtils.play(this,"effects/power_on_08.mp3");
         tweenLightColor(4778127,0.5,false,restoreDefaultLighting);
         tweenLightAlpha(0.5);
      }
      
      public function activateMemory() : void
      {
         tweenLightColor(11496843,2,false);
         tweenLightAlpha(0.7,0,2);
      }
      
      public function restoreDefaultLighting() : void
      {
         tweenLightColor(_defaultColor,1);
         tweenLightAlpha(_defaultDarkAlpha);
      }
      
      public function alarmFlash() : void
      {
         tweenLightColor(4849766,1,true,null,true);
         tweenLightAlpha(0.8,0.4,1,true,null,true);
      }
   }
}

import com.greensock.plugins.HexColorsPlugin;
import com.greensock.plugins.TweenPlugin;

TweenPlugin.activate([HexColorsPlugin]);

