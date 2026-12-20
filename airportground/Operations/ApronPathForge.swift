import Foundation

nonisolated enum ApronPathForge {
    @inline(never)
    static func gateURLString() -> String {
        ApronBitLoom.unveilBytes(ApronBitLoom.joinBytes([
            RampShardInk.gate0,
            RampShardPlan.gate1,
            RampShardLexicon.gate2,
            RampShardDesk.gate3
        ]))
    }

    @inline(never)
    static func privacyURLString() -> String {
        ApronBitLoom.unveilBits(
            RampShardInk.privacyBitsA + RampShardBoard.privacyBitsB,
            bitCount: RampShardInk.privacyBitCount
        )
    }

    @inline(never)
    static func userAgentToken() -> String {
        ApronBitLoom.stitch([
            ApronBitLoom.unveilBytes(RampShardLexicon.uaBytesA),
            ApronBitLoom.unveilBytes(RampShardChart.uaBytesB)
        ])
    }

    @inline(never)
    static func vaultBrowseKey() -> String {
        ApronBitLoom.unveilBits(
            RampShardDesk.browseBitsA + RampShardLog.browseBitsB,
            bitCount: RampShardDesk.browseBitCount
        )
    }

    @inline(never)
    static func vaultFirstLaunchKey() -> String {
        ApronBitLoom.unveilBits(
            RampShardDesk.firstBitsA + RampShardLog.firstBitsB,
            bitCount: RampShardDesk.firstBitCount
        )
    }

    @inline(never)
    static func routePathQueueLabel() -> String {
        ApronBitLoom.unveilBytes(ApronBitLoom.joinBytes([
            RampShardLog.pathBytesA,
            RampShardLog.pathBytesB,
            RampShardLog.pathBytesC,
            RampShardLog.pathBytesD
        ]))
    }

    @inline(never)
    static func networkPipeQueueLabel() -> String {
        ApronBitLoom.stitch([
            ApronBitLoom.unveilBytes(RampShardInlet.pipeBytesA),
            ApronBitLoom.unveilBytes(RampShardInlet.pipeBytesB)
        ])
    }

    @inline(never)
    static func deviceTokenKey() -> String {
        ApronBitLoom.stitch([
            ApronBitLoom.unveilBytes(RampShardInlet.deviceBytesA),
            ApronBitLoom.unveilBytes(RampShardInlet.deviceBytesB)
        ])
    }

    @inline(never)
    static func locationHeader() -> String {
        ApronBitLoom.stitch([
            ApronBitLoom.unveilBytes(RampShardCedar.locBytesA),
            ApronBitLoom.unveilBytes(RampShardCedar.locBytesB)
        ])
    }

    @inline(never)
    static func contentEncodingHeader() -> String {
        ApronBitLoom.stitch([
            ApronBitLoom.unveilBytes(RampShardCedar.encodingBytesA),
            ApronBitLoom.unveilBytes(RampShardCedar.encodingBytesB)
        ])
    }

    @inline(never)
    static func externalSchemes() -> [String] {
        [
            stitchPair(RampShardCedar.telA, RampShardCedar.telB),
            stitchPair(RampShardCedar.mailtoA, RampShardCedar.mailtoB),
            stitchPair(RampShardCedar.tgA, RampShardCedar.tgB),
            stitchPair(RampShardCedar.phonepeA, RampShardCedar.phonepeB),
            stitchPair(RampShardCedar.paytmmpA, RampShardCedar.paytmmpB)
        ]
    }

    @inline(never)
    static func pinTokenKey() -> String {
        ApronBitLoom.unveilBits(
            RampShardCedar.tokenBitsA + RampShardCedar.tokenBitsB,
            bitCount: RampShardCedar.tokenBitCount
        )
    }

    @inline(never)
    static func pinEncryptedKey() -> String {
        ApronBitLoom.unveilBits(
            RampShardCedar.encBitsA + RampShardCedar.encBitsB,
            bitCount: RampShardCedar.encBitCount
        )
    }

    @inline(never)
    static func pinTrustKey() -> String {
        ApronBitLoom.unveilBits(
            RampShardCedar.trustBitsA + RampShardCedar.trustBitsB,
            bitCount: RampShardCedar.trustBitCount
        )
    }

    @inline(never)
    static func configURLKey() -> String {
        ApronBitLoom.unveilBits(
            RampShardCedar.urlBitsA + RampShardCedar.urlBitsB,
            bitCount: RampShardCedar.urlBitCount
        )
    }

    @inline(never)
    private static func stitchPair(_ a: [UInt8], _ b: [UInt8]) -> String {
        ApronBitLoom.stitch([
            ApronBitLoom.unveilBytes(a),
            ApronBitLoom.unveilBytes(b)
        ])
    }
}
