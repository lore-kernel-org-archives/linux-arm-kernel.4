Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C9C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 00:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S3eoNJJO;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eTCKkt6+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fEHu3EFj+2vleo5GHy9pTj1R9ogVw6A9hEBZvSenS6Q=; b=S3eoNJJOexsVJ0
	k3f0h67XYeXjzwBc8RtxNNVba1FoS4ktHUNmtwfaSs/76DYbYOVPqMd6jEsOvV2wrcIcdyMOTYiX/
	+L30Kg2CwptdPgr24/pVMYEOSHxa6bElgEwlvU7/SrO8nuhVKyEV1XVLoRxCWmk3TLwBw/WwDB+6N
	KOxjwtTZ/Wr2cvK3hQo0qkw1DmbRe6RGCG/FhFbCEKHZOVPtf1UGOykt/WtWvj0kscU2BoO0WAs5o
	g5BWzaqYpqz8QA5JfZ2bofRRs2TFmhOuOXPOUYxg2I+mwzk3+0PUgBT0YZKCkuhRsu4ZYb01LOzSa
	0Ua/lw0RB8qNHDV+enGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBCp-00000002GNB-1F67;
	Sat, 12 Dec 2026 00:43:19 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBCk-00000002GMM-3yC5
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 00:43:16 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F379315A1;
	Fri, 11 Dec 2026 16:43:10 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id F14AB3F86F;
	Fri, 11 Dec 2026 16:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797036193; bh=7Y5lTbgOsdGINdTEHwjNROdpg9HD7x62DJfA2bNpku0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=eTCKkt6++BdsV8rpZaGoqhyKOutCJMde0DJ2si92lT849iROAW+robpLYDqk0J6Fb
	 6wRMM0y1mDw2lMM8uKv0QoeXD0hZlUGb+dWDEFfTbkd3TJiegS3/GO1fOtk9d1QGsG
	 AkpKz6WET8m0uRQYbdp+nrBOuYoY6CPuxnNpco88=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v2 1/2] KVM: arm64: Give the host timer interrupts a separate lockdep class
Date: Sat, 12 Dec 2026 00:42:49 +0000
Message-Id: <20261212004250.1405546-2-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212004250.1405546-1-justin.he@arm.com>
References: <20261212004250.1405546-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_164315_123871_F820E135 
X-CRM114-Status: UNSURE (   9.12  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For a GICv5 guest, kvm_timer_vcpu_put() takes the host timer IRQ's
descriptor lock under the runqueue lock. The descriptor shares a lockdep
class with device IRQs. An affinity change on a bnxt IRQ can queue
notifier work under its descriptor lock, closing this cycle in lockdep:

  rq->__lock -> desc->lock -> pool->lock -> p->pi_lock -> rq->__lock

The timer PPIs have fixed affinity and no IRQ thread to wake. Give them
their own lockdep class in kvm_irq_init().

Fixes: 9491c63b6cd7 ("KVM: arm64: gic-v5: Enlighten arch timer for GICv5")
Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/arch_timer.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba499aa5..6cd1f23f7017 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -1364,6 +1364,8 @@ static void kvm_irq_fixup_flags(unsigned int virq, u32 *flags)
 
 static int kvm_irq_init(struct arch_timer_kvm_info *info)
 {
+	static struct lock_class_key kvm_timer_irq_lock_class;
+	static struct lock_class_key kvm_timer_irq_request_class;
 	struct irq_domain *domain = NULL;
 
 	if (info->virtual_irq <= 0) {
@@ -1374,6 +1376,8 @@ static int kvm_irq_init(struct arch_timer_kvm_info *info)
 
 	host_vtimer_irq = info->virtual_irq;
 	kvm_irq_fixup_flags(host_vtimer_irq, &host_vtimer_irq_flags);
+	irq_set_lockdep_class(host_vtimer_irq, &kvm_timer_irq_lock_class,
+			      &kvm_timer_irq_request_class);
 
 	if (kvm_vgic_global_state.no_hw_deactivation ||
 	    kvm_vgic_global_state.type == VGIC_V5) {
@@ -1401,6 +1405,8 @@ static int kvm_irq_init(struct arch_timer_kvm_info *info)
 	if (info->physical_irq > 0) {
 		host_ptimer_irq = info->physical_irq;
 		kvm_irq_fixup_flags(host_ptimer_irq, &host_ptimer_irq_flags);
+		irq_set_lockdep_class(host_ptimer_irq, &kvm_timer_irq_lock_class,
+				      &kvm_timer_irq_request_class);
 
 		if (domain)
 			WARN_ON(irq_domain_push_irq(domain, host_ptimer_irq,
-- 
2.34.1


