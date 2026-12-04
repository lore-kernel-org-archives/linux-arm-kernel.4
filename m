Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1C4606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uDozTZnW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxkCMsFp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A+W+M4a0tpMPaBVhwCroEh09aBMO2K9r3DCCzGIO2EE=; b=uDozTZnWDzr3GX
	K1Av1OsgOW2C67jPhBhRuqgr0GB9c4Qd8TBkCXBC26oI2YJOgR/IiRfNxK3iRe6RbnDPgnkdOk87q
	EIKcHMgDC079L0fMt2fHxup6N3LUOq8stJmfStqnSyyvtzTWyFIm090/R8cVqMtrDks0+fE1C1OSH
	thXOYMFhC+OKvLoMBqTHlSZexJsmz3GYsUcozoTrgxABUqyQHyfhiRqEy/IYTBbc1YbuiCxZBxnQL
	xboeVBhTnaOYos1Q1AR9MCiZOvkdV4JS2NHQuyWOFu4JY1iNgDJLvBbs7ADq/zQUm+aXcrfo6usnY
	Zbt4/H6bGnFJ0ICE1pVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUIR-00000000anS-47P8;
	Fri, 04 Dec 2026 14:29:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUHm-00000000aEQ-0sBG
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:29:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E8D6E4615F
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 14:29:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C5CF1F0092C;
	Fri,  4 Dec 2026 14:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394557;
	bh=A+W+M4a0tpMPaBVhwCroEh09aBMO2K9r3DCCzGIO2EE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JxkCMsFpzz+Yx0dhGTyyxPcKSsy55zLaZIpNOb/G3sOQEmjeYK+yZMWyOe8UGdRdW
	 Xh4nPY+Hc9JYaKvz8EUNHk3uPfgA0A7cxo5e8UAUlDfchOuLRVLwmdpkIjZXJw2Qki
	 wG4TpRe0U1wuUgupLLDHjemLGB/exo/W5YXby8k4yTpLv67zZI/4nco+5sI11ZOoZ9
	 ajtefTGdNdOSSXyS2NJVfmEDtr2S+b2/5rUxlB2XLcKL0YKvYhG0YZqLCjZW+syxy4
	 PD1eYOX5djZcqYBq1v+hZvPWJcu+C6nOiJyeuw/WXdjqDlDOb+1abO6YosrcR/azFr
	 TS2pbhUp9J9Yw==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:29:00 +0100
Subject: [PATCH v2 16/20] ARM: dts: ux500: Correct memory-mapped controller
 unit addresses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-16-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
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

Add missing unit addresses to the PL310 and clock controller and use
lowercase hexadecimal for DMA40. This lets the simple-bus schema
recognize their register properties. Found with CHECK_DTBS=1.

Fixes: f2b56a6b2b07 ("ARM: dts: ste: Align L2 cache-controller nodename with dtschema")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-dbx5x0.dtsi | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
index 7bb09b45698d..920d07fbf00e 100644
--- a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
+++ b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
@@ -340,7 +340,7 @@ backupram@80150000 {
 			reg = <0x80150000 0x2000>;
 		};
 
-		L2: cache-controller {
+		L2: cache-controller@a0412000 {
 			compatible = "arm,pl310-cache";
 			reg = <0xa0412000 0x1000>;
 			interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
@@ -371,7 +371,7 @@ pm_domains: power-controller {
 						 <DOMAIN_B2R2_MCDE>;
 		};
 
-		clocks {
+		clocks@8012f000 {
 			compatible = "stericsson,u8500-clks";
 			/*
 			 * Registers for the CLKRST block on peripheral
@@ -637,7 +637,7 @@ usb_per5@a03e0000 {
 			clocks = <&prcc_pclk 5 0>;
 		};
 
-		dma: dma-controller@801C0000 {
+		dma: dma-controller@801c0000 {
 			compatible = "stericsson,db8500-dma40", "stericsson,dma40";
 			reg = <0x801C0000 0x1000>;
 			reg-names = "base";

-- 
2.56.1


