Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBAB606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uG5EveZR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bj1yV8g2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VzUa2rpsRwt2+vX69vKoqie7bnXsDJa4H0egkBT4734=; b=uG5EveZR5E0R11
	J8in9kedZz2rT1DCvnEfX0E4VAzy/T0SVgcmAAulqECYkYEfQiACa5w6+5YY74V1V+SuaufVkoLVj
	SOJpcL4lU4nWmpL3PfmDLKDQ0GjuZ6Zvz/okeqrW4aVUBSdAYp46hN9EB7ZC5DsEUM0OWFyLnF2b9
	dtcx2916+91jp5kgeYrpJcqPGXivaslUFmEdBNuTxd6RaEPpd1HqBg2OAL0MPaoda8pop4QcUxiKV
	ykqrOhW3msTYDV9o8L8qTGctdxlLDCL3p4WfYJrkIZblQIPd/o91QfbZY2u0V+04acpzrc0UU71+M
	MqvKXEMa4HL/KXDhcLHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxAV-00000003r7Y-1lUU;
	Mon, 30 Nov 2026 08:55:27 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxAE-00000003r38-0pqu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:55:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A501061E10;
	Mon, 30 Nov 2026 08:55:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 764DE1F00899;
	Mon, 30 Nov 2026 08:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028909;
	bh=VzUa2rpsRwt2+vX69vKoqie7bnXsDJa4H0egkBT4734=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bj1yV8g2SuhcBcdgbQ+amkZXyF9DKS8FIImpLfsKothDqG4UNSii67AD/3e95qoIH
	 /KRHifDbLMZnRkMcFxqYFFXn9OfQXw0e80aLglyA5Ns+pePxzQL7ap/ZsMKu58OfSC
	 EUtpXEbaJxBGY6J7bYKC82cZuq+tNJQHby/SuDvGVQ7Qs4P5Z7iPyTqmmbgTiy6Ofb
	 EAPdSa4+kp05J3YOfLz6aJ7PekdbrfZ46mZKF8xBggKqiR+HhuW1i2C2+e4YHGSSeZ
	 cRgctXeAfkO8U6GkNTxu41DtyFLVDVicIHEHd1Y5yziaRI6v6We6CWvQSTLIBtvSDc
	 8CWsGJFZM6WWQ==
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
Date: Mon, 30 Nov 2026 09:54:33 +0100
Subject: [PATCH RFC v2 1/9] ACPI: irq: Return -EPROBE_DEFER on missing IRQ
 domain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-acpi-static-table-irq-probe-defer-v2-1-7e854fe7aecd@kernel.org>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
In-Reply-To: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Hanjun Guo <guohanjun@huawei.com>, 
 Sudeep Holla <sudeep.holla@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Leo Yan <leo.yan@arm.com>
Cc: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>
X-Mailer: b4 0.15.2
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

acpi_register_gsi() might fail if the IRQ domain a GSI belongs to has
not been registered yet by the respective interrupt controller driver.

Return -EPROBE_DEFER in this case so that the mapping can be retried
later by deferring the probe for the driver that requested the IRQ
mapping.

Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
---
Cc: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>
---
 drivers/acpi/irq.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/acpi/irq.c b/drivers/acpi/irq.c
index a670722ddd5a..24b0f5b42df0 100644
--- a/drivers/acpi/irq.c
+++ b/drivers/acpi/irq.c
@@ -52,11 +52,13 @@ EXPORT_SYMBOL_GPL(acpi_gsi_to_irq);
  * @polarity: polarity of the GSI to be mapped
  *
  * Returns: a valid linux IRQ number on success
+ *          -EPROBE_DEFER when the domain was not yet registered
  *          -EINVAL on failure
  */
 int acpi_register_gsi(struct device *dev, u32 gsi, int trigger,
 		      int polarity)
 {
+	struct irq_domain *domain;
 	struct irq_fwspec fwspec;
 	unsigned int irq;
 
@@ -66,6 +68,10 @@ int acpi_register_gsi(struct device *dev, u32 gsi, int trigger,
 		return -EINVAL;
 	}
 
+	domain = irq_find_matching_fwnode(fwspec.fwnode, DOMAIN_BUS_ANY);
+	if (!domain)
+		return -EPROBE_DEFER;
+
 	fwspec.param[0] = gsi;
 	fwspec.param[1] = acpi_dev_get_irq_type(trigger, polarity);
 	fwspec.param_count = 2;

-- 
2.53.0


