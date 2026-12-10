Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CC1606A698
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ifgLRQuZ;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=3+Qo4IC9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=weBjXVx2NGKBMXzBFleXCrKoTxhOb7a30bgpLR57AL4=; b=ifgLRQuZUf2GJ3
	2d7oGE3WCRXZASRDBg/bx8NcoXwQV/2inIlXjEIsMroXsrMGZsZcua/N+3zPtCuqkp7rKGjOPtXZv
	SxzNSxF/fO0A98ujPdYoi7yzmmuDqfA1YYwChgexpPs0g4ws/GCDSJinOuHfge7qN/2TE2vPEXf92
	7r0di+ZgvU3zmgeFzuT3BGI1p02MfyHydavxZMouFm7Ivb3a4xpS/hUIAXPHmAXghZBtgViUi5BDb
	9apS+3KSpsCX2bA29NKtpCy1sSMU/R4m6zg+WQ3cJ/N6DfWZQq/gwbCELnTzjFv5GXTEMBlHIL/pW
	AQaa3MW7xbH+NcESe/lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf6G-0000000FVY3-2o6c;
	Thu, 10 Dec 2026 14:26:24 +0000
Received: from mail.fris.de ([116.203.77.234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf6D-0000000FVTC-3SN9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:26:23 +0000
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796912780;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=weBjXVx2NGKBMXzBFleXCrKoTxhOb7a30bgpLR57AL4=;
	b=3+Qo4IC9D/m9wag1MUNQbvODRYH5ifELZM437AmsyzxBiQJkCL1CnULtImldPRDjs60Up8
	mMGvL9t5mY0S7xEv/1g5OQnpCnyFJDvs7nqUz8uNQkprjBEzARLCFszWNPMUWFegYCJuiL
	Aj4wHid0wyPASWNRwbvAI73ZRT3PUZxS6vRJtcLqp0qxrTrdroHfGiKiicj1L8ixsFG10x
	TV0yFE6Uvx7fleHDhEgWbU9lqdDU9Rn/v/XTXvq3/o2br/FPBQQHOp/YQP8aoaYRe0c2kw
	jVhlJUsKcZKqdy7gYDaCXWVzRedJVRl7o8zTpQkJWrBSFcwAPHPh/jtmNtpv7A==
Date: Thu, 10 Dec 2026 15:25:58 +0100
Subject: [PATCH v2 2/5] arm64: dts: imx8mm-kontron: Fix NOR flash SPI max
 frequency on OSM-S module
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v2-2-75a389055afc@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, stable@vger.kernel.org
X-Developer-Signature: v=1; a=openpgp-sha256; l=1177;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=n0dzo1UyF1KsHOUDjWBXWjBSOqI/y2r+1pVFajCSFFI=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtqW2fwn0WLAnzm+Nd/uBkQXRb9/JfZ7OpFKcw9ejqb2
 9iTV7p2lLIwiHExyIopskjxW7y2NYv1kT9WHQUzh5UJZAgDF6cATIQpluGf2lvW6ie1xnlvLzA0
 ROt6/HzbZHhMbF2Cw0HpR5PjV33wYvgrZ+kawX5iu0tS7o0rjIFsl3j873Zqqr9MmHn/tvuUuDA
 +AA==
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062622_026890_4A3D8164 
X-CRM114-Status: GOOD (  10.36  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frieder Schrempf <frieder.schrempf@kontron.de>

The MX25R1635F datasheet specifies f_RSCLK (clock frequency for plain
READ instructions) at 33 MHz max. The 80 MHz figure only applies to
FAST_READ and other high-performance-mode instructions, not to the plain
READ opcode.

Lower spi-max-frequency to 33 MHz, matching the flash's f_RSCLK
specification, to avoid data corruption during plain reads/writes.

Fixes: de9618e84f76 ("arm64: dts: Add support for Kontron SL/BL i.MX8MM OSM-S")
Cc: stable@vger.kernel.org
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
index 4fb13d8ecfd45..06b6de220a803 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
@@ -138,7 +138,7 @@ &ecspi1 {
 
 	flash@0 {
 		compatible = "mxicy,mx25r1635f", "jedec,spi-nor";
-		spi-max-frequency = <80000000>;
+		spi-max-frequency = <33000000>;
 		reg = <0>;
 
 		partitions {

-- 
2.56.1


