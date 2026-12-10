Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38612606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fDcOQS50;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=AhOhXBv8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ad1X2s0tTAhPmvbmo7edHEmKBU3ZqMMwc7Q3t9NcV0A=; b=fDcOQS50huGHDqMQ0SP3zey/eY
	f3iWx6tfhQohoPr6ToZIdD4n7UXP78OSS9/bXmRCrqiJbmZLaCeHQ6/c1W49tObzf7wg9ndkkO+F4
	bvrjXY7SWJXNc7R8oxF3isWVLQSQDzpIFs3KG4udLj+7YGCySdQV2sPGSe+HkitQWmsuTJ7TCockN
	Tc0T6wy0Y8x6yMNvTaUuIwd7DuLgMWaiLnc1dJCiw1fHVAnC6AcJzwAupypC4+5DL8LkbJ0jtcXrf
	TgroFFsTx/x+Uenx3azEnftDUe2Qu2cAeBPHsplDIdofOo5cFitz4QbTubXQhhXjXrhNqtL1OuTUI
	HZNueODg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeW9-0000000FIf1-1Fr8;
	Thu, 10 Dec 2026 13:49:05 +0000
Received: from mail.fris.de ([116.203.77.234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeVu-0000000FIRd-0R56
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:48:54 +0000
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796910522;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ad1X2s0tTAhPmvbmo7edHEmKBU3ZqMMwc7Q3t9NcV0A=;
	b=AhOhXBv8/X9Vh2TkAqwI/V3pE2/K7ivCOLx1gsqkbOGaUetdtCBcTTDvMBIP9LKJtiQrBF
	YJUJmSUe483z2oj2bFQKU9ms8MIRRfOtK89nHNK5StfEEeduyi7DDdxPoc53hJjLg/WjcO
	WPQ//EU2/X1MlafAxpggd8Q6qouRZ4AsiucxAlo/idtMqcP8Thkxxwpilho7GaJdNhklJx
	+veIBWqcYKWtkAO4WYfp5AUq0VSfu20M0GSc5XI1JpUkakM6kMA5+Gm43Tmv0mAonO4MUS
	vfn5/GyaerRuax/0YxcMCQlQUMPhiMqKHcoQnNSJp+tZNWzqmGg6yedy3gVJuA==
Subject: [PATCH 0/5] arm64: dts: imx8mm/imx8mp-kontron: Fixes and
 improvements
Date: Thu, 10 Dec 2026 14:47:55 +0100
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDQAwAvyI5N7AJWKFfKT3obmojdCubVQTx7
 43tcWZgdjApKga3Zociq5p+sgNdGoivPo+CmpyBA1+JKeAyWy3SvzWPeEokxlTxqZsXHBJ3JDF
 yGwT8MRfx8vvfH3+2ZZgk1nMKx/EFeF/lT4EAAAA=
X-Change-ID: 20261210-upstreaming-2026-12-dt-fixups-bd271ecc250e
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Oualid Derouiche <oualid.derouiche@kontron.de>, stable@vger.kernel.org, 
 Eberhard Stoll <eberhard.stoll@kontron.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1275;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=AwYT8uVlA/ZE0ytNadBtb44ALIOGChLNM6BWdV0rzhY=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtq7ep7i64mrVDdxpglsSdb6/ma348+2Qrd/BdaG93hN
 PtJ49z6jlIWBjEuBlkxRRYpfovXtmaxPvLHqqNg5rAygQxh4OIUgIkESjIyXHp5+1Vf+pZPUaf9
 IiZNnPHV1XCZ71cVpU/3/mb19Zlu0mT4XzTdv1U2+iFn9xqv9G+SfGJNW3zWlncef3FWaXdMtdl
 vdgA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_054850_670079_22E88E5D 
X-CRM114-Status: UNSURE (   7.42  )
X-CRM114-Notice: Please train this message.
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

This series fixes the SPI NOR flash clock frequency on the Kontron
i.MX8MM SL and OSM-S modules, adds missing GPIO line names for the LTE
extension board and runs the eMMC at the full 200 MHz in HS400 mode on
the i.MX8MM and i.MX8MP modules.

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
Eberhard Stoll (1):
      arm64: dts: imx8mm-kontron-bl-lte: Extend GPIO descriptions

Frieder Schrempf (3):
      arm64: dts: imx8mm-kontron: Fix NOR flash SPI max frequency on OSM-S module
      arm64: dts: imx8mm-kontron: Run eMMC at 200 MHz in HS400 mode
      arm64: dts: imx8mp-kontron: Run eMMC at 200 MHz in HS400 mode

Oualid Derouiche (1):
      arm64: dts: imx8mm-kontron: Fix NOR flash SPI max frequency on SL module

 arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso | 4 ++--
 arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi  | 4 +++-
 arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi     | 4 +++-
 arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi  | 2 ++
 4 files changed, 10 insertions(+), 4 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261210-upstreaming-2026-12-dt-fixups-bd271ecc250e

Best regards,
--  
Frieder Schrempf <frieder.schrempf@kontron.com>


