Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D3D606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zDYA/sy+;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ux9tmQkh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uS4FF8Bd4srYb3jKhXIwBYvQTjHTpZUU99yenudcUTw=; b=zDYA/sy+6+9ocX
	B220btgZRCXIhHLmqXgnfFuUtdvZlEhGPuKSHCPxkHOOhmaPxMuE72pPTtu+TIQmKG+D7rdFLamJY
	16CgSjBKe/Si2owF3UGh9d+RW/qfBL5sDI5Y0jPKSuXGZFPH9rmW+lYkf+NuibLz441x0Wi/TK8K8
	KPsjEvTHDN/JgJ06P1tgDsYr9yUjd3uouYVzkpLbuKRPUQRlRu5u/VFv4Slvuo4q3UnfLyY5HXTVo
	D6tgbcmgzmGSVOsjc+AH1kSK61ocmzui6OaSjS1Humt40XxXRSY8w4IyChgJjHirYpJivWc8Ni9+l
	4DTmhIKm9m/d1ozHDl2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZiZ-00000005z8v-1b2z;
	Mon, 07 Dec 2026 14:29:27 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZiX-00000005z7c-0jaC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:29:26 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 61D0F1476;
	Mon,  7 Dec 2026 06:29:21 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 28E043F7B4;
	Mon,  7 Dec 2026 06:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796653764; bh=lTmUXDkyIB58qK1b9QMeuTvDeye7FS/RwAK+zQUmHiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ux9tmQkhV7MSuEGxseza3qGx/bHqBPXHDLd34wGWxzFuUbGSt+n5a6HNqDaC5Gzo/
	 qEmJPjPKttixwxXdjBvll32M+G02MNVGx9yo+HHnHafyetfE+0AJ55cfTtQrs/wBQ9
	 IU9JJogTtiFtYG0rvC+Q+QoZedmRM8zgB2ubUlMQ=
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
Subject: [PATCH v4 2/3] KVM: arm64: Initialise vCPU state before KVM_PRE_FAULT_MEMORY
Date: Mon,  7 Dec 2026 14:28:50 +0000
Message-Id: <20261207142851.3709151-3-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207142851.3709151-1-justin.he@arm.com>
References: <20261207142851.3709151-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_062925_321565_381D0868 
X-CRM114-Status: GOOD (  10.82  )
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

KVM_PRE_FAULT_MEMORY calls vcpu_load() before the first KVM_RUN, while
arm64 only initialises sysreg_masks, trap configuration, vncr_tlb,
nested vGIC state, timers and PMU on the first KVM_RUN.

Running vcpu_load() before then reads unsanitised guest sysregs and
touches uninitialised nested state, allowing userspace with
ID_AA64MMFR4_EL1.NV_frac=0 and HCR_EL2.NV=1 at EL1 to queue
KVM_REQ_MAP_L1_VNCR_EL2 and trigger a NULL vncr_tlb dereference in
kvm_map_l1_vncr() on the first KVM_RUN.

Call kvm_vcpu_first_run_init() from kvm_arch_pre_fault_allowed() before
vcpu_load(), matching KVM_RUN's init-before-load order. Keep the
!kvm_vcpu_initialized() check ahead of an early signal_pending() check
so that an immediate -EINTR does not finalise the VM, and document the
behaviour in Documentation/virt/kvm/api.rst.

Fixes: 34cfa9b3af17 ("KVM: arm64: Implement KVM_PRE_FAULT_MEMORY")
Signed-off-by: Jia He <justin.he@arm.com>
---
 Documentation/virt/kvm/api.rst | 7 ++++++-
 arch/arm64/kvm/mmu.c           | 4 +++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
index 6cb904943722..7c8f32dabc7b 100644
--- a/Documentation/virt/kvm/api.rst
+++ b/Documentation/virt/kvm/api.rst
@@ -6578,7 +6578,12 @@ Accessed, and for s390 it is not applicable.
 
 On arm64, a GPA is interpreted as an IPA, and never interpreted as the IPA
 of a nested guest. Pre-faulting only populates canonical stage-2 page
-tables.
+tables. It also performs the one-time VM and vCPU initialisation normally
+done on the first KVM_RUN before faulting pages, so VM and vCPU
+configuration must be completed beforehand (and may already be finalised
+even if the ioctl later returns -ENOENT or -EINTR). It can therefore return
+the same errors as the first KVM_RUN, including marking the VM dead (-EIO
+on subsequent ioctls) if vGIC resource mapping fails.
 
 The feature is not supported on arm64 if the protected KVM (pKVM) feature
 is enabled.
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index a0d4981ebb99..435162c85bf9 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -3080,8 +3080,10 @@ int kvm_arch_pre_fault_allowed(struct kvm_vcpu *vcpu)
 		return -EOPNOTSUPP;
 	if (!kvm_vcpu_initialized(vcpu))
 		return -ENOEXEC;
+	if (signal_pending(current))
+		return -EINTR;
 
-	return 0;
+	return kvm_vcpu_first_run_init(vcpu);
 }
 
 /**
-- 
2.34.1


