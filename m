Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D9F606A324
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 13:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o9vA8xyS;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UH271Ur2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KhqOuOUwfwNGpEDcUwadEl9dnu2H3ptuD96r9hS6VBY=; b=o9vA8xySkKCHX3
	U+NgRJtt7D3ZretJA9B1QR7e55GeVg1cS+Dp7TnrAIx3Z1SYYz2XQFT+jlLnmlhcmbaoffRRYCTEH
	+Z4JlyABi7ZkotJQ55BMuLc3ZnuoEeJIfIk8H5245oxn2wgCAHl0ZnNM4rb9tbZMzx0UjhNMqimWd
	ry3Hzl6671OytdyikxlfouAFJOHTvWnoJoKfjnGMba1LKXrAaNsHy8Rlj76bkGgBX3Gjhv8BNIFKf
	2PQO3EzwL7p8c8NsDU587u2hkzamP+zxZcPimK2heFVLVmuqX6af/NOzmZ/YjROvLsZDNiGkC+LWi
	5mPTlJ16rDOe7yFqOO3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCh9-00000003cY8-3qKr;
	Sun, 06 Dec 2026 13:54:27 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCh8-00000003cX9-10F8
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 13:54:27 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5B8E51477;
	Sun,  6 Dec 2026 05:54:22 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 2A9403F632;
	Sun,  6 Dec 2026 05:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565265; bh=f0jpimf7IqFIQ/HrjEZQzVeT6SmGvjTxRCEYuP4rhiw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=UH271Ur2ZOW1DjIj9/3rmhiE2XSdRlRg67IruswJlELUWEc4hZpb5brRdOK1CnQE3
	 o7Jm3QjEfOE/YNtfy3M1N3FXmeJy+SkZ9rHnLDVfO2OhxEkT7bnPufYSbb0G/26jZr
	 AfMOa2fulo+1bQIuSTI9i7ntSzx/N+HhQY9QOTHE=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Radu Rendec <radu@rendec.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Ricardo Koller <ricarkol@google.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 02/10] irqchip/gic-v3-its: Propagate vSGI command queue failures
Date: Sun,  6 Dec 2026 13:53:46 +0000
Message-Id: <20261206135354.1519499-3-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206135354.1519499-1-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_055426_360572_17083D3E 
X-CRM114-Status: GOOD (  14.93  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The single command helpers only log an error when the command queue is
full or a command times out. The vSGI CLEAR, PROP_UPDATE_VSGI, and
domain activate callbacks therefore return 0 even when the VSGI command
or its trailing SYNC/VSYNC failed.

Return the error from the single command helpers and propagate it
through its_configure_sgi() to these three callbacks, so
irq_domain_activate_irq() does not mark an IRQ activated after a failed
configuration and KVM callers observe failures. Command posting
behaviour and other callers are unchanged.

An error only means completion could not be confirmed; a timed-out
command may still execute later. Existing WARN_ON() and
WARN_RATELIMIT() in the KVM vSGI MMIO handlers now trigger on ITS
failures instead of only logging.

Signed-off-by: Jia He <justin.he@arm.com>
---
 drivers/irqchip/irq-gic-v3-its.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index 282e4bafb084..b302d1ea446c 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -1212,7 +1212,7 @@ static int its_wait_for_range_completion(struct its_node *its,
 
 /* Warning, macro hell follows */
 #define BUILD_SINGLE_CMD_FUNC(name, buildtype, synctype, buildfn)	\
-void name(struct its_node *its,						\
+int name(struct its_node *its,						\
 	  buildtype builder,						\
 	  struct its_cmd_desc *desc)					\
 {									\
@@ -1220,21 +1220,24 @@ void name(struct its_node *its,						\
 	synctype *sync_obj;						\
 	unsigned long flags;						\
 	u64 rd_idx;							\
+	int ret = 0;							\
 									\
 	raw_spin_lock_irqsave(&its->lock, flags);			\
 									\
 	cmd = its_allocate_entry(its);					\
 	if (!cmd) {		/* We're soooooo screewed... */		\
 		raw_spin_unlock_irqrestore(&its->lock, flags);		\
-		return;							\
+		return -EBUSY;						\
 	}								\
 	sync_obj = builder(its, cmd, desc);				\
 	its_flush_cmd(its, cmd);					\
 									\
 	if (sync_obj) {							\
 		sync_cmd = its_allocate_entry(its);			\
-		if (!sync_cmd)						\
+		if (!sync_cmd) {					\
+			ret = -EBUSY;					\
 			goto post;					\
+		}							\
 									\
 		buildfn(its, sync_cmd, sync_obj);			\
 		its_flush_cmd(its, sync_cmd);				\
@@ -1245,8 +1248,11 @@ post:									\
 	next_cmd = its_post_commands(its);				\
 	raw_spin_unlock_irqrestore(&its->lock, flags);			\
 									\
-	if (its_wait_for_range_completion(its, rd_idx, next_cmd))	\
+	if (its_wait_for_range_completion(its, rd_idx, next_cmd)) {	\
 		pr_err_ratelimited("ITS cmd %ps failed\n", builder);	\
+		ret = -ETIMEDOUT;					\
+	}								\
+	return ret;							\
 }
 
 static void its_build_sync_cmd(struct its_node *its,
@@ -4333,7 +4339,7 @@ static struct irq_chip its_vpe_4_1_irq_chip = {
 	.irq_set_vcpu_affinity	= its_vpe_4_1_set_vcpu_affinity,
 };
 
-static void its_configure_sgi(struct irq_data *d, bool clear)
+static int its_configure_sgi(struct irq_data *d, bool clear)
 {
 	struct its_vpe *vpe = irq_data_get_irq_chip_data(d);
 	struct its_cmd_desc desc;
@@ -4350,7 +4356,7 @@ static void its_configure_sgi(struct irq_data *d, bool clear)
 	 * destination VPE is mapped there. Since we map them eagerly at
 	 * activation time, we're pretty sure the first GICv4.1 ITS will do.
 	 */
-	its_send_single_vcommand(find_4_1_its(), its_build_vsgi_cmd, &desc);
+	return its_send_single_vcommand(find_4_1_its(), its_build_vsgi_cmd, &desc);
 }
 
 static void its_sgi_mask_irq(struct irq_data *d)
@@ -4398,7 +4404,7 @@ static int its_sgi_set_irqchip_state(struct irq_data *d,
 		val |= FIELD_PREP(GITS_SGIR_VINTID, d->hwirq);
 		writeq_relaxed(val, its->sgir_base + GITS_SGIR - SZ_128K);
 	} else {
-		its_configure_sgi(d, true);
+		return its_configure_sgi(d, true);
 	}
 
 	return 0;
@@ -4466,8 +4472,7 @@ static int its_sgi_set_vcpu_affinity(struct irq_data *d, void *vcpu_info)
 	case PROP_UPDATE_VSGI:
 		vpe->sgi_config[d->hwirq].priority = info->priority;
 		vpe->sgi_config[d->hwirq].group = info->group;
-		its_configure_sgi(d, false);
-		return 0;
+		return its_configure_sgi(d, false);
 
 	default:
 		return -EINVAL;
@@ -4518,8 +4523,7 @@ static int its_sgi_irq_domain_activate(struct irq_domain *domain,
 				       struct irq_data *d, bool reserve)
 {
 	/* Write out the initial SGI configuration */
-	its_configure_sgi(d, false);
-	return 0;
+	return its_configure_sgi(d, false);
 }
 
 static void its_sgi_irq_domain_deactivate(struct irq_domain *domain,
-- 
2.34.1


