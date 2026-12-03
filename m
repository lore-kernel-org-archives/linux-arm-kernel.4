Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C375606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 02:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uYXO2hbb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7x4S0vm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZtgO1bzT7DtW9MQoD51KKaJ+CbS7E94tVpx9TVFVS9g=; b=uYXO2hbbC0et93Z0ghRRhDTn7X
	zXPmyH+OyXRwpiipecu4PKxVn7c42SqANB8G+6qUlal9bp6KDLUaY3/wOgwuzhX+6t65nht9GXYuC
	u+IpueM06+/gjnrpjTvMgBXYk2e84GQc8mA2h+L9HsIZjOGXP0sWvBiPa/WJxGCwul0T62f5+CzBn
	YaxqOXiva/ufoXxIHlZn1fLOvglpX3xVYAkgHrIzPB8h+rTJMEZNzoipPESTe1Ug64JDO7PwNWPAf
	zpcb0chVr/bzIQ7uC8KWhSVPjh7PzxXSDnmkR/uICTrnmaNEnlDw65HmJZsYc9S/ReZeA+1OZmjFT
	CebL72LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwhy-0000000DFiP-0bDt;
	Thu, 03 Dec 2026 02:38:06 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwhw-0000000DFhR-0U7H;
	Thu, 03 Dec 2026 02:38:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6584B621CC;
	Thu,  3 Dec 2026 02:38:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796265483;
	b=Z+wJQr/f/50UDlgg2CsMM0CtDMHLWbO1x4kzkg+dMi9KWBEvLns6OjbdaNJb7IExeJ0S
	 /V1bZs8IxXfrz6ttciy3cAOaRBip115JZLUlU0qL5bIG+/faOLm+9VCrP4L+cWP5eCi+N
	 32DchzmisK+WEY1LtBl9o8tNZqbRec6sj+WXxBes/1qXPgybcl+CYcdN9F5CbgPKZx9T7
	 6u6KvG1LUlrbXds6EaQA73A2SXi+59qgEzzPenW9htyVFY3stFsKvunGeG+dbUFIECp7F
	 wjyHvi4ncsQ2hI17ETMeNzFPEX3TJHYZ9uNIfmIeIHuimeoJLtKE6XSK9oAb2NXfVZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796265483;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZtgO1bzT7DtW9MQoD51KKaJ+CbS7E94tVpx9TVFVS9g=;
	b=wznYgUR8jWYVEdPLYkpDsN0jo4YEFWfIOCU1/sin0K+C9IwqH9ki1M8H+yu9XWtK0nQ5
	 +9Ll6vFUn3W9GHDpR/u5NDpgdWVelXM5YIwj0f4n09xLi1pfxPi1D/KNXy2V+j7vdUy3B
	 7yldk3lY3RA9lMvPD/c/a506DJWLZKgQUGZZCmlLLmn2u4gU8KemSfWLzwwOAsJdNmbRr
	 QqswJidEJ2ACWu/RtAijDPIRV1KV2mlJVmbdUGPJXfu+OeX6VTYABz0DWKHASXrv49HVI
	 FiY541L7CXcYd5lLLcZZikp/z0yPF2tRQDVnuajK8AGdeNht0A/kP7F/Cpj1kiDrUsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF82E1F00896;
	Thu,  3 Dec 2026 02:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796265483;
	bh=ZtgO1bzT7DtW9MQoD51KKaJ+CbS7E94tVpx9TVFVS9g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=G7x4S0vmcqg2VM1L3aDFhRsgGWO/7+yK3BajyCdPDlLh3RIVwtEhqGOda+W+8Mg9e
	 nJz1yr1mfpMlIC2AwWUA0jlffIjQmIZapc9eTfZxREJMw9zntrBlC0EAvxXvWXYFvZ
	 8y4yO5OYSf+6MkSjLKR7nZotMemv6/WyUR6XMTuNRVQuSt6eKI9U6tC48634ZsaAJq
	 5nE2Ifv34/u4bXD/hdXCpvCYq2ANX+uoDPaUpKcmsNAxdWDb6m8MAP4M1DaCz2AnOK
	 oXlCdmSgRdfO6f9gmbprIvEp8i8e/fsBwqy1g4kD+/0Y1zpgZOZp/Hi/kSlaQKObVO
	 xE5atapjJlBQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6602C4F76D;
	Thu,  3 Dec 2026 02:38:01 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 02:38:01 +0000
Subject: [PATCH v2 1/3] iommu/rockchip: Rate-limit the page fault reports
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-iommu-rockchip-faults-v2-1-40e11e3132ef@gmail.com>
References: <20261203-iommu-rockchip-faults-v2-0-40e11e3132ef@gmail.com>
In-Reply-To: <20261203-iommu-rockchip-faults-v2-0-40e11e3132ef@gmail.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>, 
 Jeffy Chen <jeffy.chen@rock-chips.com>, Tomasz Figa <tfiga@chromium.org>
Cc: Simon Xue <xxm@rock-chips.com>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796265480; l=3331;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=CNBQuQTHum8IDY8YacM9SpJ1V4j4NbE25qrUaFiL7h4=;
 b=KU8DKhYU/B+E40/w85NsnJsyNfxbn3RcQWiGPbUECQGkzoSM9RStqnSFQCUwVTQeMRC3yv54R
 c/EZLyo94YpAjqSqISXSg0g+6FHIz2P4mO+SWK53DRDLUIj1oaSutOF
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: aiyengar1990@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

rk_iommu_irq() prints three lines per page fault from the hard
interrupt handler, now with iommu->lock held. A VEPU121 core on RK3588
that kept faulting took 149 faults in its 2 s timeout, and a 115200
baud console kept the CPU in the handler for about all of it.

Print at most DEFAULT_RATELIMIT_BURST reports per
DEFAULT_RATELIMIT_INTERVAL and IOMMU, BUS_ERROR included.
report_iommu_fault() is still called for every fault.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 45d78fca6758..1509b4527be9 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -23,6 +23,7 @@
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/ratelimit.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/string_choices.h>
@@ -117,6 +118,7 @@ struct rk_iommu {
 	struct iommu_domain *domain; /* domain to which iommu is attached */
 	spinlock_t lock;
 	const struct rk_iommu_ops *rk_ops;
+	struct ratelimit_state fault_rs; /* for the fault reports */
 };
 
 struct rk_iommudata {
@@ -606,6 +608,7 @@ static irqreturn_t rk_iommu_irq(int irq, void *dev_id)
 	u32 int_status;
 	dma_addr_t iova;
 	irqreturn_t ret = IRQ_NONE;
+	bool print;
 	int i, err;
 
 	err = pm_runtime_get_if_in_use(iommu->dev);
@@ -632,11 +635,14 @@ static irqreturn_t rk_iommu_irq(int irq, void *dev_id)
 			flags = (status & RK_MMU_STATUS_PAGE_FAULT_IS_WRITE) ?
 					IOMMU_FAULT_WRITE : IOMMU_FAULT_READ;
 
-			dev_err(iommu->dev, "Page fault at %pad of type %s\n",
-				&iova,
-				str_write_read(flags == IOMMU_FAULT_WRITE));
-
-			log_iova(iommu, domain, i, iova);
+			/* A faulting master faults again at once; don't print every time */
+			print = __ratelimit(&iommu->fault_rs);
+			if (print) {
+				dev_err(iommu->dev, "Page fault at %pad of type %s\n",
+					&iova,
+					str_write_read(flags == IOMMU_FAULT_WRITE));
+				log_iova(iommu, domain, i, iova);
+			}
 
 			/*
 			 * Report page fault to any installed handlers.
@@ -646,14 +652,15 @@ static irqreturn_t rk_iommu_irq(int irq, void *dev_id)
 			if (domain != &rk_identity_domain)
 				report_iommu_fault(domain, iommu->dev, iova,
 						   flags);
-			else
+			else if (print)
 				dev_err(iommu->dev, "Page fault while iommu not attached to domain?\n");
 
 			rk_iommu_base_command(iommu->bases[i], RK_MMU_CMD_ZAP_CACHE);
 			rk_iommu_base_command(iommu->bases[i], RK_MMU_CMD_PAGE_FAULT_DONE);
 		}
 
-		if (int_status & RK_MMU_IRQ_BUS_ERROR)
+		if ((int_status & RK_MMU_IRQ_BUS_ERROR) &&
+		    __ratelimit(&iommu->fault_rs))
 			dev_err(iommu->dev, "BUS_ERROR occurred at %pad\n", &iova);
 
 		if (int_status & ~RK_MMU_IRQ_MASK)
@@ -1278,6 +1285,8 @@ static int rk_iommu_probe(struct platform_device *pdev)
 
 	iommu->reset_disabled = device_property_read_bool(dev,
 					"rockchip,disable-mmu-reset");
+	ratelimit_state_init(&iommu->fault_rs, DEFAULT_RATELIMIT_INTERVAL,
+			     DEFAULT_RATELIMIT_BURST);
 
 	/*
 	 * Take every clock the devicetree provides.  Most IOMMU instances

-- 
2.55.0



