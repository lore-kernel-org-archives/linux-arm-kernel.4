Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E81560A2637
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BRGLiMY0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6LdGvRR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PnHqgX8K8uQ/DGbJ97JZEPbR+napb/0nX64A5JOBNeI=; b=BRGLiMY08dNpSG
	CfAa2kAoJn12YsL0oiRpFV8RPRgeyI1F0QbUZSLlHx9/sR/o4UcLeOLlUKsqwJ7zj1UYZclQ3rTyh
	/1b7Sxe140y4asy/Xw2cD1uHMLODraf9anBTMcvDQacvyYgXxl+2inEM/qoyP4squbE1gPxxZOD44
	2SO4fijRJ2Otq95xCzctsEuGNCDB0EfDPgDmJyOIVx413+TOwX4n825QAid2yImGb1Bgp7wsFg0l0
	cUZgBUWl4gMEn6UIQyhrCieIcAkf+rvHnYKiJcy/btuyI+qp4a8gKcGeyqS4m0QqllXmy36mvCeYe
	OY34Y7SY5+KDIjE75xHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadPk-00000006stc-1OVZ;
	Mon, 07 Dec 2026 18:26:16 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadPb-00000006snO-0aFJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:26:08 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so2520986f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667964; x=1797272764; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PnHqgX8K8uQ/DGbJ97JZEPbR+napb/0nX64A5JOBNeI=;
        b=q6LdGvRR5GajdP+9FFXyGF+CKLgZSd4NukRNPcfSqVNgoBJhjG8Yk865u+w6iIX6G1
         NV/nLc8IdNPVIoWFfEcMptbiflCjnHdPPRELQNnjtGIgUzJSw5tBZCpv8i+xYQZ8Zenz
         4415Mi93vyMegSoutijuBR+JALT42iyNnyHdv5Wg80c0CBOkYppMowYZ6nqoNMmZJEAP
         Eil6mLEgxEOSr+UlkJKRKgZ3Xtcy3NYP19JM4mavvNy1IrZxYixZuiv4RZAj/CB/x15K
         yHC+VhdkO98L6Bkvhg/GFWMvIdjaSzIluHuPZbuhSV16S9KtLl6MdJKFLZShO5Su+E5H
         nfJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667964; x=1797272764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PnHqgX8K8uQ/DGbJ97JZEPbR+napb/0nX64A5JOBNeI=;
        b=W/rgflFzlFs4BBKSd+p5iHeQivBHMb63p1DSKNK+d9r1dYGCYeF/5938aGAz0XUWG7
         lSzINTXQssp0B3REY91UPGNTjVgF/OWEioQQruNiahbj4SMVHacPV96vxCIvpHfA9T4w
         h61APNCfsSaxCiEe38suQhzAVufoFWVZ6/9la7l6Gd5i++q5jZIEddMzM3oElvKRBZU8
         YshJEVLJ0O3q0oOSDi/XxIhWjZzGGVNT+t6KrE33Z4u+egzOuD7KSZT4lpYES2xzkNG8
         Jlb6Zx0M36Ky1CArU0ZLew7Rw6GuNd+ZpAqvGAazz918Ctfkz8cjCgtSTd+8g0kor/c5
         bvPA==
X-Forwarded-Encrypted: i=1; AL+hErGd2ZN3kE8Mnd9RLapgGNbyJ4+O8cDyu5PYUXr1L+TS0/TvS1v2UbvBMtZ4CaHJAjptN6l0uk3+mf7snZ1/ccOw@lists.infradead.org
X-Gm-Message-State: AB4q+uEJtxkyxt1PDq/b4RDiyNyMIMTl6UCXgM+yl5m+PyMPmAKMZB20
	0+LiaVFBgUSGeedOLf+diBkfAq/s7WBWIpEHrsTx/RxMxGwMZAW8shTf
X-Gm-Gg: AZFdTZeA8lP56fmY4E+7gQfbHwpSl/GGuIOHtVR/XKgwj0KUwtn3MN+4atITS1U1jkH
	jfQJtO4pHS8BgndE/7LFeZiukWkg9wGe4x3xEuJHC5RqdiXRote/qPntVYdnPlMTQEPG1viN4Sr
	9wIoMxORaqJDQ2oFT1VrfMdSX7ebLfDFspw4OP7WtUbWUGCtOulLjaDzgkHgDrsZP0R0XLfw/Rp
	H8NTHbVhjdSYFvlcR+9C5k6uBVRw2ZFd24nN67a8V7bw6yp5xzmvTSv1HMpZIONshSbWBoqwem3
	BcBkVaLeRf/ahXzU+vGqPmI/wbbhuATFqgSc52FKrLLR6MNTa8LPB3wk/nTIHPGEi47MKGB9ytW
	V+8HVMputkMULVvEVIwJapavyVyp/Wwdm4IBNIkgkq87AtlS+Z6fzZYxRvj/KZR9TJ7O2Np472S
	d3Rs1Ve0r+4WkQZjo/q1eC8v6nBDtejXi19SnFM3rluulfyuLHUCUxl98WHK0ryJ0DOzBBCs++E
	f/0xK9gwRa15bsM4iw5H1Dy5Pycg9jodV6gBsZMVymEvieWJ99Lv64FrjkB4TXsTjiHL+8I9gD0
	K+yErlzm+ighAw1OgWHUgXmtY1GW8LJ2AfiF9Dqyw0aG4JbX6pWR7uCVCA0krdpt75L5Csyhhbg
	I+TlJY1dkTKKSezLBWgVvBr41M0gHIL5xnrdpUS4V25qG5rWHLXDRLeQ=
X-Received: by 2002:a05:6000:18a4:b0:498:bc2a:8f31 with SMTP id ffacd0b85a97d-4d1e9b20868mr23059982f8f.19.1796667964177;
        Mon, 07 Dec 2026 10:26:04 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:03 -0800 (PST)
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
Subject: [PATCH v6 02/13] dt-bindings: arm: fsl: Add Variscite i.MX6ULL board variants
Date: Mon,  7 Dec 2026 19:25:45 +0100
Message-ID: <1bd4a9d500af8dd169bfb6258039fcdea66d996c.1796660600.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_102607_227094_BFFC3FBC 
X-CRM114-Status: GOOD (  10.78  )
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
index 6683116c9402..526e45ceaf5f 100644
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


