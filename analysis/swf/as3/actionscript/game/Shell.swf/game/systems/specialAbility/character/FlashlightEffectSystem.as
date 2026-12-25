package game.systems.specialAbility.character
{
   import ash.core.Entity;
   import engine.group.DisplayGroup;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import game.components.input.Input;
   import game.components.specialAbility.character.FlashlightEffect;
   import game.nodes.specialAbility.character.FlashlightEffectNode;
   import game.scenes.carnival.CarnivalEvents;
   import game.systems.GameSystem;
   import game.util.SkinUtils;
   
   public class FlashlightEffectSystem extends GameSystem
   {
      
      private var _input:Input;
      
      private var _group:DisplayGroup;
      
      private var carnivalEvents:CarnivalEvents;
      
      private var player:Entity;
      
      public function FlashlightEffectSystem(group:DisplayGroup)
      {
         super(FlashlightEffectNode,updateNode);
         super._defaultPriority = 10;
         _group = group;
         _input = Input(_group.shellApi.inputEntity.get(Input));
         player = group.shellApi.player;
      }
      
      private function updateNode(node:FlashlightEffectNode, time:Number) : void
      {
         var matr:Matrix = null;
         var clip:Sprite = node.display.displayObject as Sprite;
         var fe:FlashlightEffect = node.flashlightEffect;
         var itemString:String = SkinUtils.getSkinPart(player,"item").value;
         clip.graphics.clear();
         clip.graphics.beginFill(0,fe.darkAlpha);
         clip.graphics.drawRect(0,0,_group.shellApi.viewportWidth,_group.shellApi.viewportHeight);
         if(itemString == "mc_flashlight_normal" || itemString == "mc_flashlight_black")
         {
            clip.graphics.drawCircle(_input.target.x,_input.target.y,fe.lightRadius);
            matr = new Matrix();
            matr.createGradientBox(fe.lightRadius * 2,fe.lightRadius * 2,0,_input.target.x - fe.lightRadius,_input.target.y - fe.lightRadius);
            if(itemString == "mc_flashlight_black")
            {
               clip.graphics.beginGradientFill("radial",[6556078,0],[0,fe.darkAlpha],[0,255],matr);
            }
            else
            {
               clip.graphics.beginGradientFill("radial",[0,0],[0,fe.darkAlpha],[0,255],matr);
            }
            clip.graphics.drawCircle(_input.target.x,_input.target.y,fe.lightRadius);
         }
         clip.graphics.endFill();
      }
   }
}

