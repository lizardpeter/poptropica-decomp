bubble.fld.text = "It\'s a portrait of\nthe great king Mansa Musa!\nThis is wonderful!";
bubble.onEnterFrame = grow;
wait = 0;
maxWait = 186;
onEnterFrame = talkWait;
bgHit.onPress = function()
{
};
npc.avatar.head.mouth.gotoAndStop("talk");
