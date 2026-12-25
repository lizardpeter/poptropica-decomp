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
   var _loc20_ = Math.ceil(_loc12_.length / _loc13_);
   var _loc19_ = - vMargin - _loc13_ * vRowHeight;
   box.hit._height = _loc13_ * vRowHeight + vMargin * 2;
   box.hit._width = _loc20_ * vColumnWidth + 1 + (_loc20_ - 1);
   box.hit._y = (- box.hit._height) / 2 - 0.5;
   box.hit._x = box.hit._width / 2 - 1;
   boxHeight = box.hit._height + 20;
   var _loc7_ = 0;
   var _loc17_ = 0;
   var _loc5_;
   var _loc18_;
   var _loc11_;
   var _loc9_;
   var _loc15_;
   var _loc14_;
   var _loc6_;
   var _loc3_;
   var _loc16_;
   var _loc10_;
   var _loc4_;
   for(var _loc21_ in _loc12_)
   {
      _loc5_ = _loc12_[_loc21_][0];
      _loc18_ = _loc12_[_loc21_][1];
      _loc11_ = _loc12_[_loc21_][2];
      _loc9_ = Math.floor(_loc17_ / _loc13_);
      _loc15_ = _loc9_ * vColumnWidth + (_loc9_ - 1);
      _loc14_ = _loc19_ + _loc17_ % _loc13_ * vRowHeight;
      if(_loc5_ != "divider")
      {
         _loc6_ = box.attachMovie("SelectionRollOver","btn" + _loc5_,_loc7_);
         _loc7_ = _loc7_ + 1;
         _loc6_._x = _loc15_;
         _loc6_._y = _loc14_;
         _loc6_._width = vColumnWidth;
         _loc6_.autocardPos = _loc11_;
         _loc6_.onRelease = Delegate.create(this,handleIslandBtn,_loc5_,_loc11_);
      }
      _loc3_ = _loc18_;
      _loc16_ = _loc3_.indexOf(" Island");
      if(_loc16_ != -1)
      {
         _loc3_ = _loc3_.substr(0,_loc16_);
      }
      if(_loc3_.substr(0,7) == "Charlie")
      {
         _loc3_ = _loc3_.substr(16);
      }
      _loc10_ = box.createTextField("name" + _loc5_ + _loc11_,_loc7_,_loc15_ + vIndent,_loc14_ + 1,vColumnWidth,vRowHeight);
      _loc7_ = _loc7_ + 1;
      _loc10_.text = _loc3_;
      _loc10_.selectable = false;
      _loc10_.embedFonts = true;
      _loc4_ = new TextFormat();
      _loc4_.font = "creativeBlock";
      _loc4_.size = 16;
      if(!isNaN(Number(_loc5_)))
      {
         _loc4_.color = 7864181;
      }
      else
      {
         switch(_loc5_)
         {
            case "Games":
               _loc4_.color = 16777215;
               break;
            case "divider":
               _loc4_.color = 4233186;
               break;
            default:
               _loc4_.color = 6729192;
         }
      }
      _loc10_.setTextFormat(_loc4_);
      _loc17_ = _loc17_ + 1;
   }
   _loc9_ = 1;
   var _loc8_;
   while(_loc9_ != _loc20_)
   {
      _loc8_ = box.createEmptyMovieClip("line" + _loc9_,_loc7_);
      _loc7_ = _loc7_ + 1;
      _loc8_._x = vColumnWidth * _loc9_;
      _loc8_._y = _loc19_;
      _loc8_.lineStyle(1,4233186);
      _loc8_.lineTo(0,_loc13_ * vRowHeight);
      _loc9_ = _loc9_ + 1;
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
