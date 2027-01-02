Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C387606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 14:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h2uLxYl0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1X0gdWV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LLv7RTfM/eFwcv1Q8Exrl51JEb7qrKLASdQarpFBOHw=; b=h2uLxYl0KmkxSO
	bn3IJxNb4P8pzEVjglullqPsOhQp2PV1Gn/56fO+YBIAt016K3KwFBKTVnAWdD9sKplcfORALTHWz
	Iy37CW3V4l4diECj+pCDN20LAe7YMnDRhNTr8C7YSLVdYoyqbOW6wpP9tzTQ5/xd+tcP5iwLFcELx
	S+rkeTN9gcu2BJG+fFsBr0B/1r22+GmaRT9DlR9gaRGZptsaIVbRmYE61DrRiaQ+IUjLKt9meqCLb
	OTdT74FfuC1qUQgeG1i/5fng7Q+fNh0JfYvV0jAV8B7TDJA6UJJOi9fRqqq7stWcCzZk8dVp/on/8
	M2LTnCjyPg0XvMJe8Ung==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzkM-00000002bHT-0f4l;
	Sat, 02 Jan 2027 14:06:14 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzkJ-00000002bFH-2hyw
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 14:06:12 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f776e574d7so92841365ad.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 06:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898771; x=1799503571; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLv7RTfM/eFwcv1Q8Exrl51JEb7qrKLASdQarpFBOHw=;
        b=R1X0gdWV/Wwu7Scn9N7tG9m/UF3N2CnYYmsk46wSWcICy2JkL4NMv3O10rfNyD+Qw5
         pqarBeMInqMhijQVdOTIu8bxCI7i9rPspLT6tceaPFfgOvHjwVIKxKOZzRa2l8Zgxia9
         xOdq0UV/xK4KxMgcT6rWeAX63vWVKL7epu/3jZM6WV8z/QaD/m8F3zfLVCRqIxS2a6CJ
         ReU25wn6r+dsJsKwvspzEes8EMoeZc8t8JPbjYtsVPOYqmm7apbMBqetRJN5QEM3s5AU
         VlfgBo+CTYVKlgYgaT3VF5LZu04PyvPk/3/yE1zoHVbHj/ZiE+5Zxf6OxGrAVBKs8uYM
         AeaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898771; x=1799503571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LLv7RTfM/eFwcv1Q8Exrl51JEb7qrKLASdQarpFBOHw=;
        b=wvcwhvkbTtUo6kLbL5FveAjtsn8keTZLdWWr69MN7S+tMfOxhndyLfXfuDIGenSA/g
         oMmDnclCXsRf+bmOBJspF0FcviEz8tx38lSlGivCbvc3Mm8f0X6aE/oi08vULBVlbvbh
         10Jr/W/59g8RuuNEgrP2WLhLT5WNVJ7Uf+Jge5a0LNYbAyQH8BAIugykkBy+V59AwEhu
         EzSxh8gnFTLdMiiReEJfrFudw+5i/F0S4Qg93oYRSylgazJlfi9JkVi4T4RHh9atGh9h
         LdekQhOKaa5+25c7SKmeuSoOGFsfipIOPnS4qD5zfnI65EIuQ0G++RJNhA6CNisZqjqK
         SPaQ==
X-Forwarded-Encrypted: i=1; AL+hErENCQDX+V3N/gm8bMjnwSVYw+JpOMeFEPafms61SiJjruC1Og98JTXV/uTwqHrLQPyxr5hw1vCaa7U/OcnQ1vVQ@lists.infradead.org
X-Gm-Message-State: AB4q+uEVvP0iKT0nYm4eEX2nyHwO4x+eA5mmMkvlOdNPhpQxMYNOsLIB
	Z3z/9rtN0zPSMqsDqiI36c1f9d7cQ6prTuTj/PZKD5Ih2k0Ds9VRVQ0X
X-Gm-Gg: AZFdTZcLxPAc0V1ZRlakX2cj/fvFsLp1mZNKFL8Wux0v5Yvoq5niODR62AUp1ELI9cT
	odatM+UYbxTgpcTbbVnJvJzRn4epSskwGNOgFESGSVxTNC6IJokjy4W/sxtduQBLGMiewoaQ9QU
	oTtUrvBt6zzby2dMDKu0s4vKERNf6F3I3Nh13k7jTelyQlaJ/LDpeeDHtoiLWf2JHN6j8x5DIWH
	XWl4jhsnfBVGgHC3ui5/vLJUaLuSRX39Kvw2qWubbFlqK2LyysnzkbI5OV0z4rHZlfV8ou3uaeA
	qolYZ7dysOWBOhymWWKZeCmGs3NipgdseYGWlfqlLFflllgLNgtxtvsSMOqpbyCZ5m72qQP8+wu
	cRs62PmP298L9jsDJpvMuOvzC8wOkrn3VzzIj2wD09PFL8wXeKzDXkyeTSjwKOo0RJEMW8Fr8fi
	HtFIXST8tZx1jI2S+VYc3fWNgbft6P8iOqJ9seo8rOM+zYAK4l0ihbR8nIyoW9zKcVQGml/FLvy
	zOls4g//pYsg9hFg3eb0xJ+3f3btLuR9MpRY41Pbqh+gq1CeDzYQTxo8u06XpFiq95P23tQ9PxW
	i5qY+ZPuYUYsVMnHuJCBQ/L+aQYatUai+M4CseyXLrAfzzn1G8K7DUm9tP8JKglrnyhjypQDadw
	sfBDc2PN4gUFHJoU5FLzYb/rF53YGXNQSPJd9gAeR+Tpx0Cma
X-Received: by 2002:a17:903:1a4e:b0:2ed:146c:cbbb with SMTP id d9443c01a7336-2f77210dd0bmr291478655ad.17.1798898770585;
        Sat, 02 Jan 2027 06:06:10 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:06:10 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 7/7] ARM: dts: broadcom: bcm47622: Add PMC
Date: Sat,  2 Jan 2027 22:04:02 +0800
Message-ID: <20270102140417.1204477-8-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_060611_686856_0DB389BD 
X-CRM114-Status: GOOD (  12.63  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BCM47622 has a PMC3 complex with the Power Management Bus.

Add it with its own specific data.

Acked-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 46 ++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..91e06d9ac6e2 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -3,8 +3,10 @@
  * Copyright 2022 Broadcom Ltd.
  */
 
+#include <dt-bindings/clock/brcm,bcm47622-pmb.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 
 / {
 	compatible = "brcm,bcm47622", "brcm,bcmbca";
@@ -95,6 +97,13 @@ hsspi_pll: hsspi-pll {
 			#clock-cells = <0>;
 			clock-frequency = <200000000>;
 		};
+
+		/* Crystal on the board */
+		refclk: clock-ref {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <50000000>;
+		};
 	};
 
 	psci {
@@ -120,6 +129,43 @@ gic: interrupt-controller@1000 {
 		};
 	};
 
+	/* PMC3 complex; the Power Management Bus is in Procmon */
+	system-controller@80300000 {
+		compatible = "brcm,bcm47622-pmc", "simple-mfd";
+		ranges = <0x0 0x80300000 0x21000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		bus@20100 {
+			compatible = "brcm,bcm47622-pmb";
+			reg = <0x20100 0x200>;
+
+			pmb_clk: clock-controller {
+				compatible = "brcm,bcm47622-pmb-clock";
+				clocks = <&refclk>;
+				clock-names = "ref";
+				#clock-cells = <1>;
+			};
+
+			pvtmon: hwmon {
+				compatible = "brcm,bcm47622-pmb-pvtmon";
+				clocks = <&pmb_clk BCM47622_CLK_PVTMON>;
+				resets = <&pmb_reset BCM47622_RESET_PVTMON>;
+				#thermal-sensor-cells = <0>;
+			};
+
+			pmb_power: power-controller {
+				compatible = "brcm,bcm47622-pmb-power";
+				#power-domain-cells = <1>;
+			};
+
+			pmb_reset: reset-controller {
+				compatible = "brcm,bcm47622-pmb-reset";
+				#reset-cells = <1>;
+			};
+		};
+	};
+
 	bus@ff800000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
-- 
2.98.0


