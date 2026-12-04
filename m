Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75220606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 21:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YYrMnQbN;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=uLO6gUch
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vdwBPX2kh1mPbYQ/HHTI0TEM5KozKd00cEqYZezSo+s=; b=YYrMnQbNJPgv7K
	cW7vaCphitOql8zPgID2/lFoJlcKJ60ajoXQasITx4RKafhAIxP8M5v+NrirC90oIDdjk1eYg3+RV
	8ge8HMRkHiNNBAIlqmQOuZaWUoDeGDtwJ+O2Ac3ZEuFYToQdgMlpCvUrbF7ahhKikdNZDqgnZBfE1
	FWDmg1unNTL7xXCicnFEJuF21qi+U4En+5ys2r/UbvUXetQ+uGS/P2mQTkfzkpIpGj2FGOVnwXA3N
	c7cgEDpKFrUomJl1T31pE3DO6TI+lqQDmqXFIZ3Oky029F6pRx8nub3dn2RrlMZrjVUlgEaZFhAAa
	ndRf8K0kjSpEGXAN5J5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZagA-00000001WDy-0Wzt;
	Fri, 04 Dec 2026 21:18:59 +0000
Received: from mail.tipi-net.de ([194.13.80.246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZafm-00000001WAy-1PoW;
	Fri, 04 Dec 2026 21:18:51 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E6B19A50E0;
	Fri, 04 Dec 2026 22:18:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796419108; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=vdwBPX2kh1mPbYQ/HHTI0TEM5KozKd00cEqYZezSo+s=;
	b=uLO6gUchV2t+CkmIDtPW36k4zNtfVCUDTnklw9mUk1zHbRjLO5ZrPDMpCUTgJCKrz8UBtD
	jqQnu08yKbfzykCXYrFjmtU9eIXZPqlAcKHaK+rB9AHndLXuXc+QV9/Y7ylMrtGn0lfjlI
	fusAg4Qf0aWbn3Cdqalgltzj0vJuL0VisRWPlOeP1S/dtL3do++IaWoqy0CkpSjmAZQqUz
	72FNb0CGdraYsABS0MEtj/NloularhevCOwQYUUxguv1iieHmQgLvFtQaTjno0d5P5kSA2
	wkkKOPDr5bEaJqBBJYXjL8W7kvjKYvUcqeR01bE7242m6WVhhkk2pcfN1Yvryg==
From: Nicolai Buchwitz <nb@tipi-net.de>
Date: Fri, 04 Dec 2026 22:18:23 +0100
Subject: [PATCH v2 3/3] arm64: dts: broadcom: bcm2712: Expose all 20 MIP1
 outputs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-nb-bcm2712-mip-msi-ranges-v2-3-d3f31e52429d@tipi-net.de>
References: <20261204-nb-bcm2712-mip-msi-ranges-v2-0-d3f31e52429d@tipi-net.de>
In-Reply-To: <20261204-nb-bcm2712-mip-msi-ranges-v2-0-d3f31e52429d@tipi-net.de>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stanimir Varbanov <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Jonathan Bell <jonathan@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>, 
 Nicolai Buchwitz <nb@tipi-net.de>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_131833_131757_50A32DB2 
X-CRM114-Status: UNSURE (   9.87  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MIP1 serves pcie1, the external PCIe x1 port on Pi 5 and CM5, but only
8 of its outputs are described. A single multi-queue device can use
most of them, and further devices get fewer vectors or none.

Raising each MIP output on a CM5 and checking which SPI goes pending
shows 20 wired outputs. The others have no route. The mapping matches
the Broadcom documentation for BCM2712. On C1 every rpi-eeprom release
for Pi 5 sets the bit that enables it. On D0 it is always on.

  MIP output    GIC SPI
   0..1         196..197
   2..3         200..201
   4..5         206..207
   6            240
   7            246
   8..15        255..262
  16            275
  17            282
  18            263
  19            283

Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
---
 arch/arm64/boot/dts/broadcom/bcm2712.dtsi | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
index edae2f3584a8..dcbd1e674042 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
@@ -690,8 +690,17 @@ mip1: msi-controller@1000131000 {
 			reg = <0x10 0x00131000 0x00 0xc0>,
 			      <0xff 0xfffff000 0x00 0x1000>;
 			msi-controller;
-			msi-ranges = <&gicv2 GIC_SPI 247 IRQ_TYPE_EDGE_RISING 8>;
-			brcm,msi-offset = <8>;
+			/* In MIP output order, the SPIs are not contiguous */
+			msi-ranges = <&gicv2 GIC_SPI 196 IRQ_TYPE_EDGE_RISING 2>,
+				     <&gicv2 GIC_SPI 200 IRQ_TYPE_EDGE_RISING 2>,
+				     <&gicv2 GIC_SPI 206 IRQ_TYPE_EDGE_RISING 2>,
+				     <&gicv2 GIC_SPI 240 IRQ_TYPE_EDGE_RISING 1>,
+				     <&gicv2 GIC_SPI 246 IRQ_TYPE_EDGE_RISING 1>,
+				     <&gicv2 GIC_SPI 255 IRQ_TYPE_EDGE_RISING 8>,
+				     <&gicv2 GIC_SPI 275 IRQ_TYPE_EDGE_RISING 1>,
+				     <&gicv2 GIC_SPI 282 IRQ_TYPE_EDGE_RISING 1>,
+				     <&gicv2 GIC_SPI 263 IRQ_TYPE_EDGE_RISING 1>,
+				     <&gicv2 GIC_SPI 283 IRQ_TYPE_EDGE_RISING 1>;
 		};
 
 		isp: isp@1000880000 {

-- 
2.53.0


