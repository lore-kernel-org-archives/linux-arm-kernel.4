Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E83AF606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 18:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v0haBzER;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEbuDzbi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Subject:Cc:To:From:Date:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uH2YFmfXhbdS7qjQC+7nEVHsZc7ERbc8vcDW7DeM6Go=; b=v0haBzERoW2gdKPZ74onCJmFXD
	oSta+rwblU0+rKHGKYYQsU03LhmAEmS6fiNiQLKKQLMDPZtoCAqugBvBY4A99SGDqm3xQ40DpQtmF
	Qeq9YmCy3aH7xpDffY0id9w8/lK+RRhLIEt61o8SXwinYd4dL1tnQmDigK/S8GvGYDcIzRlWSVI8L
	mntLTRs5WCrcRauF/sbFROZyNW/IKMm7HbAZuXvAXTOweWezfzD+XHySASsUPJYNl8elB5Vxf79/P
	YItN3ffwajnuqjVzqkobRbgNSYtiZblR9yvVj78IUHlgxQ4XpqJS5Ji64rdS5wmarSBuvGXqtx+Oo
	nfkwtFhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnAo-0000000FaTS-48rP;
	Thu, 24 Dec 2026 18:04:19 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnAl-0000000FaSn-48rA
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 18:04:17 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-38aa699ce1cso5131648eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798135455; x=1798740255; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:subject:cc:to
         :from:date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uH2YFmfXhbdS7qjQC+7nEVHsZc7ERbc8vcDW7DeM6Go=;
        b=lEbuDzbiVel7t+Dd9ublOZRNhMJio7SQrimVIhij06ZcfxCtgImxuZBGIsIMM8M8R5
         8skrvF5IFL6a+7OYmAYuOuNRcK1+4nZZs9jgy0dfsFwEb7aOJ2Oc5806gvji8uu1RZLp
         KiOxhj/LFzeRw6U3aO5hmuDDibCSiTEjCMhwVeX+xY8Th9KS1srhYEqvys8OSvuqvj45
         J5kOUu1kxUMABi2MvBhEiLS+Q/fxDjA3gHr+XUAjPlT/1DuaBlTVseq7CsdAaOWR2fC+
         +x3TTSaUB5tE9mrCSws4adlmNv/D1Hil1HzpMOtFxnUDjNS/J95Y7iSSEra/PsSjz36i
         TpjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798135455; x=1798740255;
        h=content-transfer-encoding:mime-version:message-id:subject:cc:to
         :from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uH2YFmfXhbdS7qjQC+7nEVHsZc7ERbc8vcDW7DeM6Go=;
        b=bs99oQtVhoxKvrCY3R6gl+2bef/t+CIHQYyh/uAt3YWzFvc0d7lnPGt1ohczB0hC/0
         jWCqjGhT9zfcb9stYt5PVfKrTAelEsfJOJvVeCZzp7OkInGsl/1fjNcuhYuKZtrS7wlx
         bg5pFzcF1WWO3uvISTwufOGzVGR0eIO4rA8XZpBDmQj7NI+UDx4vGwuVICt4xO3FnQsv
         Nd3wz1LzEsbEhKmK92VvUOtYVlYWIZpCfZRDdfxjUpSzj3YgXEfPrCqZKnrLXhSXTkLl
         NZFXK3ZOGhKn4d6U3zxyTgd8EsyGZk4Bdxk6Ss/L46U/p950DwcbfggcpaHZGRle7lZ+
         BHRQ==
X-Forwarded-Encrypted: i=1; AL+hErGyyB7xl9LD2eLbzzB5arYWpGZJ7SeKXN74BqQnLOUsB03/jv0vdHli6wr5bElxndKPQpFuLTxHnVjjXtJlDJoC@lists.infradead.org
X-Gm-Message-State: AB4q+uGmmMog4ipWnXdBvZv/7WOLj6msg1LaSOCpxoHT6+PH+6FZ3TRD
	VD3vtMGLgTRcw86mb2hTMplr9pNiNw9LR1MKlVmFht1wuIs0CVsRngRv
X-Gm-Gg: AZFdTZdw9yu+E4K8ogSnjK87xSHUR0jd4gzOrlRMBu6zrJJAUXhD6XNG83PWZQf3ULb
	uB76+GgTCzlAxdMefl/G+vrFB9V3JErWArZ110mxUgx0lkojwy2jgEkVF4+lqG2Af7UsEjubiM9
	uRW3Y6dvjUarzMhiViOiiOQmRCAFixCoZHLFCoRoyX3uKe4ytReV1APZrnqjxDp+EdfaPzZRV+S
	468ZpiifRhgGFZ426ymvHQ0dJ3lM5fN9jgpDV7XwlzIOMK0tQ6sWFDrPKMNXyKqMZmM5qACmVGZ
	DODMZavQ0UlSaHrB85F2vxOYL0g9H9/UP245g2O/5M5hBGuA4AO4mWe+KIBPR7QMXSAMlA6bJWy
	t0XRbpXAaVAuJ68Cto8UaA4BYiMd6egNpEeK2EVnd4VlnFNuTaEJGyHE//Q3QWTeEjllORFpygi
	gEO1Py1bUenE059BMtC/n/2jTos8hBxBjj3nlGL8mSwv0lxcJJ7jim65lyU/cCiluMAOUIRkBpm
	/MovMYd+0auftGScOK4e48ycf4mNdKRapwHgrGQu8/XCyIPYDHUO+FxdomXxNOprITYcgz7B3wH
	/kpppby7i0KP+V9iGs3bT9Xc8m0hkCnPtKzBKFb0IIEWEN+VxmZT64XVCg==
X-Received: by 2002:a05:7300:2302:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38b145b171cmr11823441eec.0.1798135454431;
        Thu, 24 Dec 2026 10:04:14 -0800 (PST)
Received: from dev-F15.. ([103.249.233.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm52040840eec.21.2026.12.24.10.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:04:13 -0800 (PST)
Date: Thu, 24 Dec 2026 10:04:13 -0800 (PST)
X-Google-Original-Date: Sun, 24 Jan 2027 23:33:41 +0530
From: Vasudev Kesharwani <kesharwanivasudev@gmail.com>
To: Andrea della Porta <andrea.porta@suse.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Vasudev Kesharwani <kesharwanivasudev@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Phil Elwell <phil@raspberrypi.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] misc: rp1: Add irq_set_affinity support
Message-Id: <20270124180341.20193-1-kesharwanivasudev@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_100416_040583_65E9F476 
X-CRM114-Status: GOOD (  14.26  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rp1_irq_chip does not implement .irq_set_affinity, so the affinity of
any RP1 interrupt (Ethernet, USB, GPIO, ...) cannot be changed. Writing
to /proc/irq/N/smp_affinity fails with -EPERM and irqbalance cannot
spread the interrupts, leaving them all on the CPU they started on.

Each RP1 interrupt is backed by its own PCIe MSI-X vector, whose parent
interrupt controller already supports changing affinity. Forward the
request to that vector, the same way rp1_mask_irq() and
rp1_unmask_irq() forward mask and unmask, and copy the parent's
effective affinity so that it reflects the CPU actually chosen rather
than the requested mask.

Tested with a mainline v7.4-rc7 kernel on a Raspberry Pi 5 (BCM2712
D0), using the Ethernet interrupt (RP1 hwirq 6). Without this patch,
writing to /proc/irq/<eth0>/smp_affinity fails and
effective_affinity_list is empty. With it, the write succeeds,
effective_affinity_list reports the CPU actually targeted, and under
traffic the interrupt count increases only on the selected CPU for
each of CPU0-CPU3.

The Raspberry Pi downstream kernel already supports this.

Signed-off-by: Vasudev Kesharwani <kesharwanivasudev@gmail.com>
---
 drivers/misc/rp1/rp1_pci.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/misc/rp1/rp1_pci.c b/drivers/misc/rp1/rp1_pci.c
index 196393730038..6a0bfa2e4e47 100644
--- a/drivers/misc/rp1/rp1_pci.c
+++ b/drivers/misc/rp1/rp1_pci.c
@@ -90,11 +90,30 @@ static int rp1_irq_set_type(struct irq_data *irqd, unsigned int type)
 	return 0;
 }
 
+static int rp1_irq_set_affinity(struct irq_data *irqd,
+				const struct cpumask *dest, bool force)
+{
+	struct rp1_dev *rp1 = irqd->domain->host_data;
+	struct irq_data *pcie_irqd = rp1->pcie_irqds[irqd->hwirq];
+	int ret;
+
+	if (!pcie_irqd || !pcie_irqd->chip->irq_set_affinity)
+		return -EINVAL;
+
+	ret = pcie_irqd->chip->irq_set_affinity(pcie_irqd, dest, force);
+	if (ret < 0)
+		return ret;
+
+	irq_data_update_effective_affinity(irqd, irq_data_get_effective_affinity_mask(pcie_irqd));
+	return IRQ_SET_MASK_OK_DONE;
+}
+
 static struct irq_chip rp1_irq_chip = {
 	.name		= "rp1_irq_chip",
 	.irq_mask	= rp1_mask_irq,
 	.irq_unmask	= rp1_unmask_irq,
 	.irq_set_type	= rp1_irq_set_type,
+	.irq_set_affinity	= rp1_irq_set_affinity,
 };
 
 static void rp1_chained_handle_irq(struct irq_desc *desc)
-- 
2.34.1


