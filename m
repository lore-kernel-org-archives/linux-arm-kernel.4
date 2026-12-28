Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607E9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qr324B8z;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Bal1PZ9b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KxUxkY5MpU5lGlyvA5Vl39BwG+kN9rmnY/nnf811rSE=; b=qr324B8zzkF83o7Dnqi74E2B1Q
	Ht91cARj72nZaX72Jfg0aI7zufkVRFbPNcsd0Uy4S6PA+TSpuFlqgmox1eXkq4I6/lD9McALBsnNj
	PixADspxAqs/mJF4DJ5QPKsaKKXdfl+dh1UEQPX4F5KtvRPGIgp/qZSmVegLQNWp14psHt5lQVYjB
	MOi8tBN9tuipQjc9hUo+MowCCCnL9GxhhEpnjndm9W57YPlnRThS0QZoRWMv19OivMslx1ke+25UT
	CJ3wJQwVmTWNJO7kZ9AMudZSSR/SpjVsm1l9lHlZQRXoYbsLQXUThrIMUxQxuempOfIO+Y6Fl6klG
	n0mYKDdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9Mr-000000029jd-14TN;
	Mon, 28 Dec 2026 11:58:21 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9Mo-000000029j5-1s7U
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:58:19 +0000
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id CF3E420B7166;
	Mon, 28 Dec 2026 03:58:12 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com CF3E420B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798459092;
	bh=KxUxkY5MpU5lGlyvA5Vl39BwG+kN9rmnY/nnf811rSE=;
	h=From:To:Cc:Subject:Date:From;
	b=Bal1PZ9b+0+PgCvQj0TVt9amY3VTG/LhLuXflxeVnDBVnGq1iG4v10oT4ClcP9nQm
	 kONbcAUj7cibr0L54CwER88ub79M6xBK0YSQgkE96ROsckbIxi9pMLWEK2ek+97aZC
	 j+1J59lrqF7b5TWX3hwbk6Qp43Woxfn8S6JHuKr4=
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	michal.simek@amd.com,
	sven@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: ssengar@linux.microsoft.com,
	tgopinath@linux.microsoft.com,
	srivatsa@csail.mit.edu
Subject: [PATCH] arm64: dts: xilinx: Route Versal NET SMMU interrupts via the CSR
Date: Mon, 28 Dec 2026 03:58:12 -0800
Message-ID: <20261228115812.1124767-1-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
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
X-CRM114-CacheID: sfid-20261228_035818_516789_E856713E 
X-CRM114-Status: UNSURE (   7.85  )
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


