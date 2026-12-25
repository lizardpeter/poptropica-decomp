package game.scenes.examples.tiledScene
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.examples.tiledScene.components.TilesData;
   
   public class TiledScene extends PlatformerGameScene
   {
      
      private var _tiledGroup:TiledGroup;
      
      public function TiledScene()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/tiledScene/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _tiledGroup = new TiledGroup();
         super.addChildGroup(_tiledGroup);
         _tiledGroup.setupGroup(this,this._hitContainer);
         super.shellApi.eventTriggered.add(handleEventTriggered);
      }
      
      private function handleEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var display:MovieClip = null;
         var _loc6_:String = event;
         if("talkedToNPC" === _loc6_)
         {
            display = super._hitContainer["tiledDisplay"] as MovieClip;
            while(display.numChildren)
            {
               display.removeChildAt(0);
            }
            TilesData(_tiledGroup.tiledEntity.get(TilesData)).randomizeBuilding();
         }
      }
   }
}

