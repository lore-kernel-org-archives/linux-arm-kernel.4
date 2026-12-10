Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E71606A680
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BckFOcyq;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=yAykhJ7z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LoY8Rl45vH0K2BPFNAgW1Z0UjFZpoNY0N6olq0QV4M8=; b=BckFOcyqDtmF0yf7uXnb3LIblP
	korbXz6b7kV0ISDi9n3TFZT+9P3s6g40zW/h3FiJ1qpNkCi9iLpN95UvZEXmSzl8xBfqEpGzgZiSM
	tn7xrqJkW+1pcBF09UU8jicpFSC1/sXZB04yxu7IBHI5Wcc1tJs4iCUs9NSqARe56BNRynEE5tOUE
	yRrmXMpbAIgR8U3VxgvtwREI0GKe6cfYj0IXoRVuUGI6Kis2263iUIzcQn+ZM4vScQKmKB7Bf7Wff
	RO84w66M/zttEAj8l7Og5Gu72YExYUs1hH6o7jjTtjfN0TSU36qEyIsdXjNhIZGSp2f/0DMPwzPkL
	30c1j6pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf6G-0000000FVXr-2ONQ;
	Thu, 10 Dec 2026 14:26:24 +0000
Received: from mail.fris.de ([116.203.77.234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf6D-0000000FVSp-1iXe
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:26:22 +0000
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796912778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=LoY8Rl45vH0K2BPFNAgW1Z0UjFZpoNY0N6olq0QV4M8=;
	b=yAykhJ7ziEY6SUORbDPIgg8/hD/VFG68wtllRyZNx9zT3/HfBjGnsm5CUo2OhQdX0wI7VT
	YuXOCQJTvtKLWi4tID3LkfwLV++mMbb1V48s6nJHfNO5MI5QBoT4UNzuSyTlTACkYNlw/f
	1UDxeMIJTGkFMcNO+PRbdUUWMlLiXvq6afwDZ2oE/6UdGENOotGKjOXOrxLj++VgB1+X/F
	nLbIiq1WmCqRxS73U1E4uSJwLOmJW6qZHeWetdr0kO394m28JrnfpWRzFlEXWoZXtP8bOI
	zitRINnth7P+ABgTGffTZ3sFHbiOeeOPLobV76oxkp7wlAwXDf1mwLbtCq0dGA==
Subject: [PATCH v2 0/5] arm64: dts: imx8mm/imx8mp-kontron: Fixes and
 improvements
Date: Thu, 10 Dec 2026 15:25:56 +0100
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OTQ6CMBCFr0Jm7Zi24UddeQ/DAtoRRmNL2kI0h
 Lvb4gVcfu+9fDMrBPJMAS7FCp4WDuxsAnUoQI+dHQjZJAYlVC2VFDhPIXrqXmwHzCFKhSbind+
 pwd6oRpLWqhIEyTF5Ss3uv7U/DnP/IB2zNC9GDtH5z/7AIvPu31uLRIHlqZdlZUx9bqrr09non
 T1q94J227YvqFeAbd4AAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1546;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=Ti/WAaBcQ7HyFsH2J1zmxEmzDsXfLK/xMcJ4+x2TH6M=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtqW0Nt58PpaVeSdm233DzjfeJfc9HqPzVib9T382fla
 r3ma9jXUcrCIMbFICumyCLFb/Ha1izWR/5YdRTMHFYmkCEMXJwCMJGNsYwMx3hE964/Odn192Z1
 S5n3f7S83jfN2fm420hP/ch2xu8nJjP8z13cMGWfxK25iyxqysLt15oEn2fN7X32v1BpXvBa759
 ifAA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062621_623893_B55B7223 
X-CRM114-Status: UNSURE (   7.60  )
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
Changes in v2:
- Patch 3: Add pinmux for LTE_BOOT and LTE_DTR (Sashiko)
- Patch 4/5: Set USDHC1 clock parent to SYS_PLL1_400M explicitly (Sashiko)
- Link to v1: https://patch.msgid.link/20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com

---
Eberhard Stoll (1):
      arm64: dts: imx8mm-kontron-bl-lte: Extend GPIO descriptions

Frieder Schrempf (3):
      arm64: dts: imx8mm-kontron: Fix NOR flash SPI max frequency on OSM-S module
      arm64: dts: imx8mm-kontron: Run eMMC at 200 MHz in HS400 mode
      arm64: dts: imx8mp-kontron: Run eMMC at 200 MHz in HS400 mode

Oualid Derouiche (1):
      arm64: dts: imx8mm-kontron: Fix NOR flash SPI max frequency on SL module

 arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso | 6 ++++--
 arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi  | 5 ++++-
 arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi     | 5 ++++-
 arch/arm64/boot/dts/freescale/imx8mp-kontron-osm-s.dtsi  | 3 +++
 4 files changed, 15 insertions(+), 4 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261210-upstreaming-2026-12-dt-fixups-bd271ecc250e

Best regards,
--  
Frieder Schrempf <frieder.schrempf@kontron.com>


