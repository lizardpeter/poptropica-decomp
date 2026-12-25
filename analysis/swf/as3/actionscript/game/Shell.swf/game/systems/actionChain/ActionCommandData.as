package game.systems.actionChain
{
   import game.data.ParamList;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   
   public class ActionCommandData
   {
      
      public var className:Class;
      
      public var noWait:Boolean = false;
      
      public var lockOnAction:Boolean = false;
      
      public var startDelay:Number = 0;
      
      public var endDelay:Number = 0;
      
      public var params:ParamList;
      
      public function ActionCommandData()
      {
         super();
      }
      
      public function parseXML(param1:XML) : void
      {
         var _loc2_:String = DataUtils.getString(param1.attribute("class"));
         if(_loc2_.indexOf(".") == -1)
         {
            _loc2_ = "game.systems.actionChain.actions." + _loc2_;
         }
         this.className = ClassUtils.getClassByName(_loc2_);
         this.noWait = DataUtils.getBoolean(param1.attribute("noWait"));
         this.lockOnAction = DataUtils.getBoolean(param1.attribute("lockInput"));
         this.startDelay = DataUtils.getNumber(param1.attribute("startDelay"));
         this.endDelay = DataUtils.getNumber(param1.attribute("endDelay"));
         if(isNaN(startDelay))
         {
            startDelay = 0;
         }
         if(isNaN(endDelay))
         {
            endDelay = 0;
         }
         this.params = new ParamList(XML(param1.child("parameters")));
      }
   }
}

