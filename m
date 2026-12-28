Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B10606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 18:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t9gor/Ay;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=LiVZjpX7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dyH0i1/Rdvx9ZK2f8stmx8S0Qo1FeBqiOQ1vZAEB9JI=; b=t9gor/Aya9EHPyGLiEdPeEaTv4
	WEsP2h52Rt/YpI2e11gOy2uhslEZKc9yGoi4Kdl5jjO+ZyvtLiFlGuKRjFhRr3IGi+dAPled1/slb
	gypnp17l+egEZzjjdlS/TY5kLbaTGKSR4Neat7vghXruzyVCEOQ/g/ex3skpYZ2vOJiPlISpu8zwj
	bI2lCHB0RKqlBvJADaM1+voogX6qrXOdrTNSpHNU6/V3K9Ehkqeh9ouLikPnKmbQc8OIu/yHzf9a7
	1ewhM/7g8IMtzDVNJY2YUSYIKQSDEhtGhMKhwyPOTFwyYKmjDn+ztI44zklcTMC3fXiLoxH63n676
	+MaBWl8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFKQ-00000002hb6-1wNl;
	Mon, 28 Dec 2026 18:20:14 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFKN-00000002ha0-2A3c
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 18:20:12 +0000
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id 9EFFA20B7167;
	Mon, 28 Dec 2026 10:20:06 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 9EFFA20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798482006;
	bh=dyH0i1/Rdvx9ZK2f8stmx8S0Qo1FeBqiOQ1vZAEB9JI=;
	h=From:To:Cc:Subject:Date:From;
	b=LiVZjpX7t6TenY9Jn3p724C1fbsTLs5N8aNu5l+IAMaLc3uM4+phKhmQD0hktmFie
	 E/Cb2Dqw9f05Kgr6/sM9kYI6dfFu7TJExIUBqC3eDRVKoU1P9SDAVpd20J5xgMbMvY
	 q6Mfr+w9ZHVzqe5AYZAEn/G+yZsAGgGD0iR9B8ts=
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
Subject: [PATCH v2 0/2] arm64: Route Versal NET SMMU interrupts via the
Date: Mon, 28 Dec 2026 10:20:04 -0800
Message-ID: <20261228182006.1167802-1-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_102011_585294_34083C91 
X-CRM114-Status: UNSURE (   9.26  )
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

The Versal NET SMMU interrupts are gated by a CSR block that
demultiplexes a single GIC SPI. This series adds that block in the DT
and routes the SMMU eventq, gerror and priq interrupts through it, so
each source is handled separately instead of through a single GIC
interrupt.

Patch 1 selects IRQCHIP_XILINX_SMMU_CSR for ARCH_ZYNQMP, so defconfig
and existing ZynqMP kernels get the driver. Patch 2 adds the CSR node
and reparents the SMMU interrupts to it.

The SMMU node is disabled by default, so only boards that enable it are
affected.

Sashiko reported the lack of IRQCHIP_XILINX_SMMU_CSR in v1 and the boot
failure due to it when SMMU is enabled for Versal NET SoC.

Changes in v2:
- Add patch 1: select IRQCHIP_XILINX_SMMU_CSR for ARCH_ZYNQMP, so the
  driver is built in defconfig (review feedback).

Link to v1:
https://lore.kernel.org/linux-arm-kernel/20261228115812.1124767-1-ptsm@linux.microsoft.com/

Prasanna Kumar T S M (2):
  arm64: Kconfig: Select IRQCHIP_XILINX_SMMU_CSR for ARCH_ZYNQMP
  arm64: dts: xilinx: Route Versal NET SMMU interrupts via the CSR

 arch/arm64/Kconfig.platforms               |  1 +
 arch/arm64/boot/dts/xilinx/versal-net.dtsi | 19 +++++++++++++++++--
 2 files changed, 18 insertions(+), 2 deletions(-)

-- 
2.49.0


