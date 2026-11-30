Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96BD606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 15:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oVtb75Dl;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Mnftt4HV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d3+0+Uq2eTriRrvEvpbY7pNHoGi7zrlEpLOVvh8zYds=; b=oVtb75DlJGKx4Y
	mluZTi4NE4ogqnL5f5kfLylyJZoot/woUbH34XEcX7v5EQ1HmUkYAWed5lBbGWd74OEh2yMSkXVHD
	seQRYXwTqvXmYpLYptqenSejqDfSJ9DslbR1mIcWH9wjhTgfDhnuxv0GoEnXhNaPX3OW2/7H94e+L
	Q4yIVcfnvNfQKBHTM9Iemq/5yenfSn5fSIbu0ut09NtJzfZYyKTB6UhlR/4HEhVLt2NfLBvPK6Mdo
	MrVuq3Ec2AOobOFqQwmUdpG2LaQN8Pp1kFje9qY/A7V2xdW9+ShYYkc5UBP+iQ84PpYNrme2khx47
	k4ZjYtw8xPJDnL/9uuyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lL-0000000588b-33L8;
	Mon, 30 Nov 2026 15:57:55 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3ka-000000056sc-2kPy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:57:16 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 60E39169C;
	Mon, 30 Nov 2026 07:57:05 -0800 (PST)
Received: from login2.euhpc2.arm.com (login2.euhpc2.arm.com [10.58.100.22])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 8E5A33F86F;
	Mon, 30 Nov 2026 07:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796054228; bh=8PkTu81iYHmDXg+cXWxKV8w6EMZBWjqPDKKWIeFGw98=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Mnftt4HVHZbtSfHwRlfR6pTn4PO4OwtPPOwWOihKOYqDTU4Xc8kx+0q0/FhwKGhRY
	 wp3YRrc8ZQrnhG6Iq5u3TSFtGGVCZXY9DAug8I7XTw9J3CGKtnHrirNFdr7oqn/oiS
	 pgTujOm1c/PJcPFPwBZ3iZ1glViHclNwoDqnwMKs=
From: Vladimir Murzin <vladimir.murzin@arm.com>
To: linux-arm-kernel@lists.infradead.org
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	lpieralisi@kernel.org,
	ruanjinjie@huawei.com,
	liaochang1@huawei.com,
	ashok.raj@oss.qualcomm.com,
	maz@kernel.org,
	kas@kernel.org
Subject: [PATCH v3 43/44] irqchip/gic-v5: Rename gicv5_hwirq_init() to gicv5_hwirq_set_priority()
Date: Mon, 30 Nov 2026 15:55:05 +0000
Message-Id: <20261130155506.118408-44-vladimir.murzin@arm.com>
X-Mailer: git-send-email 2.24.0
In-Reply-To: <20261130155506.118408-1-vladimir.murzin@arm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075708_750703_4FCDFEBA 
X-CRM114-Status: GOOD (  10.72  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit a1ee1a1ca75b ("irqchip/gic-v5: Defer default SPI and LPI
IAFFID programming"), gicv5_hwirq_init() only sets the interrupt
priority. Rename it to reflect its actual functionality.

Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
---
 drivers/irqchip/irq-gic-v5.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5.c b/drivers/irqchip/irq-gic-v5.c
index 8c0303af71e7..14ed0c384f72 100644
--- a/drivers/irqchip/irq-gic-v5.c
+++ b/drivers/irqchip/irq-gic-v5.c
@@ -85,16 +85,18 @@ static void gicv5_ppi_priority_init(void)
 	isb();
 }
 
-static void gicv5_hwirq_init(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
+static void gicv5_hwirq_set_priority(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
 {
 	u64 cdpri;
 
-	if (hwirq_type == GICV5_HWIRQ_TYPE_LPI || hwirq_type == GICV5_HWIRQ_TYPE_SPI) {
-		cdpri = FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
-			FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
-			FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
-		gic_insn(cdpri, CDPRI);
-	}
+	if (WARN_ON(hwirq_type != GICV5_HWIRQ_TYPE_LPI && hwirq_type != GICV5_HWIRQ_TYPE_SPI))
+		return;
+
+	cdpri = FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
+		FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
+		FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
+
+	gic_insn(cdpri, CDPRI);
 }
 
 static void gicv5_ppi_irq_mask(struct irq_data *d)
@@ -733,7 +735,7 @@ static int gicv5_irq_spi_domain_alloc(struct irq_domain *domain, unsigned int vi
 	irq_set_probe(virq);
 	irqd_set_single_target(irqd);
 
-	gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
+	gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
 
 	return 0;
 }
@@ -824,7 +826,7 @@ static int gicv5_irq_lpi_domain_alloc(struct irq_domain *domain, unsigned int vi
 				    NULL, handle_fasteoi_irq, NULL, NULL);
 		irqd_set_single_target(irqd);
 
-		gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_LPI);
+		gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_LPI);
 		gicv5_lpi_config_reset(irqd);
 	}
 
-- 
2.34.1


