Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE48D606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 21:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KMTrS77j;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=ZUgIcZHV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=y5V6ySlPZwUMosd8mht/P5Tn1vxpod41a8XkofVBpmw=; b=KMTrS77jdQKDKFQaozeC3/SSWv
	rWX+Xt5IvZ9teU6zyrDh+DiSbNHL2/k/9u4DVOjvCzWlZtMEy29F2SV+HWFMCZYEwBtrENI9BZuKq
	gIKEsDkfaMY555NSTcvgrV9181PuAIRu+cF7Y9Gkug38IotIP3UWOiFeLVbqHTrC50V6+gamYkVNv
	mZ4LTFg324ROfzCvqyvazZ0YS9KYrnpD+vqShLO/aLzYX2DZfqKrJvZAtRX1BcKbtVdHUfeL77gFj
	bvUmbwC3sA7wpQClW1HQbsGYg34GRXKRTmxA0WiLNMpVx0RwywzZ/RKksgCMNQvwCvFjLFgwljfAX
	yQNirLRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaK1P-000000047Is-2Pne;
	Sun, 06 Dec 2026 21:43:51 +0000
Received: from xs1.mindbit.ro ([80.86.107.70] helo=mail.mindbit.ro)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaK1M-000000047Hy-2lDB
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 21:43:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796593424;
	bh=nmIjoHcqyqfmgTOpoll8acQQJbmh1xfAdPtnzpt1MF0=;
	h=From:Subject:Date:To:Cc:From;
	b=ZUgIcZHVJdByiEGo72ljtCiEMmuTzYgR/9X2CLOrhWLZxSyg1oMoMWzgx+IWofH/4
	 quHBmGNJQJWNKSFn3KyFU/9NTtJ5BDIr3JYStxhgdWQhVytZZPrhN7udvOuRPep7Q0
	 4vz6ATQFMZ57TOc2Kb+4CozrwMIJkBAIhdsxjbVfXYv0rkNKR91jZDaKbgCnqTw830
	 pC7VHzNIpGFnrDFArWvHbhbFIN143QtCUE2oIIQZJ8ZfLLiu3Ss0DJ06WlHSLkJl2N
	 XGyTxTecx+Gn7MBahKKEwcmMkVn29onnqFymohQFpNhwoea/2JvdKNVBgVoZaV0xpr
	 NKgNE3L37dpOA==
Received: from dog.kanata.rendec.net (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 754451C00FA;
	Sun, 06 Dec 2026 23:43:42 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Subject: [PATCH 0/5] genirq/irqdomain: Dispose of irq mappings
 automatically on domain removal
Date: Sun, 06 Dec 2026 16:43:02 -0500
Message-Id: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAObWFWsC/x3MPQqAMAxA4atIZgNtBEWvIg7+pDWDtaYgQvHuF
 sdveC9DYhVOMFQZlG9JcoYCW1ew7nPwjLIVAxlqLZkWRS/UA485Rgk+oWm6fiXXdGQXKFVUdvL
 8x3F63w+YN1TBYQAAAA==
X-Change-ID: 20261206-irq-rm-mappings-0379c2f3721b
To: Thomas Gleixner <tglx@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Zhipeng Wang <zhipeng.wang_1@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Fabien Dessenne <fabien.dessenne@st.com>, Marc Zyngier <maz@kernel.org>
Cc: linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, Radu Rendec <radu@rendec.net>
X-Mailer: b4 0.14.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_134348_876857_1D64D922 
X-CRM114-Status: UNSURE (   8.74  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

irq_domain_remove() does not check for outstanding irq mappings, so any
mapping left behind becomes a dangling pointer to the freed domain
structure and is a prime candidate for a use-after-free. The API
documents this: the caller must dispose of all mappings before removing
the domain. In practice this has led to drivers open-coding the same
remove() pattern - iterate over all hwirqs and call
irq_dispose_mapping(irq_find_mapping()) for each - which is duplicated
code at best, and a silent crash waiting to happen at worst when a
driver gets it wrong or forgets (e.g. stm32mp-exti, patched by patch 5).

Address this by adding a new core domain flag, IRQ_DOMAIN_FLAG_RM_MAPPINGS,
which makes irq_domain_remove() dispose of all irq mappings automatically.
The flag is checked in irq_domain_remove() itself rather than by creating
new devm variants of every domain allocation helper, since the devm helpers
already funnel through irq_domain_remove() and adding parallel APIs would
bloat rather than clean up the code. Automatic disposal currently works
only for linear domains; the core WARNs and skips otherwise (tree domain
iteration would require locking domain->root->mutex, which is already
taken downstream of irq_dispose_mapping()).

With the flag in place, convert the drivers that open-code the disposal,
and add devm_irq_domain_create_hierarchy() so hierarchical domains tied
to a device lifetime no longer need a hand-rolled devm action wrapper.

Signed-off-by: Radu Rendec <radu@rendec.net>
---
Radu Rendec (5):
      genirq/irqdomain: Add flag to dispose of all irq mappings on remove
      irqchip/imx-irqsteer: Use the implicit irq mapping disposal on remove
      irqchip/ts4800: Use the implicit irq mapping disposal on remove
      genirq/irqdomain: Add devm_irq_domain_create_hierarchy()
      irqchip/stm32mp-exti: Use devm_irq_domain_create_hierarchy()

 drivers/irqchip/irq-imx-irqsteer.c |  4 +---
 drivers/irqchip/irq-stm32mp-exti.c | 18 +++++-----------
 drivers/irqchip/irq-ts4800.c       |  7 ++----
 include/linux/irqdomain.h          | 44 ++++++++++++++++++++++++++++++++++++++
 kernel/irq/irqdomain.c             | 41 ++++++++++++++++++++++++++++++++---
 5 files changed, 90 insertions(+), 24 deletions(-)
---
base-commit: 645e24b8905ef7548201ab8262def82a3434d466
change-id: 20261206-irq-rm-mappings-0379c2f3721b

Best regards,
-- 
Radu Rendec <radu@rendec.net>


