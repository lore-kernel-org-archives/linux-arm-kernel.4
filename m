Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459C5606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wi2IdEZh;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=IK4sVpSk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TD74RxshCuliVAm3vO+DfzXtFl4btvrPMnwFyGJ973s=; b=Wi2IdEZhzCoYSL
	ZB6wQT3rg5VfQuKTziRZe8FTRWLcZDtSeRICAffmszkvmcuEvHFR+hDGuPTS13aYcntOZGZGSUIGx
	lMf5T8b69CvnAgZM5YxYjzLLJoOJuNP8PJ3gJiaXxJK1IX6vq4Jv46mCIPTIoCCPOg6wEAaID8Mt5
	UTwwokCEgpsQWfldHX279dGkMM/hayYHNBNt7y52pkqawwkSaAZ85jJz7VflZSB1ERWol7jgfmETb
	Sb4SBN0l5EyE+L2pblycTumE9fTtLPTjRX5kD7lnCh9+rCIwy8UMAe6yOg5qs5yHrla2wRYopmZdf
	djMWtPtRk/ZgKqc7PLjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf6S-0000000FVlz-0771;
	Thu, 10 Dec 2026 14:26:36 +0000
Received: from mail.fris.de ([116.203.77.234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf6E-0000000FVTa-20VT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:26:24 +0000
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796912780;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TD74RxshCuliVAm3vO+DfzXtFl4btvrPMnwFyGJ973s=;
	b=IK4sVpSkzlnRODTE2FygY5d8wVX07+ws1Ae4meUZFfiG+7hU1ViQZlaX8Xa9zA8wIJSbbQ
	y9l5jew2ApYz7FimCxvfuQSiPkLb8+CiD3IcyDm1egZ9pj/E7b1sop6mNYSDSZCp5DrYfu
	OgOu7pq8Hb0OUTGH501/4POu3nSoI2CrIxaSCJ3oNO8Sj10dhixIZ5CTRsIZoF+d25wOKp
	kkOs1CR+0e8w7Vqu5JoGE98HAhM6wbHqRTbBruSCnEUw5E35AxUdc4jb4vua/+3dgzatPx
	X5/g7HAmycfrpYwLZBbYgao2sOeKivGyAbP9NoQsKY1T1zVI5XYYOR5+ZDVtgw==
Date: Thu, 10 Dec 2026 15:26:00 +0100
Subject: [PATCH v2 4/5] arm64: dts: imx8mm-kontron: Run eMMC at 200 MHz in
 HS400 mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v2-4-75a389055afc@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2086;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=whWBWQzQht/O5KkKR1kCp2IhJYtZRXU87bCIek0l9Zw=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtqW9fBjd4hxwsqt3BbfP6od3XLdAaxr15FM58ndfm3z
 H0XELW4o5SFQYyLQVZMkUWK3+K1rVmsj/yx6iiYOaxMIEMYuDgFYCIzshgZ+p4m3nc9NE9t85Vp
 T/I+fvMT9N4iksR84dQ28YgL4RLVjowM/9lXrbrve7BPPf4L23ZD53vrzmjwFRiy9TBkrN9y7P0
 qPgA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062622_685217_FA650152 
X-CRM114-Status: GOOD (  10.52  )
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

The USDHC1 root clock is left at its default of 200 MHz. In HS400
(DDR) mode the driver divides it by two, so the eMMC bus only runs at
100 MHz instead of 200 MHz.

Assign 400 MHz to the USDHC1 root clock for the SL and OSM-S modules
to get the full HS400 bus clock. Also select SYS_PLL1_400M as parent
explicitly, as the clock is not reparented on rate changes and would
otherwise depend on the parent selected by the bootloader.

On the OSM-S i.MX8MM this raises the O_DIRECT read throughput from
160/171/174 MB/s to 233/271/283 MB/s (128k/512k/4M block size).

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi | 3 +++
 arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi    | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
index 06b6de220a803..112d7a237afab 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-osm-s.dtsi
@@ -427,6 +427,9 @@ &usbotg2 {
 };
 
 &usdhc1 {
+	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
+	assigned-clock-parents = <&clk IMX8MM_SYS_PLL1_400M>;
+	assigned-clock-rates = <400000000>;
 	pinctrl-names = "default", "state_100mhz", "state_200mhz";
 	pinctrl-0 = <&pinctrl_usdhc1>;
 	pinctrl-1 = <&pinctrl_usdhc1_100mhz>;
diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
index dbdf503980fe7..a279e803dc5aa 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-sl.dtsi
@@ -207,6 +207,9 @@ &uart3 { /* console */
 };
 
 &usdhc1 {
+	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
+	assigned-clock-parents = <&clk IMX8MM_SYS_PLL1_400M>;
+	assigned-clock-rates = <400000000>;
 	pinctrl-names = "default", "state_100mhz", "state_200mhz";
 	pinctrl-0 = <&pinctrl_usdhc1>;
 	pinctrl-1 = <&pinctrl_usdhc1_100mhz>;

-- 
2.56.1


