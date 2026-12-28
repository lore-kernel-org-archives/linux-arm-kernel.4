Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E352606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 18:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0RkHWKar;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=hk3mfvxt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KxUxkY5MpU5lGlyvA5Vl39BwG+kN9rmnY/nnf811rSE=; b=0RkHWKarpmxlr3
	QqifmKCWuiWsgybwYxRE+Ch8ak4P3RuDW5gTHj0nzvpSLkv+VIdj4jTQ3IyW4RJJvi4Uw94xMH36l
	7zwVBQiS0YQXcx0D0cDqa+uQuMMgwROstAnKcyeY5P/XfO68pPXoV/oHHabIvSh9fBdG7WG32BbnE
	clq8nJxi6a3F4G4o1aDXV4k4AeDDJ5wDtNhQ0o3yzum5DqKDj0pLMEr2W2SjJ0aEIFiT9lOoa4odi
	bqYzK6hst3vGjaMIuFLQ+5FQrbI7Oaixhercm7Wz0BXHXhsd3EpTBRtwgLgMzkWr7Da+LKq8efd3q
	NmyKqvz+QoMEHVVhD3LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFKQ-00000002hbA-2GIL;
	Mon, 28 Dec 2026 18:20:14 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFKO-00000002haU-1q2o
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 18:20:13 +0000
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id 4E2CF20B716D;
	Mon, 28 Dec 2026 10:20:07 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 4E2CF20B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798482007;
	bh=KxUxkY5MpU5lGlyvA5Vl39BwG+kN9rmnY/nnf811rSE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hk3mfvxtd6WnDRFOj+yt7bFjXJ2w+5kHcuujdIriNwgRGatnauFPaiR2/5DVC1WR+
	 sCerD8ilUc3J1dHNq1VQSwDMw77hG+bJ4Z7GePtLI1mc4tG89yUPRi4iS1WAOFLzd7
	 k0s6VRZW6YLSQOkpHheW49xuu7KxUzUtB1hDl4EI=
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	michal.simek@amd.com,
	sven@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com
Cc: ssengar@linux.microsoft.com,
	tgopinath@linux.microsoft.com,
	srivatsa@csail.mit.edu
Subject: [PATCH v2 2/2] arm64: dts: xilinx: Route Versal NET SMMU interrupts via the CSR
Date: Mon, 28 Dec 2026 10:20:06 -0800
Message-ID: <20261228182006.1167802-3-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261228182006.1167802-1-ptsm@linux.microsoft.com>
References: <20261228182006.1167802-1-ptsm@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_102012_499832_EEE0392F 
X-CRM114-Status: UNSURE (   8.33  )
X-CRM114-Notice: Please train this message.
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

The SMMU interrupts on Versal NET are gated by a CSR block that
demultiplexes a single GIC SPI. Add the CSR interrupt controller node
and route the SMMU eventq, gerror and priq interrupts through it
instead of a single GIC interrupt, so each source is handled separately.

Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
---
 arch/arm64/boot/dts/xilinx/versal-net.dtsi | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/xilinx/versal-net.dtsi b/arch/arm64/boot/dts/xilinx/versal-net.dtsi
index 21bb917bcba1..c8db19479795 100644
--- a/arch/arm64/boot/dts/xilinx/versal-net.dtsi
+++ b/arch/arm64/boot/dts/xilinx/versal-net.dtsi
@@ -10,6 +10,9 @@
 
 /dts-v1/;
 
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
 / {
 	compatible = "xlnx,versal-net";
 	model = "Xilinx Versal NET";
@@ -1007,13 +1010,25 @@ serial1: serial@f1930000 {
 			clock-names = "uartclk", "apb_pclk";
 		};
 
+		/* CSR interrupt controller: one GIC SPI in, demuxed children out */
+		smmu_irq_csr: interrupt-controller@eca10000 {
+			compatible = "xlnx,versal-net-smmu-csr";
+			reg = <0 0xeca10000 0 0x1000>;
+			interrupt-controller;
+			#interrupt-cells = <1>;		/* single cell = child ID */
+			interrupt-parent = <&gic>;
+			interrupts = <GIC_SPI 169 IRQ_TYPE_LEVEL_HIGH>;
+		};
+
 		smmu: iommu@ec000000 {
 			compatible = "arm,smmu-v3";
 			status = "disabled";
 			reg = <0 0xec000000 0 0x40000>;
 			#iommu-cells = <1>;
-			interrupt-names = "combined";
-			interrupts = <0 169 4>;
+			/* Route SMMUv3 interrupts through the CSR instead of straight to GIC */
+			interrupt-parent = <&smmu_irq_csr>;
+			interrupt-names = "eventq", "gerror", "priq";
+			interrupts = <0>, <2>, <3>;
 			dma-coherent;
 		};
 
-- 
2.49.0


