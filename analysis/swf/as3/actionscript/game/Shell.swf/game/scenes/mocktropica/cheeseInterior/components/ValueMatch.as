package game.scenes.mocktropica.cheeseInterior.components
{
   import ash.core.Component;
   import game.scenes.mocktropica.cheeseInterior.data.VariableRange;
   
   public class ValueMatch extends Component
   {
      
      public var sourceVar:VariableRange;
      
      public var matchVars:Vector.<VariableRange>;
      
      public var pause:Boolean = false;
      
      public function ValueMatch(sourceObject:Object, varName:String, minValue:Number = 0, maxValue:Number = 1)
      {
         super();
         this.sourceVar = new VariableRange(sourceObject,varName,minValue,maxValue);
         this.matchVars = new Vector.<VariableRange>();
      }
      
      public function addMatchVariable(matchObject:Object, varName:String, minValue:Number = 0, maxValue:Number = 1) : void
      {
         this.matchVars.push(new VariableRange(matchObject,varName,minValue,maxValue));
      }
   }
}

