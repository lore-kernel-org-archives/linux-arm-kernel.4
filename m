Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65E5606A331
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 13:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jZd1IjfB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niAP9Uyc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UuL73oPO6VEJ8DVurDkGNMT9FlmOFb8ap62lsWtcoio=; b=jZd1IjfBwtRWOqwcluFBb2YM4z
	b/F14HO8EUTo/4T1AxoW3sZWgQZYZsIhqyetq8oPs3qdBvCEc/l55mCKltlNug4zm68d2ZC//e7sb
	Oh7Ki1YXEj+1meqNKRUGCexRBbXDR04IRhZ3POVHblmQ820UzWLw+XOaBGVRRWrUMknpTMkJwMVY7
	5yeFSgzraEJa/oSTQfNppO2J6Zb36TeUgkqzbu6fgXchbX4/SVUtVLumA7yaOOR1R8XzfW8TNMzt8
	BYbFhOGNBR132Spzy9ccuAjg7aBkY1WQ3us+udZDNhWaZ7WxDdbsb0LRNa3T363PmG90n9PDYw19Y
	GUKrhXrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkIW-0000000BaBb-2RyD;
	Wed, 02 Dec 2026 13:23:00 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkIU-0000000BaBR-1HAP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 13:22:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 716E061829;
	Wed,  2 Dec 2026 13:22:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9309B1F00896;
	Wed,  2 Dec 2026 13:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217777;
	bh=UuL73oPO6VEJ8DVurDkGNMT9FlmOFb8ap62lsWtcoio=;
	h=From:Date:Subject:To:Cc;
	b=niAP9Uyc7Xo0ELhPY/lFGnMm1U5bxDiUHi812MVpvdbJQuQ47nODrRLfqNPUlFmZb
	 7Q7PNJHsjCPVnws1sxCisHd94/uOyecFOHAoHAkk7NP9wGuG47T2ZdgsslrISde0ta
	 q97k1KiNcPtvm5u/A1XLuZfz22OmYJzI7O/UmeCyd+0971KavkZlyZVefAZcRj7RZ+
	 ch3psDH1eaLXRVio/4yEpKOTt/CG08ZwHHRo1TpUHt4WdM0XBfAFRPdMOKF/m7uO7w
	 dGsibZsntwaxibkV4mTxSQxwKIWusbzjdRaL5A4vvLs1UpA0vTo+6KXPuia0ItPV8O
	 LwaQ5laNJQjMg==
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 02 Dec 2026 14:22:53 +0100
Subject: [PATCH] ARM: bcm: Send the BCMBCA CFE wakeup SGI directly
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-bcmbca-smp-gicv2-v1-1-782c02982a7c@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MSQrDMAwF0KuIv7YgUTOAr1K6iBUl0SIDNphCy
 N0LfQd4N4plt4JIN7JVL34eiNQGgm7TsRr7jEiQRoZWGuGke9KJy37x6lqF+1efhrnTUXRBIFz
 ZFv/+y/fneX6h2ZkOYgAAAA==
X-Change-ID: 20261202-bcmbca-smp-gicv2-535b6d4c72cf
To: Ho Jie Feng <hjf3108@gmail.com>, Marc Zyngier <maz@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: linux-arm-kernel@lists.infradead.org, Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0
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

The GICv2 driver learns a CPU's target bit when that CPU starts.
Before then, its provisional target mask can address multiple CPU
interfaces. CFE wakes the secondary when an interrupt arrives, so
use an explicit target for this first SGI.

Map the Cortex-A7 GIC distributor using the CPU node's interrupt
parent in DeviceTree. On BCM6846, CPU1's hardware ID selects target
bit 1. Keep the barrier that completes the CFE mailbox write before
sending SGI 0 directly to that target.

Suggested-by: Marc Zyngier <maz@kernel.org>
Link: https://lore.kernel.org/linux-arm-kernel/20261123142203.3860616-3-hjf3108@gmail.com/
Fixes: db4d1458f203 ("ARM: bcm: Add CFE SMP support for BCMBCA")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
An LLM assisted in authoring the patch.

Jie can you test this on your hardware?
---
 arch/arm/mach-bcm/board_bcmbca.c | 43 ++++++++++++++++++++++++++++++++++------
 1 file changed, 37 insertions(+), 6 deletions(-)

diff --git a/arch/arm/mach-bcm/board_bcmbca.c b/arch/arm/mach-bcm/board_bcmbca.c
index 248b8bd77645..5b21629446c6 100644
--- a/arch/arm/mach-bcm/board_bcmbca.c
+++ b/arch/arm/mach-bcm/board_bcmbca.c
@@ -1,8 +1,12 @@
 // SPDX-License-Identifier: GPL-2.0-only
 // Copyright (C) 2024 Linus Walleij <linus.walleij@linaro.org>
 
+#include <linux/bits.h>
 #include <linux/io.h>
+#include <linux/irqchip/arm-gic.h>
 #include <linux/of.h>
+#include <linux/of_address.h>
+#include <linux/of_irq.h>
 #include <linux/smp.h>
 
 #include <asm/mach/arch.h>
@@ -29,15 +33,19 @@ static void __init bcmbca_map_io(void)
 }
 
 #ifdef CONFIG_SMP
+#define BCMBCA_SGIR_TARGET_SHIFT	16
+#define BCMBCA_WAKEUP_SGI	0
+
 static int bcmbca_boot_secondary(unsigned int cpu, struct task_struct *idle)
 {
-	struct device_node *np;
-	void __iomem *mailbox;
+	unsigned int hwid = cpu_logical_map(cpu);
+	struct device_node *np, *gic_node;
+	void __iomem *mailbox, *gic_dist;
 	u32 release_addr;
 	int ret;
 
 	/* CFE has already powered up CPU1 and left it waiting in WFI. */
-	if (cpu_logical_map(cpu) != 1)
+	if (hwid != 1)
 		return -EINVAL;
 
 	np = of_get_cpu_node(cpu, NULL);
@@ -45,15 +53,30 @@ static int bcmbca_boot_secondary(unsigned int cpu, struct task_struct *idle)
 		return -ENODEV;
 
 	ret = of_property_read_u32(np, "cpu-release-addr", &release_addr);
-	of_node_put(np);
 	if (ret) {
+		of_node_put(np);
 		pr_err("CPU%u: missing or invalid cpu-release-addr property\n", cpu);
 		return ret;
 	}
 
+	gic_node = of_irq_find_parent(np);
+	of_node_put(np);
+	if (!of_device_is_compatible(gic_node, "arm,cortex-a7-gic") ||
+	    !of_device_is_available(gic_node)) {
+		of_node_put(gic_node);
+		return -ENODEV;
+	}
+
+	gic_dist = of_iomap(gic_node, 0);
+	of_node_put(gic_node);
+	if (!gic_dist)
+		return -ENOMEM;
+
 	mailbox = ioremap(release_addr, sizeof(u32));
-	if (!mailbox)
+	if (!mailbox) {
+		iounmap(gic_dist);
 		return -ENOMEM;
+	}
 
 	/*
 	 * The CFE stub reads GPIO GeneralPurpose after an interrupt and
@@ -62,8 +85,16 @@ static int bcmbca_boot_secondary(unsigned int cpu, struct task_struct *idle)
 	 */
 	writel(__pa_symbol(secondary_startup_arm) & ~1, mailbox);
 	dsb(sy);
-	arch_send_wakeup_ipi_mask(cpumask_of(cpu));
+
+	/*
+	 * The integrated Cortex-A7 GIC uses CPU1's hardware ID as its
+	 * target bit. Linux has yet to discover that CPU's GIC target.
+	 * Use SGI 0, the same interrupt as the ARM GICv2 wakeup IPI.
+	 */
+	writel_relaxed(BIT(BCMBCA_SGIR_TARGET_SHIFT + hwid) | BCMBCA_WAKEUP_SGI,
+		       gic_dist + GIC_DIST_SOFTINT);
 	iounmap(mailbox);
+	iounmap(gic_dist);
 
 	return 0;
 }

---
base-commit: 21f8531821461fa0c05e4605c01d8d56d28b514e
change-id: 20261202-bcmbca-smp-gicv2-535b6d4c72cf

Best regards,
--  
Linus Walleij <linusw@kernel.org>


