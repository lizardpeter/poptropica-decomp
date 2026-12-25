stop();
var num = Math.round(Math.random() * 10);
num >= 3 ? (play(),undefined/*unpopped*/,undefined) : (gotoAndStop("stand"),play(),undefined/*unpopped*/,undefined);
