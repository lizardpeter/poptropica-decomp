package game.scenes.mocktropica.poptropicaHQ
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.scenes.mocktropica.MocktropicaEvents;
   import game.systems.dragAndDrop.Drag;
   import game.systems.dragAndDrop.DragDropGroup;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.EntityUtils;
   import game.util.TweenUtils;
   import game.util.Utils;
   
   public class TrashCanPopup extends Popup
   {
      
      private var mockEvents:MocktropicaEvents;
      
      private var content:MovieClip;
      
      public function TrashCanPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/mocktropica/poptropicaHQ/";
         super.screenAsset = "trashCanPopup.swf";
         super.darkenBackground = true;
         super.init(container);
         load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         setUp();
         super.loadCloseButton();
      }
      
      private function setUp() : void
      {
         var i:int = 0;
         content = screen.content as MovieClip;
         var dragGroup:DragDropGroup = addChildGroup(new DragDropGroup(content.items)) as DragDropGroup;
         dragGroup.configDragAndDrops("drag","drop");
         dragGroup.dispatchForInvalidDrops = true;
         dragGroup.setUpDragAndDrops(checkIfScript);
         dragGroup.pickedUpEntity.add(pickup);
         for each(var entity:Entity in dragGroup.dragList)
         {
            Drag(entity.get(Drag)).origin = null;
         }
      }
      
      private function checkIfScript(entity:Entity, target:Entity, valid:Boolean) : void
      {
         if(Id(entity.get(Id)).id.indexOf("script") >= 0)
         {
            gameWon(entity);
         }
      }
      
      private function pickup(entity:Entity) : void
      {
         var snd:String = null;
         var mc:DisplayObjectContainer = EntityUtils.getDisplayObject(entity);
         if(mc.name.indexOf("envelope") >= 0)
         {
            snd = "put_misc_item_down_01";
         }
         else if(mc.name.indexOf("metal") >= 0)
         {
            snd = "metal_impact_small_01";
         }
         else if(mc.name.indexOf("plastic") >= 0)
         {
            snd = "hollow_plastic_bottle_01";
         }
         else if(mc.name.indexOf("organic") >= 0)
         {
            snd = "flesh_impact_0" + Utils.randInRange(4,6);
         }
         else if(mc.name.indexOf("dossier") >= 0 || mc.name.indexOf("script") >= 0)
         {
            snd = snd = "paper_flap_01";
         }
         else
         {
            snd = "drag_trash_0" + Utils.randInRange(1,3);
         }
         AudioUtils.play(this,"effects/" + snd + ".mp3");
      }
      
      private function gameWon(entity:Entity) : void
      {
         var spatial:Spatial = entity.get(Spatial);
         var newScale:Number = spatial.scaleX * 2;
         var newRot:Number = spatial.rotation + 90;
         TweenUtils.entityTo(entity,Spatial,0.7,{
            "scaleX":newScale,
            "scaleY":newScale,
            "ease":Sine.easeInOut,
            "rotation":newRot,
            "onComplete":Command.create(scriptScaleAnimComplete,entity)
         });
         AudioUtils.play(this,"music/important_item.mp3");
      }
      
      private function scriptScaleAnimComplete(entity:Entity) : void
      {
         var spatial:Spatial = entity.get(Spatial);
         var newScale:Number = spatial.scaleX * 0.8;
         TweenUtils.entityTo(entity,Spatial,0.6,{
            "scaleX":newScale,
            "scaleY":newScale,
            "yoyo":true,
            "repeat":3,
            "ease":Sine.easeInOut,
            "onComplete":winAnimComplete
         });
      }
      
      private function winAnimComplete() : void
      {
         shellApi.triggerEvent("script",true);
         shellApi.getItem("script",null,true);
         super.close();
      }
      
      override public function close(removeOnClose:Boolean = true, onCloseHandler:Function = null) : void
      {
         super.close();
      }
   }
}

