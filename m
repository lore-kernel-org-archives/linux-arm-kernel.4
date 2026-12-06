Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB94606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 03:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XMZms47C;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lPJpYSr8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kZsrAaWo2j3Dp+TdOtfzw73iQ/yybhMLs++Zua+n9ro=; b=XMZms47CG+63TN
	i6IMCfS1y3HWx2ziE90jEkLXIL1Fn62RJlIYq2p3L1+gVhdiC+YUrISVuPMHigiSh5UhIDI/NXnW9
	MPbKpgn/1V4/wne9hzvke/+0swmr8hSHsIt3fbUlbOKoMWKt+rlQOnmCqqvkclIzRG8Es2eh+HAWc
	EIJjgk173YPoF716KX+qM60bZT1CruZY0nR/4ctDSdjenXULrSFET+3jNT04mXeeE4R0dX93dr5mo
	8FPkT5IgvhiglHLTGFTJyCtpfl1gIunbvdmqsIMdopB/X1NGfVj1MLquNxJJlnjIVTYRoaiNbtvAT
	w3vn4UiAQu1UslP66P+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2f0-00000003AnK-0q7M;
	Sun, 06 Dec 2026 03:11:34 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2ex-00000003Amf-2iCc
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 03:11:32 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B40ED14BF;
	Sat,  5 Dec 2026 19:11:27 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 8481D3F86F;
	Sat,  5 Dec 2026 19:11:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796526690; bh=1V1kltsSFeun/tnmyIiOXL85Wp5MT2Hfr4uVLZXUjPs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=lPJpYSr8LUBzjjlU5CnA35OVGrMbeSsEUrhKLvwk6Hpsqfj1xJD47IHGQEd3pBPHe
	 BHykYela2ZkE875wv7xrOK0hrq2N6nutf+N5sG+cmOAwGuHJ4/rY4H9fcjt+/1G8KA
	 nHvFUYOiHTT+lvtND8SEhA+ZXEyPEyWAWnKs7UrY=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dan Carpenter <dan@pereq.eu>,
	Yao Yuan <yaoyuan@linux.alibaba.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 1/2] KVM: arm64: Don't load hardware vCPU state before first run
Date: Sun,  6 Dec 2026 03:11:04 +0000
Message-Id: <20261206031105.497206-2-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206031105.497206-1-justin.he@arm.com>
References: <20261206031105.497206-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_191131_783852_9F5DCC62 
X-CRM114-Status: GOOD (  17.18  )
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

KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS call vcpu_load() before
the first KVM_RUN, whereas arm64 only initialises sysreg_masks, trap
configuration, vncr_tlb and nested vGIC state on the first KVM_RUN in
kvm_arch_vcpu_run_pid_change().

Running the full vcpu_load() path early reads unsanitised guest sysregs
and touches uninitialised nested state. For instance, if userspace
clears ID_AA64MMFR4_EL1.NV_frac to 0 (so vncr_tlb is never allocated),
sets HCR_EL2.NV=1 at EL1 and calls either ioctl, kvm_vcpu_load_hw_mmu()
queues KVM_REQ_MAP_L1_VNCR_EL2. The first KVM_RUN then dereferences a
NULL vncr_tlb in kvm_map_l1_vncr() with preemption disabled and
kvm->mmu_lock held for read:

  [   73.636014] Unable to handle kernel NULL pointer dereference at virtual address 0000000000000078
  [   73.801972] pc : kvm_map_l1_vncr+0x48/0x2d0
  [   73.884820] Call trace:
  [   73.887253]  kvm_map_l1_vncr+0x48/0x2d0 (P)
  [   73.891422]  check_nested_vcpu_requests+0xb8/0x168
  [   73.896200]  check_vcpu_requests+0x2a0/0x428
  [   73.900458]  kvm_arch_vcpu_ioctl_run+0x2d8/0x6d8
  [   73.905062]  kvm_vcpu_ioctl+0x388/0xaf0

Neither ioctl needs hardware vCPU state loaded before the first run.
kvm_arch_vcpu_pre_fault_memory() only populates &kvm->arch.mmu and only
needs generic vcpu_load() to set kvm_running_vcpu for dirty-ring
tracking. KVM_SET_VCPU_EVENTS has nothing to put before the first run,
and the first KVM_RUN loads the updated state.

Skip the arch vcpu_load()/vcpu_put() callbacks until vcpu_has_run_once()
is true. In KVM_RUN, vcpu->pid is set under vcpu->mutex after
kvm_arch_vcpu_run_pid_change() succeeds and before vcpu_load(). Also
skip kvm_pmu_nested_transition() before the first run, otherwise
KVM_SET_VCPU_EVENTS injecting a nested exception calls
kvm_vcpu_pmu_restore_guest() while kvm_arch_vcpu_put() skips
kvm_vcpu_pmu_restore_host(), leaking VHE PMU EL0 counter filtering.

With kvm_running_vcpu now set without VHE state on the CPU, an MMU
notifier triggered during pre-faulting (e.g. by concurrent or direct
reclaim) for another stage-2 MMU would cause VHE enter_vmid_context()/
exit_vmid_context() to save and load vcpu->arch.hw_mmu even though it
was never loaded. Use host_ctxt->__hyp_running_vcpu instead, matching
nVHE.

Fixes: 34cfa9b3af17 ("KVM: arm64: Implement KVM_PRE_FAULT_MEMORY")
Fixes: 5651590be08a ("KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS")
Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/arm.c         | 17 +++++++++++++++--
 arch/arm64/kvm/hyp/vhe/tlb.c |  3 ++-
 arch/arm64/kvm/pmu-emul.c    |  2 +-
 3 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 21cd872ea394..a18e2ee26583 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -811,6 +811,16 @@ static void pkvm_vcpu_load(struct kvm_vcpu *vcpu)
 void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
 {
 	vcpu->cpu = cpu;
+
+	/*
+	 * KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS call vcpu_load()
+	 * before the first KVM_RUN has finalised the VM and vCPU state in
+	 * kvm_arch_vcpu_run_pid_change(). Neither needs the hardware vCPU
+	 * state on the CPU.
+	 */
+	if (unlikely(!vcpu_has_run_once(vcpu)))
+		return;
+
 	vcpu->arch.vcpu_ops->vcpu_load(vcpu);
 
 	if (!cpumask_test_cpu(cpu, vcpu->kvm->arch.supported_cpus))
@@ -862,8 +872,11 @@ static void pkvm_vcpu_put(struct kvm_vcpu *vcpu)
 
 void kvm_arch_vcpu_put(struct kvm_vcpu *vcpu)
 {
-	vcpu->arch.vcpu_ops->vcpu_put(vcpu);
-	vcpu_clear_on_unsupported_cpu(vcpu);
+	if (likely(vcpu_has_run_once(vcpu))) {
+		vcpu->arch.vcpu_ops->vcpu_put(vcpu);
+		vcpu_clear_on_unsupported_cpu(vcpu);
+	}
+
 	vcpu->cpu = -1;
 }
 
diff --git a/arch/arm64/kvm/hyp/vhe/tlb.c b/arch/arm64/kvm/hyp/vhe/tlb.c
index 33ac9a8c954e..98df0bb0a05c 100644
--- a/arch/arm64/kvm/hyp/vhe/tlb.c
+++ b/arch/arm64/kvm/hyp/vhe/tlb.c
@@ -20,11 +20,12 @@ struct tlb_inv_context {
 static void enter_vmid_context(struct kvm_s2_mmu *mmu,
 			       struct tlb_inv_context *cxt)
 {
-	struct kvm_vcpu *vcpu = kvm_get_running_vcpu();
+	struct kvm_vcpu *vcpu;
 	u64 val;
 
 	local_irq_save(cxt->flags);
 
+	vcpu = host_data_ptr(host_ctxt)->__hyp_running_vcpu;
 	if (vcpu && mmu != vcpu->arch.hw_mmu)
 		cxt->mmu = vcpu->arch.hw_mmu;
 	else
diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 388a6244e7b2..cea7ac065125 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -1342,7 +1342,7 @@ void kvm_pmu_nested_transition(struct kvm_vcpu *vcpu)
 	unsigned long mask;
 	int i;
 
-	if (!vcpu->arch.pmu.created)
+	if (!vcpu->arch.pmu.created || !vcpu_has_run_once(vcpu))
 		return;
 
 	mask = __vcpu_sys_reg(vcpu, PMCNTENSET_EL0);
-- 
2.34.1


