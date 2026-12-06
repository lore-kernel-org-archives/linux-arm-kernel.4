Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62B7606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 08:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r808MxoK;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U2uIKrRk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TwNpkhhWqHgLdzqpofk3H7JKmTkAxevtX3luIeemlPA=; b=r808MxoKphbVZek7uCOcxumMnv
	2d0x2dikRNC7ycUDSrP1YrXojNcE4+2A9ucpCTxEALKREQil2RgiMpA5rGGuLUypmIIyYoqBF0zGc
	zGY0E1DVYOZejpViVBx/yf5unwGm+1sfNJFx4f4a/5/vITy/zcJTThn3OW8fyPHLintia1sfIYSA2
	LqemUe/cvsvqN/KBTADLsbyV2coRQivuGYfWlCL/n9+3fcF3LfmmtPG0+GAa986IKlOBu0RdW0CNm
	9XO0W5NnOJnl6orD0jQ0dY+b2Q5hinBZzXV6rs9vx0BWMJMW1HhEyvfEo1kv44UAB8DjeMXMIXVX2
	9m3q8vog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa81B-00000003QPw-0SG0;
	Sun, 06 Dec 2026 08:54:49 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa818-00000003QPb-0WbI
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 08:54:48 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 523CD4E418DD;
	Sun,  6 Dec 2026 08:54:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1546C604C0;
	Sun,  6 Dec 2026 08:54:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9FFF911EA180E;
	Sun, 06 Dec 2026 09:54:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796547282; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=TwNpkhhWqHgLdzqpofk3H7JKmTkAxevtX3luIeemlPA=;
	b=U2uIKrRknjV+ShI0K65Rs4BS4ghdxUoM9XusDYMd90USB/B91O0Iiv/cgrSIz+O98Iir8T
	9SIDUdCaxYtVrPywR3IJgHUbtBa3dHn6/LUWPpLwwJ5ZIwiQ8wsks/Zm08JQd8lx40Zr19
	fYvEEL18kDtMyMI6P51BPL0/Cjg+spmkQkU22rTMEAbdn4vNy8CgwBxWcQEmoB0QnIGT5I
	qA2vRTfZvNpcIRyuAhNbQ5emSg3gW8Zsbn6doSUc9fk08zATi3lnFMVTpeiOOIlEMP/ekX
	lrBWSdApupcV2n/331Mw2OJVYbujlMGiBC1jkRFLB8jU8p7Wy6ek/mhCcuqlZQ==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Christophe Roullier <christophe.roullier@foss.st.com>,
	Marek Vasut <marex@denx.de>,
	Andrew Lunn <andrew@lunn.ch>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	=?UTF-8?q?K=C3=B6ry=20Maincent?= <kory.maincent@bootlin.com>,
	thomas.petazzoni@bootlin.com,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: st: fix ethernet2 PHY reset deassert delay on stm32mp257f-ev1
Date: Sun,  6 Dec 2026 09:54:33 +0100
Message-ID: <20261206085434.77855-1-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_005446_416264_D9A2A160 
X-CRM114-Status: GOOD (  15.47  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 2 network interfaces on the stm32mp257f EV1 devkit have the same
characteristics. It's the same kind of MAC, and the same Realtek
RTL8211F PHY is used.

However ethernet1's PHY has a reset deassert delay of 80ms, whereas the
one on ethernet2 has only 300 microseconds, which is way too short.
The PHY needs more time to come out of reset.

This causes some bad register values to be read at PHY bringup,
especially the PHY capabilities appear corrupted.

ethernet2's PHY reports 1000BaseX support, and no EEE available, whereas
it can do EEE but can't do fiber.

Bump the deassert delay to 80ms, like on ethernet1.

The value comes purely from the ethernet1 configuration, not from
datasheets. Looking at other DT files for boards with a similar PHY,
it's always in the order of 50 to 100ms, so this sounds about right and
is enough to get reliable readings from the PHY after reset.

This has been found while trying to test EEE on stm32mp2 while
implementing kselftests for this feature.

Fixes: e0fc47d897fb ("arm64: dts: st: enable Ethernet2 on stm32mp257f-ev1 board")
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 arch/arm64/boot/dts/st/stm32mp257f-ev1.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts b/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
index 782b4bb843ee..ddcda503cbb3 100644
--- a/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
+++ b/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
@@ -224,7 +224,7 @@ phy0_eth2: ethernet-phy@1 {
 			compatible = "ethernet-phy-id001c.c916";
 			reg = <1>;
 			reset-assert-us = <10000>;
-			reset-deassert-us = <300>;
+			reset-deassert-us = <80000>;
 			reset-gpios = <&gpiog 6 GPIO_ACTIVE_LOW>;
 		};
 	};
-- 
2.56.1


