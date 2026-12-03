Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F95606A681
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I5xRZGhu;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IeajqboM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Z2c6jlI6uwF0qJG4MxFdAjLBJv0n6R5iOkvvMmr8mOw=; b=I5xRZGhu7sYHbnVQRuAonavZXg
	sk9M3T4nBlv470woojLugP99UERjWqf341xIWLIyfesUXyV58nWPUyYe1gG2NuaBKk9r/ThIhW7mu
	krWHgwHLUD4ylgw3H4VrfILyv9GOomoAhmfw+uAe3NxF0hdrgKXgDW7xC6yL7YEyOSkckzDxo1YtI
	YwEzs7hyD+EcrBimKHraXmXhUDjzKNPralO80eZ95K6R+Wyb8yxC6vNT1dYhTMLFRj4Bpl0idAiwR
	aMtRZVKGLxI/0H85JsKgKPIUD9k4w79y/N+S+WKrpWTdXzh3E3IGdQKWKxO339AB3lXgeLyaD9oR+
	HzqvS79Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ764-0000000Emtg-1SbY;
	Thu, 03 Dec 2026 13:43:40 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ760-0000000EmsK-1yUt
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:43:39 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AD010497;
	Thu,  3 Dec 2026 05:43:32 -0800 (PST)
Received: from login2.euhpc2.arm.com (login2.euhpc2.arm.com [10.58.100.22])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 22A483F7D8;
	Thu,  3 Dec 2026 05:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305415; bh=9atIVMouZKorWK/jevrWgWaLzBAXNQF2gDVVYs/3qQw=;
	h=From:To:Cc:Subject:Date:From;
	b=IeajqboMBWwVktnX27/RICALMQJHh9YUAd4aaTBOuWCOCeADYxeeENnvxinkY3PsG
	 CxfCRaJiOgAeXIev9mxRIPJu+9t1SO4NB8P20B6GQ8xcjtHhE5HpfIPd9s82HViLVa
	 1RNi42f3oHInPGZ3fLU9RxId7P7gV7H7EkGK7lQw=
From: Vladimir Murzin <vladimir.murzin@arm.com>
To: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	radu@rendec.net,
	tglx@kernel.org,
	lpieralisi@kernel.org,
	maz@kernel.org
Subject: [PATCH v2] irqchip/gic-v5: Rename gicv5_hwirq_init() to gicv5_hwirq_set_priority()
Date: Thu,  3 Dec 2026 13:43:19 +0000
Message-Id: <20261203134319.126071-1-vladimir.murzin@arm.com>
X-Mailer: git-send-email 2.24.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_054338_021821_CA863B71 
X-CRM114-Status: UNSURE (   9.02  )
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

Once here add compile time check to prevent accidental misuse.

Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
Acked-by: Marc Zyngier <maz@kernel.org>
---

Changelog:

 v1 -> v2
    - Turned runtime check into compile time check (Lorenzo)
    - Added tags, yet please shout if I should have not done that (Marc)
    - Updated commit message about added check.

 drivers/irqchip/irq-gic-v5.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5.c b/drivers/irqchip/irq-gic-v5.c
index 8c0303af71e7..f51e94f041ae 100644
--- a/drivers/irqchip/irq-gic-v5.c
+++ b/drivers/irqchip/irq-gic-v5.c
@@ -85,16 +85,17 @@ static void gicv5_ppi_priority_init(void)
 	isb();
 }
 
-static void gicv5_hwirq_init(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
+static __always_inline void gicv5_hwirq_set_priority(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
 {
 	u64 cdpri;
 
-	if (hwirq_type == GICV5_HWIRQ_TYPE_LPI || hwirq_type == GICV5_HWIRQ_TYPE_SPI) {
-		cdpri = FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
-			FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
-			FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
-		gic_insn(cdpri, CDPRI);
-	}
+	BUILD_BUG_ON(hwirq_type != GICV5_HWIRQ_TYPE_LPI && hwirq_type != GICV5_HWIRQ_TYPE_SPI);
+
+	cdpri = FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
+		FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
+		FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
+
+	gic_insn(cdpri, CDPRI);
 }
 
 static void gicv5_ppi_irq_mask(struct irq_data *d)
@@ -733,7 +734,7 @@ static int gicv5_irq_spi_domain_alloc(struct irq_domain *domain, unsigned int vi
 	irq_set_probe(virq);
 	irqd_set_single_target(irqd);
 
-	gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
+	gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
 
 	return 0;
 }
@@ -824,7 +825,7 @@ static int gicv5_irq_lpi_domain_alloc(struct irq_domain *domain, unsigned int vi
 				    NULL, handle_fasteoi_irq, NULL, NULL);
 		irqd_set_single_target(irqd);
 
-		gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_LPI);
+		gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_LPI);
 		gicv5_lpi_config_reset(irqd);
 	}
 
-- 
2.34.1


