Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDE4606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 08:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wGb4UqLH;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jbZgi6od
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RMbpy44ID/FDyX7c9IpQTEcUWfxg5DrIhI3S+uvizeY=; b=wGb4UqLH9yZN0q
	qCe5GHsp7zktELCRjnLsxeQBu+NQ7lheLbZzrxWgzql2DMYP+k7ZHgRbrqGQhkCcsdayq1KQn1S9L
	AuKVhah86+lxuaFVMqSZREmAG9s6qVAdUzkIcOWbItIxvIXLEv9j8ez/cqG3b1jkyV4FVoCZ3yyuc
	VBX+FaZhPiMlXN5VWSUhZvKoBbA+JBum7Ux00mJHaYFXPlgYl49bGp+P8C8u6RrbqaOlHF0IVKH0E
	7VVaS9X21mIfIjoHyQfEBj/PjcUW0eESP8UMcMQa0YlKqloOJJC7qdCbJFWUbc0ye43CbgMkmsKI1
	PXyzWlrNrUbxlaZeqWJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqqY-00000008Y7x-3XG0;
	Tue, 08 Dec 2026 08:46:50 +0000
Received: from out-36.mta0.migadu.com ([2001:41d0:1004:224b::24] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqqE-00000008Y2H-1WBH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 08:46:36 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Sp3xdiEdDxdAHgTjvolho7hTDrlgqqZlPKrrGDCP/OY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796719584; v=1; x=1797324384;
 b=jbZgi6odq19+L4wgFBhgpiArFKA2cGyHwdg6eejAlQmVxVj2+ChfW3Yvf/84w+wT37E1bXQQ
 vAV9vIyf9i7jj2y9JxEsEVsVyKFTjfA+pLWsROS2FXkZSy0j0KO+h3EZl75TUPkJ3IQcjs079QC
 ylTpqrZPKiBKuoGPSn228JPY=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 549089f20e28d94d;
	Tue, 08 Dec 2026 08:46:24 +0000
X-Mizu-Trace-ID: 549089f20e28d94d
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Fuad Tabba <tabba@google.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/4] KVM: arm64: Kill the VM if a guest enters AArch32 when it isn't allowed
Date: Tue,  8 Dec 2026 08:46:15 +0000
Message-ID: <20261208084618.2006915-2-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208084618.2006915-1-fuad.tabba@linux.dev>
References: <20261208084618.2006915-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_004633_594025_8C9A89EA 
X-CRM114-Status: GOOD (  15.62  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If KVM catches a guest in AArch32 when it isn't allowed, KVM clears
VCPU_INITIALIZED on the vCPU, and the VMM can initialize it again.
However, with the flag clear, KVM_ARM_VCPU_INIT calls kvm_setup_vcpu()
on a vCPU that has already run.

For a vCPU with NV, the setup frees the VNCR page if it fails to grow
the nested MMU array. The virtual timer's offset, CNTVOFF_EL2, is in
that page, and the timer reads it from the freed page the next time the
vCPU is loaded:

  BUG: KASAN: use-after-free in timer_restore_state (arch/arm64/kvm/arch_timer.c:642)
  [...]
  Call trace:
   timer_restore_state (arch/arm64/kvm/arch_timer.c:642)
   kvm_timer_vcpu_load (arch/arm64/kvm/arch_timer.c:910)
   vhe_vcpu_load (arch/arm64/kvm/arm.c:764)
   kvm_arch_vcpu_load (arch/arm64/kvm/arm.c:814)
   vcpu_load (arch/arm64/kvm/../../../virt/kvm/kvm_main.c:179)
   kvm_arch_vcpu_ioctl_run (arch/arm64/kvm/arm.c:1426)
   kvm_vcpu_ioctl (arch/arm64/kvm/../../../virt/kvm/kvm_main.c:4575)

Kill the VM instead, so that a vCPU that has run is never set up again.
The VMM can no longer re-initialize the vCPU, but a guest can't carry
on after one of its vCPUs is reset anyway.

Update asymmetric-32bit.rst to match.

Fixes: 469c4713d4802 ("KVM: arm64: nv: Allocate VNCR page when required")
Suggested-by: Marc Zyngier <maz@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 Documentation/arch/arm64/asymmetric-32bit.rst | 4 ++--
 arch/arm64/kvm/arm.c                          | 6 ++----
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/Documentation/arch/arm64/asymmetric-32bit.rst b/Documentation/arch/arm64/asymmetric-32bit.rst
index fc0c350c5e001..c8d2c5ffdbc50 100644
--- a/Documentation/arch/arm64/asymmetric-32bit.rst
+++ b/Documentation/arch/arm64/asymmetric-32bit.rst
@@ -151,8 +151,8 @@ Although KVM will not advertise 32-bit EL0 support to any vCPUs on an
 asymmetric system, a broken guest at EL1 could still attempt to execute
 32-bit code at EL0. In this case, an exit from a vCPU thread in 32-bit
 mode will return to host userspace with an ``exit_reason`` of
-``KVM_EXIT_FAIL_ENTRY`` and will remain non-runnable until successfully
-re-initialised by a subsequent ``KVM_ARM_VCPU_INIT`` operation.
+``KVM_EXIT_FAIL_ENTRY`` and KVM will kill the VM, after which every
+ioctl on the VM and its vCPUs fails with ``-EIO``.
 
 SCHEDULER DOMAIN ISOLATION
 --------------------------
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 157bf4b812020..3121434684d07 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1577,11 +1577,9 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 		if (vcpu_mode_is_bad_32bit(vcpu)) {
 			/*
 			 * As we have caught the guest red-handed, decide that
-			 * it isn't fit for purpose anymore by making the vcpu
-			 * invalid. The VMM can try and fix it by issuing  a
-			 * KVM_ARM_VCPU_INIT if it really wants to.
+			 * it isn't fit for purpose anymore.
 			 */
-			vcpu_clear_flag(vcpu, VCPU_INITIALIZED);
+			kvm_vm_dead(vcpu->kvm);
 			ret = ARM_EXCEPTION_IL;
 		}
 
-- 
2.47.3


