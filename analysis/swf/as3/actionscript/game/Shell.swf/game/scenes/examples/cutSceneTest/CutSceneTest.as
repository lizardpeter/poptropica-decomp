package game.scenes.examples.cutSceneTest
{
   import engine.components.Spatial;
   import game.components.timeline.Timeline;
   import game.data.animation.AnimationData;
   import game.data.animation.AnimationSequence;
   import game.data.animation.entity.character.Grief;
   import game.data.animation.entity.character.Tremble;
   import game.scene.template.CutScene;
   import game.scenes.survival1.woods.Woods;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   
   public class CutSceneTest extends CutScene
   {
      
      private const CRASH_LANDING:String = "crash_landing.mp3";
      
      public function CutSceneTest()
      {
         super();
         configData("scenes/survival1/crashLanding/","crash_landing");
      }
      
      override public function loaded() : void
      {
         super.loaded();
         var sequence:AnimationSequence = new AnimationSequence(Grief,Grief);
         sequence.add(new AnimationData(Tremble,60));
         sequence.add(new AnimationData(Grief));
      }
      
      public function onPlayerLoaded() : void
      {
         super.onPlayerLoaded();
         Spatial(player.get(Spatial)).y = Spatial(player.get(Spatial)).y - 25;
         CharUtils.setDirection(player,true);
         Timeline(player.get(Timeline)).labelReached.add(onAnimEnd);
         AudioUtils.play(this,"music/" + "crash_landing.mp3");
         AudioUtils.play(this,"effects/thunder_clap_01.mp3");
         AudioUtils.play(this,"ambient/strong_winds_01.mp3",0.5,true);
         super.groupReady();
      }
      
      private function onAnimEnd(label:String) : void
      {
         var spatial:Spatial = null;
         if(label == "ending")
         {
            spatial = player.get(Spatial);
            spatial.scaleX *= -1;
         }
      }
      
      override public function onLabelReached(label:String) : void
      {
         var number:int = 0;
         if(label.indexOf("lightning") == 0)
         {
            number = Math.round(Math.random() * 3) + 1;
            trace(number);
            AudioUtils.play(this,"effects/thunder_clap_0" + number + ".mp3");
         }
         if(label == "surge")
         {
            AudioUtils.play(this,"effects/lightning_strike_02.mp3");
         }
         if(label == "gotHit")
         {
            shellApi.triggerEvent("crash_landing",true);
            CharUtils.getTimeline(player).labelReached.remove(onAnimEnd);
            removeEntity(player);
            removeGroup(super.getGroupById("characterGroup"),true);
         }
         if(label == "ending")
         {
            super.shellApi.completeEvent(completeEvent);
            shellApi.loadScene(Woods,850,443,"right");
         }
      }
   }
}

