Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FCF8606A326
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4plUBxHn;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=k3oGS23J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=o3nd8AGoGCU3YEg8XuSa7zzeQonzSkBa30P9tEaLmJ0=; b=4plUBxHnqNjWRzMu433OhvBDWV
	ICYXkLcN5fbXZ7p8L8o13HPCzPJUUF5ookiV2d2Hhc+M6IzgVhFZsKq1jvSg40S+IzGvSdbf6RZSD
	+EUIfEJzwX1Di5lxbG1aHJlJy00Pr/O2HyYQAPH/atxTFyJYn/aFbXADfPi5IYXXzL/WChr45p8CL
	UTpwhZKTp2eMWHKeXQho+Kkcst+WF/r+a3fWHnwb/1y/ODPno1+QtiKdEMm/hbztymaFx8srcAxnD
	mE+EyAtfuirwcnGzzS2I/BZRx8uSXFYrFu1237Xsfk+HPS1VZX3ni/sDwzrEyYVZdP4+xEAgeN6lH
	Td0DP3TQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZiN-00000005z2K-0CnO;
	Mon, 07 Dec 2026 14:29:15 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZiK-00000005z0M-26SH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:29:13 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EF2751476;
	Mon,  7 Dec 2026 06:29:05 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id B4F183F7B4;
	Mon,  7 Dec 2026 06:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796653748; bh=YEQ/I4a01q0X3Ad+CqrbAOTf7CS2h2dlO+up+vHZ4vw=;
	h=From:To:Cc:Subject:Date:From;
	b=k3oGS23JS7b6ADEhutbPJoJtS4jqmDlzgW7h5k788xSzl9NeB6q9yMrT+vYKXrd/A
	 Wl3q0lE/Hqgd7gzNaVQiZQXVsNBH9e9SxQDWZu88/4donFldoPAVzgCMRm5a+22AvA
	 jvpCjrjPHVMcv99dVZcv7CiE9Fkwkap/F4LqVqnM=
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
	Wei-Lin Chang <weilin.chang@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4 0/3] KVM: arm64: Initialise vCPU state before vcpu_load() in pre-fault and set-events
Date: Mon,  7 Dec 2026 14:28:48 +0000
Message-Id: <20261207142851.3709151-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_062912_628492_02C50DFA 
X-CRM114-Status: UNSURE (   9.78  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS call vcpu_load() before
the first KVM_RUN, while arm64 only initialises sysreg_masks, traps,
vncr_tlb and nested vGIC state on the first KVM_RUN. On NV, this lets
userspace trigger a NULL vncr_tlb dereference in kvm_map_l1_vncr() and
evaluate KVM_SET_VCPU_EVENTS routing against unfinalised sysreg masks.

Following the v3 discussion with Marc and Wei-Lin, v4 replaces the
partial-loading approach with early one-time vCPU initialisation
(kvm_vcpu_first_run_init(), tracked by VCPU_HAS_RUN_ONCE instead of
vcpu->pid) before vcpu_load(). The kernel fix is split into patch 1
(KVM_SET_VCPU_EVENTS, Cc: stable for 5651590be08a) and patch 2
(KVM_PRE_FAULT_MEMORY, new in 7.4). Patch 3 updates
nv_pre_fault_memory_test.

A few points for review:
- KVM_SET_VCPU_EVENTS only runs early init (and vcpu_load()/vcpu_put())
  for NV vCPUs with a pending exception. Non-NV injection does not need
  loaded hardware state, and for protected VMs early init would call
  pkvm_create_hyp_vcpu() and make subsequent SET/GET_ONE_REG and
  KVM_ARM_VCPU_INIT return -EPERM. All-zero calls remain a no-op.
- Calling either ioctl before vGIC configuration is complete will fail
  in kvm_vgic_map_resources() and mark the VM dead (-EIO on subsequent
  ioctls), matching the first KVM_RUN. Please let me know if you prefer
  dropping Cc: stable on patch 1 because of this setup-order change for
  NV KVM_SET_VCPU_EVENTS.
- For KVM_PRE_FAULT_MEMORY, early init runs before faulting pages, so
  VM/vCPU configuration may already be finalised even if the ioctl
  later returns -ENOENT or -EINTR.

Tested on a Neoverse-N2 host (4 KiB pages, lockdep enabled) and on a
64 KiB kernel for selftest alignment:
- nv_pre_fault_memory_test passes 5/5 (EL1 and EL2) on 4 KiB and passes
  EL1 cases on 64 KiB; pre_fault_memory_test passes across all modes.
- Neither ioctl triggers the NULL vncr_tlb oops (10 runs each), and
  pre-first-run SEA with RAS hidden and raw HCR_EL2.TEA=1 routes to EL1.
- No new kernel warnings or lockdep splats.

Based on kvmarm/fixes (kvmarm-fixes-7.4-3), for commit 5651590be08a.

Changes since v3:
- Switch from partial loading to early kvm_vcpu_first_run_init(), split
  into patches 1 and 2, and update api.rst (Marc, Wei-Lin).
- Patch 3: adapt SVE test to expect -EPERM before finalisation, add
  pre-first-run KVM_SET_VCPU_EVENTS coverage, and drop the staged-ctxt
  test that assumed vcpu_load() was skipped.

Changes since v2:
- Guard kvm_pmu_nested_transition() and use getpagesize() in selftest
  (sashiko-bot).

Changes since v1:
- Rebased on kvmarm/fixes, covered KVM_SET_VCPU_EVENTS, dropped v1
  patch 2 and vgic_maintenance_handler() hunk (Marc, Lorenzo, Yao Yuan).

v3: https://lore.kernel.org/r/20261206031105.497206-1-justin.he@arm.com
v2: https://lore.kernel.org/r/20261204090914.459990-1-justin.he@arm.com
v1: https://lore.kernel.org/r/20261123150917.2679600-1-justin.he@arm.com

Jia He (3):
  KVM: arm64: Initialise vCPU state before vcpu_load() in
    KVM_SET_VCPU_EVENTS
  KVM: arm64: Initialise vCPU state before KVM_PRE_FAULT_MEMORY
  KVM: selftests: arm64: Test pre-first-run KVM_PRE_FAULT_MEMORY and
    KVM_SET_VCPU_EVENTS

 Documentation/virt/kvm/api.rst                |  13 +-
 arch/arm64/include/asm/kvm_host.h             |   6 +-
 arch/arm64/kvm/arm.c                          |  21 +-
 arch/arm64/kvm/guest.c                        |  43 +-
 arch/arm64/kvm/mmu.c                          |   4 +-
 .../kvm/arm64/nv_pre_fault_memory_test.c      | 416 ++++++++++++++++--
 6 files changed, 439 insertions(+), 64 deletions(-)


base-commit: 012e4bc01e339a65dc7c59181b5efb33b171d12c
-- 
2.34.1


