Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D47D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 01:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zd/VpaXk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dm4yOE/y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rIX5sad4+MR78MwMgTHSoNFju5/TM6vxtqT9XJ12W8U=; b=zd/VpaXkGAJ5sjsOW3/i0PMoEO
	BOxt/XzySl1oEeTU8pPe9bk9IaU+7cwYRZfQx15l7CB1FFw1FqiphDUcmzAn5fkPDQaRe9uTZ18Ln
	K7OUzJAZEIsFR3Vp2rk61QgYIgK9ft7lLv9y61zGLVoVZ9vn6t+hnLzXUpngtj8qB6cnbyOG/HOAZ
	jY3UEiOzz3xPxcmbT+DL+11ph2F98pYx+GIhGNFXdE+xZS0PHPoswgfva8s1wnlyRXp12aSAhxYzv
	h/Pg0szCpmhtDKvziGKOQ3skRU67/sXA2Fm4OVMrMAEhU/56zquqMNKV+Rr11OI/3lZlL30tJWcy0
	XGLHHAEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa0t0-000000034d8-42gV;
	Sun, 06 Dec 2026 01:17:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa0sz-000000034cB-0uME;
	Sun, 06 Dec 2026 01:17:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E42BA4056A;
	Sun,  6 Dec 2026 01:17:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796519872;
	b=hvbuwH8ihbhfRY8KD4QiiR7KHJ3hNM9FZ5D1CiqqviqeFN+SBIDbnimpp6+fwfZ/mazm
	 FOeoRlQTPk79n4VjEGjA8cFCRGXGbSYwq7za+Czm3DJcN/3GC9m/gyw1puluMc6Xzy92I
	 e/6y7axghzJ8iyhfu7+5kVBNRS71+Zsv3L0trgV2y7cN/ZbDM/5SOJm181Kr5NsnZRmaQ
	 ljkYNEHRwIue+FWTWlfJ1gl3pM6ohEt6c67MGX5AC+UBZ6OE+Wnu4+APt/ZpZaB681WQF
	 bSJH3CU71mu8o7jx+7S5qcod8oBCKxLJcXPKghZzuWfWdhd0JqyQs0cSM/cQ5Js32Sg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796519872;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rIX5sad4+MR78MwMgTHSoNFju5/TM6vxtqT9XJ12W8U=;
	b=xYCIi7zVBuLx95y1B2HkhtpxrPrhS9EAsBk3KR5iWZA5la5KszG7YjKfoIU69KQ24IpA
	 MyTy8b2uAp/VjWHefYK3rJ/BiVsPoyI6WESgq7ud0gzlL+WprvF7dHwQShfJzsK/xWOqK
	 QICZWH8mA4ozVc6Zcp9ZeOcyX+LxW8XUzRMFpPjbgHZS+LGAb9FMFemJ4TXiTaV6Iyerz
	 zdqkkd+69INLUH3i6MtomkvkI0hzIRzuS+tDDDJDnnkAaPLlCnS05dw7zMHUpClxikVUg
	 IaBrQQVQ8sU8vwZhkSCvuOI57E4NJRTUIzWb9VWevhI+FLMReyeJ8F76SpLvEc4WJLg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 328671F0093B;
	Sun,  6 Dec 2026 01:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796519872;
	bh=rIX5sad4+MR78MwMgTHSoNFju5/TM6vxtqT9XJ12W8U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Dm4yOE/yiF7YnVLnCI35Uxj+MlFdDTJHcaXaqn37Yg1aOguzBaic7weJHw+FA2u3L
	 HT9moR34sEKbJGhLRWTJqlsph7vwvpFoWdEE484aEULveZhENhvSHOzkOKIF953SD9
	 S82vgOAyq5pC42BUjA29OcmJk/34BJCbQ4MmAS4jOp7P/5pijqn9ejgPRMC1j6qCH4
	 /PzcvxcJA/hFIO1d+qWoqiLzyRCBwGFpt/WxARfxBt2QjY2NoQ4cIGP7j8dyuR5biB
	 XHOC0fBefv7N4WkueOp45EaKMLKGR5izfvh/tRKgqPEdwTidIiWjd/1vPDUvn4d8H8
	 1N88w4UgDHyXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B242550548;
	Sun,  6 Dec 2026 01:17:51 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 01:17:52 +0000
Subject: [PATCH v3 2/4] iommu/rockchip: Rate-limit the page fault reports
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-iommu-rockchip-faults-v3-2-c74f38a3b6eb@gmail.com>
References: <20261206-iommu-rockchip-faults-v3-0-c74f38a3b6eb@gmail.com>
In-Reply-To: <20261206-iommu-rockchip-faults-v3-0-c74f38a3b6eb@gmail.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>, 
 Jeffy Chen <jeffy.chen@rock-chips.com>, Tomasz Figa <tfiga@chromium.org>
Cc: Simon Xue <xxm@rock-chips.com>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796519871; l=3051;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=fwvB/RVFzlkFc5G0ZU3tFcWpJLXMyAJHBgL2AXTPwVA=;
 b=pOVgBegy2nxSEyrsXk/MsYgx+K3T48Tm8oIddignapc+PXZpzr0PyIEVoZUJHyc6opanKiuTJ
 eNCZZEMoXcdAoYaKmyPtxEJJaEuS6A8o7N2tctlWQ+nNieb2wAlNABN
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
DEFAULT_RATELIMIT_INTERVAL and IOMMU. BUS_ERROR stays unlimited, it is
not part of the fault storm. report_iommu_fault() is still called for
every fault.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index c9e1183daa5f..1dc4fb8fb476 100644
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
@@ -646,7 +652,7 @@ static irqreturn_t rk_iommu_irq(int irq, void *dev_id)
 			if (domain != &rk_identity_domain)
 				report_iommu_fault(domain, iommu->dev, iova,
 						   flags);
-			else
+			else if (print)
 				dev_err(iommu->dev, "Page fault while iommu not attached to domain?\n");
 
 			rk_iommu_base_command(iommu->bases[i], RK_MMU_CMD_ZAP_CACHE);
@@ -1278,6 +1284,8 @@ static int rk_iommu_probe(struct platform_device *pdev)
 
 	iommu->reset_disabled = device_property_read_bool(dev,
 					"rockchip,disable-mmu-reset");
+	ratelimit_state_init(&iommu->fault_rs, DEFAULT_RATELIMIT_INTERVAL,
+			     DEFAULT_RATELIMIT_BURST);
 
 	/*
 	 * Take every clock the devicetree provides.  Most IOMMU instances

-- 
2.55.0



