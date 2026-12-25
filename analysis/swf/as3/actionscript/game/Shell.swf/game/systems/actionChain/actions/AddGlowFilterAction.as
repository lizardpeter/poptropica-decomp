package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.group.Group;
   import flash.display.DisplayObject;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.CharacterGroup;
   import game.systems.actionChain.ActionCommand;
   import game.util.PerformanceUtils;
   
   public class AddGlowFilterAction extends ActionCommand
   {
      
      private var display:DisplayObject;
      
      private var color:uint;
      
      private var alpha:Number;
      
      private var blur:Point;
      
      private var strength:Number;
      
      private var inner:Boolean;
      
      private var knockout:Boolean;
      
      private var _charType:String;
      
      public function AddGlowFilterAction(param1:*, param2:uint, param3:Number = 1, param4:Point = null, param5:Number = 1, param6:Boolean = false, param7:Boolean = false)
      {
         super();
         if(param1 is Display)
         {
            this.display = Display(param1).displayObject;
         }
         else if(param1 is DisplayObject)
         {
            this.display = param1;
         }
         else if(param1 is Entity)
         {
            this.display = param1.get(Display).displayObject;
         }
         else if(param1 is String)
         {
            _charType = param1;
         }
         this.color = param2;
         this.alpha = param3;
         this.strength = param5;
         this.inner = param6;
         this.knockout = param7;
         if(param4)
         {
            this.blur = param4;
         }
         else
         {
            this.blur = new Point(6,6);
         }
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc7_:Vector.<Entity> = undefined;
         var _loc5_:Array = [];
         if(_charType)
         {
            _loc7_ = CharacterGroup(param2.getGroupById("characterGroup")).getNPCs(_charType);
            for each(var _loc4_:Entity in _loc7_)
            {
               _loc5_.push(_loc4_.get(Display).displayObject);
            }
         }
         else
         {
            if(!display)
            {
               param1();
               return;
            }
            _loc5_.push(display);
         }
         for each(var _loc6_:DisplayObject in _loc5_)
         {
            _loc6_.filters = [new GlowFilter(color,alpha,blur.x,blur.y,strength,PerformanceUtils.qualityLevel,inner,knockout)];
         }
      }
      
      override public function revert(param1:Group) : void
      {
         if(display)
         {
            display.filters = [];
         }
      }
   }
}

