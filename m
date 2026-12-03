Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFDF606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WWEn0AvG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=NpoN+HfG;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=kezRDVR7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:In-Reply-To:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7khDgVk4tNRziNMY5QAGkKQIuiGOralDj9PnWbNKwrk=; b=WWEn0AvGJ4mARc
	/D4Y5qjhebqxsUYCV3VqgydVY40dF/zHxTiAp+RiZfySpmBL62fC3XBIhyWNsgsNcxX5gTbyuyJ5x
	vXzFpgyYO7iDdjz8CwG1NL/LEbZ+x2+4Rt/RxKgRSreXlHlLOmJiT7h85/1fp1HOXuwyqSRF5e7f4
	4A9iMXbS631tX8f5yWTFjIpyHxlnQFF7aimQYrvLzFR83b/SBCImnT3hkOzyRObxlxODgIWtkJiGJ
	aYVB3pTvv3gFmrPnsTJeMcHOzfwiOXruiMDXS1h5Vc9r+aDaCLd6VtF1aniR+EXDD+Gi/TiwKRgU3
	ZuaoHXp6+oY1N2w42oUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Uo-0000000F5ub-44ut;
	Thu, 03 Dec 2026 15:13:18 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Ul-0000000F5sv-1J7w
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 03 Dec 2026 15:13:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:In-Reply-To:Message-Id:Date:Subject:Cc
	:To:From:Sender:Reply-To:Content-ID:Content-Description;
	bh=7khDgVk4tNRziNMY5QAGkKQIuiGOralDj9PnWbNKwrk=; b=NpoN+HfG/IxaDbM5uge6Dy5IvT
	T/aC16ZLDdZ02hXC96O3FVr7lfc4KzOLYDYDV+7UaTOALEIdpmY2z87qDq38ccbNgrigUqwQGs7W0
	NjgUXCnEwGEi0hJw/t13qtngkuHvzMOV3HFdQyX5h6hXQuyzcR5cwiFpQx1O3ynNbpWBGOorhzqDj
	dSPSPNFV9JaM4I5uWwGe+N9aUBQKYoZEnHRSSp2lrnuuFDV4BYEwnLBeuTZo8hoPYyAekY57TwElv
	dkIXBW7zYYh8Z/ITeeGXEwq1fuVCYXjpx/QS0kgX44DevkaT+lkskTudiPd+SRnILB87ViW1mQgnY
	Qx0ganCA==;
Received: from mailout3.samsung.com ([203.254.224.33])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Ug-0000000DPod-3fI7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:13:14 +0000
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261203151303epoutp036c0d24202a0ad67bd9e0fb7d71ba816d~txyPfuZx82233622336epoutp03q
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 15:13:03 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261203151303epoutp036c0d24202a0ad67bd9e0fb7d71ba816d~txyPfuZx82233622336epoutp03q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796310783;
	bh=7khDgVk4tNRziNMY5QAGkKQIuiGOralDj9PnWbNKwrk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kezRDVR7oooDaaGJx9BGUPrqSVCu4y6/sV+Kf+/wAIdz7h/eqPqq1snoNEHqjprf/
	 BFRM7egTZnqpoN8eUjBoPt/BLx/GNrzUpvwj0R3++8O1K4hGLtPq7owTlofXAYQuCJ
	 i9hbOHVnugVs/R9Kb2re51pQznprtEWYYyG3gwXs=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261203151302epcas5p111b1101ad1854ffd8f6e17bc40e43568~txyOns3xq2111321113epcas5p11;
	Thu,  3 Dec 2026 15:13:02 +0000 (GMT)
Received: from epcpadp2new (unknown [182.195.40.142]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jgJ6629p1z3hhT7; Thu,  3 Dec
	2026 15:13:02 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261203145322epcas5p36e801a7df36ff9031d57cd259ac777ae~txhEH1aRi0583205832epcas5p3u;
	Thu,  3 Dec 2026 14:53:22 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203145319epsmtip1b3bb6116806d21626a0e848e2e14db7c~txhBPy-OG3161331613epsmtip1R;
	Thu,  3 Dec 2026 14:53:19 +0000 (GMT)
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
Subject: [PATCH v4 04/14] dt-bindings: clock: exynos8855: add usb clock
 definitions
Date: Thu,  3 Dec 2026 20:40:36 +0530
Message-Id: <1653986196.21796310782299.JavaMail.epsvc@epcpadp2new>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203151046.1562399-1-raghav.s@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261203145322epcas5p36e801a7df36ff9031d57cd259ac777ae
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261203145322epcas5p36e801a7df36ff9031d57cd259ac777ae
References: <20261203151046.1562399-1-raghav.s@samsung.com>
	<CGME20261203145322epcas5p36e801a7df36ff9031d57cd259ac777ae@epcas5p3.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_151311_734624_9140518B 
X-CRM114-Status: GOOD (  12.29  )
X-Spam-Score: -2.5 (--)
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
index 21928235d131..c68a64eb35c5 100644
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
   - "#clock-cells"
diff --git a/include/dt-bindings/clock/samsung,exynos8855.h b/include/dt-bindings/clock/samsung,exynos8855.h
index 164d93de4654..b14e6d36bffb 100644
--- a/include/dt-bindings/clock/samsung,exynos8855.h
+++ b/include/dt-bindings/clock/samsung,exynos8855.h
@@ -371,4 +371,26 @@
 #define CLK_GOUT_HSI_UFS_EMBD_IPCLKPORT_I_FMP_CLK 15
 #define CLK_GOUT_HSI_UFS_EMBD_UNIPRO_HSI       16
 
+/* CMU_USB */
+#define CLK_MOUT_USB_NOC_USER              1
+#define CLK_MOUT_USB_USB20DRD              2
+#define CLK_MOUT_USB_USB20DRD_USER         3
+#define CLK_DOUT_USB_NOC_DIV3              4
+#define CLK_GOUT_USB_CMU_USB_PCLK          5
+#define CLK_GOUT_USB_SYSREG_USB_PCLK       6
+#define CLK_GOUT_USB_D_TZPC_USB_IPCLKPORT_PCLK   7
+#define CLK_GOUT_USB_PPMU_D_USB_IPCLKPORT_ACLK   8
+#define CLK_GOUT_USB_PPMU_D_USB_IPCLKPORT_PCLK   9
+#define CLK_GOUT_USB_S2MPU_S0_PMMU0_USB_IPCLKPORT_CLK 10
+#define CLK_GOUT_USB_S2MPU_S0_USB_IPCLKPORT_CLK  11
+#define CLK_GOUT_USB_S2PC_USB_IPCLKPORT_PCLK     12
+#define CLK_GOUT_USB_SPC_USB_IPCLKPORT_PCLK      13
+#define CLK_GOUT_USB_URAM_IPCLKPORT_ACLK         14
+#define CLK_GOUT_USB_USB20DRD_TOP_IPCLKPORT_I_EUSB_CTRL_PCLK 15
+#define CLK_GOUT_USB_USB20DRD_TOP_IPCLKPORT_I_USBLINK_ACLK 16
+#define CLK_GOUT_USB_USB20DRD_TOP_IPCLKPORT_I_USBSUBCTL_APB_PCLK 17
+#define CLK_GOUT_USB_AS_APB_EUSBPHY_USB_IPCLKPORT_PCLKM 18
+#define CLK_GOUT_USB_USB20DRD_TOP_IPCLKPORT_I_EUSB_APB_CLK 19
+#define CLK_GOUT_USB_USB20DRD_TOP_IPCLKPORT_I_USB20DRD_REF_CLK_40 20
+
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS8855_H */
-- 
2.34.1



