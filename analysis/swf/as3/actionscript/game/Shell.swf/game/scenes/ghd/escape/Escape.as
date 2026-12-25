package game.scenes.ghd.escape
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import game.components.entity.Children;
   import game.components.timeline.Timeline;
   import game.scene.template.CutScene;
   import game.scenes.ghd.neonWiener.Comics;
   import game.scenes.ghd.neonWiener.NeonWiener;
   import game.util.AudioUtils;
   import game.util.SceneUtil;
   
   public class Escape extends CutScene
   {
      
      private var _ship:Entity;
      
      private var _takenOff:Boolean = false;
      
      private var _startedEscape:Boolean = false;
      
      private var _fighters:Entity;
      
      private const ZAP:String = "electric_zap_03.mp3";
      
      private const ZAP_2:String = "electric_zap_06.mp3";
      
      private const ZAP_3:String = "electric_zap_05.mp3";
      
      private const POWER_ON:String = "power_on_07b.mp3";
      
      private const WARP:String = "warp_zap.mp3";
      
      private const LASER:String = "laser";
      
      private const JACK:String = "jack";
      
      private const CONTAINER:String = "Container";
      
      public function Escape()
      {
         super();
         configData("scenes/ghd/escape/","ready_for_contest");
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
      }
      
      override public function loaded() : void
      {
         var number:int = 0;
         var jack:Entity = null;
         var laser:Entity = null;
         var timeline:Timeline = null;
         super.loaded();
         shellApi.completeEvent("cooked_dog");
         for(number = 1; number < 4; )
         {
            jack = Children(sceneEntity.get(Children)).getChildByName("jack" + number);
            laser = Children(jack.get(Children)).getChildByName("laser");
            timeline = jack.get(Timeline);
            timeline.handleLabel("shoot",Command.create(shootLaser,laser),false);
            timeline.gotoAndPlay(number * 3 + 1);
            number++;
         }
         start();
      }
      
      override public function onLabelReached(label:String) : void
      {
         var spatial:Spatial = null;
         var tween:Tween = null;
         if(label == "startShrinkShip" && _ship)
         {
            spatial = _ship.get(Spatial);
            spatial.scaleY = 0.3;
            spatial.scaleX = -0.3;
            tween = new Tween();
            tween.to(spatial,1,{
               "scaleY":0,
               "scaleX":0
            });
            _ship.add(tween);
         }
         if(label == "startShrinkFighters" && _fighters)
         {
            spatial = _fighters.get(Spatial);
            tween = new Tween();
            tween.to(spatial,2.5,{
               "scaleY":0,
               "scaleX":0
            });
            _fighters.add(tween);
         }
         if(label == "power_on")
         {
            AudioUtils.play(this,"effects/" + "power_on_07b.mp3");
         }
         if(label.indexOf("warp") > -1)
         {
            if(!_takenOff)
            {
               _takenOff = true;
            }
            AudioUtils.play(this,"effects/" + "warp_zap.mp3");
         }
         if(label.indexOf("blastA") > -1)
         {
            AudioUtils.play(this,"effects/" + "electric_zap_06.mp3");
         }
         if(label.indexOf("blastB") > -1)
         {
            AudioUtils.play(this,"effects/" + "electric_zap_05.mp3");
         }
         if(label.indexOf("startEscape") > -1)
         {
            _startedEscape = true;
         }
      }
      
      private function shootLaser(laser:Entity) : void
      {
         var timeline:Timeline = laser.get(Timeline);
         timeline.gotoAndPlay(0);
         if(!_takenOff && _startedEscape)
         {
            AudioUtils.play(this,"effects/" + "electric_zap_03.mp3");
         }
      }
      
      override public function end() : void
      {
         super.end();
         SceneUtil.lockInput(this,false);
         var popup:Comics = super.addChildGroup(new Comics(super.overlayContainer)) as Comics;
         popup.id = "comics";
         popup.removed.add(loadNeonWiener);
      }
      
      private function loadNeonWiener(popup:Comics) : void
      {
         shellApi.loadScene(NeonWiener);
      }
   }
}

