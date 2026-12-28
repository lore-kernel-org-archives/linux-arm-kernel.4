Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17CD606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 18:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=feVMP9tn;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=WIAtnHag
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qouaIPDqSaTDt2Cu5/FoTHAPMf/gpY1VHICnYEB9j7M=; b=feVMP9tnuWAQns
	KqFRPvvSa1SXA6J9TG9J7H1RdOMNzU3ydidvUFb+QZwjN2Wv0FIra9uFrFxmiPQ/P7+3kNWFnkTQC
	sG5BUk6VFCZqgRooMFNdPotANrvWYV/0W9I4KoUWRaMMju2p/llCzCJ7Ua5alZ7zlOMKtVlVx8psY
	K0CmfZqGbQlQwbC/j08T+Z/CTPOJVf92wrQZzR2G2uv//A5ne8mHA/90a7fT8NNQ0OWtfejZBFrXj
	xGwGWptSvyKsj68gde/y6dUpglCX1XAZJt3wOQWppXS7F+Tsd6XHoSAZ+6umOyK92/ZVQ1zmRQrpU
	RW++bn0IwF6Lq+UWd4wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFKQ-00000002hb1-1byu;
	Mon, 28 Dec 2026 18:20:14 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFKN-00000002ha3-2Avy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 18:20:12 +0000
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id F203020B716B;
	Mon, 28 Dec 2026 10:20:06 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com F203020B716B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798482007;
	bh=qouaIPDqSaTDt2Cu5/FoTHAPMf/gpY1VHICnYEB9j7M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WIAtnHagJzmdIPbvDWxwK6rtfb/fio3xImv6STHNWeMMMeOwtWJmsd1kRMWKuf5d1
	 2N1UVlE2Oi6RCpVTkyuPU3SMdEx4U6dj3dAgs0n8fG/2QZDCJQo1lH9SZUtZ9+zNmP
	 RyCTmd8FekP07DPN9b4+yeOeEpjYKnkzFiXy/hSw=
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
Subject: [PATCH v2 1/2] arm64: Kconfig: Select IRQCHIP_XILINX_SMMU_CSR for ARCH_ZYNQMP
Date: Mon, 28 Dec 2026 10:20:05 -0800
Message-ID: <20261228182006.1167802-2-ptsm@linux.microsoft.com>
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
X-CRM114-CacheID: sfid-20261228_102011_584972_9B686BE6 
X-CRM114-Status: UNSURE (   7.13  )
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

The Versal NET SMMU interrupts are routed through the SMMU CSR
interrupt controller. Without its driver SMMU is left without
its interrupts.

Select the driver for ARCH_ZYNQMP to get a working SMMU.

Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
---
 arch/arm64/Kconfig.platforms | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82ce..da0c4c769cee 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -470,6 +470,7 @@ config ARCH_XGENE
 
 config ARCH_ZYNQMP
 	bool "Xilinx ZynqMP Family"
+	select IRQCHIP_XILINX_SMMU_CSR
 	help
 	  This enables support for Xilinx ZynqMP Family
 
-- 
2.49.0


