package game.scenes.carnival.apothecary.systems
{
   import ash.tools.ListIteratingSystem;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import game.scenes.carnival.apothecary.ReactorPopup;
   import game.scenes.carnival.apothecary.nodes.MoleculesNode;
   import nape.phys.Body;
   
   public class MoleculesSystem extends ListIteratingSystem
   {
      
      public function MoleculesSystem($container:DisplayObjectContainer, $group:ReactorPopup)
      {
         super(MoleculesNode,onUpdate);
      }
      
      private function onUpdate($node:MoleculesNode, $time:Number) : void
      {
         $node.molecules.space.step($time);
         $node.molecules.space.liveBodies.foreach(updateGraphics);
         $node.molecules.updateGun();
      }
      
      private function updateGraphics(b:Body) : void
      {
         var graphic:DisplayObject = b.userData.graphic;
         graphic.x = b.position.x;
         graphic.y = b.position.y;
         graphic.rotation = b.rotation * 180 / 3.141592653589793;
      }
   }
}

