Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 153BC606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EcA7qJNU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=SFOL+MkD;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=FCUEUdoc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vTRUM/v59Xyq/csCp2EGxxLauulZhvZcfax+O5iPl8k=; b=EcA7qJNUqzdTfh
	chjlq3mZ0FTfRDUeFtdgRbeYTSjATHsp52Dbmeg9kHj5bQR3tHM6tgoXSjp+o5UhXQfYhFpRk/ccm
	iWupgsUJ/ssQfSjhdkACftyGuJ/T6NSd3oyJTqOJyljaJEj7uBS6eT/ccpxm3ege/sJDjbdw+c8sf
	apR1qSj3k71HWCngw5snTbMHtcM/hdA36EKjo1jADiFFiQMA7CGUBKOJ+cXVIeKY469g0eZkktQC+
	+xcRV5Xfa7I3D/t09V8vktKelCwqUVPXuVzCdZknhB9lEiKhNR7tjc1g9bHVW46bUQdErfqUmuX8Q
	vM6V3SJ6aiFrIhs+U/3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXTs-000000016lY-1qgN;
	Fri, 04 Dec 2026 17:54:00 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXTM-000000016en-2s7R
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 17:53:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=vTRUM/v59Xyq/csCp2EGxxLauulZhvZcfax+O5iPl8k=; b=SFOL+MkDdFhlkNld7F78J3/2sb
	kej40QIQAybdhZs2qi6pe3AQf9yqTdoVUIZkj/Wpa46TeVTGp6vNjgNrg3ZdIO32DT3AQz5emoUsd
	zlvYYFPC6JYz/Fee0y0wHaDZCrL1nf6f/4A/ne85It+MMlyz7AoSrxzT6WWksHFUCihlPT+WNufIR
	a195lwv87JbLgjA5BFN+lrVmOxGOiAq2s4lOWCQwdGfUFod5fBzk2HIpf5XNF4DbZNzxUV/W3xKo5
	ycVUOHK6hRg944nFQD0n/z5byki5WbEJxRNILDf/7Rnwp8dH5ZApJxDvdPRgy5AZmJAaR0hZCQ1J9
	ITtCZsRg==;
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXTK-0000000EeCx-0f8n
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:53:27 +0000
Received: from abreu (ip-095-090-245-113.vkd79.pools.vodafone-ip.de [95.90.245.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 804284C5B827B0;
	Fri, 04 Dec 2026 18:48:43 +0100 (CET)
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
Subject: [PATCH 3/3] arm64: dts: exynos: exynos7885: Add the watchdog
Date: Fri,  4 Dec 2026 18:48:12 +0100
Message-ID: <20261204174814.453359-4-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
References: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1796406524; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=vTRUM/v59Xyq/csCp2EGxxLauulZhvZcfax+O5iPl8k=; 
	b=FCUEUdocAQBSgFrbtWiFgkBwzrV1PVa3TxuOidP0rqQoaZytJEsKRFEvzAZCclg3fL1rlKX1F8s/
	aHpTdu+1haUoqMDNblXF25C7ZhNuiO67pPuadduBbqCPTnFC2LpNnJfwxGZChYlaOvPoHurdmQ6oO7
	/kIX4o5uc2Jekn3mnwCwD5GKDd+Kl++owzLrrcMch/Zrwgpa4TCMbDVqy3PL0T1s/G5AbIF52IIN5b
	h8UcCsz4Ig7WaIUKAwjLOcTaCK6UppsqDWMFERg/aKwHqb12R0RVZ+TgbIQS1IzDD9F9PLp1tvKWut
	ljFT8fIASquO0oqcCn+XW9cSQzVbB6Pg==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_175326_071121_A83EEF65 
X-CRM114-Status: GOOD (  11.57  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the watchdog at 0x10060000, disabled by default like on Exynos850.
Interrupt, clocks and PMU handle follow Samsung’s vendor device tree for
the SoC (SPI 233, WDT_CLUSTER1 gate, OSCCLK as counter clock).

Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510), whose
device tree enables the node: the watchdog resets the SoC 60 s after an
unexpected close of /dev/watchdog.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Prepared with Claude Code (claude-opus-5-5): vendor source lookup, the change, the commit message, the schema checks and the test runs on the SM-T510.

 arch/arm64/boot/dts/exynos/exynos7885.dtsi | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos7885.dtsi b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
index 6b994b487107e..24711ea9467de 100644
--- a/arch/arm64/boot/dts/exynos/exynos7885.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
@@ -222,6 +222,17 @@ cmu_peri: clock-controller@10010000 {
 				      "dout_peri_usi2";
 		};
 
+		watchdog: watchdog@10060000 {
+			compatible = "samsung,exynos7885-wdt";
+			reg = <0x10060000 0x100>;
+			interrupts = <GIC_SPI 233 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cmu_peri CLK_GOUT_WDT1_PCLK>, <&oscclk>;
+			clock-names = "watchdog", "watchdog_src";
+			samsung,syscon-phandle = <&pmu_system_controller>;
+
+			status = "disabled";
+		};
+
 		cmu_core: clock-controller@12000000 {
 			compatible = "samsung,exynos7885-cmu-core";
 			reg = <0x12000000 0x8000>;
-- 
2.54.0


