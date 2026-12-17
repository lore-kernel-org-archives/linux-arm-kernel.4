Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D7A606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3e6/DLsY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0w/MMZMo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ITqsl/UllAH47JEE9Q93M7rAVoaLwEJtYg4DTRMkXkM=; b=3e6/DLsYhGx7F8
	74s1SzCy6EJzaClF+uimCAs/UBJNBmq2IHaoyP4gmZ5DL4t655n9flDWMAs9oyTfu/uSNQ493ZyRk
	38UbHkmHOkMaCqjI+RX26rx5bR5jGUxcGTdj0/Gh6SVQvlSeuU0fhExfRzWuUjpJxzs43wFw/faSq
	0IPRLopbipaiudNAlsbaUuwED3LKjDyD24CxG+p6OfZHofuG9JmYWCHkUDwJGGu/znkkiIX6jPR0M
	s1ibKlzy0F4P6XVAVKnyPQSYJnBBTnq7ydzJL5rvjxJCm0mtRNf+ouidYe5DmiXRQu4YloN/i94nR
	oV6FkyafyyBn2XTfqvSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAxU-0000000Gm3X-2vPo;
	Thu, 17 Dec 2026 12:51:44 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAwq-0000000GlYY-0PpS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:51:05 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4ec11376809so372356f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511862; x=1798116662; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ITqsl/UllAH47JEE9Q93M7rAVoaLwEJtYg4DTRMkXkM=;
        b=0w/MMZMofxX12sohTZxTiBQpTkkxOq6T6m1M+RoGUKRELhiNzMWmlShhaMRLEqpBab
         B7khDAMM9091pTEvvpJZsgn/g94uS9ILS3S3mF+7N61EZM+LdxfLt22tQbZHfv8Qalbv
         /j0zlbsbF58IhuYF4kra906wrvbBiNKFKNusi4buaCBcQTXREOR15poJbIta634Y+R76
         F+/wuaO8pTjAcoZjklRfZ7/BhHiJqFNi0YoV2f1DBuPXkeLMEFSpHzfDeV/MRVI810km
         DNHWAyLbPrxuo+eo25LfNDeY/lSPL/GY6t7V8pdVXsF4FcDJ/EyOkLZh6Y72NnnU74Vz
         PdPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511862; x=1798116662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ITqsl/UllAH47JEE9Q93M7rAVoaLwEJtYg4DTRMkXkM=;
        b=nHOdmAPD8K2yt2L/vN+Atir0xb4Vj2fIZFPVgs54XZUSe/fJ1jXE1mwNh8tlvMJeMz
         OkSQx3SinlOfUAQbuelpv9OGwZ2LQrcBIX8CPjMy3H1Z3guVdTIKAIMUWWZCt7lzAhxu
         gxlql/CrOYF14lPp84gzWxbiEF2dwauG1qsAcT7aPnRblp2FtsT68q0OdBGDNMS0nrLG
         iWbex4tPLtTmZJKG3HIxFaoj2TFm6889r7VmFNG/dzYdiJtKr88BgvmWAOZXIf9yTRj4
         5WEnLQfqVJR9C8RhGGuspApI3ak4JdRovgxTjPakh+kxXTuAYXmyRV8oH8xVxFZfas2v
         V2XQ==
X-Forwarded-Encrypted: i=1; AL+hErGUtYs0EEsMXLH5dzpzXr4OqmZ5LdKiJ8fsBWZeUwLrJSKkOWykZKudF7DVlQqOQ7hvn1+lLS8gdPJkjEHuRqKa@lists.infradead.org
X-Gm-Message-State: AB4q+uHsxQNdxpbDSUKZzuQf1lNQ4ay+tPltd89YSTs9d6ggWeMSVGdy
	WPeDesgwioE9Jv2DxKWHmFFlozGc92MNaiTgcY0OI3OvSPVZ81o2dgdN
X-Gm-Gg: AZFdTZecS+hb9/ZwhqOhUiKTN6W1VQCoAT/u280YO36sXYxVhdnh+ccUF3yaPR/bLlU
	iQto4sj7H+ZFq1DVNsPF/G9o+aS/PKx2ZOLAeFB8W+5ZMHVQJ8tKcboQCmTYKhF+GnEhXV8u/HV
	Q/MCCZFboglLcjrLA9LFxNeUnzPX21zKMCynn4UXOgAe3whOE/0UGmICHH79FbVRAXjMzRJXhQV
	LJS0KgNmDvwhFkyjRlMwaCpvkzXBqtCXnAV2Z5iRtjs55V8SR+bivx9RFtbFeVwTNk9r9N3ypuQ
	hg8J21v+TwVWTqfjsKdtsN5Bh5T5dPkVuPLmbiws4WupOjqHOFLH5GM3aihgzCaA3JVdBINKc/Q
	eTvNQuYNJ3iynwPGmJWrgir6Am6wVWiNkxYpA+85TnOoTh115S8wqWsPUwkTnu7969Vt8JrXcVy
	hcG6UeajJuACtPLqRFAB3MT0aCB7kuZkoIv9zXO0ZpwfqkpiNfO0xfGZLgr8GJv3LvdJWFE/R6K
	FV5LpnNZOr75iKmW5nj306yfbFGgucxqgIp52y40c0lLXB/qS424D1a1TYLciftwObKqfdqjSSY
	3QLATmQ4nxQPIRT2ojBHIsqVTN4hZWwyRGiQjO4/cvemk9Rt0IhXn0pPU7TQNMEUJo+73hxpMJq
	ABmsT4CKNLlbgWFB7ITTyGVuR0DT9xrYS3VEi8282BoZAMVuSsjjRwAwWle1MrdGaBJPeJtkRil
	45hCbcZ5jjQW4=
X-Received: by 2002:a05:6000:430b:b0:4b4:510c:519e with SMTP id ffacd0b85a97d-4ec1edcb44cmr2860136f8f.27.1797511862037;
        Thu, 17 Dec 2026 04:51:02 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:01 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>,
	stable+noautosel@kernel.org
Subject: [PATCH v7 06/19] ARM: dts: imx6ul: Fix RMII reference clocks on VAR-SOM-6UL
Date: Thu, 17 Dec 2026 13:50:02 +0100
Message-ID: <7e203702f54a85fe6ab13699ee5c30dc3bb6caac.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045104_168127_0A0B34C2 
X-CRM114-Status: GOOD (  12.14  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Stefano Radaelli <stefano.r@variscite.com>

The SoC supplies a 50 MHz RMII reference to each PHY through the
corresponding ENET_TX_CLK pad. Both PHYs are on the FEC2 MDIO bus,
but the PHY at address 1 gets its clock from ENET1 and the PHY at
address 3 from ENET2.

Use the respective ENET reference clocks and drop the fixed 25 MHz
clock and the Micrel 25 MHz selection property. The old combination
happened to give the same clock select bit in the Micrel driver.

Fixes: 9d6a67d9c7a9 ("ARM: dts: imx6ul: Add Variscite VAR-SOM-MX6UL SoM support")
Fixes: 44b96e7a389c ("ARM: dts: imx6ul: Add Variscite Concerto board support")
Cc: <stable+noautosel@kernel.org> # Micrel PHY clock selection is unchanged
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Use the 50 MHz RMII clock from each ENET interface and drop the
   fixed 25 MHz clock.
 - Move the PHY reset timing changes to a separate patch.

v4->v5:
 - Share the PHY reference clock with the Symphony carrier.

 .../boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi    |  3 +--
 .../boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi    | 15 ++-------------
 2 files changed, 3 insertions(+), 15 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
index 6b1e34347bec..4ac5e9b8d7ca 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
@@ -34,11 +34,10 @@ &mdio_enet2 {
 	ethphy0: ethernet-phy@1 {
 		compatible = "ethernet-phy-ieee802.3-c22";
 		reg = <1>;
-		clocks = <&rmii_ref_clk>;
+		clocks = <&clks IMX6UL_CLK_ENET1_REF_SEL>;
 		clock-names = "rmii-ref";
 		reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
 		reset-assert-us = <100000>;
 		micrel,led-mode = <1>;
-		micrel,rmii-reference-clock-select-25-mhz;
 	};
 };
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index f0ed71798617..63e8c6b393f8 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -7,15 +7,6 @@
  * Copyright (C) 2026 Variscite Ltd.
  */
 
-/ {
-	rmii_ref_clk: rmii-ref-clk {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-frequency = <25000000>;
-		clock-output-names = "rmii-ref";
-	};
-};
-
 &fec2 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet2>, <&pinctrl_enet2_gpio>, <&pinctrl_enet2_mdio>;
@@ -30,23 +21,21 @@ mdio_enet2: mdio {
 		ethphy0: ethernet-phy@1 {
 			compatible = "ethernet-phy-ieee802.3-c22";
 			reg = <1>;
-			clocks = <&rmii_ref_clk>;
+			clocks = <&clks IMX6UL_CLK_ENET1_REF_SEL>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
 			reset-assert-us = <100000>;
 			micrel,led-mode = <1>;
-			micrel,rmii-reference-clock-select-25-mhz;
 		};
 
 		ethphy1: ethernet-phy@3 {
 			compatible = "ethernet-phy-ieee802.3-c22";
 			reg = <3>;
-			clocks = <&rmii_ref_clk>;
+			clocks = <&clks IMX6UL_CLK_ENET2_REF_SEL>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 5 GPIO_ACTIVE_LOW>;
 			reset-assert-us = <100000>;
 			micrel,led-mode = <0>;
-			micrel,rmii-reference-clock-select-25-mhz;
 		};
 	};
 };
-- 
2.47.3


