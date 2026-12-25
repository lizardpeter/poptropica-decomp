package game.scenes.gameJam.dancingZombie.systems
{
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import game.scenes.gameJam.dancingZombie.nodes.DiscoTileNode;
   import game.systems.GameSystem;
   import game.util.ColorUtil;
   import game.util.TweenUtils;
   
   public class DiscoTileSystem extends GameSystem
   {
      
      private var _colors:Vector.<Number> = new <Number>[16291869,6999006];
      
      private const LIT_ALPHA:Number = 1;
      
      private const UNLIT_ALPHA:Number = 0.4;
      
      private const UNLIT_DECREMENT:Number = 0.01;
      
      private const BOUNCE_SCALE:Number = 0.06;
      
      private var _litColumn:int = -1;
      
      private var _colorLastMeasure:Number = 16777215;
      
      public function DiscoTileSystem()
      {
         super(DiscoTileNode,updateNode,nodeAdded);
         super._defaultPriority = 6;
      }
      
      private function nodeAdded(node:DiscoTileNode) : void
      {
         node.discoTile.colorIndex %= _colors.length;
         MovieClip(node.display.displayObject["tileClip"]["colorClip"]).alpha = 0.4;
      }
      
      private function updateNode(node:DiscoTileNode, time:Number) : void
      {
         if(node.beatDriven.beatHit)
         {
            changeColor(node);
         }
         if(node.discoTile.lit)
         {
            decreaseLit(node);
         }
      }
      
      private function changeColor(node:DiscoTileNode) : void
      {
         var nextColor:Number = NaN;
         if(!node.discoTile.ignoreColor)
         {
            node.discoTile.colorIndex++;
            if(node.discoTile.colorIndex >= _colors.length)
            {
               node.discoTile.colorIndex = 0;
            }
            nextColor = _colors[node.discoTile.colorIndex];
         }
         else
         {
            nextColor = 16777215;
         }
         var colorClip:MovieClip = node.display.displayObject["tileClip"]["colorClip"];
         ColorUtil.colorize(colorClip,nextColor);
         node.spatial.scale += 0.06;
         TweenUtils.entityTo(node.entity,Spatial,0.15,{"scale":node.spatial.scale - 0.06});
      }
      
      private function decreaseLit(node:DiscoTileNode) : void
      {
         var colorClip:MovieClip = node.display.displayObject["tileClip"]["colorClip"];
         colorClip.alpha -= 0.01;
         if(colorClip.alpha <= 0.4)
         {
            colorClip.alpha = 0.4;
            node.discoTile.lit = false;
         }
      }
   }
}

