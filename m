Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B18606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 21:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MQp79Zks;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=pKItp0cU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RYtSxadwLD3EGnBgAY/gh7sbUubes0/ac/AhwoGRH5Q=; b=MQp79ZksgySkab
	HvPSfeNb877FSqrs/Gn+5Bk+xbFE7nd52gXC0lM+J4RxG0gp2pRo6dDhEIY9g0lcbU81oUtBTQjz+
	oLRXd5F0a5H/KKr7kG8HI1kBeLnBlUAiIejuf2g3rioMhswDzqkj0rCfI4Ut5IxPrus1luYdXpk1I
	qoRLkuqwj16GmqEVYYmbzBW5wpPwXFFvFV8wzwKFECg2gudxxwdKfoer0Xs9k3zxlaUPhRPykMxVL
	njkiewVBo2dWJfChYHcWbar6CZveseDmZZ5Mi+eN/0OYtZXe2V2vh27q6rg45mH3jTLzRpNwC5K0q
	4ChFvot3+XRdCBMJJt2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaK1Y-000000047Nl-0kN5;
	Sun, 06 Dec 2026 21:44:00 +0000
Received: from xs1.mindbit.ro ([80.86.107.70] helo=mail.mindbit.ro)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaK1T-000000047Ji-400H
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 21:43:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796593434;
	bh=52+r98OoknYtl6iBxkUOoJlgtq6G8sxxbO0+lsS9TBk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=pKItp0cUacI1a35/SQppNvBVwxbmJYihev1Fk7rQ5EWHg3sdkzNzH9WwS5RdHAgdE
	 IHkUrupBYqLx0FboPLiVyDiJAKWr4sujqTHy/mixCsA5jEQMsZC3BlIImY4IQupjIM
	 YCVkgt+hZvbMga3g0vzR5avIcjcxEgFZ3n658zjmErG2Mcxy+10zJ/GHAs+HWnnRHe
	 D2RsGUIpDqET7hMQHVKIAQtu7eYLmyzOJAMrUsVZI2SnzjCzCsmwfZUsEIJhj5ZhWC
	 6bifh5jvfyOiqek4hEtKbwdYDwKriaAmiQjT7T0An7kPujGl7VRbOL4tRewOB/QjMH
	 HFRTcAzb9xj/w==
Received: from dog.kanata.rendec.net (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 108ED1C00FA;
	Sun, 06 Dec 2026 23:43:51 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Date: Sun, 06 Dec 2026 16:43:06 -0500
Subject: [PATCH 4/5] genirq/irqdomain: Add
 devm_irq_domain_create_hierarchy()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-irq-rm-mappings-v1-4-47f61a6ef487@rendec.net>
References: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
In-Reply-To: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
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
X-CRM114-CacheID: sfid-20261206_134356_180083_6A063152 
X-CRM114-Status: GOOD (  13.62  )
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

irq_domain_create_hierarchy() has no devres-managed counterpart, so a
driver that wants a hierarchical domain tied to the device lifetime has
to open-code an irq_domain_info and call devm_irq_domain_instantiate()
directly or use devm_add_action_or_reset() and implement a callback.

Add devm_irq_domain_create_hierarchy() as the devres-managed sibling of
irq_domain_create_hierarchy(): it builds the same hierarchical
irq_domain_info and hands it to devm_irq_domain_instantiate(), so the
domain is removed when the owning device is unbound. The return
convention matches irq_domain_create_hierarchy() (NULL on failure).

Signed-off-by: Radu Rendec <radu@rendec.net>
---
 include/linux/irqdomain.h | 41 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/include/linux/irqdomain.h b/include/linux/irqdomain.h
index 6774a8d542b0fa50201cf7f5582667e5a25042c3..290f76352b985ff789f2ae7f7421087252b48110 100644
--- a/include/linux/irqdomain.h
+++ b/include/linux/irqdomain.h
@@ -638,6 +638,47 @@ static inline struct irq_domain *irq_domain_create_hierarchy(struct irq_domain *
 	return IS_ERR(d) ? NULL : d;
 }
 
+/**
+ * devm_irq_domain_create_hierarchy - Add a irqdomain into the hierarchy
+ *                                    and tie it to a device lifetime.
+ * @dev:	Device that owns the domain. The domain is removed via devres
+ *		when the device is unbound.
+ * @parent:	Parent irq domain to associate with the new domain
+ * @flags:	Irq domain flags associated to the domain
+ * @size:	Size of the domain. See below
+ * @fwnode:	Optional fwnode of the interrupt controller
+ * @ops:	Pointer to the interrupt domain callbacks
+ * @host_data:	Controller private data pointer
+ *
+ * If @size is 0 a tree domain is created, otherwise a linear domain.
+ *
+ * If successful the parent is associated to the new domain and the
+ * domain flags are set.
+ *
+ * Returns: A pointer to IRQ domain, or %NULL on failure.
+ */
+static inline struct irq_domain *devm_irq_domain_create_hierarchy(struct device *dev,
+								  struct irq_domain *parent,
+								  unsigned int flags,
+								  unsigned int size,
+								  struct fwnode_handle *fwnode,
+								  const struct irq_domain_ops *ops,
+								  void *host_data)
+{
+	const struct irq_domain_info info = {
+		.fwnode		= fwnode,
+		.size		= size,
+		.hwirq_max	= size ? : ~0U,
+		.ops		= ops,
+		.host_data	= host_data,
+		.domain_flags	= flags,
+		.parent		= parent,
+	};
+	struct irq_domain *d = devm_irq_domain_instantiate(dev, &info);
+
+	return IS_ERR(d) ? NULL : d;
+}
+
 int __irq_domain_alloc_irqs(struct irq_domain *domain, int irq_base, unsigned int nr_irqs,
 			    int node, void *arg, bool realloc,
 			    const struct irq_affinity_desc *affinity);

-- 
2.47.3


