Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B761E606A6B8
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JrPYUxPs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8Eyk3es
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kG9UU2qJzV39ggM409zr40OuIDU7fgxO8sjfxbrE4Lk=; b=JrPYUxPs9HA3XY
	g98CShmLghOb+KnGJb0S05NZNS74/qWjpZ23QZdq+PuYqzmVxWmbJOBJZ9T0GIy5bO0xeXfLzYiXz
	nuPmagcSS3e8MrMpSD2Wv5Nz5Jymu5ioREZctZVvSpFt2e9wKcUN9wnJVWdHAVRUdZ37jSY0ydW1K
	2tiSBuaHI+5neaMOuW0tCOFJb0YxhAdmumIdgriVon02D90lXCVbooWHp5dORiM5W0FeprtopO/Yb
	Z0Iqk7xp+d6/jEbbD1Br/YlHjXsVK+Gcd5jZXMz7hspjA/TyCYeX4yAxI+slOemWYCGmGHudtCu5R
	HEW9d48wdLqbOg0z8CkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadPd-00000006spH-0kYj;
	Mon, 07 Dec 2026 18:26:09 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadPa-00000006snN-2G0Z
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:26:07 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4c84abcb549so3084112f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667963; x=1797272763; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kG9UU2qJzV39ggM409zr40OuIDU7fgxO8sjfxbrE4Lk=;
        b=K8Eyk3eslt4kgJ8ZYv9PB3v+QBoyiw7pmve1v5ji0y+KAS5o4zaakZPye9Oj2OecDG
         yhk+msotI4SriptQ33FYjQu8GKiDlPKI0sIdWJcyPVmDVi200XQ23BCCw8BlmroUKIq1
         xEym4gskJyFk4qag31nadHOYoMar4jsjZkMk74E0Z5bpYn/Sw+xeuJmd+gmA95QMarDG
         zMGQLYYV8CJs7nnupfbHJWn+RWVbN3aVCM24L3yKydnTEm8gVzx86tu74jy4z7WnoNx1
         Akiwo9AQclQNmTm5R8RWmLY9bLBA1hotKHlvDa7x0uXCwwa7vwBTsavyOV4ZApboAkMv
         49Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667963; x=1797272763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kG9UU2qJzV39ggM409zr40OuIDU7fgxO8sjfxbrE4Lk=;
        b=CxNdXUUdFy85gjXVsho+ldawtvqivB0r3ejp9BbsH25DHHEj7zdxEfCBM2ugTO7B5x
         BQcZ8Oj1LB3AhGwl1MtONaEwx2nIbkpKLOymDjPOdTUzdSL4ooaMj1DoaJbRWep8FhaR
         Cmr3I/CFKO2u9XQ1xEPtQNbz0lHw37YWWZfi99pnOzDOTQ9lhlx1h1pIJoSMwGvMKhOA
         GZEcSSpbtsiJI+iGmqjLvhgl0L/5o95rFukWkEjYpslO7TbxMm4V8giJ+AlzotU+OoV7
         rI8yQdf6nQX+wVDW99GLXNveL83+YNtAdQBTrdlvP7EEscTkrVhBTjSk4ZZQ7byFDVx0
         vcjg==
X-Forwarded-Encrypted: i=1; AL+hErH2QtaOzsacWD1k/jCzCo8EflurXE/1vAY+vcGDFcQj6YFkZpvxzkU8cRgyfQAt6n7qxRuqpROub6f0TvTBNcTM@lists.infradead.org
X-Gm-Message-State: AB4q+uFXqPUmK2Nn/6BMpFVAG1NJT0rZ6I+d+ILzUhQUlGY4H5/gLVUk
	gJBD/3RYMkw83zrgHsejv+nnEb/h2ejmMF38LjoXNN6QlblBQCUXGy4U
X-Gm-Gg: AZFdTZepyR6+nN47CixzriklfGoyx8s8v22t7YAHnUYY2io6eu13/KHf0m7jc2pAkBY
	sokSwhRatpHwBj/wi5T4fYjDQryf1Tml+waiDw7k/G6A34vlFezZu6E0B9+RJOWw3L2bDuZreqv
	1G4dUoki94APSuMxcCf67LzJCEKpARBn/6GUPSRQKzK60BE8Rfvj7I3/rfjWVZbagC5gyfCiIyJ
	cGZTDpR1Zn/jtJRx6HHBzlsoJdnMltW/tOz5UjK1yZPbDVt3VOUD29QgSSIKRXZB8OzB70uDnxM
	wioQ9nID6w2+XWtVbYIK4g8XS1v1xs8PwDBeNNRK5YcK97apgANXXFNsvZaqwPo3UPbHsOaREeO
	Z13hmML6wCPT6ol14tE2iPt+NQla7zDo158oG6WvMr65xhRKTY9Btk3jrRseSZAZap6aNqqWyps
	SoscnH8wN0LlwBxRFhedilSxmTgJliLOeMpL/B4+jrl7H4vL3/WbdJCK95C30HSQp4ZXAUnm9nU
	iPPsTqk8RZMr1xDPs4KtMVj7jfKLRZaMitF6idx1hZq1wSolW7Fg3hM26fB3HKVvJuWGSXWt7Xs
	uTjy06oB7Vg94aFCFftHX8PlERoHpj01GD5otUMQqDd/q44xiXND2jiV5Nsq/dItoKlsVsLx51j
	DZSHl2jQXZ+vX4x0U7Oy3xPQxH2XBXFq3m/wS0C0tlIMJLfxz95dWkcc=
X-Received: by 2002:a5d:5f93:0:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4d1e9562c24mr24193431f8f.27.1796667962529;
        Mon, 07 Dec 2026 10:26:02 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:02 -0800 (PST)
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
	Shawn Guo <shawnguo@kernel.org>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 01/13] dt-bindings: arm: fsl: Add Variscite i.MX6UL board variants
Date: Mon,  7 Dec 2026 19:25:44 +0100
Message-ID: <44d5042ddbb7fe51697c76aa21406d5a4af67309.1796660600.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_102606_617459_FE8DA498 
X-CRM114-Status: GOOD (  10.99  )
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

Document new VAR-SOM-6UL configurations on the already supported
Concerto carrier while retaining its legacy compatible. Add
VAR-SOM-6UL variants on Symphony and DART-6UL variants on
VAR-6ULCustomBoard.

The new compatibles identify the SoM storage, wireless and audio
options followed by the carrier, module and SoC compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - 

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
index 041067c6a0bb..6683116c9402 100644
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


