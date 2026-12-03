Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4084F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Zf/0ANb;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=rJuKDpDh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:In-Reply-To:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GKvX/wlZIElV3EvQUX0GV5D2RbOfas/eSKX627uzsgg=; b=1Zf/0ANbd6k7Ml
	sfa0Z9VJTICeZU2Aa/V0xpdGaT+nlqmvMEJVWD/WSuzwQZlzpNc2dZVlIC+VTXQ9Fu0DOMVr/ChzW
	Iz1z9yknTohLEF53+WNVZJasTfbLVbcHkovmxk1UthukpC33BjlJDZmBltMKUaTwnhYpCR3E0BXx/
	QGapRXAMG5td/XAQUFwuEmVnhbzNzWYNAmIO2E3zro1SYu6BL0Tb+K0UPZQSJ0sUikt4+x+SMUppJ
	EaTyXhakGkgrYdCYKrjna9eVgGjb78X5QJQBuMssUeQdGwtbQO24QdCkbp6WkrnsE3FPOYEas5lpK
	TwmTtVoFCVzd3JvvW0Ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Us-0000000F5wi-15K9;
	Thu, 03 Dec 2026 15:13:22 +0000
Received: from mailout1.samsung.com ([203.254.224.24])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Ub-0000000F5mB-0DxO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:13:20 +0000
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261203151302epoutp01e69c0dffcd071ac3274bc8026ef0d8c2~txyO6TG0o2438724387epoutp018
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 15:13:02 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261203151302epoutp01e69c0dffcd071ac3274bc8026ef0d8c2~txyO6TG0o2438724387epoutp018
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796310782;
	bh=GKvX/wlZIElV3EvQUX0GV5D2RbOfas/eSKX627uzsgg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rJuKDpDhAfWEJZjJzdvTO+O0ryBEDHmH2uevqsDOZloiZg5rdKyiWsRE+B+jCS5Sa
	 K6Bj1XJPCbfrXvDChFhLafB01+Vv0c9uNnWJFEtW7SjhnqWsZtwea5IW+btug5ufSr
	 aQbp+cNzWXIRF5nRMrzbWw3PnNZhd+vg3JozzsJE=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261203151302epcas5p200a09dc86c40e0178581bdce44c251f2~txyOciIge0659206592epcas5p2g;
	Thu,  3 Dec 2026 15:13:02 +0000 (GMT)
Received: from epcpadp2new (unknown [182.195.40.142]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jgJ660m5Pz3hhT7; Thu,  3 Dec
	2026 15:13:02 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261203145319epcas5p3ed60b864c3b73421c79dec17243e9a87~txhBBt3w20583205832epcas5p3m;
	Thu,  3 Dec 2026 14:53:19 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203145316epsmtip1cca5f2d3df57399460a93648b812c5db~txg_jyRO83228332283epsmtip1T;
	Thu,  3 Dec 2026 14:53:16 +0000 (GMT)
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
Subject: [PATCH v4 03/14] dt-bindings: clock: exynos8855: add hsi clock
 definitions
Date: Thu,  3 Dec 2026 20:40:35 +0530
Message-Id: <360067785.01796310782080.JavaMail.epsvc@epcpadp2new>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203151046.1562399-1-raghav.s@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261203145319epcas5p3ed60b864c3b73421c79dec17243e9a87
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261203145319epcas5p3ed60b864c3b73421c79dec17243e9a87
References: <20261203151046.1562399-1-raghav.s@samsung.com>
	<CGME20261203145319epcas5p3ed60b864c3b73421c79dec17243e9a87@epcas5p3.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_071305_449643_408782D3 
X-CRM114-Status: GOOD (  14.14  )
X-Spam-Score: -4.6 (----)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 53fc8040e173..21928235d131 100644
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
index 2a86a2883445..164d93de4654 100644
--- a/include/dt-bindings/clock/samsung,exynos8855.h
+++ b/include/dt-bindings/clock/samsung,exynos8855.h
@@ -353,4 +353,22 @@
 #define CLK_GOUT_PERIS_SPC_PERIS_IPCLKPORT_PCLK  15
 #define CLK_GOUT_PERIS_TMU_IPCLKPORT_PCLK        16
 
+/* CMU_HSI */
+#define CLK_MOUT_HSI_NOC_USER              1
+#define CLK_MOUT_HSI_UFS_EMBD_USER         2
+#define CLK_GOUT_HSI_CMU_HSI_PCLK          3
+#define CLK_GOUT_HSI_SYSREG_HSI_PCLK       4
+#define CLK_GOUT_HSI_UFS_EMBD_ACLK_HSI     5
+#define CLK_GOUT_HSI_D_TZPC_HSI_IPCLKPORT_PCLK   6
+#define CLK_GOUT_HSI_ECU_HSI_IPCLKPORT_PCLK      7
+#define CLK_GOUT_HSI_GPIO_HSI_UFS_IPCLKPORT_PCLK 8
+#define CLK_GOUT_HSI_PPMU_D_HSI_IPCLKPORT_ACLK   9
+#define CLK_GOUT_HSI_PPMU_D_HSI_IPCLKPORT_PCLK   10
+#define CLK_GOUT_HSI_S2MPU_S0_HSI_IPCLKPORT_CLK  11
+#define CLK_GOUT_HSI_S2MPU_S0_PMMU0_HSI_IPCLKPORT_CLK 12
+#define CLK_GOUT_HSI_S2PC_HSI_IPCLKPORT_PCLK     13
+#define CLK_GOUT_HSI_SPC_HSI_IPCLKPORT_PCLK      14
+#define CLK_GOUT_HSI_UFS_EMBD_IPCLKPORT_I_FMP_CLK 15
+#define CLK_GOUT_HSI_UFS_EMBD_UNIPRO_HSI       16
+
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS8855_H */
-- 
2.34.1



