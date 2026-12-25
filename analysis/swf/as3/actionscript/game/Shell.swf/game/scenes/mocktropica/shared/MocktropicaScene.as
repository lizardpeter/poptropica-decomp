package game.scenes.mocktropica.shared
{
   import flash.display.Sprite;
   import game.scene.template.PlatformerGameScene;
   import game.scene.template.SceneUIGroup;
   
   public class MocktropicaScene extends PlatformerGameScene
   {
      
      public function MocktropicaScene()
      {
         super();
      }
      
      override protected function addUI(container:Sprite) : void
      {
         var sceneUIGroup:SceneUIGroup = new SceneUIGroup(super.overlayContainer,container);
         sceneUIGroup.hudClass = MocktropicanHUD;
         super.addChildGroup(sceneUIGroup);
      }
   }
}

