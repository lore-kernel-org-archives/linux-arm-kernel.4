Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DFA606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 13:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MxSUiWTa;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YkD2pwuK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qwY6kpfR3bLD6HiPtmAAkeFiI74UVF00CEMfFXacSX8=; b=MxSUiWTaYrLTUr
	xORJgnjG3siG6G1ChZqX81D9+VvJsJ1YPvpEqAqxU5D+uJaSY14e55G4uCm8y9u/ZPGdUMb+Qtlf8
	wbhRFH/0mK0uPprU8pOoPp6HzN5B3S7ygxGoPDDOzW7d57XSnlsqQmADGrcpCLlrEPH9/Km6ahjQX
	sA1R+Lo/R4cdcBkMhSoE7HQ/GNtSe/KLejrSOhi0bwPOABbGUpkUNdXP2QN3n65AOwFO6G6iZ7nxM
	FmhOkvO63iMSGeq1rXl5uj/pHwVyD89E2ybqKfiAszKmZPTU6aiwS5FeplPQg1VVVahh3+MknIJoQ
	rrh5d2HhloH0BkLAu9zA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaChP-00000003cgd-2ead;
	Sun, 06 Dec 2026 13:54:43 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaChN-00000003cfM-2SUH
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 13:54:42 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D15861477;
	Sun,  6 Dec 2026 05:54:37 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9FBE93F632;
	Sun,  6 Dec 2026 05:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565280; bh=HQ7BshDISJr1fMw7qo6utbRCZHDnhhwvlVj7YWZ+o/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YkD2pwuK1PaBrBAklzs33/1MaS+UvkGxJv0C38jcfinkWH4G1486s4RFnn5YNgjjW
	 zPJIE+8H0ic4eaAkUtrXsBnayao8O/yzxBybyu9JkINLBO81qQh8RNvriKzjAYO968
	 aQp6TBsiGVgiAYw19UauEym/qjuq5TzWWWsIOiv4=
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
Subject: [PATCH 04/10] KVM: arm64: Check clearing the pending state of vSGIs moved to SW
Date: Sun,  6 Dec 2026 13:53:48 +0000
Message-Id: <20261206135354.1519499-5-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206135354.1519499-1-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_055441_661190_97579031 
X-CRM114-Status: GOOD (  10.80  )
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

vgic_v4_disable_vsgis() copies each vSGI's pending state into
pending_latch and then calls irq_domain_deactivate_irq(). Deactivation
sends two VSGI commands (disable and clear pending) and cannot return
an error. If both fail, the SGI stays enabled and pending in the ITS
while also pending in SW, so the guest takes it twice once the vPE
becomes resident again.

Clear the pending state of a pending SGI with irq_set_irqchip_state()
before deactivating it. On failure, leave the SGI in HW and return the
error so the VM is marked dead. All vCPUs are halted during the switch,
so the SGI cannot become pending again in between.

Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/vgic/vgic-v4.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-v4.c b/arch/arm64/kvm/vgic/vgic-v4.c
index fd0e7b2521c8..b2fd23366aff 100644
--- a/arch/arm64/kvm/vgic/vgic-v4.c
+++ b/arch/arm64/kvm/vgic/vgic-v4.c
@@ -180,6 +180,17 @@ static int vgic_v4_disable_vsgis(struct kvm_vcpu *vcpu)
 		if (ret)
 			goto unlock;
 
+		/*
+		 * Deactivation can't report a failure to clear the pending
+		 * state, so clear it first.
+		 */
+		if (pending) {
+			ret = irq_set_irqchip_state(irq->host_irq,
+						    IRQCHIP_STATE_PENDING, false);
+			if (ret)
+				goto unlock;
+		}
+
 		irq->hw = false;
 		irq->pending_latch = pending;
 
-- 
2.34.1


