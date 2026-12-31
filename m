Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70CBD606A686
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 17:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yTn7hviS;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=fjjmaUFW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pTTVB4M6hzf61wk2Gvrozww/jEIK0mE+dWXX0SKeY4I=; b=yTn7hviSHIWw4f
	sqUhKTJAqcLVgSn8aqSBZiV01jnffr9YJk/pd4VOOfzLk9DvtC0Ylmtz8+7amFpOgfLfjWllGrsoA
	aLRj5GYl9mwviNlkgkJ47ycrALYgI9hfsHJTA2eeo/p/hHYxzbVcqJVWQF1cfhgo5Vw8/1/KY1NJN
	ipEAawRppZftcwYJPEwPsCBmzLTZiiF+UKFBTRGltXyqaVGzNkKmknweS3+1fezC7ksqnWIMotnYk
	q8TpbswcAzRPpp5cm0cpeCKYAkjbuAhGDQ08W05jz240E1IvT8w4bOiKQO/0NL3D59CtRXacABadm
	LoytmuFdcFc6wgUYDRcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKEJ-00000000MrY-0lLT;
	Thu, 31 Dec 2026 17:46:23 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKEB-00000000MmW-0UBg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 17:46:16 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so65662755e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 09:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739173; x=1799343973; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTTVB4M6hzf61wk2Gvrozww/jEIK0mE+dWXX0SKeY4I=;
        b=fjjmaUFWvmmSFldJ8psrmQknonK6+eMZLps7um/6SNr9LC164mEHWZMp27oRUQ3SjO
         W0envcLh4M46tAUn1LAfIQaTMZ6QrNF0Iwy5R0tJtUIkrn5l+HMtCvf5s7zym3/1rpf+
         dd01Li1S5oTRU+KTUOx4IHEe1Y0i3bFt3qS6KVSCja/OlqWYL41gR4hX4rT//Jcd4d1e
         rJy6vlT9B7SGwiyrOeNwQhbM41FOMgtvrh8agaiW3AxrqrHWslWBN62LUqHY4vVyekyd
         JZqjYNdet3eEHr1uwBTB77m1DL9T+IV4hluYVtQtg/SOPq/Y9Gpj9LILKQSimG3hu5K3
         SmNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739173; x=1799343973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pTTVB4M6hzf61wk2Gvrozww/jEIK0mE+dWXX0SKeY4I=;
        b=CUqVv7z1Kiw8r/vRpSb/FrTF8GyuJkImj/N/0qOyRRdDTJEGAZDrWShPB7BrK6gOQI
         fp15I5FucBZjpTiXQxJveWT3OMv8AXDrPGaatJsBySACQ59A6FVwMk/pdu4ADC4exNPw
         XtWloIKRySL1mLVQ1ldTY3eOzOueuiNzwf0fGtpp2ph/xCRGWfSxxPmQOQgB/BriD90x
         60GMpKZVemwZjTAbhHuHJIRyOUD5bfqAeXKJbyMpUxq4ybWOcJ4gr44aUqKqGkVQQQ4c
         V8xp6TTkDfFPXNCJqMELAtaTR1fndrygs6Sv+d+41Yk4YqxUhack9pRPIkkFxTiGboOQ
         xAig==
X-Forwarded-Encrypted: i=1; AL+hErHuOJaL5MLGQ8aE87wiWRCb7bTUK7bIBGRKVToFldOsJ7fR1aFvCo+zSEgayxzAdnguNz8X5EMR/Or0hxTyIiD3@lists.infradead.org
X-Gm-Message-State: AB4q+uEFK6mGBQUqhHw1H0H7JEkrZdbXMuL+co7U24fM8sdEibVPoOt6
	b7b2T7tsThy1RpmQ/5sdJQaTK0XE4jhi8gEiqaNeoagSZQuwWLKUVcEEdoOKsEFnlOo3IXvGVzi
	5aeAyCcY=
X-Gm-Gg: AZFdTZdPlmVTuwB2SYd/2ndKFg1C/bTSaXr9kmVhuH5gTR2RfEbRXJxWHXzeQ21D3Ck
	e052nqQsbDimJhSdelANMNR1ADz5RP8YZx+oluaQ4g4vmxcvs8CLH70xz44erVrVyCEjYdntz1/
	fPOVEZoGmtOx/xh+FblSKPGwwmE6qXDjgK2DcIqpJy+6pPOZHDN2V5M88TbBKBvLC73LqnXtcbA
	h1Lvh/XRS33NZaWCz9n8MRCVEeqpgy+yXvfYa6fGLBuxdXF2z5UJE4q3Z+GMKcHaVpTmUNXtUct
	4L5fRncfAQPzVBOnBnIekvlze3c5LNOETlo+NgkKOAXUIFHbBYtYMiQaAO10CCFB/tjVQgYUh0y
	pywjfa/OqK9AiXcLLNPuvFQG1GxF2W6HboMAIZGeuBaPi3Jsn/Gb42Qh9vr6734n4rSfM06aajo
	JVt2S4nD7K1IQzSGKRB2GdCNB8MWT9sIvzqWAfcPvi7DLh/V41SMz52agwFufeyP8+IQf5Ndu+W
	qMdFVE/k+8WDBr9f0EpoIjWlnIWLTrTVKf0nalqF2Q9LOnatv8C+FLZ+jfIqZSrhWkeilzHp3pR
	r/bUcnJLt+YzxuK1V4zFJjn493BIsoHTF/52nIAL5y75XClRWhLf6ssg6oplc6sb78ZByljmx2Z
	pdU88cA2xH0Ni+u0dozdyDOynjGMMIPEt0B3qvq9eDT06SQB2nCHXKY6WPmAgc4JtUgKFHGp4E/
	S34aD5V41YPElVaryjVXoEMUgFQ8OCIQUNp4j1Hzb+PaAN
X-Received: by 2002:a05:600c:638f:b0:4bd:cbc9:5205 with SMTP id 5b1f17b1804b1-4bdcf8bea62mr460423315e9.32.1798739173252;
        Thu, 31 Dec 2026 09:46:13 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:12 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	adrian.hunter@intel.com,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 4/5] arm64: dts: microchip: lan969x: add SDMMC nodes
Date: Thu, 31 Dec 2026 18:45:09 +0100
Message-ID: <20261231174601.1011498-5-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231174601.1011498-1-robert.marko@sartura.hr>
References: <20261231174601.1011498-1-robert.marko@sartura.hr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_094615_244293_803D6ED1 
X-CRM114-Status: UNSURE (   9.35  )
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
Changes in v3:
* Drop the SAM9X60 fallback from both SDMMC nodes.
* Write both SDMMC register sizes as 0x300 instead of 0x00000300.
* Add Reviewed-by tags from Aubin Constans and Claudiu Beznea.

Changes in v2:
* Use the fabric clock for the SDMMC bus interface clock.
* Configure SDMMC1 with an exact 50 MHz generated clock.
* Move the SDMMC1 node to preserve unit-address ordering.
* Explain the selected clock rates in the commit description.

 arch/arm64/boot/dts/microchip/lan9691.dtsi | 22 +++++++++++++++++++++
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


