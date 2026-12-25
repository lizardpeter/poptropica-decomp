if(_global.RealityTV.model.currentImmunity == 0)
{
   immunity_txt.text = "You";
}
else
{
   immunity_txt.text = "NPC " + _global.RealityTV.model.currentImmunity;
}
round_txt.text = _global.RealityTV.model.round;
playerCount_txt.text = _global.RealityTV.model.players.length;
results.nextChallenge.onPress = function()
{
   _global.RealityTV.nextChallenge();
};
if(_global.RealityTV.model.currentImmunity == 0)
{
   flagImmunity._x = this._parent.char._x - 20;
   flagImmunity._y = this._parent.char._y - 180;
}
else
{
   flagImmunity._x = eval("this._parent.char" + _global.RealityTV.model.currentImmunity)._x - 20;
   flagImmunity._y = eval("this._parent.char" + _global.RealityTV.model.currentImmunity)._y - 180;
}
