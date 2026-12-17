Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F347606A69B
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F14F9dQp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K25XmP5J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FmOWWoEPPebde2oiE81/4cABrxFvUjwQe/fCqsy0t2k=; b=F14F9dQpZ9e21F
	R8JSuE9RhnjgQarpWYwlJYFnP4bXV0Z52VsttsovrdU7khnynhoKm8T7rTACXBJRqnUA1Vv+3EU6+
	kTgbZ+I8wsoiq08xEubDloTekwRNAvWV6wZhyz9INFoWUjobIhn9dz33Cg2GRqWqSqr/1I6NjEwIL
	m8yZY013WQzq/ee9d33KQMpwElKR+yU6ECtjokfV7uY1nG/Y19mvJI0QmT1dArORFZM3Yy6xwZniB
	ReY0M+aQ8qaHbT72Kvr6vozyFJsmpZUUrHXkaMst+924EB+6h5Fe1k9X6xgJtiWPeK/NhI5Zkngql
	/Gx4cWZwt3D/SxKahOkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAwr-0000000GlZJ-1ImU;
	Thu, 17 Dec 2026 12:51:05 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAwh-0000000GlU2-3Hbh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:50:57 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so447422f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511854; x=1798116654; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FmOWWoEPPebde2oiE81/4cABrxFvUjwQe/fCqsy0t2k=;
        b=K25XmP5JCMzThkoq6DWeV9cK0mwpZ/perJgCLNaKcL+VCAeP9aLAovHkNr3OhU9W6v
         qDz8Fgz1KT/uU1bToEIgLVcenfNe9clhwyuc3AE1kluZtNvLz0xRtMCiq2abiMJ9OHj+
         VrTofsnVKr90bla3MtWdhFvNkkNOFlBwCU9Q7X+DZl5euCw6e37MxoY3QSx41vHR4lC3
         T4Z1UvaheqBDvCHvNe1gV5Vm8YbfcKl14u7V4gese056M8DcBO8VtrJFp3DOpvi1uIYG
         Lgq608LcumkoKXAh4DDa4lGFqqAkL4ta4NqwJdUBPBmiNw6/FKIlD7BRDHoQih19lHao
         wDQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511854; x=1798116654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FmOWWoEPPebde2oiE81/4cABrxFvUjwQe/fCqsy0t2k=;
        b=KxlpNuRWXM0NUSuLw+kJnXonMAWEwOBm/cRGwu0Y7k77An1gf8DvTwug6Psq97/mJ9
         0DlTtP++Av59scneolcRLmxiIjuyvcbNTgcK+BtxLF6sDZAqqZ+5aMSGAhUGGkW+kHka
         58Y3eWdRluXLDtOcepQynhY/Tbpgb9d0U6nzp9i8oUIs5QsWoYAu3L5Qol+o8EaDruny
         kdM4tRFE8NhbNzzhhlDZAIrg935UI92TK3nD7aq2ps8QwFr55i2w6ZmGOCJn+V6AyfMz
         jhw4T/LwbX/JBbJiTxk1omdzL6FZDUdQyodb6gEZO4yvmqTq5lw0JZTZmaGWtgUNd0nU
         qecg==
X-Forwarded-Encrypted: i=1; AL+hErFFtMF0RQ8HcI3NozSea6pl55WlXUtENfU3RAbOpvE4kvu4sIdlDLtFsV5GdsGl/p7442psbEuNelnzbOv7Ilwi@lists.infradead.org
X-Gm-Message-State: AB4q+uGhA53IqUX/qWp4YYuEUNLfukG9V8aoZoiRknUOMxkgTMaXbd3C
	ZoNf2OxEgGNA9Jl1H+eazwecac6f8/CoMEHY+f2fEcXfbEkdvTuMIbd9
X-Gm-Gg: AZFdTZf/iMuMQFkAqdlNAbdU5+rzaoByIxyn70tjOuN3U9NzwrtwqqXLE91ydwEdzn4
	sTuFptRmq/JvDjhRR6DJ+Brp35pwXJ/3oPA4cFBo33SzYZWu1fZl1LK9JZn75iyJ2Puq1D9eN+Z
	qs8pOL6AKc9LJeTmKuy6nWKaDKNOrg9R1cEKGKINuLJ50yysOIsSdQ4UYS9faw2o8/54Alv+hT8
	Sgm4mkpJiXXbmDp911VQTqtLeiEBEfFR/zI8nG/FDq9h01hQp0Kz7OUQPsMeeGCfIoBq235nx05
	R4U+w/C2XGI0q/Ye20kNFTNhyfJqZBV08bnaL3Vsf109zg5zhKnBzGqta2QdRaU+LwuXN6Aq73B
	2wru2PX6fgNbj9+7ZMO1GyEQBpt/Jtkyi0YllmtUobJf49BYGOMBqOQkWlDPKJONgy2mxtd3BeN
	TvOcLACaRNIF8CsLEBSEG4+LD8TtDxCwoDRVoCXx/dgIkfmBiAURtcZa74GZ17Qwme35cbkCZqK
	zDZzHVLcUC8EA8UmDdelojvlVHapqFB2qVKStHs95C5LnW5RPs/RsnWdm1i1nMpOUT4Al1cgokG
	SHmr6n7xystgFBizM41Q0uQ24Gg0NJo70XCP++HGk5G4PC3A9kQPoDdhaip1EV+TRDGzjRIBMrJ
	PLv5Wpqako3Xacu7TIgbzQHcPvdwGzNYIJIRQfoYgvuaBqGqkXh9mgVLs8W+3TvhJZO6V3emf3k
	DLfFdlR7zsUJdY
X-Received: by 2002:a05:6000:220f:b0:48a:f404:695e with SMTP id ffacd0b85a97d-4ec1f76f553mr4002240f8f.50.1797511853726;
        Thu, 17 Dec 2026 04:50:53 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:53 -0800 (PST)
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
Subject: [PATCH v7 01/19] dt-bindings: arm: fsl: Add Variscite i.MX6UL board variants
Date: Thu, 17 Dec 2026 13:49:57 +0100
Message-ID: <41209b032eb52fed57718c4817e96baafaf709af.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045055_849835_D649592A 
X-CRM114-Status: GOOD (  10.13  )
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

Document new VAR-SOM-6UL configurations on the already supported
Concerto carrier while retaining its legacy compatible. Add
VAR-SOM-6UL variants on Symphony and DART-6UL variants on
VAR-6ULCustomBoard.

The new compatibles identify the SoM storage, wireless and audio
options followed by the carrier, module and SoC compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - No changes.

v4->v5:
 - Collect Krzysztof Kozlowski's Reviewed-by; no binding changes.

v3->v4:
 - Split the board binding by SoC, extend the existing VAR-SOM-6UL
   entry with new Concerto and Symphony variants, and add DART-6UL.
 - Drop the redundant -board suffix from the new carrier compatibles
   and use sorted items/enum lists.

 .../devicetree/bindings/arm/fsl.yaml          | 39 ++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index ec0ef6d1f772..5ffda38d7dee 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -691,9 +691,46 @@ properties:
           - const: phytec,imx6ul-pcl063   # PHYTEC phyCORE-i.MX 6UL
           - const: fsl,imx6ul
 
+      - description: i.MX6UL Variscite DART-6UL board variants
+        items:
+          - enum:
+              - variscite,dart-6ul-imx6ul-emmc-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-emmc-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-emmc-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-emmc-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-emmc-wifi-iw61x-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-wifi-iw61x-6ulcustomboard
+          - const: variscite,dart-6ul-imx6ul
+          - const: fsl,imx6ul
+
       - description: i.MX6UL Variscite VAR-SOM-6UL Boards
         items:
-          - const: variscite,mx6ulconcerto
+          - enum:
+              - variscite,mx6ulconcerto
+              - variscite,var-som-imx6ul-emmc-sd-card-concerto
+              - variscite,var-som-imx6ul-emmc-sd-card-symphony
+              - variscite,var-som-imx6ul-emmc-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ul-emmc-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ul-emmc-wifi-brcm-concerto
+              - variscite,var-som-imx6ul-emmc-wifi-brcm-symphony
+              - variscite,var-som-imx6ul-emmc-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ul-emmc-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ul-emmc-wifi-iw61x-concerto
+              - variscite,var-som-imx6ul-emmc-wifi-iw61x-symphony
+              - variscite,var-som-imx6ul-nand-sd-card-concerto
+              - variscite,var-som-imx6ul-nand-sd-card-symphony
+              - variscite,var-som-imx6ul-nand-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ul-nand-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ul-nand-wifi-brcm-concerto
+              - variscite,var-som-imx6ul-nand-wifi-brcm-symphony
+              - variscite,var-som-imx6ul-nand-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ul-nand-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ul-nand-wifi-iw61x-concerto
+              - variscite,var-som-imx6ul-nand-wifi-iw61x-symphony
           - const: variscite,var-som-imx6ul
           - const: fsl,imx6ul
 
-- 
2.47.3


