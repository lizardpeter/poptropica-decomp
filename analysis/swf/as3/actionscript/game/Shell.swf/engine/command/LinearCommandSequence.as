package engine.command
{
   import game.util.ClassUtils;
   import org.osflash.signals.Signal;
   
   public class LinearCommandSequence
   {
      
      public var completed:Signal;
      
      private var _commands:Vector.<CommandStep>;
      
      private var _index:int = -1;
      
      public function LinearCommandSequence()
      {
         super();
         _commands = new Vector.<CommandStep>();
         this.completed = new Signal();
      }
      
      public function add(param1:CommandStep) : void
      {
         _commands.push(param1);
      }
      
      public function start() : void
      {
         _index = -1;
         advance();
      }
      
      private function advance(param1:int = 1) : void
      {
         var _loc2_:CommandStep = null;
         if(!isNaN(param1) && param1 > 0)
         {
            _index += param1;
         }
         else
         {
            _index = _index + 1;
         }
         if(_index < _commands.length)
         {
            _loc2_ = _commands[_index];
            _loc2_.completed.addOnce(advance);
            _loc2_.completedAll.addOnce(complete);
            trace("Commmand ::",_index + 1,"/",_commands.length,ClassUtils.getNameByObject(_loc2_).split("::")[1]);
            _loc2_.execute();
         }
         else
         {
            complete();
         }
      }
      
      private function complete() : void
      {
         this.completed.dispatch();
      }
   }
}

