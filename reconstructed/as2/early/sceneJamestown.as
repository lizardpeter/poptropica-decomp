// Reconstructed from preserved AVM1 bytecode in sceneJamestown.swf.
// Semantic reconstruction: names/behavior are recovered; original source formatting/comments are not.

function init():Void {
    if (char.avatar.checkItem(6)) {
        havePig = true;
    }
    if (char.avatar.checkItem(1)) {
        haveBucket = true;
    }
    if (char.avatar.checkItem(3)) {
        haveFlag = true;
    }

    pig._visible = false;
    bucket._visible = false;
    flag._visible = false;
    ship._visible = false;
    settler6._visible = false;

    for (var i:Number = 1; i <= 3; ++i) {
        this["shipHit" + i].id = undefined;
    }

    if (char.avatar.checkEvent("returnPig")) {
        settler3.completed = true;
        pig._visible = true;
        pig.play();
    }

    if (char.avatar.checkEvent("returnBucket")) {
        settler4.completed = true;
        bucket._visible = true;
    }

    if (char.avatar.checkEvent("returnFlag")) {
        settler5.completed = true;
        flag._visible = true;
        checkShip();
    }

    if (char.avatar.checkItem(1001)) {
        settler6.talkyText = "Thanks for your help!";
    } else {
        settler6.sayFunction = function():Void {
            var item:Number = 1001;
            char.avatar.getItem(item);
            pickedItem = item;
            popup("congrats.swf");
            settler6.sayFunction = undefined;
            settler6.talkyText = "Thanks for your help!";
        };
    }
}

function checkShip():Void {
    if (settler3.completed && settler4.completed && settler5.completed) {
        settler2.completed = true;

        flag._visible = true;
        flag.play();

        ship._visible = true;
        settler6._visible = true;

        for (var i:Number = 1; i <= 3; ++i) {
            this["shipHit" + i].id = "hit";
        }
    }
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();
    nextFrame();
}

// PlaceObject3 ClipAction attached to settler3.
settler3.itemNum = 6;
settler3.walky = false;
settler3.talkyText =
    "My precious pig!\n" +
    "My prize-winning porker!\n" +
    "Snatched by that sneaky spider!";
settler3.finishText =
    "Thank you for returning\n" +
    "my pig! I'll never let it\n" +
    "out of my sight again.\n" +
    "Finally, bacon for all!";

settler3.clickMe = function():Void {
    if (havePig) {
        finish = true;
    }
};

settler3.runFinish = function():Void {
    pig._visible = true;
    pig.play();
    completed = true;

    char.avatar.completeEvent("returnPig");
    char.avatar.deleteItem(6);
    checkShip();
};

// PlaceObject3 ClipAction attached to settler4.
settler4.itemNum = 1;
settler4.walky = false;
settler4.talkyText =
    "Someone has stolen our\n" +
    "bucket! Without it, we can't\n" +
    "get water from the well!";
settler4.finishText =
    "Thank you for finding\n" +
    "the bucket! We raise our\n" +
    "water glasses to you!";

settler4.clickMe = function():Void {
    if (haveBucket) {
        finish = true;
    }
};

settler4.runFinish = function():Void {
    bucket._visible = true;
    completed = true;

    char.avatar.completeEvent("returnBucket");
    char.avatar.deleteItem(1);
    checkShip();
};

// PlaceObject3 ClipAction attached to settler5.
settler5.itemNum = 3;
settler5.walky = false;
settler5.talkyText =
    "We used to fly our flag\n" +
    "to signal the ships to shore,\n" +
    "but the flag was lost. Now\n" +
    "nobody comes to visit!";
settler5.finishText =
    "Huzzah! You brought back\n" +
    "our flag! Now the ships\n" +
    "can come to shore!";
settler5.finishText2 =
    "Huzzah! Our flag! As soon as\n" +
    "we get the rest of our\n" +
    "possesions back I'll raise it.";

settler5.clickMe = function():Void {
    if (haveFlag && settler3.completed && settler4.completed) {
        finish = true;
    } else if (haveFlag) {
        // The flag is accepted even when one or both other possessions are still
        // missing; finishText2 explains that it will be raised after they return.
        finish2 = true;
    }
};

settler5.runFinish = function():Void {
    flag._visible = true;
    completed = true;

    char.avatar.completeEvent("returnFlag");
    char.avatar.deleteItem(3);
    checkShip();
};

baseGround = 1100;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4000;
upLimit = 0;
downLimit = 850;
roomName = "Early Poptropica";
roomNo = 5;
hasItems = false;

_root.makeBackground();
_root.makeBackdrop();
