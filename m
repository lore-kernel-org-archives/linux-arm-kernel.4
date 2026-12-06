Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B8F606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 03:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KdaVTB/D;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UpPhTxqS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Dnm0n0m8vzlPw3m2E1bmrtiafWWDMzkTs/ARElgU9V8=; b=KdaVTB/DeUQ1ysjkxf1j46mQas
	TMam8KQr8MoBpvWlSb0sy47y5EyUA5PrHgdAkVTBBxZDXwuBUAQfTfKQOiDw/srfRiBTiC7w1Ygli
	bmA9Uu4K3QfWdC4CeE3Ecd3C6KbkKeuHLlEVTlcyIXBzHB4LeOthVLkeVIsjTziOlLj5hryx7eR9H
	DoFOqns1eGTzQjZbbWHw7JRN/5DjHoHQ46ShpeMaXNRSrJ7eusVYtgXCISoBI6W17e4R74BMzTcBr
	H5D/O7H1CkbcKT3CFu08H08mMtLuirGtWiPsqGRHd71ZKk9JfXagYOybIc9Unce4zlEDZadlpkDig
	KhTt60RA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2ev-00000003AmA-0Ghc;
	Sun, 06 Dec 2026 03:11:29 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2ep-00000003Alq-1iKZ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 03:11:25 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 106A41477;
	Sat,  5 Dec 2026 19:11:19 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id D64033F86F;
	Sat,  5 Dec 2026 19:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796526681; bh=9AaG+vnqHxhmIqJ2cmYCsYFahTKZwoaNC8lZ6Tigv8A=;
	h=From:To:Cc:Subject:Date:From;
	b=UpPhTxqS5UtBSXLt3deNiYXADFSbh9GvuGWYazUDCBEdYBFU5uxiV8D39FfguXEI5
	 +BUYBUTENsdGGLoptknnVP6yuTjbfEbKrJAdrZnW2zE8oMGRAlWUfCwPGX4Aj9uuS8
	 otWzoveHUwqAm1DVptv+Ab+u+EmUgScnUB1bu3tI=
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
Subject: [PATCH v3 0/2] KVM: arm64: Don't load hardware vCPU state before first run
Date: Sun,  6 Dec 2026 03:11:03 +0000
Message-Id: <20261206031105.497206-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_191123_605057_4CD117BA 
X-CRM114-Status: UNSURE (   8.31  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS call vcpu_load() before
the first KVM_RUN, while arm64 only finalises VM and vCPU state on the
first KVM_RUN. On NV, this lets userspace queue KVM_REQ_MAP_L1_VNCR_EL2
without a vncr_tlb and dereference NULL in kvm_map_l1_vncr() on the
first KVM_RUN. With 5651590be08a ("KVM: arm64: Load the vcpu in
KVM_SET_VCPU_EVENTS"), an all-zero KVM_SET_VCPU_EVENTS before the first
KVM_RUN is enough, even with pre-faulting disabled.

Patch 1 skips the arch vcpu_load()/vcpu_put() callbacks and
kvm_pmu_nested_transition() until the vCPU has run once, and switches
VHE enter_vmid_context() to __hyp_running_vcpu. Patch 2 extends
nv_pre_fault_memory_test.

KVM_SET_VCPU_EVENTS before the first run still evaluates injection
against unfinalised state; that is left for a separate change.

Tested on a Neoverse-N2 host (4 KiB pages, lockdep enabled) and on
4 KiB / 64 KiB guest kernels for selftest page-size alignment:
- With pre-faulting disabled, an all-zero KVM_SET_VCPU_EVENTS before
  the first KVM_RUN reproduces the NULL vncr_tlb dereference.
- With this series applied, neither KVM_PRE_FAULT_MEMORY nor
  KVM_SET_VCPU_EVENTS triggers the oops (10 runs each), and
  nv_pre_fault_memory_test passes on both 4 KiB and 64 KiB kernels.

Based on kvmarm/fixes (kvmarm-fixes-7.4-3).

Changes since v2:
- Patch 1: skip kvm_pmu_nested_transition() before the first run to
  avoid leaking VHE PMU EL0 counter filtering (sashiko-bot).
- Patch 2: use getpagesize() instead of vm->page_size for pre-fault
  alignment on 16 KiB / 64 KiB host kernels (sashiko-bot).

v2: https://lore.kernel.org/r/20261204090914.459990-1-justin.he@arm.com

Changes since v1:
- Rebased on kvmarm/fixes.
- Patch 1: cover KVM_SET_VCPU_EVENTS as well.
- Patch 1: keep the VHE enter_vmid_context() change and explain the
  MMU notifier/reclaim case (Marc, Lorenzo).
- Patch 1: drop the vgic_maintenance_handler() change (Marc, Lorenzo).
- Patch 1: tighten commit message and move test notes to cover letter.
- Drop v1 patch 2 (Marc).
- Patch 2: list the test cases in the commit message, fix two comments
  and a message (Yao Yuan).

v1: https://lore.kernel.org/r/20261123150917.2679600-1-justin.he@arm.com

Jia He (2):
  KVM: arm64: Don't load hardware vCPU state before first run
  KVM: selftests: arm64: Test KVM_PRE_FAULT_MEMORY before first KVM_RUN

 arch/arm64/kvm/arm.c                          |  17 +-
 arch/arm64/kvm/hyp/vhe/tlb.c                  |   3 +-
 arch/arm64/kvm/pmu-emul.c                     |   2 +-
 .../kvm/arm64/nv_pre_fault_memory_test.c      | 339 ++++++++++++++++--
 4 files changed, 320 insertions(+), 41 deletions(-)

-- 
2.34.1


