package engine.group
{
   import com.poptropica.AppConfig;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import game.data.island.IslandEvents;
   import game.data.scene.SceneData;
   import game.scene.template.PlatformerGameScene;
   import game.util.ScreenEffects;
   
   public class Scene extends DisplayGroup
   {
      
      private var _sceneData:SceneData;
      
      private var _overlayContainer:DisplayObjectContainer;
      
      private var _transitionContainer:DisplayObjectContainer;
      
      private var _screenEffects:ScreenEffects;
      
      public function Scene()
      {
         super();
      }
      
      override public function destroy() : void
      {
         if(_overlayContainer != null)
         {
            _overlayContainer.parent.removeChild(_overlayContainer);
            _overlayContainer = null;
         }
         if(_transitionContainer != null)
         {
            _transitionContainer.parent.removeChild(_transitionContainer);
            _transitionContainer = null;
         }
         super.destroy();
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         _overlayContainer = new Sprite();
         _overlayContainer.name = "sceneOverlayContainer";
         param1.parent.addChild(_overlayContainer);
         _transitionContainer = new Sprite();
         _transitionContainer.name = "transitionContainer";
         param1.parent.addChild(_transitionContainer);
         _screenEffects = new ScreenEffects(_transitionContainer,super.shellApi.viewportWidth,super.shellApi.viewportHeight);
         _screenEffects.box.mouseEnabled = false;
         super.init(param1);
         super.groupContainer.mouseEnabled = false;
         _overlayContainer.mouseEnabled = false;
         _transitionContainer.mouseEnabled = false;
      }
      
      override public function loaded() : void
      {
         if(AppConfig.adsActive && !(this is PlatformerGameScene))
         {
            super.shellApi.adManager.prepSceneForAds(this);
         }
         super.loaded();
      }
      
      public function set overlayContainer(param1:DisplayObjectContainer) : void
      {
         _overlayContainer = param1;
      }
      
      public function get overlayContainer() : DisplayObjectContainer
      {
         return _overlayContainer;
      }
      
      public function set transitionContainer(param1:DisplayObjectContainer) : void
      {
         _transitionContainer = param1;
      }
      
      public function get transitionContainer() : DisplayObjectContainer
      {
         return _transitionContainer;
      }
      
      public function set sceneData(param1:SceneData) : void
      {
         _sceneData = param1;
      }
      
      public function get sceneData() : SceneData
      {
         return _sceneData;
      }
      
      public function get events() : IslandEvents
      {
         return super.shellApi.islandEvents;
      }
      
      public function get screenEffects() : ScreenEffects
      {
         return _screenEffects;
      }
   }
}

