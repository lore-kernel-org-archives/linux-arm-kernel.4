Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C63D606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VYGP2Jhl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GB6IPjWd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IABlWUvDQvSpTHJJdJLzTIl9HD82GtgwXvsDiQ6AQvQ=; b=VYGP2JhlNAdVxU
	O9qPyjU18p4oYj8XHdlatjGb8bvui16mLVuxrtFxVSx79w4vleRLljeHCTo3tBNE/4gYjt5pLjWyU
	W0Hx1u72TkpL5i106reywYspeGzd61DJO6bRAKtJ/C41mAKwqxhQTzQy/5i2cX158H1ptr7GZmmqY
	NQOxN8fO7nqTHmpH1q6zFMfqd0qLaFXQyc/ou3anaL4LP6op5ePXF95SqLNCZ/lwzDCq6tLVL/qp6
	SUoI9GeOUR3TfitADj/XsVsxLJbaFaPF/SpEJlGP3Whrj/z5V9/FkoEtWrvwmgg52x2hJ1C4I3GeS
	3xHlN3BrCPSGYO2mTGHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAwr-0000000GlZv-2hbX;
	Thu, 17 Dec 2026 12:51:05 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAwl-0000000GlVQ-0hcO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:51:00 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso442371f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511857; x=1798116657; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IABlWUvDQvSpTHJJdJLzTIl9HD82GtgwXvsDiQ6AQvQ=;
        b=GB6IPjWdsjM9CRE1ytVRM9gQIwKe5HPqoWqpKzmvJm1AmrQCk83F7zpvAQNDy/fJkA
         5JVYTRagRmzOkqZECPXxWJKyZmRB6JdMDdsOoe2BC6Xbra7c7y03OZ/HqSB0X0gOhuW1
         yTn2f3fI0rETliuDcb5KszuKEtQlaqGJBHBZew4taMXwUiSlULvv9GOPvhejxTO9Asbi
         04cOvGmZSu5goEDdcJwDExdL14KVDnrNjNTe4QTDD9DcQISSnnzZ66wYBfmg7+NgG30e
         gk8Dvwa6/lZ+QfcH4Y/5t3JushVGnqZJEuHpQRGTPk+Wq+sdP7oqGWEsuAneRw1Z67xi
         Tv2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511857; x=1798116657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IABlWUvDQvSpTHJJdJLzTIl9HD82GtgwXvsDiQ6AQvQ=;
        b=gTfl1tjKf8U6J7MqeUhO1liD31fQvzOGEW8m+gZQ+m2CtuFjZnpbJsfCyf1xxYA1bI
         iQCRe5BqaM7ouP6n6qfQhTtQGCeXRHVV0n7YUW4pgIN+YTfFEqVdqwTt4Fs8P8REHF4L
         Rptu6LsZEOSLxH61u6t+dSaAieDMQcBS8nOqgJX4ZgxGN15IrKpPDLvAgYWmSYj64de6
         oxYgjWE+RKmno1QKOia6lf97GF7hdB04PNIm2NzX3px/kal5hFCFy7nA01dU3s7vwgf4
         kvdEJW3nixg/c+YYVkLbD+DKSntLRsqMxMYX0xtLoma9Ta1m0LKEqmbGC66GXiCGeoRg
         8BGQ==
X-Forwarded-Encrypted: i=1; AL+hErGSyaSf4Ryh4O3K2480FQBEcijOwn72ZALvRKJ6HirRd3bAKSRizk0uBEbMUyElNtsqSfJ2VEQSYg75gFtf9H04@lists.infradead.org
X-Gm-Message-State: AB4q+uHRPy+1SvINUWYr+w+SWLesNaQkJD808V1nYSmrrNAjlHmROAVM
	KJgvzupkARrGpk7WfcEoMo0FLRoCsrlSMlnfrWYG8NdyfoRMMCRRO32d
X-Gm-Gg: AZFdTZfaSc/gbr7D8WVSXyJOoI6mavX3NTfa+Q/xzmcB+E/f6A76GVukhWZiGOxroet
	4Hfb8HDNJg6bZ2sILRahJcz/FfizpBnvL6OyPe4Gsw+B4fr4Qi0Vx0HNjpeTUDfqCF2YXLY9nJ7
	wuL4nhZNIxdNYsDeQNCKc/UNZPq5gaX70przJBheX+QgKoFe5v/NO1Yczb1QqWxc1MdSDc4/C94
	eRIYa6CPwMo6M/RYquGoKfF6Axz/qOCykX3S74W1SumoqrWkiCBaqsYkOTo92HqhqLk67HX/Ivp
	qFzKNEXmy/op9NsAO86WGb3rsNLhKrMTON1KzugkJUYTuffPZUXF31IwZIwYfva3bix+CARm5Ym
	cqPGOmY5YRg0USUKYOCO3QJoKi3iCl/hX2oSy10TSkgTiU6H7e+sbgr0g6w/j356b88RqbPaI+c
	wpN58FVLnOp7ppOEKH6qk789+zVs+n9eYxzLMvGR4qXUa2nQm32PKpBAfzRGwvIfpDvbJ0wQTJd
	6zkBh/ZST+lvdgbJiazwGTgJBSs0aBa7rI0/iaNc3IWliHFuqQyO36S7v8w7cDCUwqRsqB2U0Lz
	I9OeeZXBcl+shFRFBzhijI74/JUJxy4qlIHnwnGvRP2jaqG4X8tGGXkc04Koz/2IdfDDkMM1lj+
	oZ2B4z2LL3wHKVdbNDx4wPbr5Dcrx6Q044CRqVKKAChTovclzLmR8sntnn43mkmUCf3mz3m/5jb
	OlQ3hYRL3fHgk=
X-Received: by 2002:a5d:5d12:0:b0:4cf:4a06:5d26 with SMTP id ffacd0b85a97d-4ec1da7db53mr3238692f8f.51.1797511857119;
        Thu, 17 Dec 2026 04:50:57 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:56 -0800 (PST)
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
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v7 03/19] dt-bindings: arm: fsl: Add Variscite i.MX6ULZ board variants
Date: Thu, 17 Dec 2026 13:49:59 +0100
Message-ID: <3e02fe723c9c88a6122e8c8a4bc95eb2fc2ac02f.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045059_255691_A7AC6272 
X-CRM114-Status: GOOD (  10.16  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Stefano Radaelli <stefano.r@variscite.com>

Document VAR-SOM-6UL configurations on the Concerto and Symphony
carriers and DART-6UL configurations on VAR-6ULCustomBoard with
i.MX6ULZ.

The compatibles identify the SoM storage, wireless and audio options
followed by the carrier, module and SoC compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - No changes.

v5->v6:
 - Collect Krzysztof Kozlowski's Reviewed-by.

v4->v5:
 - Put fsl,imx6ulz before the fsl,imx6ull fallback in the new Variscite
   entries. Leave the existing EVK and BSH compatible order unchanged.

v3->v4:
 - Split the board binding by SoC and add separate VAR-SOM-6UL and
   DART-6UL entries for i.MX6ULZ.
 - Drop the redundant -board suffix from new Concerto and Symphony
   compatibles and use sorted items/enum lists.

 .../devicetree/bindings/arm/fsl.yaml          | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index 6f3188726c68..f42f040ce584 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -948,6 +948,50 @@ properties:
           - const: fsl,imx6ull # This seems odd. Should be last?
           - const: fsl,imx6ulz
 
+      - description: i.MX6ULZ Variscite DART-6UL board variants
+        items:
+          - enum:
+              - variscite,dart-6ul-imx6ulz-emmc-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-wifi-iw61x-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-wifi-iw61x-6ulcustomboard
+          - const: variscite,dart-6ul-imx6ulz
+          - const: fsl,imx6ulz
+          - const: fsl,imx6ull
+
+      - description: i.MX6ULZ Variscite VAR-SOM-6UL board variants
+        items:
+          - enum:
+              - variscite,var-som-imx6ulz-emmc-sd-card-concerto
+              - variscite,var-som-imx6ulz-emmc-sd-card-symphony
+              - variscite,var-som-imx6ulz-emmc-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ulz-emmc-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-concerto
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-symphony
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ulz-emmc-wifi-iw61x-concerto
+              - variscite,var-som-imx6ulz-emmc-wifi-iw61x-symphony
+              - variscite,var-som-imx6ulz-nand-sd-card-concerto
+              - variscite,var-som-imx6ulz-nand-sd-card-symphony
+              - variscite,var-som-imx6ulz-nand-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ulz-nand-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-concerto
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-symphony
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ulz-nand-wifi-iw61x-concerto
+              - variscite,var-som-imx6ulz-nand-wifi-iw61x-symphony
+          - const: variscite,var-som-imx6ulz
+          - const: fsl,imx6ulz
+          - const: fsl,imx6ull
+
       - description: i.MX7S based Boards
         items:
           - enum:
-- 
2.47.3


