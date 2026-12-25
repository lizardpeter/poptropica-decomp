beginVoting.onPress = function()
{
   _global.RealityTV.beginVoting();
};
beginVoting.onRollOver = _root.useArrow;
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
dayText.text = "END OF DAY " + String(_global.RealityTV.model.round);
if(_global.RealityTV.model.currentImmunity == 0)
{
   winnerText.text = "You won today\'s challenge and are safe from being voted off.";
}
else
{
   winnerText.text = _global.RealityTV.model.playerNames[_global.RealityTV.model.allPlayers[_global.RealityTV.model.currentImmunity].lookID] + " won today\'s challenge and is safe from being voted off.";
}
