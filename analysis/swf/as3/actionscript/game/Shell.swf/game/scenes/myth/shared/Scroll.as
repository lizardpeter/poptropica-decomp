package game.scenes.myth.shared
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.timeline.Timeline;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.CharacterDialogGroup;
   import game.ui.popup.Popup;
   import game.util.TextUtils;
   import game.util.TimelineUtils;
   
   public class Scroll extends Popup
   {
      
      private var characterDialogGroup:CharacterDialogGroup;
      
      public function Scroll(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function close(removeOnClose:Boolean = true, onClosedHandler:Function = null) : void
      {
         remove();
         super.shellApi.defaultCursor = "navigationArrow";
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = true;
         super.groupPrefix = "scenes/myth/shared/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.loadFiles(["scroll.swf"],false,true,loaded);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("scroll.swf",true) as MovieClip;
         super.layout.centerUI(super.screen.content);
         super.shellApi.triggerEvent("open_scroll");
         characterDialogGroup = parent.getGroupById("characterDialogGroup") as CharacterDialogGroup;
         setupScroll();
         super.loadCloseButton();
         super.loaded();
      }
      
      private function setupScroll() : void
      {
         var clip:MovieClip = null;
         var checkBox:Entity = null;
         var timeline:Timeline = null;
         var item:String = null;
         var number:int = 0;
         var textField:TextField = null;
         var data:DialogData = null;
         var textFormat:TextFormat = new TextFormat("Diogenes",15,8742215,null,null,null,null,null,null,null,null,null,2);
         data = characterDialogGroup.allDialogData["scroll"]["preface"];
         textField = TextUtils.refreshText(super.screen.content.preface);
         textField.embedFonts = true;
         textField.wordWrap = true;
         textField.height *= 2;
         textField.defaultTextFormat = textFormat;
         textField.text = data.dialog;
         for(number = 1; number < 6; )
         {
            switch(number - 1)
            {
               case 0:
                  textField = TextUtils.refreshText(super.screen.content.item1);
                  item = "sphinxFlower";
                  break;
               case 1:
                  textField = TextUtils.refreshText(super.screen.content.item2);
                  item = "minotaurRing";
                  break;
               case 2:
                  textField = TextUtils.refreshText(super.screen.content.item3);
                  item = "hydraScale";
                  break;
               case 3:
                  textField = TextUtils.refreshText(super.screen.content.item4);
                  item = "giantPearl";
                  break;
               case 4:
                  textField = TextUtils.refreshText(super.screen.content.item5);
                  item = "cerberusWhisker";
            }
            data = characterDialogGroup.allDialogData["scroll"]["item" + number];
            textField.embedFonts = true;
            textField.wordWrap = true;
            textField.defaultTextFormat = textFormat;
            textField.text = data.dialog;
            clip = MovieClip(MovieClip(super.screen.content).getChildByName("bullet" + number));
            checkBox = TimelineUtils.convertClip(clip,this);
            timeline = checkBox.get(Timeline);
            timeline.paused = true;
            if(super.shellApi.checkHasItem(item))
            {
               timeline.gotoAndStop(1);
            }
            number++;
         }
      }
   }
}

