class BingoCard extends MovieClip
{
   var cell0;
   var cell1;
   var cell2;
   var cell3;
   var cell4;
   var cell5;
   var cell6;
   var cell7;
   var cell8;
   var cell9;
   var cell10;
   var cell11;
   var cell12;
   var cell13;
   var cell14;
   var cell15;
   var cell16;
   var cell17;
   var cell18;
   var cell19;
   var cell20;
   var cell21;
   var cell22;
   var cell23;
   var cell24;
   var isOpponentCard = false;
   static var num = 0;
   function BingoCard()
   {
      super();
      num++;
      this.createCells();
   }
   function createCells()
   {
      var _loc5_ = 2;
      var _loc4_ = 48;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < 25)
      {
         _loc3_ = this.attachMovie("BingoCardCell","cell" + this.getNextHighestDepth(),this.getNextHighestDepth());
         if(_loc2_ != 0 && _loc2_ % 5 == 0)
         {
            _loc4_ = 48;
            _loc5_ += 60;
         }
         _loc3_._x = _loc5_;
         _loc3_._y = _loc4_;
         _loc3_.label_txt.text = _loc2_ + 1;
         _loc4_ += 62;
         _loc2_ = _loc2_ + 1;
      }
      this.createCellNumbers();
   }
   function createCellNumbers()
   {
      var _loc9_ = [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15];
      var _loc8_ = [16,17,18,19,20,21,22,23,24,25,26,27,28,29,30];
      var _loc7_ = [31,32,33,34,35,36,37,38,39,40,41,42,43,44,45];
      var _loc6_ = [46,47,48,49,50,51,52,53,54,55,56,57,58,59,60];
      var _loc5_ = [61,62,63,64,65,66,67,68,69,70,71,72,73,74,75];
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < 5)
      {
         _loc4_ = Math.floor(Math.random() * _loc9_.length);
         _loc3_ = _loc9_[_loc4_];
         _loc9_.splice(_loc4_,1);
         this["cell" + _loc2_].label_txt.text = _loc3_;
         this._parent._parent.allCardNumbers.push(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
      while(_loc2_ < 10)
      {
         _loc4_ = Math.floor(Math.random() * _loc8_.length);
         _loc3_ = _loc8_[_loc4_];
         _loc8_.splice(_loc4_,1);
         this["cell" + _loc2_].label_txt.text = _loc3_;
         this._parent._parent.allCardNumbers.push(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
      while(_loc2_ < 15)
      {
         _loc4_ = Math.floor(Math.random() * _loc7_.length);
         _loc3_ = _loc7_[_loc4_];
         _loc7_.splice(_loc4_,1);
         this["cell" + _loc2_].label_txt.text = _loc3_;
         this._parent._parent.allCardNumbers.push(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
      while(_loc2_ < 20)
      {
         _loc4_ = Math.floor(Math.random() * _loc6_.length);
         _loc3_ = _loc6_[_loc4_];
         _loc6_.splice(_loc4_,1);
         this["cell" + _loc2_].label_txt.text = _loc3_;
         this._parent._parent.allCardNumbers.push(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
      while(_loc2_ < 25)
      {
         _loc4_ = Math.floor(Math.random() * _loc5_.length);
         _loc3_ = _loc5_[_loc4_];
         _loc5_.splice(_loc4_,1);
         this["cell" + _loc2_].label_txt.text = _loc3_;
         this._parent._parent.allCardNumbers.push(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
      this.cell12.label_txt.text = "";
   }
   function checkForWin()
   {
      !(this.cell0.isMarked && this.cell1.isMarked && this.cell2.isMarked && this.cell3.isMarked && this.cell4.isMarked) ? null : this.cardWon();
      !(this.cell5.isMarked && this.cell6.isMarked && this.cell7.isMarked && this.cell8.isMarked && this.cell9.isMarked) ? null : this.cardWon();
      !(this.cell10.isMarked && this.cell11.isMarked && this.cell13.isMarked && this.cell14.isMarked) ? null : this.cardWon();
      !(this.cell15.isMarked && this.cell16.isMarked && this.cell17.isMarked && this.cell18.isMarked && this.cell19.isMarked) ? null : this.cardWon();
      !(this.cell20.isMarked && this.cell21.isMarked && this.cell22.isMarked && this.cell23.isMarked && this.cell24.isMarked) ? null : this.cardWon();
      !(this.cell0.isMarked && this.cell5.isMarked && this.cell10.isMarked && this.cell15.isMarked && this.cell20.isMarked) ? null : this.cardWon();
      !(this.cell1.isMarked && this.cell6.isMarked && this.cell11.isMarked && this.cell16.isMarked && this.cell21.isMarked) ? null : this.cardWon();
      !(this.cell2.isMarked && this.cell7.isMarked && this.cell17.isMarked && this.cell22.isMarked) ? null : this.cardWon();
      !(this.cell3.isMarked && this.cell8.isMarked && this.cell13.isMarked && this.cell18.isMarked && this.cell23.isMarked) ? null : this.cardWon();
      !(this.cell4.isMarked && this.cell9.isMarked && this.cell14.isMarked && this.cell19.isMarked && this.cell24.isMarked) ? null : this.cardWon();
      !(this.cell0.isMarked && this.cell6.isMarked && this.cell18.isMarked && this.cell24.isMarked) ? null : this.cardWon();
      !(this.cell4.isMarked && this.cell8.isMarked && this.cell16.isMarked && this.cell20.isMarked) ? null : this.cardWon();
   }
   function cardWon()
   {
      this._parent._parent.gameWon();
   }
   function addStar()
   {
      var _loc2_ = this.attachMovie("star","star" + this.getNextHighestDepth(),this.getNextHighestDepth());
      _loc2_._x = this._xmouse;
      _loc2_._y = this._ymouse;
   }
   function startInterference()
   {
   }
}
