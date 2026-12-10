Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749FF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 06:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=afEv1YfD;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=LHxh4MzH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:In-Reply-To:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ymecoWk1ce61wrr6q9yw97xXMpncd3ZhFzOvCkc5T+s=; b=afEv1YfDPaDDQR
	81t3J41+Ya5hg+zhTp8XmDwvUI3SCaZZSD1sf8vRGgHpfVSecTZMKGop5TGsjBIoUIMoVIzfk3fSj
	2NdzsM+SgNAq/W+hdaskgH0e9UOdLDPc8v1XwUZJ69CW2+/gZTS037zoWBmYgiHiGC0HwRYOcO9yG
	nHS1lLCq15tkMPNG0osAA3rxcGEZGOfmYyPFkYAmrfV5HVzdJyNA8cRXDIcNMqAwqSKahOe0RM1Jj
	ZQ30Rd2gBWW6X35zInR2UUq++7IQWoQa1mM8Ct6KUa9LuJ3+eDe+gNw+Acrdd7czoQ+JvII5QTSZ+
	pw93hHddlZLmAPX3Sr+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXnB-0000000DzbG-0thx;
	Thu, 10 Dec 2026 06:38:13 +0000
Received: from mailout1.samsung.com ([203.254.224.24])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXn7-0000000Dza4-1akZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 06:38:11 +0000
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261210063806epoutp010493729eb23ea04e70dd2dde95169f74~v0RoIrSYX0702707027epoutp01D
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:38:06 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261210063806epoutp010493729eb23ea04e70dd2dde95169f74~v0RoIrSYX0702707027epoutp01D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796884686;
	bh=ymecoWk1ce61wrr6q9yw97xXMpncd3ZhFzOvCkc5T+s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LHxh4MzHTV+7kOFc/xKvqAv14GG1UV+0/tSgp3QWRIAAZdsyPs0Pvlwee9QnnpN33
	 o+iDK7P1mHVTb4j56DTXxTIrZlLi/R+E9upzhdoAE+qEuszTATLazVi38VZBWUo75J
	 oH8eKp8YnAeZh2rSQg3dZfUNja7Vf2WBKLSswsWw=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261210063805epcas5p21d6089011cdb531466ed37cc7fe1250e~v0RnoEKEl1191811918epcas5p2s;
	Thu, 10 Dec 2026 06:38:05 +0000 (GMT)
Received: from epcpadp2new (unknown [182.195.40.142]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jlNLj3bRQz6B9mM; Thu, 10 Dec
	2026 06:38:05 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261210063254epcas5p46fe18f0f8041af475515691d52a62fc7~v0NFtFZri2763627636epcas5p44;
	Thu, 10 Dec 2026 06:32:54 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063251epsmtip10b00133b4cdfab69b4f3251763391758~v0NDICL592262822628epsmtip1E;
	Thu, 10 Dec 2026 06:32:51 +0000 (GMT)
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
Subject: [PATCH v5 03/14] dt-bindings: clock: exynos8855: add hsi clock
 definitions
Date: Thu, 10 Dec 2026 12:20:12 +0530
Message-Id: <1344199921.121796884685498.JavaMail.epsvc@epcpadp2new>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210065023.3056582-1-raghav.s@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261210063254epcas5p46fe18f0f8041af475515691d52a62fc7
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261210063254epcas5p46fe18f0f8041af475515691d52a62fc7
References: <20261210065023.3056582-1-raghav.s@samsung.com>
	<CGME20261210063254epcas5p46fe18f0f8041af475515691d52a62fc7@epcas5p4.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_223809_747661_252FAED2 
X-CRM114-Status: GOOD (  13.46  )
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

Add device tree clock binding definitions for CMU_HSI

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 .../clock/samsung,exynos8855-clock.yaml       | 21 +++++++++++++++++++
 .../dt-bindings/clock/samsung,exynos8855.h    | 18 ++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
index 23b31ddcf1e2..3e7f1b8224d6 100644
--- a/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
+++ b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
@@ -28,6 +28,7 @@ description: |
 properties:
   compatible:
     enum:
+      - samsung,exynos8855-cmu-hsi
       - samsung,exynos8855-cmu-peric
       - samsung,exynos8855-cmu-peris
       - samsung,exynos8855-cmu-top
@@ -52,6 +53,26 @@ properties:
       Phandle to system registers interface.
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,exynos8855-cmu-hsi
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: External reference clock (76.8 MHz)
+            - description: CMU_HSI NOC clock (from CMU_TOP)
+            - description: CMU_HSI UFS_EMBD clock (from CMU_TOP)
+
+        clock-names:
+          items:
+            - const: oscclk
+            - const: bus
+            - const: ufs_embd
+
   - if:
       properties:
         compatible:
diff --git a/include/dt-bindings/clock/samsung,exynos8855.h b/include/dt-bindings/clock/samsung,exynos8855.h
index caaa9676a81b..719b3e9a7965 100644
--- a/include/dt-bindings/clock/samsung,exynos8855.h
+++ b/include/dt-bindings/clock/samsung,exynos8855.h
@@ -334,4 +334,22 @@
 #define CLK_GOUT_PERIS_SPC_PERIS_PCLK     15
 #define CLK_GOUT_PERIS_TMU_PCLK           16
 
+/* CMU_HSI */
+#define CLK_MOUT_HSI_NOC_USER              1
+#define CLK_MOUT_HSI_UFS_EMBD_USER         2
+#define CLK_GOUT_HSI_CMU_HSI_PCLK          3
+#define CLK_GOUT_HSI_SYSREG_HSI_PCLK       4
+#define CLK_GOUT_HSI_UFS_EMBD_ACLK_HSI     5
+#define CLK_GOUT_HSI_D_TZPC_HSI_PCLK       6
+#define CLK_GOUT_HSI_ECU_HSI_PCLK          7
+#define CLK_GOUT_HSI_GPIO_HSI_UFS_PCLK     8
+#define CLK_GOUT_HSI_PPMU_D_HSI_ACLK       9
+#define CLK_GOUT_HSI_PPMU_D_HSI_PCLK       10
+#define CLK_GOUT_HSI_S2MPU_S0_HSI_CLK      11
+#define CLK_GOUT_HSI_S2MPU_S0_PMMU0_HSI_CLK 12
+#define CLK_GOUT_HSI_S2PC_HSI_PCLK          13
+#define CLK_GOUT_HSI_SPC_HSI_PCLK           14
+#define CLK_GOUT_HSI_UFS_EMBD_I_FMP_CLK     15
+#define CLK_GOUT_HSI_UFS_EMBD_UNIPRO_HSI    16
+
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS8855_H */
-- 
2.34.1



