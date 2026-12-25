package game.creators.ui
{
   import game.data.ui.ButtonData;
   
   public class KeyboardCreator
   {
      
      public static const KEYBOARD_ALL:String = "numeric_text";
      
      public static const KEYBOARD_TEXT:String = "text";
      
      public static const KEYBOARD_NUMERIC:String = "numeric";
      
      public static const COMMAND_ENTER:String = "enter";
      
      public static const COMMAND_DELETE:String = "delete";
      
      public static const COMMAND_SPACE:String = "space";
      
      public static const COMMAND_BACK:String = "backspace";
      
      public static const COMMAND_FORWARD:String = "forwardspace";
      
      public function KeyboardCreator()
      {
         super();
      }
      
      public static function getLayout(param1:String) : Vector.<Vector.<ButtonData>>
      {
         var _loc3_:Vector.<ButtonData> = undefined;
         var _loc2_:Vector.<Vector.<ButtonData>> = new Vector.<Vector.<ButtonData>>();
         if(param1 == "numeric_text")
         {
            _loc3_ = new Vector.<ButtonData>();
            _loc3_.push(ButtonData.create(1),ButtonData.create(2),ButtonData.create(3),ButtonData.create(4),ButtonData.create(5),ButtonData.create(6),ButtonData.create(7),ButtonData.create(8),ButtonData.create(9),ButtonData.create(0));
            _loc2_.push(_loc3_);
            _loc3_ = new Vector.<ButtonData>();
            _loc3_.push(ButtonData.create("Q"),ButtonData.create("W"),ButtonData.create("E"),ButtonData.create("R"),ButtonData.create("T"),ButtonData.create("Y"),ButtonData.create("U"),ButtonData.create("I"),ButtonData.create("O"),ButtonData.create("P"));
            _loc2_.push(_loc3_);
            _loc3_ = new Vector.<ButtonData>();
            _loc3_.push(ButtonData.create("A"),ButtonData.create("S"),ButtonData.create("D"),ButtonData.create("F"),ButtonData.create("G"),ButtonData.create("H"),ButtonData.create("J"),ButtonData.create("K"),ButtonData.create("L"),ButtonData.create("delete","Delete"));
            _loc2_.push(_loc3_);
            _loc3_ = new Vector.<ButtonData>();
            _loc3_.push(ButtonData.create("Z"),ButtonData.create("X"),ButtonData.create("C"),ButtonData.create("V"),ButtonData.create("B"),ButtonData.create("N"),ButtonData.create("M"),ButtonData.create(" ","space"),ButtonData.create("enter","Enter",2));
            _loc2_.push(_loc3_);
         }
         if(param1 == "text")
         {
            _loc3_ = new Vector.<ButtonData>();
            _loc3_.push(ButtonData.create("Q"),ButtonData.create("W"),ButtonData.create("E"),ButtonData.create("R"),ButtonData.create("T"),ButtonData.create("Y"),ButtonData.create("U"),ButtonData.create("I"),ButtonData.create("O"),ButtonData.create("P"));
            _loc2_.push(_loc3_);
            _loc3_ = new Vector.<ButtonData>();
            _loc3_.push(ButtonData.create("A"),ButtonData.create("S"),ButtonData.create("D"),ButtonData.create("F"),ButtonData.create("G"),ButtonData.create("H"),ButtonData.create("J"),ButtonData.create("K"),ButtonData.create("L"),ButtonData.create("delete","Delete"));
            _loc2_.push(_loc3_);
            _loc3_ = new Vector.<ButtonData>();
            _loc3_.push(ButtonData.create("Z"),ButtonData.create("X"),ButtonData.create("C"),ButtonData.create("V"),ButtonData.create("B"),ButtonData.create("N"),ButtonData.create("M"),ButtonData.create(" ","space"),ButtonData.create("enter","Enter",2));
            _loc2_.push(_loc3_);
         }
         else if(param1 == "numeric")
         {
            _loc3_ = new Vector.<ButtonData>();
            _loc3_.push(ButtonData.create(7),ButtonData.create(8),ButtonData.create(9));
            _loc2_.push(_loc3_);
            _loc3_ = new Vector.<ButtonData>();
            _loc3_.push(ButtonData.create(4),ButtonData.create(5),ButtonData.create(6));
            _loc2_.push(_loc3_);
            _loc3_ = new Vector.<ButtonData>();
            _loc3_.push(ButtonData.create(1),ButtonData.create(2),ButtonData.create(3));
            _loc2_.push(_loc3_);
            _loc3_ = new Vector.<ButtonData>();
            _loc3_.push(ButtonData.create(0),ButtonData.create("enter","enter",2));
            _loc2_.push(_loc3_);
         }
         return _loc2_;
      }
   }
}

