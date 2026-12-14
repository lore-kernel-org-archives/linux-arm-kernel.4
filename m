Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB23F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 21:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AlWoOofN;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=Av+ebLUv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k5w2830g5MX6qcGBsZdPPOQ9Kgiz5udpMr9nJpNHBKM=; b=AlWoOofNocM9iW
	vr4PZF5yoADgW9z6vrD+XBq+2pMdyaqFkYow++XnRUr8gXVhOIr/mxreH1vN1H+mD8Brmeq98rQUh
	N09UMl020ox2lejbyDwPo2S12ATpaiQl137XQGUHhPbpN0eBiXYNQ7XDpG68glXdusVbg2A4BSm9O
	4ffqklo2dVwjZiNPKGhD3u5KWpvbXkW9Irm48jyJVLs2AFJw6tVvRrvcZaNpNK7AxS+A64hcFx9hY
	q5NN6m6XHoRgTJ/CcSCaYvhCt4UZFTZ+v70Y3UIw+bo/YenmtVUQu/QCgUitqYreBYYV5K2RduUdZ
	npqInoE38b9Hpt8928zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDO4-00000008xZH-3A5H;
	Mon, 14 Dec 2026 21:15:12 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDO2-00000008xYt-0FEy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 21:15:11 +0000
Received: from abreu (ip-095-090-243-030.vkd79.pools.vodafone-ip.de [95.90.243.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id E49894C5E4F566;
	Mon, 14 Dec 2026 22:13:35 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	David Virag <virag.david003@gmail.com>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH v2 3/3] arm64: dts: exynos: exynos7885: Add the watchdogs
Date: Mon, 14 Dec 2026 22:12:01 +0100
Message-ID: <20261214211201.1020786-8-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
References: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797282816; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=k5w2830g5MX6qcGBsZdPPOQ9Kgiz5udpMr9nJpNHBKM=; 
	b=Av+ebLUvIfikstaQeoR+RMhfIKIY4Phh9dl/yxDCUPcgLAJhw1Nbdn4bbEbTha4KFAnLm3MrlNIq
	IdMzqsfJ/UYNEL5CoUVxO3tC+lN93wieWPil7hZ5Lj3u3lFAJ8ys0W447UWTiygl5QGtVg0r2HkrPb
	CUQd4EyIBpNK3IB8OSo1tn5oN77bF9GeEwJGvtZ95vmatyNlgtDHNkbF4MIgQagu/Sr/DndPvAEwkg
	9zCvoeO4stQUcj6g0bohLCAOCMPjL1lL0iHfPJl5WLa9Rd8mVVd7YPIZfPR2ch+ZIOny97sLrQj9gJ
	Y90kuOmjrtNcWiaWbMOI9+BceF3Py+2Q==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_131510_475729_37A236FC 
X-CRM114-Status: GOOD (  11.17  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the two watchdogs, at 0x10050000 (cluster 0) and 0x10060000
(cluster 1), disabled by default like on Exynos850. The cluster 1 one
follows Samsung’s vendor device tree for the SoC (SPI 233,
WDT_CLUSTER1 gate, OSCCLK as counter clock). The vendor device tree
does not describe the cluster 0 one; its address and SPI 232 were
probed on the SM-T510, where its interrupt becomes pending when it
expires with interrupts enabled, and its clock is the WDT_CLUSTER0
gate.

Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510), whose
device tree enables both: each resets the SoC 60 s after an unexpected
close of its /dev/watchdog device.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Changes in v2:
    - Add the cluster 0 watchdog at 0x10050000 (SPI 232, WDT_CLUSTER0),
      label watchdog_cl0 and watchdog_cl1 (Sashiko).
    
    Prepared with Claude Code (claude-opus-5-5): vendor source lookup, the probe of the cluster 0 watchdog, the change, the commit message, the schema checks and the test runs on the SM-T510.

 arch/arm64/boot/dts/exynos/exynos7885.dtsi | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos7885.dtsi b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
index 6b994b487107e..d0405946fac7a 100644
--- a/arch/arm64/boot/dts/exynos/exynos7885.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
@@ -222,6 +222,30 @@ cmu_peri: clock-controller@10010000 {
 				      "dout_peri_usi2";
 		};
 
+		watchdog_cl0: watchdog@10050000 {
+			compatible = "samsung,exynos7885-wdt";
+			reg = <0x10050000 0x100>;
+			interrupts = <GIC_SPI 232 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cmu_peri CLK_GOUT_WDT0_PCLK>, <&oscclk>;
+			clock-names = "watchdog", "watchdog_src";
+			samsung,syscon-phandle = <&pmu_system_controller>;
+			samsung,cluster-index = <0>;
+
+			status = "disabled";
+		};
+
+		watchdog_cl1: watchdog@10060000 {
+			compatible = "samsung,exynos7885-wdt";
+			reg = <0x10060000 0x100>;
+			interrupts = <GIC_SPI 233 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cmu_peri CLK_GOUT_WDT1_PCLK>, <&oscclk>;
+			clock-names = "watchdog", "watchdog_src";
+			samsung,syscon-phandle = <&pmu_system_controller>;
+			samsung,cluster-index = <1>;
+
+			status = "disabled";
+		};
+
 		cmu_core: clock-controller@12000000 {
 			compatible = "samsung,exynos7885-cmu-core";
 			reg = <0x12000000 0x8000>;
-- 
2.54.0


