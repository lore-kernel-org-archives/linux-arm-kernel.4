Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA10D60A262C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LjKNR6Qh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dz8rPkAa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qZKfx/ecasK35BYmXBg09DA0Ip8tK+2OLXhLT51BQGY=; b=LjKNR6QhKfPdCk
	d1pcmEIBRjvVvv1WRyHJwoFSPZjx5vML4ncIuV3UdKuU5gVl849lrOI1SJsk/xbYecoJLmWKZWiFG
	Avxo5VJZAih25RTAW0PCrQ20yeLJca4Lj36Ev93EcVnPc+xCMHWu9d1Sv+fsJpQ14p16P378OD9AE
	2EkB+akQmLjkeMZgxUTsh5mojTwKVJr++FOHVsy9ip2KRDyJONHfQ7bKnIPaHW8V7nQLfp5+Cg5ik
	A8DiwbvhsJbln4+eWl6r2J59GvsMAKeJtod6TqpQM0//1xoYFesi3Ih/aFTJIF+Nah6tCh7A1Q/d7
	sIQg/Da6Bsls0podQRNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadPk-00000006su6-3iKd;
	Mon, 07 Dec 2026 18:26:16 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadPd-00000006so5-0jJI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:26:11 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so613995e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667966; x=1797272766; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qZKfx/ecasK35BYmXBg09DA0Ip8tK+2OLXhLT51BQGY=;
        b=Dz8rPkAagkGpSTn1TLjjlgISGyZXAa+Ifjcx5KS0w2GikburPyPBga6MGbuTzsoMKP
         +ulLydNAhW0KN+PKp3UoZHHTBTb6Lv5I9snHO58DH5bHxMR2YnZB5T6U/mJzHlxMSnp6
         A04ZLn0YE2NSiYyetKSRtOAYcb7EThjz8wj1eLUGefTswerBZ8SkIlBAjwenhkwHQdMb
         VM4X1cZwrhz1As/KCFWsYklUK1q7uANTJXFfUwq5Cbm5z4Mv4ThvP/PWFXMFRSMVEKTI
         uY3sRCo7XRyfJNP3Jt9Owm3JgxlaGh2hktFF+NCsq3pcx5tWEeGV3t8RRrWSnILGjldR
         +eJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667966; x=1797272766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qZKfx/ecasK35BYmXBg09DA0Ip8tK+2OLXhLT51BQGY=;
        b=YAePr7p4p9N/8uGLutBwwkcLrN25RokcHf9sFOJHRrYwGpq8QR4dD3Wb9/RmdpY5oK
         rv+aVHmPWV9N3iU/2dB48cAU89ia3mxj1zjKYzLzYL2KL7d9bjJaVcPY21ApNA2SaE3g
         L9pnXuvHzAgq0tyjGUQFM3Dzzafz+dWoMY3xZNP1jJNfSFKut88F7AASlz93OcXmnTQp
         ne9P8X411KIpdHm3aI/GAD4ygoxaVNJuH/ipFpQweJVUacEvFrSJtxht5fLNz/ZXKfNl
         Lbwj4usTYSrqNaZbk3uMcTN+iC6Py0iE+yKkWS6AAmpVaF4h99cLZ1lVfL7bl/ErApc1
         MkBw==
X-Forwarded-Encrypted: i=1; AL+hErFusU/ci60WgtRsp9QVrVoyDqzxL8yzbFGnXWKjdAiwsVWqLVRiyKNoEAKnAjRKI1keFrXuK2W8Bb1jHEtm9nAU@lists.infradead.org
X-Gm-Message-State: APuU4Z8OCktBeC6rCa6RSpjKDpzjR7jpgICcM5xNVeuQ3opOTZAfAY6x
	dUQVortg84adzXSbwVIKeUtiUSs5H0CAQZdvsYDLP+47kzih6wlRZqJ6
X-Gm-Gg: AZFdTZegsnDeVix5xzcpyJEDAAjt2TdhpnpyYpEYZno7aM1FMEFd3koSzyCw3J6SYIe
	5OZQM50wo6xcDsmlK7HNLHdejdpIl0xIsL76PABve+dqMiG+3pp0RWpVgPA2b43onESlyzuwQF+
	kwvRFAcraOUoayfLLtpxPDSU4EkouNOMJPPMQrHs6ncalfnS4qdrqSfihIZqdvdEnHBBamu5o8q
	OkGBP40+BomWXFgBVZ6wm7pFGQ2g/1s2+ecl0uiCdHVv7IM1uledY2mcPhMVFsfzHUtdGSgAeDp
	25sgsVRH6qCsDAfsAA9CrDQCGb9DcPyWsO8ohvPjTZvt3Hu/ApriV3MqHqjoft18XjMelmlaNJf
	4F6deUxTtiNbHevFdi9t7cJk/1qTNeUuE6s56nxYDck43MHYfLvTolw2eulAswY6Z+BibaM2pbr
	eWQ/AnoFRg7+ljcVcpBjky0w+T9XAWPcjzVlOiZnzzVKSltrBP83moyuyGrmU/C6B16RPRZ4h7T
	mY7t5Tt+kcNYPpUoudlQXY3p84iVGE0tgTNHsxS26dzMPznqCOp7E9+i3x9AeuqULDcDYE0PtkD
	hN+4RVeBWfw4rLDhYrVwRvjjpvyTfYMGXZbi2a9a2UqIhF0xcn/mcSbBd+fSaRwmERBL15gG0Ip
	BUtx9Sjx4Xd+7xIPTUFPRkxEKjzTa2tadfl93ieRnpnVHzC6BUBP6GXA=
X-Received: by 2002:a05:600c:a010:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bc06ba0fbcmr7520975e9.4.1796667965796;
        Mon, 07 Dec 2026 10:26:05 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:05 -0800 (PST)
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
Subject: [PATCH v6 03/13] dt-bindings: arm: fsl: Add Variscite i.MX6ULZ board variants
Date: Mon,  7 Dec 2026 19:25:46 +0100
Message-ID: <63ce917fc3744ef3a7c60379d323ac241dea6acc.1796660600.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_102609_273424_34D67035 
X-CRM114-Status: GOOD (  10.93  )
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

Document VAR-SOM-6UL configurations on the Concerto and Symphony
carriers and DART-6UL configurations on VAR-6ULCustomBoard with
i.MX6ULZ.

The compatibles identify the SoM storage, wireless and audio options
followed by the carrier, module and SoC compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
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
index 526e45ceaf5f..36ba1e71cd19 100644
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


