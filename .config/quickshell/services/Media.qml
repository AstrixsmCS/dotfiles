pragma Singleton

import Quickshell
import Quickshell.Services.Mpris

Singleton {
    readonly property var players: Mpris.players.values

    readonly property var player: {
        for (const player of players) {
            if (player.isPlaying)
                return player;
        }

        return players.length > 0 ? players[0] : null;
    }

    readonly property bool available: player !== null
    readonly property bool playing: player?.isPlaying ?? false

    readonly property string title: player?.trackTitle || "Nothing playing"
    readonly property string artist: player?.trackArtist || ""
    readonly property string artwork: player?.trackArtUrl || ""

    function togglePlaying(): void {
        if (player?.canTogglePlaying)
            player.togglePlaying();
    }

    function previous(): void {
        if (player?.canGoPrevious)
            player.previous();
    }

    function next(): void {
        if (player?.canGoNext)
            player.next();
    }
}
