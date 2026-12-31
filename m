Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7EB606A683
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 20:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4hz3kPxb;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=KvZD4h4N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZKGGYEzxD1yyv+C+u6THZ/sP6SvkWIinz86fdZ1Ygms=; b=4hz3kPxbZ2xVgC
	IhQlK+GQhShgmAplA1cuJ2hKHQWAQ/4cqgenox0Zcxwo4lvhfYxjFPDRzx3gZgbOKCQrMuK344okE
	OIK/Djpck0R+1ZGfm+xnMyTkGOrrRT9/3NIFhb5PHLrVSVxMUoCvAG4q+nNG+qth71rq0IG1wwUFw
	svVsoqdUz1Ov9bu/nxeg/YFaP8R1hI92vNcotXBymV3Z2GFtREoDDPn/bFFd8Mr8I5OFgtgOjalhb
	1QTWDjNYU5P8Sy727TAaNJy7SKl9v57vAKI4VWeS7dTAwccoEl897BbsVmcrswmyC0DShGzSxti4t
	GXxND6U8CZHeI+/+YS3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjN8T-00000000WtB-2gQo;
	Thu, 31 Dec 2026 20:52:33 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjN8E-00000000WnU-27ma
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 20:52:19 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so5836225f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 12:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798750337; x=1799355137; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZKGGYEzxD1yyv+C+u6THZ/sP6SvkWIinz86fdZ1Ygms=;
        b=KvZD4h4NhYkOU+Ae9slwEwSI7EHBeZIi/x2nQi1Ogg19rt+pFLzfK/qkFkNw050mgD
         +r8/4uM3i+qN7a9jacB9ShYdgNMzMkVOByYrMkM9JZjkLlR32GaWyyIW2d0W4uRT14uH
         D4JXfmT+GntF8udEPYMyTbBQlGDcqvCdiVHon1rdSK+QnhttrXbyQu+eRNak8bfspQ1p
         FKtSjEj+NJk85488yjTD82qxkJhTNftehVdyAyypuF+POq9yHiR76YxKOI8XsOHE42dI
         SfA+FdecVTodZKhwq+lK40Czc0MSHPC4rf9usSyZZfwsS2ta+2QdRx+sZ7gzo3ynb3Mg
         uUsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750337; x=1799355137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZKGGYEzxD1yyv+C+u6THZ/sP6SvkWIinz86fdZ1Ygms=;
        b=Yg24O5vW7L9Tz6p/7vSqNM2L0nP7sy0p0cwrHhYnRl4Ug0KQ6u9GWHVq106E+LFUhY
         wshepfktLhO7smSFmYboAK6jSnGu49gV1hX7xVqpSemb2GhTSTXrgLnzttzusu4fpnDi
         +ocOq/ovEtNJIpnEGWtkqLDAStaWRVEoZJWIQppuaFb9v2aVcIjOZzbAniXA6byhBK8b
         YuVEV3Bfhk/zMSsoXhpTSf8KtpWWDxAucJV5H2sJuAzO4mF9HCkqi3bCGAaAARPjTUo5
         LIsu5Qnw9GR71sjfnY6neWAPR/jBJlyQGQxSWxeVFa15dnpKhIJQpekehGuqdaGxIUaU
         rZrg==
X-Forwarded-Encrypted: i=1; AL+hErH044NNP/V15IzPV1f2Brir8WsTciy3MY0i2ynNqO3Il567gjKDZ2ldV5fojn8tSEY93LUdkxo71iPGbC3G7O9X@lists.infradead.org
X-Gm-Message-State: AB4q+uGIX8Bdfef+SDBV2trz4uWEyz2oyoi65xG0GxVb+g4lBR2nGNRT
	0qz0DgnyGJ3hKibgSm0dxahJA0bsdSXaN/l/8qOkWhocxzHG53TTScR8dP6TNH5FUCY=
X-Gm-Gg: AZFdTZeHTwseQgymOS9VJqF2vh5mE1wQxSvWihtXGv5XpFaekDByQOQwm2ssaLIEzaz
	7RcDCgfmTsEx4ZFCHmXgYZ3I+5Cjbs95NWDdYRm3F4B253+2R7KqgZN5o+hEHbWZ1AP3MgKt1cX
	HSGspXfEE5C35fvihmM6AjyyyLxP7ssvSwRtipH2/OVm/92oEINvGhZO9m4F6dxhXQPAjuyi9UL
	S5pR828nG195ujQuzAbuicfFAM6X0gdB5ikvtGFYc2haM8L/dtns2N54UrFxxJ71Bl/e2ptsjKz
	bGkfakKmfYPEGd6EbKLN5En2CT0KwS84OZlcuA7kkYx4DweNRAz2y0n9YoJMswXywh3fcp3Ks2C
	h0m+zeXlocE7DJiuDmQouLehC95mRRRI2Hurm2I0yhS31vQZmg6mKWHM/ZloeUzthmF4Dr4EQZi
	0TPcNKQTRNpVLAPUparBJ+F0emEHn2Y7CdtYkgLzvTAZB7Oms3/1uWTjPAdHaX0H882Xedg97nj
	AXTqRyDaVGU2e62evb5hkA0/cbWAyoJb4Qrh3at4PCoYEKVJDDWz8fabD9jxUubZXUJn33ZURPa
	aGSY64yvm7c6JpWcKGKi7jS5EULivv6hU1oWGKq5EJeegIZxggpM3xTCUz0g6xvO1TN1tLD4jDf
	9ADhBd+0LB+QhGRcAl11HICp3CwmuMeuC+tY2mkKFZiHSA10XFUjTX4kIsVLb48BOwq8BXPdznj
	R8YRtWVAnRtBXzwTMWiDASe2hYokvIEjcnl5oideg=
X-Received: by 2002:a05:6000:24c2:b0:4f1:5806:86b7 with SMTP id ffacd0b85a97d-4f15806874cmr35185275f8f.35.1798750336743;
        Thu, 31 Dec 2026 12:52:16 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70883289f8f.6.2026.12.31.12.52.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:52:16 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
X-Google-Original-From: Robert Marko <robimarko@gmail.com>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	adrian.hunter@intel.com,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v4 3/4] arm64: dts: microchip: lan969x: add SDMMC nodes
Date: Thu, 31 Dec 2026 21:51:17 +0100
Message-ID: <20261231205203.1472700-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231205203.1472700-1-robimarko@gmail.com>
References: <20261231205203.1472700-1-robimarko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_125218_565532_78402EE9 
X-CRM114-Status: UNSURE (   9.55  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Robert Marko <robert.marko@sartura.hr>

Add nodes for both SDMMC controllers. Connect their bus interface clock to
the fabric clock and their core clock to the corresponding generated clock.

Configure SDMMC0 with a 100 MHz generated clock for 50 MHz eMMC DDR
operation. Configure SDMMC1 with an exact 50 MHz generated clock so the
integer base clock encoded in the SDHCI capabilities remains accurate and
the identification clock does not exceed 400 kHz.

Keep both nodes ordered by unit address.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
Reviewed-by: Aubin Constans <aubin.constans@microchip.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea@tuxon.dev>
---
Changes in v4:
* No changes.

Changes in v3:
* Drop the SAM9X60 fallback from both SDMMC nodes.
* Write both SDMMC register sizes as 0x300 instead of 0x00000300.
* Add Reviewed-by tags from Aubin Constans and Claudiu Beznea.

Changes in v2:
* Use the fabric clock for the SDMMC bus interface clock.
* Configure SDMMC1 with an exact 50 MHz generated clock.
* Move the SDMMC1 node to preserve unit-address ordering.
* Explain the selected clock rates in the commit description.

 arch/arm64/boot/dts/microchip/lan9691.dtsi | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/microchip/lan9691.dtsi b/arch/arm64/boot/dts/microchip/lan9691.dtsi
index f28db9c6b380a..1e6daa415c136 100644
--- a/arch/arm64/boot/dts/microchip/lan9691.dtsi
+++ b/arch/arm64/boot/dts/microchip/lan9691.dtsi
@@ -414,6 +414,17 @@ qspi0: spi@e0804000 {
 			status = "disabled";
 		};
 
+		sdmmc0: mmc@e0830000 {
+			compatible = "microchip,lan9691-sdhci";
+			reg = <0xe0830000 0x300>;
+			interrupts = <GIC_SPI 64 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&fabric_clk>, <&clks GCK_ID_SDMMC0>;
+			clock-names = "hclock", "multclk";
+			assigned-clocks = <&clks GCK_ID_SDMMC0>;
+			assigned-clock-rates = <100000000>;
+			status = "disabled";
+		};
+
 		qspi2: spi@e0834000 {
 			compatible = "microchip,lan9691-qspi";
 			reg = <0xe0834000 0x00000100>,
@@ -429,6 +440,17 @@ qspi2: spi@e0834000 {
 			status = "disabled";
 		};
 
+		sdmmc1: mmc@e0838000 {
+			compatible = "microchip,lan9691-sdhci";
+			reg = <0xe0838000 0x300>;
+			interrupts = <GIC_SPI 50 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&fabric_clk>, <&clks GCK_ID_SDMMC1>;
+			clock-names = "hclock", "multclk";
+			assigned-clocks = <&clks GCK_ID_SDMMC1>;
+			assigned-clock-rates = <50000000>;
+			status = "disabled";
+		};
+
 		reset: reset-controller@e201000c {
 			compatible = "microchip,lan9691-switch-reset",
 				     "microchip,lan966x-switch-reset";
-- 
2.98.0


