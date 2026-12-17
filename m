Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574D5606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HQUk9rg0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hez1/Dzc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VVeEZoGhL/eCJUeGzwVf6jLcTL0vkXInXYmWnp5Z2uc=; b=HQUk9rg0jDl2rc
	qKZKDHezaBxR+vYpyT34/tcn9ZiRqLYyY6/c/KCm8Wx9FIN74pRz6yzTpCr4efiTVc6T1ir/xlgp3
	Udi6mOTG6nSlkIsp3LAkQ8nFHKkm8ZkfCV9Jty8Qxmi4pTdNqW+vC8OOK3BjwRDWK38ZH4uJqpPSI
	fE6iKRjsamqZfwtvkh8N7bBkdY+UhOKAWpKSBNYZx+68NyTy50c8GB+8DU5WxFdPzX2E8X0MOe5Dx
	yBavAcEr/c2aDEJxLm6Kqy4Qj1nXSten1MMaGKoZ8oh/maiWQPLOiVkyxm2fLzh7P0IwVXdb3nyGT
	i2dWDqKfWsHz6t8ez6cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAxX-0000000Gm9J-3px5;
	Thu, 17 Dec 2026 12:51:47 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAx6-0000000Glop-215q
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:51:22 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso581284f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511879; x=1798116679; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVeEZoGhL/eCJUeGzwVf6jLcTL0vkXInXYmWnp5Z2uc=;
        b=hez1/DzcL3xOqXBtEefNwsx6drlKMRplfhB0PQ4HBsoT1aveHY9crhiRiLG1OK+z+T
         sgmec8PuUOFQ0DFzFfeuhA4ES0aL1bJjvg83txSwGhFO4ailD3223tfQaZCLricH6C0s
         jlaAORUAjb35KmTZMvZUMAjivOsl3HOBvDSEycxZtwrlZdmqTvNk06IhQFl/vu4ERFT0
         bebvexanKvhsoj0g4bIVnNQpr0ttEWepSxJl9lLQQC5HVsJetg/vyA8wFt5iruLl4o9X
         6JINWwf3K80vlWvgbOyh6jn9VD2G3l60LfoFm3TtlBYf3TOF/evCD6GhYm0/7U6Uipgg
         lotg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511879; x=1798116679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VVeEZoGhL/eCJUeGzwVf6jLcTL0vkXInXYmWnp5Z2uc=;
        b=DD+J7PYagvLXdNRa2gMXMV2e7cLhpGTRuV/h3+G+zPLzHHvqZEF3Iq4dTbWOXEfMZT
         hkllLpW+KdcneB/cnYBYVjUxXL91Un60VTbqELVVmeIStO67o0TaD75F5cAlpOhP1GkL
         Wxk0kJQNZ+FLMk8WuZxGQ8PBBjXIkgHemTW9ItgjYkYp3ZUJP7gAyYXxn3qENFff8Cl7
         CYEWiIiQRLFekvfFxKmeikt5tdh4GNo+Kh2hEOlTCpUTqr709ItLVqnkLG3/fa7eS8zm
         wKUezCpI+OehO0sQHfHQtVULLatb+pOpb1O7RudE0mhJCQAgbMlzbjkW0ofkEN6NgG3v
         1D9g==
X-Forwarded-Encrypted: i=1; AL+hErGl6aMvIPY3TP//kWt+pZ/LzAZP7zzBB43jYYvMliSF28LecVKEN+pQvGPmEBg5CgkYkUGNtS71B4njVYYookId@lists.infradead.org
X-Gm-Message-State: AB4q+uGhYFrDsYwyNz++yEWUdLbwDrY1GSlJVILSbY6NP/gFBmc67E1F
	uWViuiZQ6Wc20u8sVUTNY5Qqiqlk4xIEf9strOK6cJXSvapWp+JmPdlb
X-Gm-Gg: AZFdTZeilMxOn6VtPtD994av6WNHSXiGTmIqc9HGhTDNLyb0OzmBLJHAq6LVDnP+t/d
	tx4CN3hIkPOxsdnKASckYeZnzjn3zBSs5+JZRYkDsoFGyuZwJIqbhSTHlRdWrTtgbsv26OPLCLs
	DiyNyXUthwuXDGR7vpqUbn7vaSURud07cdFGLniGPhmIl7GrBTkX75ifgVj+sDg26W3l2jhDuDL
	GcHzJt+8hoQM9c3VNQlrUqP7oC10z6Kk1F2FgfnCKkhWku+YDRO+3ka5nTokVuBo7jfH/ZNiu63
	OKjd6JMxJyMXvO7p6HCnxQb5Bq9pInaEEFWNAzRsB244XdeW+xMLSh8+7kf2E9PjcvKG4K6nEnF
	g1ddf2eOP00AsEnp36UKIKn3xOFI0PCNTNQ3xJxKMbSSi43rc+LReK0CLNEiWmL/6+V9KCsUc2r
	7AGE8xYUEhPYCm7Jhsb5U8tygO2EieDi57MfYb+HdtGFU4/4jRGHF0+5J9Yjvkg0tlT0B5k4pKE
	102KZNEqtO/SSC09IrB5LgeRxPsGSBLPOdhM+iRHsIqHutXpimCvH01l3OiOmNBjo8HFDAdGJ+K
	8FbtdYe5C9xRtLCs7OCilEeeq9kgq+LwW6FwgebqATdVY+uOTuWwZ2h5/Nmfij4akP5Oh7R9Upb
	xb6s8tUJvR2NEgODdtQkDPS4QZfM1bBivnnUfFHWAd8YPXoWe8TQcAqdpG0ld0Yfc3pV+A8wGeE
	4C3tC5zVg+rUc=
X-Received: by 2002:a05:6000:45ca:b0:4b7:66fb:b15d with SMTP id ffacd0b85a97d-4ec1df53d73mr2501184f8f.11.1797511878687;
        Thu, 17 Dec 2026 04:51:18 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:18 -0800 (PST)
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
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v7 16/19] ARM: dts: imx6ul: Update Ethernet PHY reset timing on Concerto
Date: Thu, 17 Dec 2026 13:50:12 +0100
Message-ID: <d4259da750721574b9b0996a0fcafd5be8bc80fb.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045121_122764_5B82BC6C 
X-CRM114-Status: GOOD (  12.04  )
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

The Concerto boards hold both PHYs in reset for 100 ms and access
them as soon as reset is released. Use the timing validated by
Variscite for both PHYs: assert reset for 10 ms and wait 100 ms
after deassertion before accessing the PHY.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Split the PHY reset timing update from the RMII clock fix. Keep the
   same timing for both PHYs.

v4->v5:
 - Apply the validated PHY reset timing to the existing Concerto boards
   through the shared Ethernet files.

 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi | 4 +++-
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi | 6 ++++--
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
index 4ac5e9b8d7ca..f137b9f64303 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
@@ -5,6 +5,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 &fec1 {
@@ -37,7 +38,8 @@ ethphy0: ethernet-phy@1 {
 		clocks = <&clks IMX6UL_CLK_ENET1_REF_SEL>;
 		clock-names = "rmii-ref";
 		reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
-		reset-assert-us = <100000>;
+		reset-assert-us = <10000>;
+		reset-deassert-us = <100000>;
 		micrel,led-mode = <1>;
 	};
 };
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index 63e8c6b393f8..cf658d907254 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -24,7 +24,8 @@ ethphy0: ethernet-phy@1 {
 			clocks = <&clks IMX6UL_CLK_ENET1_REF_SEL>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
-			reset-assert-us = <100000>;
+			reset-assert-us = <10000>;
+			reset-deassert-us = <100000>;
 			micrel,led-mode = <1>;
 		};
 
@@ -34,7 +35,8 @@ ethphy1: ethernet-phy@3 {
 			clocks = <&clks IMX6UL_CLK_ENET2_REF_SEL>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 5 GPIO_ACTIVE_LOW>;
-			reset-assert-us = <100000>;
+			reset-assert-us = <10000>;
+			reset-deassert-us = <100000>;
 			micrel,led-mode = <0>;
 		};
 	};
-- 
2.47.3


