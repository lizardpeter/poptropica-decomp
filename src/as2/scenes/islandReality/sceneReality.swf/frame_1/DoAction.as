function getReturnToGameBitmap() /*: 5 */
{
   var _loc3_ = this.attachMovie("libReturnToGameImg", "libReturnToGameImg", 999999, {_x: -1000});
   var _loc2_ = new flash.display.BitmapData(370, 210, false, 255);
   _loc2_.draw(_loc3_);
   this.removeMovieClip(_loc3_);
   return _loc2_;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char.isPlayer = false;
   char1.onPress = function()
   {
      this._parent.playerClicked(1);
   };
   char2.onPress = function()
   {
      this._parent.playerClicked(2);
   };
   char3.onPress = function()
   {
      this._parent.playerClicked(3);
   };
   char4.onPress = function()
   {
      this._parent.playerClicked(4);
   };
   char5.onPress = function()
   {
      this._parent.playerClicked(5);
   };
   char6.onPress = function()
   {
      this._parent.playerClicked(6);
   };
   char7.onPress = function()
   {
      this._parent.playerClicked(7);
   };
   _root.nextFrame();
}
function playerClicked(num)
{
   _global.RealityTV.playerClicked(num);
}
function init2()
{
   _global.RealityTV.testState();
}
var speechText = new Array();
speechText.push(new Array(new Array("I mean, like, being\non this show is,\nlike, far out!", "This sounds like\none groovy challenge.", "Peace, love, and recycle!"), new Array("Wow, that was,\nlike, really heavy.", "I need to cool it.", "The stars aren't aligned.", "I am, like, not ready\nto cut it yet, man.", "Total bummer, man!"), new Array("I really dig\nthis winning thing.", "I'm hip, man!", "Peace, love, and recycle!")));
speechText.push(new Array(new Array("No one can\nstop a lawyer!", "If I don't win\nthis, I'll sue!", "You can't defeat me!", "You don't have\nwhat it takes to\ntake me down."), new Array("I plead the\n5th amendment!", "I'll sue!", "I was framed!", "Talk to my lawyers."), new Array("Looks like I won,\ncase closed!", "How could I not win?", "I always win!")));
speechText.push(new Array(new Array("Did you know that\nthe first game show was\nbroadcast in 1938?", "This should be easy,\nI've read all the books\nabout game shows.", "If this next challenge\nrequires naming all the\nelements on the periodic\ntable, I can't lose!", "You'd better watch out–\nI have a Ph.D in the history\nof physical education!"), new Array("Looks like I need to\ndo some more reseach.", "I guess I don't\nknow everything…", "Darn it, I was distracted\nby the flora and fauna\nof this island.", "Ouch, I think I strained\nmy trapezius from that\nlast challenge."), new Array("As I always say,\nwinning is 1% strength\nand 99% brains.", "I won! I guess all\nmy research paid off.", "The more you know,\nthe more you'll win!")));
speechText.push(new Array(new Array("I got my game on,\nso watch out!", "I hope we get to\nshoot some hoops.", "Get ready for some\nreal competition."), new Array("I guess I was a little\nslow on the rebound.", "Maybe I should buy\nsome better shoes?", "I'll do better next time."), new Array("Slam dunk!", "Aw yeah, nothing but net!")));
speechText.push(new Array(new Array("Can't you see I am\nlistening to my music?!", "If I win this show,\nI want to start a rock band!", "As long as my batteries\ndon't die in my MP3 player,\nI can't lose!"), new Array("You win some,\nyou lose some.", "Maybe I should download\nsome new tunes?", "Dang, my batteries just\ndied in my MP3 player."), new Array("Cool, looks like I won!", "Rock on!")));
speechText.push(new Array(new Array("I want to win,\nso I don't have to keep\nflipping burgers.", "I'm a little nervous,\naren't you?", "Maybe my hamburger-flipping\nskills will come in handy?"), new Array("Darn, I always get the\nfuzzy end of the lollypop.", "Please don't vote me off.\nI don't know if I could\nhandle the rejection.", "I never win anything."), new Array("Oh yeah, do you want\ncheese with that?", "I can't believe\nI actually won!")));
speechText.push(new Array(new Array("This show is the bomb!", "I'm gonna school you! ", "Rise up, fool!"), new Array("I need to chillax!", "That last challenge\nwas totally wack!", "My bad!"), new Array("Who's the man?", "Peace out!", "I schooled you!")));
speechText.push(new Array(new Array("I sold over 3,000\ncookies in 1 day, so I can\ntackle any challenge.", "Guess what? I can\nblow bubbles as\nlarge as my head!", "My cat's name is Fluffy.\nDo you like cats?"), new Array("I want my mommy!", "Maybe I ate too\nmany cookies.", "Now I'll never get\nmy TV merit badge."), new Array("Hurray! Cookies for everyone!", "I should get a merit\nbadge for this!", "Hi mom! Hi Fluffy! I won!")));
speechText.push(new Array(new Array("I am prepared to\nhandle anything.", "You just have to\ndo your best and you'll\nalways be a winner.", "I'm just happy to\nbe on this show."), new Array("Oh well, I tried my best.", "Winning isn't everything.", "I'll just need to\ntry harder next time."), new Array("I knew I could do it.", "Everyone did an\nawesome job. \nI guess I got lucky.", "We are all winners.")));
speechText.push(new Array(new Array("My dad said he'd buy me\nanother car if I win.", "I'm on TV! My friends\nwill be so jealous!", "I wonder if I can buy\nmy way to the top?"), new Array("I'll pay you\nanything if you promise\nnot to vote me off!", "No way, now my dad\nwon't buy me another car!", "I never get\nwhat I want!"), new Array("Ha ha! I beat you all!", "I won, so my dad's going\nto buy me another car!", "I am the best ever!")));
speechText.push(new Array(new Array("Buona fortuna! We must\nall do our best!", "Attenzione! This challenge\nmay be tough!", "Ciao, I hope\nyou do well!"), new Array("Mamma mia, I lost!", "Mi sento male! I don't\nfeel so good.", "Scusami! I guess I lost."), new Array("Salute! I won!", "Buon appetito!", "Bravo!", "Grande!")));
speechText.push(new Array(new Array("Well, aren't you\na cute little one.", "When I was young we\ndidn't have TV.", "I may be old, but\nI am one tough cookie."), new Array("Oh well, tomorrow\nis another day.", "That last challenge\nwas a fun one.", "Well, I did my best."), new Array("Whew, that was a close one.", "You should have won.\nYou deserved it.", "I hope you win\nnext time.")));
speechText.push(new Array(new Array("Nobody messes\nwith the Rebel!", "I can take anything\nanyone dishes out.", "I doubt you have what\nit takes to beat me."), new Array("I never lose!", "As my old man used to say,\n'If you can't beat them,\nbeat them the next time.'", "I'm angry now!"), new Array("Yep, I won.", "I like winning and\nwinning likes me.", "Some say winning\nisn't everything, but\nthey never win.", "I always win.")));
speechText.push(new Array(new Array("Howdy, partner!\nGood luck today!", "We're gonna have\nourselves a hoedown!", "You better watch out,\nsome of these folks\nare bad eggs.", "I'm fixin' to win!"), new Array("Tarnation! I've\nbeen hornswoggled.", "Losing is bad medicine.", "Dang, I guess I lost.", "I guess I might as\nwell throw up the sponge.", "I durn got a whuppin'."), new Array("Yee haw!", "You've gotta walk the\nchalk if you want to win.", "Gummy! I reckon I won!")));
speechText.push(new Array(new Array("When I was a boy, we\ndidn't waste our time on\nfrivolous game shows.", "When I was young,\nall we did was work\nand no play.", "I was a champion frog\ncatcher in my day.", "You'd better watch out,\nyoung whippersnapper–\nI'm tougher than I look."), new Array("I'm getting too\nold for this stuff.", "Maybe I should retire.", "When you're as old\nas I am, you realize\nlosing isn't a big deal."), new Array("I haven't been\nthis happy since I got my\ngall bladder removed.", "I may be old,\nbut I can still\nfight the fight!")));
speechText.push(new Array(new Array("I don't care if\nI win or lose.", "I think these games\nare a waste of time.", "I really need to\nget some sleep."), new Array("I don't care if\nI win or lose.", "I think these games\nare a waste of time.", "I really need to\nget some sleep."), new Array("I don't care if\nI win or lose.", "I think these games\nare a waste of time.", "I really need to\nget some sleep.")));
speechText.push(new Array(new Array("I am so excited!", "This next challenge\nshould be fun!", "I'll definitely enjoy\nthis next challenge."), new Array("Well, I tried.", "I can't be voted off\nyet, I want to do\nmore challenges.", "That was a tough challenge.\nI wonder what's next."), new Array("Hurray, I won!", "That was really fun!", "I want to win again!")));
speechText.push(new Array(new Array("I love a good challenge.", "I'm planning on scoring\nthis next challenge.", "Give me the ball and\nI'll score a goal!"), new Array("I'd better get\nback in the game.", "I'll just have\nto try harder.", "Next time I'll win."), new Array("GOAL!", "That was a\ngreat challenge!")));
speechText.push(new Array(new Array("I'll knock this next\nchallenge out of the park!", "Nobody can strike me out!", "You'll never\nget past me!"), new Array("Dang, I guess I\nstruck out!", "I just hope I don't strike\nout on the voting.", "I still have it\nin me to win."), new Array("Home run!", "And the crowd\ngoes wild!")));
speechText.push(new Array(new Array("Don't worry, I won't\nuse my magic to win.", "I don't need magic\nto beat you!", "Beating you will\nbe as easy as pulling a\nrabbit from a hat!"), new Array("I lost! Maybe I should\nuse magic next time?", "I guess even magic\nhas its limits.", "Looks like someone\nelse has something up\ntheir sleeves."), new Array("I won! I won!", "Winning is magical!", "Now you can't\nvote me off!")));
speechText.push(new Array(new Array("You'll never beat me.\nI am an evil genius!", "I am too fast for you.\nMy rabbit suit is\nbuilt for speed!", "Not only will I win,\nbut I will soon\nrule the world!"), new Array("Impossible! I can't be defeated! ", "No! I thought\nI was invincible!", "I guess rabbits'\nfeet are not as\nlucky as I thought.", "All my hard work,\ndown the rabbit hole."), new Array("Bwa ha ha,\njust one step closer\nto ruling the world!", "I am the ultimate\nevil genius!")));
speechText.push(new Array(new Array("With my spy skills,\nI am unstoppable.", "Watch out! I've got\nmy eyes on you!", "They call me Director D.\nThe D stands for ''dangerous''."), new Array("I think someone is cheating.", "I don't take losing kindly.", "I think I may\nhave underestimated\nmy competition."), new Array("Director D wins again!", "I knew I would win.")));
speechText.push(new Array(new Array("You can't defeat me!", "Losing is not an option.", "Ha! These challenges\nare child's play!", "Watch out – black widows bite!"), new Array("I will win the next time!", "I may have lost,\nbut I will not lose\nthe next time.", "I've been caught\nin my own web."), new Array("The Black Widow\nstrikes again!", "Ha! These challenges\nare child's play!")));
speechText.push(new Array(new Array("Did you know\nI am really a super\nhero in disguise?", "Did you know\nI've memorized over\n2,000 comic books?", "Just give me a\nhot dog, and I can take\non any challenge!"), new Array("All this stress is\nbad for my acne.", "No, Super Hotdog\nBoy can't lose!", "I must eat more hot dogs\nto regain my power!"), new Array("Super Hotdog Boy\nwins again!", "How can you\nlose when you are\na super hero?", "I knew reading\nall those comic books\nwould pay off!")));
speechText.push(new Array(new Array("You'll never stop me!", "I'm swift as a hawk and\nsting like a wasp.", "Beware, villains\ndon't play fair!"), new Array("I can't lose!", "I don't like losing.\nIt makes me very,\nvery angry.", "You'd better not vote\nme off, or else!"), new Array("Who said villians\ncan't win?", "I love it when I win.")));
var stageWidth = com.poptropica.models.PopModelConst.__get__gameplayWidth();
var stageHeight = com.poptropica.models.PopModelConst.__get__gameplayHeight();
code.RealityTVIsland.getInstance().setInstance(this);
this.scene = this;
roomName = "Reality TV Gameshow";
roomNo = 246;
delete _root.pan;
delete _root.setPosition;
_root.loadSceneChars(7);
_global.RealityTV.model.speech = speechVar;
exitBtn.onRelease = function()
{
   exitMenu.swapDepths(this._parent.getInstanceAtDepth(this._parent.getNextHighestDepth() - 1));
   exitMenu.gotoAndStop(2);
};
exitBtn.onRollOver = _root.useArrow;
bgClip.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
nameBubble.swapDepths(33000);
