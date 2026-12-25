package game.scenes.prison.tower.popups
{
   import ash.core.Entity;
   import com.greensock.easing.Linear;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.scenes.prison.PrisonEvents;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.DataUtils;
   import game.util.EntityUtils;
   import game.util.TweenUtils;
   
   public class NewspaperPopup extends Popup
   {
      
      private var _events:PrisonEvents;
      
      public var events:PrisonEvents;
      
      private var news:Entity;
      
      public function NewspaperPopup(container:DisplayObjectContainer = null)
      {
         super(container);
         _events = new PrisonEvents();
         this.id = "NewspaperPopup";
         this.groupPrefix = "scenes/prison/tower/popups/";
         this.screenAsset = "newspaperPopup.swf";
         this.pauseParent = true;
         this.darkenAlpha = 1;
         this.darkenBackground = true;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         this.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         this.events = this.shellApi.islandEvents as PrisonEvents;
         this.setupContent();
         super.loadCloseButton();
      }
      
      private function setupContent() : void
      {
         var clip:MovieClip = null;
         var currentDay:Number = NaN;
         var content:MovieClip = this.screen.content;
         content.x *= this.shellApi.viewportWidth / content.width / 2;
         content.y *= this.shellApi.viewportHeight / content.height / 2;
         if(!this.shellApi.checkEvent("player_escaped"))
         {
            this.screen.content.news2.visible = false;
            clip = this.screen.content.news1;
            convertContainer(clip,1);
            news = EntityUtils.createSpatialEntity(this,clip,this.screen.content);
         }
         else
         {
            this.screen.content.news1.visible = false;
            clip = this.screen.content.news2;
            convertContainer(clip,1);
            news = EntityUtils.createSpatialEntity(this,clip,this.screen.content);
            currentDay = 0;
            currentDay = DataUtils.getNumber(shellApi.getUserField("prisonDaysInPrison",shellApi.island));
            if(isNaN(currentDay))
            {
               currentDay = 0;
            }
            if(currentDay < 20)
            {
               shellApi.triggerEvent("parole_passed_nostrand",true);
            }
            if(currentDay < 10)
            {
               shellApi.triggerEvent("parole_passed_patches",true);
            }
            if(currentDay < 15)
            {
               shellApi.triggerEvent("parole_passed_marion",true);
            }
         }
         news.get(Spatial).scale = 0.2;
         TweenUtils.globalTo(this,news.get(Spatial),1,{
            "scale":1,
            "rotation":"1080",
            "ease":Linear.easeNone,
            "onComplete":playHit
         },"spin_in");
         AudioUtils.play(this,"effects/grab_rope_04.mp3",1,false);
      }
      
      private function playHit() : void
      {
         AudioUtils.play(this,"effects/whoosh_01.mp3",1,false);
      }
   }
}

