Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5AE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 13:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ijkDryFy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LcL8kcj5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=67MQNLiWp4KvcyW6bkvAH83JSChJkQDbTW87uolc65Q=; b=ijkDryFyUTXHoQ
	BavzkRlX+bz+qK3wSNJyQL6WKxj8ymTuRqWXtYYj02Kphy125FbJeR4H1CKQKK4AkWowjxpiLWEMw
	xFVyOCz02zNoVyGLQZlsVChY7eQRNs0PKmVhOQdBAaX2rVZY8sYZdkT9b88THwUKqe+yAFNdH7ARN
	pQolby1ukAFy9KFJC2fupSwJ90eRZDmcSKBenCxSAvYEjS69++KTp8bWfqcv6Puc8+cKbQ/atnPhT
	xm5YIT/KSR8oyyamGNE0AtfnvjRoTphBvB7YsFTUKBryAdYJ48vxBc5Uc3pCLLa7SRCUeOE9AjSz8
	4pSEPiS5FE0x7d64fRaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAwr-0000000GlZV-1may;
	Thu, 17 Dec 2026 12:51:05 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAwj-0000000GlUs-2lBO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:51:00 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso6576975e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511855; x=1798116655; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67MQNLiWp4KvcyW6bkvAH83JSChJkQDbTW87uolc65Q=;
        b=LcL8kcj5n6+fuQRPk43l8hSSYLXUXzkLzgrmBt49hNTsgcQBtR1wkReNtBxtCgrQrx
         wjMWj8XIKOk4ewrebxruG7LiaitVl7g+5DdK+9hoRLl+Vb2PzWYn92IlTLegQA9Qr2wq
         MKnGMWE8fMWGo15ip0V+qOJkc6o7DAKsKZDNiVdmjl3LksLM0j8Y7qrX1MkNwQj9u1Qf
         DKPhKe92JaceJ1URT2dwvU8myb0HfV+zUICQI36aaQKUYlsUO6e7RRYtsb9p6N7I3iEF
         52dulKois+7/g/oLlayRIOCgnh7c6lFNcutO0iQoJLDFTQD0ABVtwdW9hC3UUZl37MBD
         9z2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511855; x=1798116655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67MQNLiWp4KvcyW6bkvAH83JSChJkQDbTW87uolc65Q=;
        b=E/s/lPdQBpJVfptXyxXGKm3d/gpgE/W6XdZcsheUD13x6FvsqVz67/yrBRpQT9wgiv
         cFKwIXSa5vWmCu2YfHBP+k9tmaNzkT/Zqlt8xrxsnf3Vb8orcrIKRkqxZNE5TU29upgX
         5SYD49Hokovlw7zk63eyNXapxr051epjXfedb7qDxjdhZGXDKN5Cir6WgSgudTAMtDeh
         r9r3Q+u817a4KzrhVUN7S/hpJFc2tG5NZOYQFoHvcMYhOwVxrnoYm2iQ094ViM305yUW
         vyY8umwVqANst0YBpdty0VwhqHH1FfVFkAcy/nLu/E8H/DFO/wz84fsK6XWvvPD3pm+v
         PCkw==
X-Forwarded-Encrypted: i=1; AL+hErH5lOtjKjmSjC5tVdBDdPFS3zyDpTAP4PO/G64sF65dAaZl6pLjKtvt/xIfyN5F9Z6YCf9YUK3zrT9/3gJ0ux5V@lists.infradead.org
X-Gm-Message-State: AB4q+uGUDCgQSo1RuzxcCM92XeGcB71jW9Iz+X+fUon9b5kVe0OgPW4B
	yLrHZV2YNFI4LLf2XGuokojCRv/u4OeJ/EA9PKg3a/mDfD3SiDRG4DyO
X-Gm-Gg: AZFdTZejDB3TfgW2cnAmQWLHIUjy8DlFiT376G+Y4IUlwzhL1FNbaWSQjuLBj7+Lnm8
	x+raQl72zRFQWrDT26nCeZn3fTUEUQbK6Zqczf7y0TeZP159SUUEHm7LkY21f8N9CahlzQYu+RH
	hQAz08afdgO5sjA9lcnSChcXYQXAPn/9HhHJGT5GQFF+BGbU50fofivv7wu4dv7SLwRz7SHSn05
	dorT6kO76UX7+uLu/8a+WFCM6O6zQ8YSEe0LyUf1CFDNWthpMX32QhO6o7RB/u2OgVZptFFagPS
	2riBwx05+0aWB4qqCEnfC57ibTwDmWyqgYpa2F/u+Ou0G8Vxs0Dv+423clu3niP3AtRAOu043Gy
	2cGLf4enfkWU7IMzP9/B3VJj95WobjkoFEq/M3hLLWZwuxSSoa0ou+0scEdJGRuHa6oOR0BpoII
	5+2BjHDZd6f2OhnAR4UFiX4mlVsvOFcZiwsYmpZ6HZ5ZvaGAw3tU2i4lrwwNqrlo1oGvNoXN0JN
	yQ7JtM1ZYBilNfAAn5mhen8jG2Ie+h6MeiMGbeX0kKiWI3PyA5ilUrdBHbjbzWsdnBCOMU8mRR3
	bU7NBu3AoL8uKE31isa6HHHGCZSWp2EVwzMUMvhb1c87bSQeZo9202nfzsaeh6SwnzNRpwYsGKH
	BFl1D2/uFVVgqjSLrEKC5E2gLWlunEztDNbUO0/usYvalqdX05cPwZG0hzDq35SAknHhmmIf53U
	f2Kbnr+nLoyvIIfefp0WjLQ0z53b07G+7i
X-Received: by 2002:a05:600c:3509:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bd9e0cea12mr32785465e9.20.1797511855380;
        Thu, 17 Dec 2026 04:50:55 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:54 -0800 (PST)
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
Subject: [PATCH v7 02/19] dt-bindings: arm: fsl: Add Variscite i.MX6ULL board variants
Date: Thu, 17 Dec 2026 13:49:58 +0100
Message-ID: <4915ef0e2d4ab47ab68563481013fa99e3549d51.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045057_741518_0FC00897 
X-CRM114-Status: GOOD (  10.14  )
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
index 5ffda38d7dee..6f3188726c68 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -837,9 +837,46 @@ properties:
           - const: phytec,imx6ull-pcl063        # PHYTEC phyCORE-i.MX 6ULL
           - const: fsl,imx6ull
 
+      - description: i.MX6ULL Variscite DART-6UL board variants
+        items:
+          - enum:
+              - variscite,dart-6ul-imx6ull-emmc-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-wifi-iw61x-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-wifi-iw61x-6ulcustomboard
+          - const: variscite,dart-6ul-imx6ull
+          - const: fsl,imx6ull
+
       - description: i.MX6ULL Variscite VAR-SOM-6UL Boards
         items:
-          - const: variscite,mx6ullconcerto  # Variscite VAR-SOM-6UL dev kit board
+          - enum:
+              - variscite,mx6ullconcerto  # Variscite VAR-SOM-6UL dev kit board
+              - variscite,var-som-imx6ull-emmc-sd-card-concerto
+              - variscite,var-som-imx6ull-emmc-sd-card-symphony
+              - variscite,var-som-imx6ull-emmc-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ull-emmc-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-concerto
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-symphony
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ull-emmc-wifi-iw61x-concerto
+              - variscite,var-som-imx6ull-emmc-wifi-iw61x-symphony
+              - variscite,var-som-imx6ull-nand-sd-card-concerto
+              - variscite,var-som-imx6ull-nand-sd-card-symphony
+              - variscite,var-som-imx6ull-nand-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ull-nand-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ull-nand-wifi-brcm-concerto
+              - variscite,var-som-imx6ull-nand-wifi-brcm-symphony
+              - variscite,var-som-imx6ull-nand-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ull-nand-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ull-nand-wifi-iw61x-concerto
+              - variscite,var-som-imx6ull-nand-wifi-iw61x-symphony
           - const: variscite,var-som-imx6ull # Variscite VAR-SOM-6UL SoM (6ULL variant)
           - const: fsl,imx6ull
 
-- 
2.47.3


