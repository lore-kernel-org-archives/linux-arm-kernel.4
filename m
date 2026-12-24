Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D7B606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 07:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XutRcVy5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHQY0wiY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=; b=XutRcVy5nnjkx+
	ji3oFSYbMFw2qzv51Ek1fsRUAs7I576QwJedE935unq9rQxi+iw/dlRypQq2qVXUfC07fxlwOhEUY
	j7ALny1QqLs/zRMd0D+stuKVLPypP/EZqXCNEtnlbBHulfbQArkS/DREr8OAMz8pmRI3QTVyyooWV
	en2MNsJDSTbCOPzkQ/W3Kz/86YkL7GTqNQh2/IEVjG8vuFKPVqbgR46hCf7sY+1QZRZiLhmjB/Szi
	trOymqVtVD7M+haPDRY6h8su/kVdBRp7KM96A1vWb+qNJH1Zly2JNSB8hDyz65/JSXxT8ZOLjYvQf
	8ckTbCAX1XwHhYHFaSUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdLb-0000000EcvQ-1PbH;
	Thu, 24 Dec 2026 07:34:47 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdLX-0000000EcsZ-2KuW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 07:34:44 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38af265f23cso5176676eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 23:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097683; x=1798702483; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
        b=xHQY0wiY/K3SS/CDtXtNaGW0zWfxIrjqBN6AxWt5ms1RvosIQ1GrMw4CEM8m9PV7ma
         EicT2mNIcprrwXfgErEdMCEGjerA9sznC7KkGYKz0tcE8DWVebHUR3dkCa9hBtAIk7je
         +Ea5ITmHcPzRZnLaHXw583vzarWJInXUW8MECpptlT159PnVyJiVcUfhcBr2SjMbb8D1
         daXjFeDZQD6CVDQIlvmtuZKRhkWSGnf/Lmc67FVySs5okJ1FDO+hTPmxACXqw7hVP0DP
         WD4nli5U2/owawDAZsL5CZJ2KVUuppPhEnyEbph0pBygvvJAuyKeHIP+bepEe23o2MKi
         6CiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097683; x=1798702483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
        b=kIxT5Z3vNWgsmf9bUEhtKj1m9YV+nkyo5i4JDKRhYTaRfElO5dpqnu//6C2KepIcy7
         xQ/K4LIy1ZLUHiCPRBk+ZL2aKgqHQ0tjYomtgn7nGnr2oIf6XK+ANHe1nwLOg7F9c6qy
         yLQlnEA2ua/3GbezyMRKZJRbKKAagxze4u5bYaeQNJS3EtFrF0Iu4YNiEYqSjz+QFiAn
         HZs2fVbNAsghDQv5r+CwKoeuYhDNlMYTrdtJGd0kHqHmEtZmtb0bmwy8WiRLVIxoIZEn
         aNFPTVHfX0gtrwL2bz0g6KnRxTU999Kk0B5pAf/YLMncO/rvdl5w3enJVfxRu6wDJin/
         yUBA==
X-Forwarded-Encrypted: i=1; AL+hErHYKTNii5nHe/HyYX+qfW4udnDJvtJwp8IkayJHID0FjfjFFVsS9AYtJMIt+T0NzwKR3r0Jop8/+G3aA1oOSRqm@lists.infradead.org
X-Gm-Message-State: AB4q+uHTepJv+XdQ+mCmBHnei6e5RHJ2CKQlX03a2Zz0QtlEI0i5tXsv
	ULOlHBAJQHMGMAa1gCrBIcTzyEB4/CSNJyFIn/IX2zXni8cOeZzpErNo
X-Gm-Gg: AZFdTZfPrCBFuoQqeVx+fhBCgZcHBwnRlG5obakV3IVA73SCmyjFmrD1ml0lQx1HfzZ
	cf+lPeoPUeTBvl+Ucst9kzlvEEkngA8AhW46NSeKLO+te55A/dRIAQ9v4cvuhSFwhJA2JND86an
	gL2IOanJnEIrJIBMVdqPzVBf8XI5srARJgqkf33CR9mmKJ7FQ0wG/tc7BAMHDn1AQBJBPhsakCV
	al89BOQKiby582/4qwVehuLnqeNbcgrGYroxQqJSC+RqDcOmKbd+Fi+fvQgQjexI8nBIUoJRyXx
	ON07SPIC2E9gN9kxPzdYV/5cJuK0ptUnXSY37/8FEifyvnULNnSdOGeGlr/q1fpf3m1f0fCnV/b
	820MfWVa1CtOGnv31A4r2DSQY3NUtjEBi332fMHHsH+2Y+GKcjgQiAm5Klm07OjTiSD8cjg4h42
	t815YWd7dZn1b+6DdB03/kHo/Mj/kbC8QlN4jfwpkUx6hDqlDNxVSpxpYLpwdywjIQjj3xOmAWs
	XVZnCXvY+6dQT6PGWiYrTJlJdSTKy6yv5LpGOYAczN/E+pf+hcnHwGVSLVLKzDNX7if/hGvP+oB
	v3g+PMxCXi9l2Ktkkyvbd5rR+mGSnOyEKjPKc1lpdba5rJAYL9kVkDA9d+/dS49cQEiJ7RGHIDc
	7pxk4M0nHEp7Az/OdwIdinYQuUjY4XyCNGL5wljeMT9V9QQn1C2kThq2sxrXdMEUyAdr/KVU6NK
	CD/nj++xdL3OQ=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr10542063eec.7.1798097682859;
        Wed, 23 Dec 2026 23:34:42 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:42 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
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
Subject: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
Date: Thu, 24 Dec 2026 15:32:59 +0800
Message-ID: <20261224073316.285601-8-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_233443_601072_0B16CB43 
X-CRM114-Status: GOOD (  11.73  )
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

The BCM47622 has a PMC3 complex with the Power Management Bus.

Add it with its own specific data.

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
2.53.0


