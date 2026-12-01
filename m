Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF82606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OYZ6uzJk;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=K6MzPagH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2AoAvn4UaDOanwowV3sMEaBjwDfN9y6edOgIVl/81vE=; b=OYZ6uzJk2pEUXDj/lA8bC9porq
	2+ISHwfZlej3IFMJ+iAwXcTABNNPxLMG3fo6F9ABTgANX5uxw+32NC1FZcqcCFEkh/08ivgTgVoAx
	gY3lH5ybsmJGFDncFb4j0LBtw/i/GBl+azi/eQRWI/p8hd3mSUgJXZ4ornol6u4VzTwQFOowvLgfK
	pREwdN5GIqVsKYw7HskpOcQudtlCjxtn65f5BFJ8m8rsvkIKR4bVs6WSJJzWUGy+9G0sZ8GWiWAJz
	IGP//svEFssLKz/LAEuieGMZM2IALjO7cQDvhyBvrPGRivvblvO9OPfcoCw2BhLGvjc1yJIetyDOM
	nKBNBf/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN0g-00000007m9W-2rcl;
	Tue, 01 Dec 2026 12:31:02 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN0Z-00000007m80-3461
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:31:00 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56af12176;
	Tue, 1 Dec 2026 20:30:48 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: tglx@kernel.org,
	michal.simek@amd.com
Cc: radu@rendec.net,
	maz@kernel.org,
	Zubair.Kakakhel@imgtec.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] irqchip/xilinx: Fix potential stale domain on initialization failure
Date: Tue,  1 Dec 2026 20:30:48 +0800
Message-ID: <20261201-52610d65e6-irqchip-xilinx@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa23196145803a1kunmcc13d12c5309e7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTkpJVh1DSU1IGEgfSElMT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=K6MzPagHh04B1Vsheee6HI9O1v0ire+MMOpVLzWD4vjQiq6w9KMXUQtoHIPPMkpT77fRrRERZE4DyzyOHl7PFQuxsbGk1QmEHHm66QuCYWKkrplX1damCxDpOCu0bP/KPsTJKpfKKddvQlPIkbvB3fN6Z3OqUf60Hx653U4P7Iw=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=2AoAvn4UaDOanwowV3sMEaBjwDfN9y6edOgIVl/81vE=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_043056_147134_10AC94D7 
X-CRM114-Status: UNSURE (   9.73  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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

If mapping the parent interrupt fails, initialization frees the
controller but leaves its IRQ domain registered with the freed
controller as host data.

Remove the unused domain before releasing the controller.

This issue was found by our static analysis tool under development.

Fixes: 9689c99e4950 ("irqchip/xilinx: Add support for parent intc")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/irqchip/irq-xilinx-intc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-xilinx-intc.c b/drivers/irqchip/irq-xilinx-intc.c
index bba6f6dc405e..6f37383122c4 100644
--- a/drivers/irqchip/irq-xilinx-intc.c
+++ b/drivers/irqchip/irq-xilinx-intc.c
@@ -229,7 +229,7 @@ static int __init xilinx_intc_of_init(struct device_node *intc,
 		} else {
 			pr_err("irq-xilinx: interrupts property not in DT\n");
 			ret = -EINVAL;
-			goto error;
+			goto remove_domain;
 		}
 	} else {
 		primary_intc = irqc;
@@ -239,6 +239,8 @@ static int __init xilinx_intc_of_init(struct device_node *intc,
 
 	return 0;
 
+remove_domain:
+	irq_domain_remove(irqc->root_domain);
 error:
 	iounmap(irqc->base);
 	kfree(irqc);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

