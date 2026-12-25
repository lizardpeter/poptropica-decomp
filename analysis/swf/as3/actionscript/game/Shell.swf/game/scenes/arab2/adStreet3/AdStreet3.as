package game.scenes.arab2.adStreet3
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.data.character.LookData;
   import game.scene.template.CharacterGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.arab2.Arab2Events;
   import game.util.CharUtils;
   
   public class AdStreet3 extends PlatformerGameScene
   {
      
      private var _events:Arab2Events;
      
      public function AdStreet3()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/arab2/adStreet3/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         checkViz();
         super.loaded();
      }
      
      private function checkViz() : void
      {
         var look:LookData = null;
         var charGroup:CharacterGroup = null;
         if(shellApi.checkEvent("vizier_following"))
         {
            look = new LookData();
            look.applyLook("male",13806194,10066329,"squint","an_brokemerch","astroking","","an2_vizier","an2_vizier","an2_vizier","an2_vizier","","","");
            charGroup = super.getGroupById("characterGroup") as CharacterGroup;
            charGroup.createNpc("vizier",look,player.get(Spatial).x,player.get(Spatial).y,"right","",null,onCharLoaded);
         }
      }
      
      private function onCharLoaded(charEntity:Entity = null) : void
      {
         CharUtils.followEntity(charEntity,player,new Point(150,100));
      }
   }
}

