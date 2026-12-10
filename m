Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA79606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 06:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pWqzzXGM;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=jELXTqKT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:In-Reply-To:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+BnmC8sPH3LJntyt0JoOqX7ZvTiULkcUh8/oQqouDes=; b=pWqzzXGMpfhQCY
	Nf9Ciaaj7RqIYZWSAR9edBjQXDLGUaVwxzcnIXh2atPj3pWurpAq9lXD0xI3uhwco8jNpSjMrwKQB
	F/3ldMp/BSki8afFRA7GoKkIM4vAOB1NTuvGvtvEbOxiEmbD3o0R4ItBXrmcJEJZwk/44Ts57PHFU
	n2lU5TU+ZVwge6HE3IyOpBLc/dCxQZ0/lpzQo5/k71SmNnrkuYDp4yK7Xy4MV0WUmHQgNnOdbEWQQ
	w34EAzL1AVcKFpxELxDT3NCVEYEpNN5aEjJzowOF+Zx7WfDP5nbhLI3+WUie/eepz5rfJMyTG1Aod
	y4CNfxedMZyQZIk1ZFWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXnB-0000000Dzb5-0Twy;
	Thu, 10 Dec 2026 06:38:13 +0000
Received: from mailout2.samsung.com ([203.254.224.25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXn7-0000000Dza3-1G5p
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 06:38:11 +0000
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261210063806epoutp024df39af19ffd27f847f69a743e8a82c6~v0RoTWrRo2609926099epoutp02L
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:38:06 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261210063806epoutp024df39af19ffd27f847f69a743e8a82c6~v0RoTWrRo2609926099epoutp02L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796884686;
	bh=+BnmC8sPH3LJntyt0JoOqX7ZvTiULkcUh8/oQqouDes=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jELXTqKTKgms861SoIwPoWFK4C1E/dkpFS9QJbhfx28NcwgPnl+YB5PkBPLsbpal5
	 HlVs+J+D+wTmWz202R/sj5ykSwJ2Jrkh5pnglaWpoUQ8K5wZkIMxJ9WGgbDndhT6+W
	 pS15tECCvs5A4pt6YxIHH2q2wjd7EoMXcRsx0Ffo=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261210063805epcas5p2f02ae15897a3151d5ce5efbda43c3f37~v0RnZHrGW2655326553epcas5p26;
	Thu, 10 Dec 2026 06:38:05 +0000 (GMT)
Received: from epcpadp2new (unknown [182.195.40.142]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jlNLj1pcxz3hhTB; Thu, 10 Dec
	2026 06:38:05 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261210063257epcas5p233e0667ed8eecb493ad5f85e63a895d4~v0NIg29Wt0699806998epcas5p2j;
	Thu, 10 Dec 2026 06:32:57 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063254epsmtip13dd9d6b2ff43925281392d5c5a850cc6~v0NF8GtWO2265422654epsmtip1E;
	Thu, 10 Dec 2026 06:32:54 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com, Krzysztof Kozlowski
	<krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v5 04/14] dt-bindings: clock: exynos8855: add usb clock
 definitions
Date: Thu, 10 Dec 2026 12:20:13 +0530
Message-Id: <295221641.101796884685248.JavaMail.epsvc@epcpadp2new>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210065023.3056582-1-raghav.s@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261210063257epcas5p233e0667ed8eecb493ad5f85e63a895d4
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261210063257epcas5p233e0667ed8eecb493ad5f85e63a895d4
References: <20261210065023.3056582-1-raghav.s@samsung.com>
	<CGME20261210063257epcas5p233e0667ed8eecb493ad5f85e63a895d4@epcas5p2.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_223809_681467_720A8AAF 
X-CRM114-Status: GOOD (  10.91  )
X-Spam-Score: -5.2 (-----)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add device tree clock binding definitions for CMU_USB

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 .../clock/samsung,exynos8855-clock.yaml       | 21 ++++++++++++++++++
 .../dt-bindings/clock/samsung,exynos8855.h    | 22 +++++++++++++++++++
 2 files changed, 43 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
index 3e7f1b8224d6..b5bc1dcc77f2 100644
--- a/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
+++ b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
@@ -32,6 +32,7 @@ properties:
       - samsung,exynos8855-cmu-peric
       - samsung,exynos8855-cmu-peris
       - samsung,exynos8855-cmu-top
+      - samsung,exynos8855-cmu-usb
 
   clocks:
     minItems: 1
@@ -143,6 +144,26 @@ allOf:
       required:
         - samsung,sysreg
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,exynos8855-cmu-usb
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: External reference clock (76.8 MHz)
+            - description: CMU_USB NOC clock (from CMU_TOP)
+            - description: CMU_USB USB20DRD clock (from CMU_TOP)
+
+        clock-names:
+          items:
+            - const: oscclk
+            - const: bus
+            - const: usb20drd
+
 required:
   - compatible
   - reg
diff --git a/include/dt-bindings/clock/samsung,exynos8855.h b/include/dt-bindings/clock/samsung,exynos8855.h
index 719b3e9a7965..baa6ecfdd11e 100644
--- a/include/dt-bindings/clock/samsung,exynos8855.h
+++ b/include/dt-bindings/clock/samsung,exynos8855.h
@@ -352,4 +352,26 @@
 #define CLK_GOUT_HSI_UFS_EMBD_I_FMP_CLK     15
 #define CLK_GOUT_HSI_UFS_EMBD_UNIPRO_HSI    16
 
+/* CMU_USB */
+#define CLK_MOUT_USB_NOC_USER              1
+#define CLK_MOUT_USB_USB20DRD              2
+#define CLK_MOUT_USB_USB20DRD_USER         3
+#define CLK_DOUT_USB_NOC_DIV3              4
+#define CLK_GOUT_USB_CMU_USB_PCLK          5
+#define CLK_GOUT_USB_SYSREG_USB_PCLK       6
+#define CLK_GOUT_USB_D_TZPC_USB_PCLK   7
+#define CLK_GOUT_USB_PPMU_D_USB_ACLK   8
+#define CLK_GOUT_USB_PPMU_D_USB_PCLK   9
+#define CLK_GOUT_USB_S2MPU_S0_PMMU0_USB_CLK 10
+#define CLK_GOUT_USB_S2MPU_S0_USB_CLK  11
+#define CLK_GOUT_USB_S2PC_USB_PCLK     12
+#define CLK_GOUT_USB_SPC_USB_PCLK      13
+#define CLK_GOUT_USB_URAM_ACLK         14
+#define CLK_GOUT_USB_USB20DRD_TOP_I_EUSB_CTRL_PCLK 15
+#define CLK_GOUT_USB_USB20DRD_TOP_I_USBLINK_ACLK 16
+#define CLK_GOUT_USB_USB20DRD_TOP_I_USBSUBCTL_APB_PCLK 17
+#define CLK_GOUT_USB_AS_APB_EUSBPHY_USB_PCLKM 18
+#define CLK_GOUT_USB_USB20DRD_TOP_I_EUSB_APB_CLK 19
+#define CLK_GOUT_USB_USB20DRD_TOP_I_USB20DRD_REF_CLK_40 20
+
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS8855_H */
-- 
2.34.1



