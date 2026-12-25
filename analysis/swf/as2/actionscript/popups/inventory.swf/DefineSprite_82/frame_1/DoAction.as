function drop()
{
   dropped = true;
   dropArrow._yscale = -100;
   box.onEnterFrame = function()
   {
      this._y += (boxHeight - this._y) / factor;
      this._alpha = 100 * this._y / boxHeight;
      if(this._y > boxHeight - 0.5)
      {
         this._y = boxHeight;
         delete this.onEnterFrame;
      }
   };
}
function retract()
{
   dropped = false;
   dropArrow._yscale = 100;
   box.onEnterFrame = function()
   {
      this._y += (- this._y) / factor;
      this._alpha = 100 * this._y / boxHeight;
      if(this._y < 0.5)
      {
         this._y = 0;
         delete this.onEnterFrame;
      }
   };
}
function setupButtons()
{
   var _loc12_ = _parent.dropDownMenuData;
   var _loc13_ = Math.ceil(_loc12_.length / 2);
   if(_loc13_ > vMaxRows)
   {
      _loc13_ = vMaxRows;
   }
   var _loc21_ = Math.ceil(_loc12_.length / _loc13_);
   var _loc20_ = - vMargin - _loc13_ * vRowHeight;
   box.hit._height = _loc13_ * vRowHeight + vMargin * 2;
   box.hit._width = _loc21_ * vColumnWidth + 1 + (_loc21_ - 1);
   box.hit._y = (- box.hit._height) / 2 - 0.5;
   box.hit._x = box.hit._width / 2 - 1;
   boxHeight = box.hit._height + 20;
   var _loc5_ = 0;
   var _loc18_ = 0;
   §§enumerate(_loc12_);
   var _loc0_;
   var _loc22_;
   var _loc6_;
   var _loc19_;
   var _loc11_;
   var _loc10_;
   var _loc15_;
   var _loc14_;
   var _loc8_;
   var _loc4_;
   var _loc17_;
   var _loc7_;
   var _loc3_;
   var _loc16_;
   for(; (_loc0_ = §§enumeration()) != null; _loc7_.setTextFormat(_loc3_),_loc18_ = _loc18_ + 1)
   {
      _loc22_ = _loc0_;
      _loc6_ = _loc12_[_loc22_][0];
      _loc19_ = _loc12_[_loc22_][1];
      _loc11_ = _loc12_[_loc22_][2];
      _loc10_ = Math.floor(_loc18_ / _loc13_);
      _loc15_ = _loc10_ * vColumnWidth + (_loc10_ - 1);
      _loc14_ = _loc20_ + _loc18_ % _loc13_ * vRowHeight;
      if(_loc6_ != "divider")
      {
         _loc8_ = box.attachMovie("SelectionRollOver","btn" + _loc6_,_loc5_);
         _loc5_ = _loc5_ + 1;
         _loc8_._x = _loc15_;
         _loc8_._y = _loc14_;
         _loc8_._width = vColumnWidth;
         _loc8_.autocardPos = _loc11_;
         _loc8_.onRelease = Delegate.create(this,handleIslandBtn,_loc6_,_loc11_);
      }
      _loc4_ = _loc19_;
      _loc17_ = _loc4_.indexOf(" Island");
      if(_loc17_ != -1)
      {
         _loc4_ = _loc4_.substr(0,_loc17_);
      }
      if(_loc4_.substr(0,7) == "Charlie")
      {
         _loc4_ = _loc4_.substr(16);
      }
      _loc7_ = box.createTextField("name" + _loc6_ + _loc11_,_loc5_,_loc15_ + vIndent,_loc14_ + 1,vColumnWidth,vRowHeight);
      _loc5_ = _loc5_ + 1;
      _loc7_.text = _loc4_;
      _loc7_.selectable = false;
      _loc7_.embedFonts = true;
      _loc3_ = new TextFormat();
      _loc3_.font = "creativeBlock";
      _loc3_.size = 16;
      if(!isNaN(Number(_loc6_)))
      {
         _loc3_.color = 7864181;
         continue;
      }
      switch(_loc6_)
      {
         case "Store":
            _loc3_.color = 16763904;
            _loc16_ = box.attachMovie("yellowStar","star",_loc5_);
            _loc5_ = _loc5_ + 1;
            _loc16_._x = _loc7_._x;
            _loc16_._y = _loc7_._y;
            break;
         case "Closet":
         case "Games":
            _loc3_.color = 16777215;
            break;
         case "divider":
            _loc3_.color = 4233186;
            break;
         default:
            _loc3_.color = 6729192;
      }
   }
   _loc10_ = 1;
   var _loc9_;
   while(_loc10_ != _loc21_)
   {
      _loc9_ = box.createEmptyMovieClip("line" + _loc10_,_loc5_);
      _loc5_ = _loc5_ + 1;
      _loc9_._x = vColumnWidth * _loc10_;
      _loc9_._y = _loc20_;
      _loc9_.lineStyle(1,4233186);
      _loc9_.lineTo(0,_loc13_ * vRowHeight);
      _loc10_ = _loc10_ + 1;
   }
   _parent.updateDropdownText();
}
function handleIslandBtn(island, autocardPos)
{
   var _loc4_;
   var _loc5_;
   if(island == "Closet")
   {
      _loc4_ = com.poptropica.models.PopModel.getInstance();
      _loc5_ = com.poptropica.controllers.PopController.getInstance(_loc4_);
      com.poptropica.sections.friendsHub.FriendsModel.getInstance().initialQuidgetToOpen = "closet";
      _loc5_.link("pop://friendshub");
   }
   else if(selectedIsland.text != box["name" + island].text || currentAutocardPos != autocardPos)
   {
      _parent.showItems(island,autocardPos);
   }
   currentAutocardPos = autocardPos;
   retract();
}
var vColumnWidth = 188;
var vRowHeight = 20;
var vMargin = 11;
var vIndent = 15;
var vMaxRows = 20;
var boxHeight;
var factor = 3;
var dropped = false;
var currentAutocardPos = 0;
btnDrop.onPress = function()
{
   if(dropped)
   {
      retract();
   }
   else
   {
      drop();
   }
};
