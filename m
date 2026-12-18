Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130E9606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xdFD9Y6O;
	dkim=temperror header.d=ronetix.at header.i=@ronetix.at header.a=rsa-sha256 header.s=dkim header.b=GKkrR9PN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+F9lxoLgJ0silCHyUpzlPmgK0UMAgh08CrrIcUAOhjs=; b=xdFD9Y6O/vesVaIPgUe2gidE7x
	Vo+2NwKkxzttKMQ9AG4akh4+csa/b6PZcmokowzJqtR2Sn0PRoCvxb4/WjDfs1n7nnEkGktDPIVIO
	h9Q1/tAarfwHYeRbdTafP0fbJErNvEmMtC+/Axs5dTNqTgWWjiGQGkD14iKtfmB6rSY7jNfNi9vUb
	yvcyh16GJGaMq7Ht+bIFA53w33XwSpktR1mM8umG/+7fkY3Hcf1eAqDn4q4yhgL3N9YTGpMJRuRT5
	QAB+oBlNdveD637uErXl8tW5RhmthOkcc99BdZzT6OiXIMel1slHrEw0fdHw9xF1s1VTzZaOp9MwE
	KR780U7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVLp-000000023bO-3k7p;
	Fri, 18 Dec 2026 10:38:13 +0000
Received: from sxb1nlsmtp02-01.prod.sxb1.secureserver.net ([92.204.71.145])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVLm-000000023ZN-1SF3
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:38:11 +0000
Received: from 231.29.205.92.host.secureserver.net ([92.205.29.231])
	by : HOSTING RELAY : with ESMTPS
	id eTqvxzov4whKoeTqvxmyZv; Fri, 18 Dec 2026 09:02:13 +0000
X-SECURESERVER-ACCT: 92.205.29.231
X-CMAE-Analysis: v=2.4 cv=GvjXaU1C c=1 sm=1 tr=0 ts=6b24f695
 a=LII3X3R592Ck8OAKyCFUZw==:117 a=LII3X3R592Ck8OAKyCFUZw==:17
 a=pUM-KoujPXoA:10 a=zPMjwnpXkM0A:10 a=VwQbUJbxAAAA:8 a=oCdh37cABqpMrDqAps8A:9
Received: from mailcow.ronetix.at (unknown [78.142.71.97])
	by 231.29.205.92.host.secureserver.net (Postfix) with ESMTPSA id DF408CC633;
	Fri, 18 Dec 2026 10:02:12 +0100 (CET)
Authentication-Results: 231.29.205.92.host.secureserver.net;
	spf=pass (sender IP is 78.142.71.97) smtp.mailfrom=iliev@ronetix.at smtp.helo=mailcow.ronetix.at
Received-SPF: pass (231.29.205.92.host.secureserver.net: connection is authenticated)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C4EA4176C3;
	Fri, 18 Dec 2026 10:02:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ronetix.at; s=dkim;
	t=1797584532; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=+F9lxoLgJ0silCHyUpzlPmgK0UMAgh08CrrIcUAOhjs=;
	b=GKkrR9PN2A334sPl3xCO/f6g51v5W18Dl9DEAWKEvGuLZgvgCTyTcj648vIIUg/ZDrPpSk
	TbaAFJVOFza8wVURbeJe0XguB2J78Zec0rlWy1/4coIzNWTXxVx5Iunp83MgPfHH2ePn77
	iXR7FGZFxaxY2XAOoBZZyK8fpdGnJCV6SdNEY9uz4TJbBbYSy9re/WsbUXQCDTiCiXcsEV
	ITn7+cZosPod8iu3+COYXGQbREFYrPd07RJZO5vOiXjAtxJok75HB65B0Y9tN2yz/kqL2u
	fTpLgoz9a9Z56bHVB4XU3hELojDtkqqbQERBMk+rGiclIbzOK6sx28Bbtsb/xQ==
From: Ilko Iliev <iliev@ronetix.at>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: kernel@pengutronix.de,
	festevam@gmail.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ilko Iliev <iliev@ronetix.at>
Subject: [PATCH v2 0/2] arm64: dts: freescale: Add Ronetix RNX-iMX93-SMARC
Date: Fri, 18 Dec 2026 10:01:53 +0100
Message-ID: <20261218090155.931001-1-iliev@ronetix.at>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CMAE-Envelope: MS4xfH1+JcEgiOv4tOQUI1RIEuJeVObPy3Ze+09acc0Ynsko7/eWIJE8f5Z0j7I7pFeGbSbXo01FkM4bQDitFU4YE4VG4WD/Xj04ceIKiDplIb7GovQ9yGx5
 s0ThSc3i5YkVKFYaxMc9Uvt2Is29AcULdSJkj2VeblM1z3DolO3krtgPdDWmTjRVEwEmiGu/bBqatoBx+NMlnZsRgtM3Kche+d6UXFrpBBKKem7WJcu18oA5
 P6kDlgR/eBBKFTy1DVT2pCnqxX+psBq8PmsFKZISSEgcjH1DF5jxblaowX/jklW4ECSlC1tIFUaAaq4IdJ8+jJ3yBSHfHH7QmI9h0GiZFdl0i9w/sR4IP9WV
 CKQAnm0sHtTz47U3QADM9h6Wm46LW8m46DOBJIH2mQ9PHSR8hJR9VUSdRhiv0wfao3/ry5SW/S9fllxKVjIfbYc8n2o8H876t03Se/pWejo5w2LvWnmyNJr1
 /wMePIp2hP3Td12zn2QNkEwJSDHG6y50XzJ6O7me+5uR09jIJp+pmY86IKBrm/G1uBH2/dLJyNw25PrqMn8XmeYll8eYjA80ixF4jw==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_023810_529388_E232D3B1 
X-CRM114-Status: GOOD (  10.68  )
X-Spam-Score: 1.6 (+)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the Ronetix RNX-iMX93-SMARC, a SMARC system on module
with the NXP i.MX93 SoC, and the Ronetix RNX-SMARC-CARRIER board.

Patch 1 adds the compatible strings, patch 2 the device trees.

Tested on the board with next-20261216:
 - boot from eMMC (HS400 Enhanced Strobe)
 - SD card, including card detection
 - both Ethernet ports at 1 Gbit/s
 - USB host on both controllers
 - RTC, heartbeat LED, PMIC regulators and GPIO expander

U-Boot support for the board has been submitted separately and will
use this device tree.

Changes in v2:
- Use IRQ_TYPE_LEVEL_LOW for the PMIC interrupt (Frank Li)
- Drop the PHY reset from the EQOS MDIO bus. The line is shared by both
  PHYs, so resetting it from one MAC can disturb the other. U-Boot now
  resets both PHYs once in board_init().
- Add the bootph-* properties needed by U-Boot SPL, as requested in the
  U-Boot review, so U-Boot can use this device tree unchanged
- Add Acked-by from Conor Dooley to patch 1
- Link to v1: https://lore.kernel.org/all/20261217170004.835405-1-iliev@ronetix.at/

Ilko Iliev (2):
  dt-bindings: arm: fsl: Add Ronetix RNX-iMX93-SMARC
  arm64: dts: freescale: Add Ronetix RNX-iMX93-SMARC

 .../devicetree/bindings/arm/fsl.yaml          |   6 +
 arch/arm64/boot/dts/freescale/Makefile        |   2 +
 .../dts/freescale/imx93-rnx-smarc-carrier.dts | 215 ++++++++++++
 .../boot/dts/freescale/imx93-rnx-smarc.dtsi   | 325 ++++++++++++++++++
 4 files changed, 548 insertions(+)
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-rnx-smarc-carrier.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-rnx-smarc.dtsi


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.53.0


