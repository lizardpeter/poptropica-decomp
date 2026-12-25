package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.group.Group;
   import flash.display.DisplayObject;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.CharUtils;
   import game.util.ColorUtil;
   
   public class ColorizeNPCAction extends ActionCommand
   {
      
      private var color:Number;
      
      public function ColorizeNPCAction(param1:Entity, param2:uint)
      {
         super();
         this.entity = param1;
         this.color = param2;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc6_:Entity = null;
         var _loc8_:DisplayObject = null;
         var _loc7_:Array = ["shirt","pants","facial","marks","pack","hair","item","overpants","overshirt","arm2","arm1","leg2","leg1","bodySkin","headSkin"];
         for each(var _loc5_:String in _loc7_)
         {
            _loc6_ = CharUtils.getPart(this.entity,_loc5_);
            if(_loc6_)
            {
               _loc8_ = _loc6_.get(Display).displayObject;
               ColorUtil.colorize(_loc8_,color);
            }
         }
         var _loc4_:Number = ColorUtil.darkenColor(color,0.15);
         _loc7_ = ["hand2","hand1","foot2","foot1"];
         for each(_loc5_ in _loc7_)
         {
            _loc6_ = CharUtils.getPart(this.entity,_loc5_);
            if(_loc6_)
            {
               _loc8_ = _loc6_.get(Display).displayObject;
               ColorUtil.colorize(_loc8_,_loc4_);
            }
         }
         param1();
      }
   }
}

