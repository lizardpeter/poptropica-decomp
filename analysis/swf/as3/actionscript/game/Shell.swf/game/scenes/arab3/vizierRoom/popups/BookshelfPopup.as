package game.scenes.arab3.vizierRoom.popups
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.scene.SceneInteraction;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.character.LookData;
   import game.scene.template.CharacterDialogGroup;
   import game.scene.template.CharacterGroup;
   import game.scenes.arab3.Arab3Events;
   import game.ui.popup.Popup;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TweenUtils;
   
   public class BookshelfPopup extends Popup
   {
      
      private var _events:Arab3Events;
      
      private var mainBook:Entity;
      
      private var player2:Entity;
      
      private var player2Dialog:Dialog;
      
      public function BookshelfPopup(container:DisplayObjectContainer = null)
      {
         super(container);
         _events = new Arab3Events();
         this.id = "BookshelfPopup";
         this.groupPrefix = "scenes/arab3/vizierRoom/popups/";
         this.pauseParent = true;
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
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(["bookshelfPopup.swf","dialog.xml","npcs.xml"]);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("bookshelfPopup.swf",true) as MovieClip;
         this.setupBookButtons();
         setupCharacter();
         this.setupContent();
         super.loadCloseButton();
         super.loaded();
      }
      
      public function setupCharacter() : void
      {
         var characterGroup:CharacterGroup = new CharacterGroup();
         var characterDialogGroup:CharacterDialogGroup = new CharacterDialogGroup();
         characterGroup.setupGroup(this,super.screen.content,super.getData("npcs.xml"),allCharactersLoaded);
         characterDialogGroup.setupGroup(this,super.getData("dialog.xml"),super.screen.content);
      }
      
      protected function allCharactersLoaded() : void
      {
         player2 = super.getEntityById("player2");
         var look:LookData = SkinUtils.getLook(this.shellApi.player);
         SkinUtils.applyLook(player2,look,true);
         CharUtils.getTimeline(player2).stop();
         player2Dialog = player2.get(Dialog);
         player2Dialog.faceSpeaker = false;
         player2Dialog.container = this.screen.content;
         DisplayUtils.moveToTop(player2.get(Display).displayObject);
         player2.remove(SceneInteraction);
         player2.remove(Interaction);
         ToolTipCreator.removeFromEntity(player2);
         player2.get(Display).alpha = 0;
         player2.get(Spatial).x = 70;
      }
      
      private function lockInput(... p) : void
      {
         SceneUtil.lockInput(this,true,false);
      }
      
      private function unlockInput(... p) : void
      {
         SceneUtil.lockInput(this,false,false);
         TweenUtils.globalTo(this,player2.get(Display),0.1,{
            "alpha":0,
            "ease":Sine.easeInOut
         },"playerOff");
      }
      
      private function setupBookButtons() : void
      {
         var entity:Entity = null;
         var i:uint = 0;
         mainBook = ButtonCreator.createButtonEntity(this.screen.content.book,this,onBookClick,null,null,null,true,true);
         mainBook.add(new Id("mainBook"));
         for(i = 1; i <= 8; )
         {
            entity = ButtonCreator.createButtonEntity(this.screen.content["b" + i],this,onBookClick,null,null,null,true,true);
            entity.add(new Id("b" + i));
            i++;
         }
      }
      
      private function onBookClick(entity:Entity) : void
      {
         player2Dialog.complete.removeAll();
         TweenUtils.globalTo(this,player2.get(Display),0.1,{
            "alpha":1,
            "ease":Sine.easeInOut
         },"playerOn");
         lockInput();
         var id:String = entity.get(Id).id;
         var _loc3_:String = id;
         if("mainBook" !== _loc3_)
         {
            player2Dialog.complete.addOnce(unlockInput);
            player2Dialog.sayById(id);
         }
         else if(!shellApi.checkHasItem("instructions"))
         {
            player2Dialog.complete.addOnce(getInstructions);
            player2Dialog.sayById("mainbook");
         }
         else
         {
            player2Dialog.complete.addOnce(unlockInput);
            player2Dialog.sayById("mainbook2");
         }
      }
      
      private function getInstructions(... p) : void
      {
         unlockInput();
         shellApi.triggerEvent("getInstructions");
      }
      
      private function setupContent() : void
      {
         var content:MovieClip = this.screen.content;
         DisplayUtils.fitDisplayToScreen(this,content,new Point(960,640));
      }
   }
}

