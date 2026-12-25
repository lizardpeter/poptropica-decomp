stop();
loadNum = "items/item" + _parent.Inventory[_parent.cardNum] + ".swf";
this.itemNo = _parent.cardNum;
this.item_id = _parent.Inventory[itemNo];
_parent.cardNum++;
loader = new MovieClipLoader();
loader.onLoadInit = function(target)
{
   var _loc3_;
   if(_parent.Inventory[itemNo] == 7)
   {
      _loc3_ = "sudoku";
   }
   else if(_parent.Inventory[itemNo] == 8)
   {
      _loc3_ = "switch";
   }
   else if(_parent.Inventory[itemNo] == 9)
   {
      _loc3_ = "hoopshot";
   }
   else if(_parent.Inventory[itemNo] == 17)
   {
      _loc3_ = "skydive";
   }
   else if(_parent.Inventory[itemNo] == 37)
   {
      _loc3_ = "paintwar";
   }
   else if(_parent.Inventory[itemNo] == 38)
   {
      _loc3_ = "quizgame";
   }
   else if(_parent.Inventory[itemNo] == 501)
   {
      _loc3_ = "dotgame";
   }
   else if(_parent.Inventory[itemNo] == 502)
   {
      _loc3_ = "balloongame";
   }
   else if(_parent.Inventory[itemNo] == 503)
   {
      _loc3_ = "soupwords";
   }
   else if(_parent.Inventory[itemNo] == 504)
   {
      _loc3_ = "kidcatcher";
   }
   else
   {
      if(_parent.Inventory[itemNo] != 505)
      {
         nextFrame();
         return undefined;
      }
      _loc3_ = "hex";
   }
   var _loc6_ = _root.camera.scene.char.avatar.FunBrain_so.data[_loc3_ + "Score"];
   var _loc4_ = _root.camera.scene.char.avatar.FunBrain_so.data[_loc3_ + "Wins"];
   var _loc5_ = _root.camera.scene.char.avatar.FunBrain_so.data[_loc3_ + "Losses"];
   container.card.highscore.text = _loc6_ != undefined ? _loc6_ : 0;
   container.card.wins.text = _loc4_ != undefined ? _loc4_ : 0;
   container.card.losses.text = _loc5_ != undefined ? _loc5_ : 0;
   nextFrame();
};
loader.loadClip(loadNum,container);
