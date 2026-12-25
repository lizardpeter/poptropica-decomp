package game.scenes.examples.basicPopup
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.Tween;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.data.ui.TransitionData;
   import game.ui.popup.Popup;
   import org.osflash.signals.Signal;
   
   public class ExamplePopup extends Popup
   {
      
      public var ballReachedTarget:Signal;
      
      private var _totalReached:uint = 0;
      
      public function ExamplePopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function destroy() : void
      {
         this.ballReachedTarget.removeAll();
         this.ballReachedTarget = null;
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         this.ballReachedTarget = new Signal(uint);
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 0.3;
         super.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.darkenBackground = true;
         super.groupPrefix = "scenes/examples/basicPopup/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.loadFiles(new Array("examplePopup.swf"),false,true,loaded);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("examplePopup.swf",true) as MovieClip;
         super.loadCloseButton();
         super.centerWithinDimensions(super.screen.center);
         super.pinToEdge(screen.pinLeft,"leftCenter");
         screen.pinLeft.label.text = "pin left center";
         super.pinToEdge(screen.pinRight,"rightCenter");
         screen.pinRight.label.text = "pin right center";
         super.pinToEdge(screen.pinTop,"topLeft");
         screen.pinTop.label.text = "pin top left";
         super.pinToEdge(screen.pinBottom,"bottomRight",20,20);
         screen.pinBottom.label.text = "pin bottom right offset";
         super.fitToDimensions(super.screen.stretch,true);
         super.fitToDimensions(super.screen.fit);
         super.fillDimensions(super.screen.fill);
         var popupEntity:Entity = new Entity();
         popupEntity.add(new Id("popupEntity"));
         popupEntity.add(new Spatial());
         popupEntity.add(new Display(super.screen.ball));
         popupEntity.add(new Tween());
         super.addEntity(popupEntity);
         applyTween(popupEntity);
         super.loaded();
      }
      
      private function applyTween(entity:Entity) : void
      {
         var tween:Tween = entity.get(Tween);
         tween.to(entity.get(Spatial),2,{
            "x":Math.random() * super.shellApi.viewportWidth,
            "y":Math.random() * super.shellApi.viewportHeight,
            "ease":Sine.easeInOut,
            "onComplete":applyTween,
            "onCompleteParams":[entity]
         });
         ballReachedTarget.dispatch(++_totalReached);
      }
   }
}

