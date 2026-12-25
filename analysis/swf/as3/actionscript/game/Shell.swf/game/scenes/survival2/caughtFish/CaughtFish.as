package game.scenes.survival2.caughtFish
{
   import ash.core.Entity;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.data.animation.entity.character.Stand;
   import game.data.comm.PopResponse;
   import game.data.profile.ProfileData;
   import game.scene.template.CutScene;
   import game.scene.template.CutSubScene;
   import game.scenes.survival2.Survival2Events;
   import game.scenes.time.shared.emitters.Fire;
   import game.scenes.time.shared.emitters.FireSmoke;
   import game.ui.popup.IslandEndingPopup;
   import game.util.CharUtils;
   import game.util.ColorUtil;
   import game.util.DataUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import org.flintparticles.twoD.zones.LineZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class CaughtFish extends CutScene
   {
      
      private var _loop:int = 0;
      
      private const SPIN:String = "gritty_spin_01_loop.mp3";
      
      private const FIRE:String = "fire_05_L.mp3";
      
      private const WATER:String = "lapping_water.mp3";
      
      private const NEW_LINE:String = "\n";
      
      private const LETTERS_PER_LINE:int = 13;
      
      private var survival:Survival2Events;
      
      private var _scene1:CutSubScene;
      
      private var _scene2:CutSubScene;
      
      private var _scene3:CutSubScene;
      
      public function CaughtFish()
      {
         super();
         configData("scenes/survival2/caughtFish/");
      }
      
      override public function loaded() : void
      {
         super.loaded();
         survival = shellApi.islandEvents as Survival2Events;
         var name:String = "fireInteraction";
         var fire:Fire = new Fire();
         fire.init(3,new RectangleZone(-13,-4,13,-4));
         EmitterCreator.create(this,screen.scene1["background"]["campFire"],fire);
         var smoke:FireSmoke = new FireSmoke();
         smoke.init(9,new LineZone(new Point(-2,-20),new Point(2,-40)),new RectangleZone(-10,-50,10,-5));
         EmitterCreator.create(this,screen.scene1["background"]["campFire"],smoke);
         var fireEnt:Entity = getEntityById(name);
      }
      
      override protected function addSystems() : void
      {
         super.addSystems();
         carveTree();
      }
      
      override protected function convertScreen() : Entity
      {
         _scene3 = this.addChildGroup(new CutSubScene()) as CutSubScene;
         _scene3.setup(_screen["scene3"],null,playNext,true,true);
         Timeline(_scene3.subSceneEntity.get(Timeline)).labelReached.add(onLabelReached);
         _scene2 = this.addChildGroup(new CutSubScene()) as CutSubScene;
         _scene2.setup(_screen["scene2"],_scene3,playNext,true,true);
         Timeline(_scene2.subSceneEntity.get(Timeline)).labelReached.add(onLabelReached);
         _scene1 = this.addChildGroup(new CutSubScene()) as CutSubScene;
         _scene1.setup(_screen["scene1"],_scene2,playNext,true,true);
         Timeline(_scene1.subSceneEntity.get(Timeline)).labelReached.add(onLabelReached);
         return null;
      }
      
      private function playNext(current:CutSubScene, next:CutSubScene = null) : void
      {
         if(current == _scene3)
         {
            setEntityContainer(player,screen.scene3.playerholder.player_container);
         }
         if(next)
         {
            next.start();
         }
         else
         {
            this.end();
         }
      }
      
      override public function start(... args) : void
      {
         this.groupReady();
         _scene1.start();
      }
      
      override public function setUpCharacters() : void
      {
         setEntityContainer(player,screen.scene1.playerholder.player_container);
         SkinUtils.emptySkinPart(player,"item",false);
         var colorHex:Number = ColorUtil.darkenColor(SkinUtils.getSkinPart(player,"skinColor").value,0.15);
         var myColorTransform:ColorTransform = new ColorTransform();
         myColorTransform.color = colorHex;
         screen.scene1.background.poparm.transform.colorTransform = myColorTransform;
         EntityUtils.visible(CharUtils.getPart(player,"arm2"),false);
         EntityUtils.visible(CharUtils.getPart(player,"hand2"),false);
         CharUtils.setAnim(player,Stand);
         CharUtils.getTimeline(player).gotoAndStop(5);
         SkinUtils.setSkinPart(player,"mouth","chew",false);
         SkinUtils.setSkinPart(player,"item","fish_stick",false,start);
         sceneAudio.play("effects/" + "gritty_spin_01_loop.mp3",true,null,0.5);
         sceneAudio.play("effects/" + "fire_05_L.mp3",true,null,0.8);
         sceneAudio.play("ambient/" + "lapping_water.mp3",true);
      }
      
      private function cameraShowSound() : void
      {
         sceneAudio.setVolume(0.5,"ambient","lapping_water.mp3");
         sceneAudio.setVolume(0.2,"effects","gritty_spin_01_loop.mp3");
         sceneAudio.setVolume(0.4,"effects","fire_05_L.mp3");
      }
      
      private function cameraFocusSound() : void
      {
         sceneAudio.stop("ambient/" + "lapping_water.mp3");
         sceneAudio.stop("effects/" + "gritty_spin_01_loop.mp3");
         sceneAudio.stop("effects/" + "fire_05_L.mp3");
      }
      
      private function carveTree() : void
      {
         var i:int = 0;
         var text:TextField = super.screen.scene3.background2.screens.treeTrunk.grafiti.grafiti;
         var profile:ProfileData = shellApi.profileManager.active;
         var format:TextFormat = text.defaultTextFormat;
         format.align = "left";
         text.defaultTextFormat = format;
         var words:Vector.<String> = new Vector.<String>();
         words.push(profile.avatarFirstName,profile.avatarLastName,"WAS","HERE");
         var fullText:String = "";
         for(i = 0; i < words.length; )
         {
            fullText += (createCenteredWord(words[i]) + "\n").toUpperCase();
            i++;
         }
         if(shellApi.checkEvent("engraved_name"))
         {
            text.text = fullText;
         }
      }
      
      private function createCenteredWord(name:String) : String
      {
         var spaces:int = 0;
         var centeredName:String = null;
         var i:int = 0;
         if(DataUtils.validString(name))
         {
            spaces = 13 - name.length;
            centeredName = "";
            for(i = 0; i < spaces; )
            {
               centeredName += " ";
               i++;
            }
            return centeredName + name;
         }
         return "";
      }
      
      override public function onLabelReached(label:String) : void
      {
         shellApi.triggerEvent(label);
         switch(label)
         {
            case "cameraShow":
               cameraShowSound();
               break;
            case "cameraFocus":
               cameraFocusSound();
         }
      }
      
      override public function end() : void
      {
         super.end();
         shellApi.completedIsland("",onCompletions);
      }
      
      private function onCompletions(response:PopResponse) : void
      {
         SceneUtil.lockInput(this,false);
         this.addChildGroup(new IslandEndingPopup(this.overlayContainer));
      }
   }
}

