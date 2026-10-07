// Reconstructed from the legacy AVM1 exit routing embedded in
// scenes/islandEarly/sceneCity.swf.
//
// Semantic reconstruction: all normal, left-ad and right-ad state transitions
// below are recovered directly. One generic "enter ad" branch retains a note
// where the preserved bytecode depends on ambient _root.desc state whose
// producer is reconstructed separately.

function saveReturnQuestForAd():Void {
    if (transitToken.data.returnQuest == undefined) {
        transitToken.data.returnQuest = new Object();
    }

    transitToken.data.returnQuest.scene =
        _root.islandMain;
    transitToken.data.returnQuest.island =
        _root.island;
    transitToken.data.returnQuest.xPos =
        _root.char._x;
    transitToken.data.returnQuest.yPos =
        _root.char._y;
    transitToken.data.returnQuest.dir =
        (_root.char._xscale < 0)
            ? "left"
            : "right";

    transitToken.flush();
}

function chooseLegacyBaseTransport():Object {
    var method:String = "POST";
    var url:String = "base.php";

    var baseUrl:String = _root._url;
    var scheme:String =
        baseUrl.substr(
            0,
            baseUrl.indexOf(":")
        );
    var localPrefix:String =
        baseUrl.substr(
            0,
            baseUrl.indexOf(".")
        );

    if (
        scheme == "file" ||
        localPrefix == "http://feta" ||
        localPrefix == "http://localhost/pop/base"
    ) {
        method = "GET";
        url = "base.html";
    }

    return {
        method: method,
        url: url
    };
}

function recoverAdExit(
    side:String,
    backup:SharedObject
):Array {
    var exitData:Array =
        avatar.FunBrain_so.data[
            side + "Exit"
        ];

    var scene:String =
        exitData != undefined
            ? exitData[0]
            : undefined;
    var xPos:Number =
        exitData != undefined
            ? exitData[1]
            : undefined;
    var yPos:Number =
        exitData != undefined
            ? exitData[2]
            : undefined;

    var cap:String =
        side == "left"
            ? "Left"
            : "Right";

    if (scene == undefined) {
        var backupScene:String =
            backup.data[side + "Exit"];

        if (backupScene != undefined) {
            scene = backupScene;

            trackCampaign(
                "",
                "Debugging",
                cap + "ExitRecovered"
            );
        } else {
            trackCampaign(
                "",
                "Debugging",
                cap + "ExitLost"
            );
        }
    }

    if (xPos == undefined) {
        xPos =
            backup.data[
                side + "ExitX"
            ];
    }

    if (yPos == undefined) {
        yPos =
            backup.data[
                side + "ExitY"
            ];
    }

    return [scene, xPos, yPos];
}

function persistExitPosition(
    scene:String,
    xPos:Number,
    yPos:Number
):Void {
    avatar.FunBrain_so.data[
        scene + "xPos"
    ] = xPos;

    avatar.FunBrain_so.data[
        scene + "yPos"
    ] = yPos;
}

function persistAdSideBackups(
    clip:MovieClip,
    backup:SharedObject
):Void {
    avatar.FunBrain_so.data.leftExit =
        clip.leftExit;
    avatar.FunBrain_so.data.rightExit =
        clip.rightExit;

    if (clip.leftExit != undefined) {
        backup.data.leftExit =
            clip.leftExit[0];
        backup.data.leftExitX =
            clip.leftExit[1];
        backup.data.leftExitY =
            clip.leftExit[2];
    }

    if (clip.rightExit != undefined) {
        backup.data.rightExit =
            clip.rightExit[0];
        backup.data.rightExitX =
            clip.rightExit[1];
        backup.data.rightExitY =
            clip.rightExit[2];
    }

    backup.flush();
}

function exitRoomInternal(
    clip:MovieClip
):Void {
    // The preserved routine is an actor method and only player actors may
    // perform scene exits.
    if (!this.isPlayer) {
        return;
    }

    if (
        clip._name.substr(0, 5) ==
        "adHit"
    ) {
        saveReturnQuestForAd();
    }

    var backup:SharedObject =
        SharedObject.getLocal(
            "Backup",
            "/"
        );

    var flushResult:Object =
        avatar.FunBrain_so.flush();

    avatar.checkLSOStoreResult(
        flushResult,
        "ExitRoom"
    );

    if (_root.server != undefined) {
        _root.server.close();
    }

    if (!_root.pausedGame) {
        _root.pausedGame = true;
    }

    _root.takeClick._visible = true;

    var islandName:String =
        clip.island;

    if (islandName == undefined) {
        islandName = _root.island;
    }

    var transport:Object =
        chooseLegacyBaseTransport();

    var method:String =
        transport.method;
    var url:String =
        transport.url;

    var room:String = undefined;

    if (clip.desc == "leftAd") {
        var left:Array =
            recoverAdExit(
                "left",
                backup
            );

        room = left[0];

        persistExitPosition(
            room,
            left[1],
            left[2]
        );

        checkStatusBeforeLoad(
            method,
            url,
            room,
            islandName
        );
    } else if (clip.desc == "rightAd") {
        var right:Array =
            recoverAdExit(
                "right",
                backup
            );

        room = right[0];

        persistExitPosition(
            room,
            right[1],
            right[2]
        );

        checkStatusBeforeLoad(
            method,
            url,
            room,
            islandName
        );
    } else if (
        clip.desc != undefined &&
        clip.desc[0] != undefined &&
        clip.desc[0].substr(0, 2) ==
        "Ad"
    ) {
        // Entering an ad-wrapper scene. The preserved bytecode also snapshots
        // coordinates derived from ambient _root.desc state before this
        // destination write. That producer is intentionally not guessed here.
        room = clip.desc[0];

        if (clip.desc[1] != undefined) {
            persistExitPosition(
                room,
                clip.desc[1],
                clip.desc[2]
            );
        }

        checkStatusBeforeLoad(
            method,
            url,
            room,
            islandName
        );
    } else {
        room = clip.desc[0];

        persistExitPosition(
            room,
            clip.desc[1],
            clip.desc[2]
        );

        persistAdSideBackups(
            clip,
            backup
        );

        checkStatusBeforeLoad(
            method,
            url,
            room,
            islandName
        );
    }

    // Retail persists facing as numeric +1/-1 independently of the
    // left/right string used by AS3 returnQuest state.
    avatar.FunBrain_so.data.dir =
        this._xscale /
        Math.abs(this._xscale);

    // checkStatusBeforeLoad() creates loader_mc on the AS2 path. If that
    // field is unavailable, retail falls back to the requested descriptor.
    var startedRoom:String =
        loader_mc != undefined
            ? loader_mc.room
            : room;

    avatar.checkForNewIslandStart(
        islandName,
        startedRoom
    );
}
