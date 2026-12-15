Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F3F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ttkvkz2E;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=D7UnkGBw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fEFB1QQrOlfFInMm0mqfjNklZVuiktSO+ny5Uw1Eoog=; b=ttkvkz2EihpOPS
	NT+suecPjFI2AtvQPzDgbpKq9t0bzDRK/IPh0AmTWCPwvJorD5u8JhPHDJX2GxImcbDq6R0+As5td
	M8A+PFiD2HErTAPQkBLae/eSpMzRhapEvIcKuTxnWPnD0zaewffS/V8eBOX+O5fcpV6t+Xj7x+oV5
	IfhfllWdh6vN85cJXKEAANEzuCGZgSUt68M5KANaMYCI5+lbayFhCAVwtn6msuvVkn1Jq6b8fzAT5
	M9mHha+n/F1iMSV9MHJ2vKzN+tyLxduRj2iO0ciOR0jAWtxqs5gt8xC/Z96iXtPY8ifXeL9wI+E/n
	OAF2ZheeaOdDjo7Dm6zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCq-0000000AOnM-1Onr;
	Tue, 15 Dec 2026 12:00:32 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCm-0000000AOkO-2IzP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:00:29 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4a9be758734so433563f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797336026; x=1797940826; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fEFB1QQrOlfFInMm0mqfjNklZVuiktSO+ny5Uw1Eoog=;
        b=D7UnkGBwwUFwFCKRMbC4WvuTY4j0o1heb8TMNfTovA1RSoGKpa7n5tmSamN0GpKv0P
         vy02ktQUJI2AL9/yXP5M5sOkR7NiQsR4ZrO0X/d7vddjAvdFuxqK2hbH06aBwNz9Xt3y
         b5k7hS4jLpUlzr5WFedpVEIi+s0niuz3eJLG6I6lJspKuzUHhAFH6Ojah6LeFBCeQPDn
         w2/34K6LOIjNz5WMtFRtAl47KB3oaM3CfxZtZ/FD4rAjMpzynU0tz0GBznrF0uaoMJDg
         ziO+8E8R/hsd9wYFCxRZg5M7mOLC+nep2MLiI2WHLXr+0NvcDoFa1aUFR+V9kyrdYBkf
         72RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336026; x=1797940826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fEFB1QQrOlfFInMm0mqfjNklZVuiktSO+ny5Uw1Eoog=;
        b=IQtBiKLPtAXPXHhinD2sfkcq3tOZvxt6AQK6kwyo+9Ivc2NnvtHGz6FpiQ0Y3KTfLf
         0ddkC7igodS7e8r8v62NZ97oUbo6t15pR3wznulcxYMYrTcqOUOtol8YqM+m3gip+/O5
         Nv3DaCvou+bxfoKB7zthVPuRvCfGBfVaJ/EEzVKoxGQgbfUIht2yy2Vt5R1kplv8ssLg
         8Prbg5W7e4HLx6JDmtcmC+kybCtVxFhFjzEA+aGYHMhWusRhZvdjwaXL2OwpUEdpSXem
         l3SuJRHoRSd14p57duo+5jI9gXw5Hf1D1IBCyemujVf3fvLXiwXDzxZVmccOb2nE9qoD
         WlPA==
X-Forwarded-Encrypted: i=1; AL+hErGRLqHXGj5Mq6fW3fMd+vYgCAJXUm6rdt+gKRwq7GE/xQ+WvFZA9/CPBtB3jrvpxlRfb+2GU8e+VZ5dYcnyk50D@lists.infradead.org
X-Gm-Message-State: AB4q+uF3gQeY2m8KmvOk3AZqCEXAQBYq9OqoAh7b66Zjh7IF+yRoU+Uo
	bjMbxjeicUKNBrAKhY3ZDxyj2ghP5cOrrNyVBwmEivRwcydjkTIPcRXDPmR8k7pwdwQ=
X-Gm-Gg: AZFdTZdFnhocLI5mj2SDqRnT9VKYu1SQ/DaPA6nhqq0DvZpYyN3MbyniDgSodTgp0QV
	25K8kLjCQ6uzuGQUlTftywUN7Gz2aN3PUUtshvp2iivsPmBJmWFJ3NJqSwy3iJQkfyqEVQgDiJi
	cURq5WHRkdPAYYb0g2m3EcWBMIadgW/20zwienbklvAzCq8KHYdIxUBPRtX++hB/FyIJbG9O3nR
	fGzhl159ei2dKEFUUKlyq6z3mHoMe6CknhaOB4RjODSbToE7ZBzSwSgobuCT5rTr6tcepy6L4qy
	3auspkDcIo/L2HSR5A+I4XuKkO2XzCKWEVexC8zeFT8FXJIQiN/J5dbGTbTXoEbF2fp2n3k34do
	9AC7+ze+oLcfdYbMXV4qu9/z5QrDDPt1ta397k/RrDvOCZW60z27SyMr/jt5bo+JMBRgIe2icn9
	iR0kQOaD1uQaRvuGaIgxEEO7fMhtqRNup9itAQcCi62vsLjYkJMY3UWVlbqWy1x+nbfhQAJexER
	TU2KEyI7hfnQNBF74kBNGC9qJvywbhXdoTk1fA3HYXMgjYbVLYqMdigz509qiAPybBxn7mXKhwS
	1ja4EXLcnnFpAZpFhlkAasrQ2Z4jQWpikAIMMywkuHa6A2C8laNH8a+ar21JUUE=
X-Received: by 2002:a05:6000:4907:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4e924c51b39mr3517666f8f.9.1797336026269;
        Tue, 15 Dec 2026 04:00:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29684esm3439111f8f.56.2026.12.15.04.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:25 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 15 Dec 2026 15:00:14 +0300
Subject: [PATCH 1/2] KVM: arm64: nv: Make a shadow stage-2 fault retry
 after a stage-2 TLBI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-s2-fill-race_send_v2-v1-1-0f8d4bef3e4d@pereq.eu>
References: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
In-Reply-To: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_040028_664855_6621BF18 
X-CRM114-Status: GOOD (  23.51  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is a race condition between a stage-2 TLBI from the guest
hypervisor and a shadow stage-2 fault.  How these faults are supposed to
work is that when we do an unmap we increment ->mmu_invalidate_seq,
then on the fault side we try to fault some memory in, take the
kvm->mmu_lock and check if the ->mmu_invalidate_seq is the same as when
we started.

This code had two bugs.  First, on the unmap side, KVM wasn't
incrementing ->mmu_invalidate_seq when it unmaps the shadow stage-2 for a
guest hypervisor's TLBI.  To fix that, do the increment in
kvm_stage2_unmap_range().

Then on the fault side, the snapshot of ->mmu_invalidate_seq needs to
happen earlier.  It should be before the call to kvm_walk_nested_s2()
because the walk reads the guest hypervisor's stage-2.  Move the snapshot
earlier to kvm_handle_guest_abort() or __pre_fault_s2() and save it in
the kvm_s2_fault_desc struct.

The fault change affects normal KVM, but it's safe to do the snapshot
earlier.  At worst, we do another retry.  The only thing we have to
consider is the performance implications.  In normal usage it shouldn't
make a difference.  I also benchmarked it on QEMU with about 2300 MMU
notifier invalidations per second on another memslot, and faults were
5% slower.

Fixes: fd276e71d1e7 ("KVM: arm64: nv: Handle shadow stage 2 page faults")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/mmu.c | 38 +++++++++++++++++++++++++-------------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 099b9d04a217..9b593788c26e 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -406,6 +406,13 @@ void kvm_stage2_unmap_range(struct kvm_s2_mmu *mmu, phys_addr_t start,
 	lockdep_assert_held_write(&kvm->mmu_lock);
 	WARN_ON(size & ~PAGE_MASK);
 
+	/*
+	 * A parallel shadow stage-2 fault may have walked the guest
+	 * hypervisor's stage-2 before it was changed: make it retry.
+	 */
+	if (kvm_is_nested_s2_mmu(kvm, mmu))
+		kvm->mmu_invalidate_seq++;
+
 	kvm->arch.vm_s2_ops->vm_stage2_unmap_range(mmu, start, size, may_block);
 }
 
@@ -1457,6 +1464,7 @@ struct kvm_s2_fault_desc {
 	unsigned long		hva;
 	unsigned long		esr;
 	struct kvm_s2_mmu	*mmu;
+	unsigned long		mmu_seq;
 };
 
 struct kvm_s2_fault_vma_info {
@@ -1776,9 +1784,7 @@ static int gmem_abort(const struct kvm_s2_fault_desc *s2fd,
 
 	VM_WARN_ON_ONCE(write_fault && exec_fault);
 
-	s2vi.mmu_seq = kvm->mmu_invalidate_seq;
-	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
-	smp_rmb();
+	s2vi.mmu_seq = s2fd->mmu_seq;
 
 	ret = kvm_gmem_get_pfn(kvm, s2fd->memslot, canonical_gfn, &s2vi.pfn, NULL);
 	if (ret) {
@@ -1993,7 +1999,6 @@ static int kvm_s2_fault_get_vma_info(const struct kvm_s2_fault_desc *s2fd,
 				     struct kvm_s2_fault_vma_info *s2vi)
 {
 	struct vm_area_struct *vma;
-	struct kvm *kvm = s2fd->vcpu->kvm;
 
 	mmap_read_lock(current->mm);
 	vma = vma_lookup(current->mm, s2fd->hva);
@@ -2018,15 +2023,7 @@ static int kvm_s2_fault_get_vma_info(const struct kvm_s2_fault_desc *s2fd,
 
 	s2vi->is_vma_cacheable = kvm_vma_is_cacheable(vma);
 
-	/*
-	 * Read mmu_invalidate_seq so that KVM can detect if the results of
-	 * vma_lookup() or __kvm_faultin_pfn() become stale prior to
-	 * acquiring kvm->mmu_lock.
-	 *
-	 * Rely on mmap_read_unlock() for an implicit smp_rmb(), which pairs
-	 * with the smp_wmb() in kvm_mmu_invalidate_end().
-	 */
-	s2vi->mmu_seq = kvm->mmu_invalidate_seq;
+	s2vi->mmu_seq = s2fd->mmu_seq;
 	mmap_read_unlock(current->mm);
 
 	return 0;
@@ -2418,6 +2415,7 @@ int kvm_handle_guest_sea(struct kvm_vcpu *vcpu)
 int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
 {
 	struct kvm_s2_trans nested_trans, *nested = NULL;
+	unsigned long mmu_seq;
 	unsigned long esr = kvm_vcpu_get_esr(vcpu);
 	struct kvm_s2_mmu *mmu = vcpu->arch.hw_mmu;
 	struct kvm *kvm = vcpu->kvm;
@@ -2474,6 +2472,15 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
 
 	idx = srcu_read_lock(&kvm->srcu);
 
+	/*
+	 * Snapshot mmu_invalidate_seq so that KVM can detect if anything it
+	 * looks up from here on becomes stale before it takes kvm->mmu_lock:
+	 * the guest hypervisor's stage-2, vma_lookup() and the pfn.
+	 */
+	mmu_seq = kvm->mmu_invalidate_seq;
+	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
+	smp_rmb();
+
 	/*
 	 * We may have faulted on a shadow stage 2 page table if we are
 	 * running a nested guest.  In this case, we have to resolve the L2
@@ -2578,6 +2585,7 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
 		.hva		= hva,
 		.esr		= esr,
 		.mmu		= mmu,
+		.mmu_seq	= mmu_seq,
 	};
 
 	ret = kvm->arch.vm_s2_ops->vm_mem_abort(&s2fd);
@@ -3038,10 +3046,14 @@ static long __pre_fault_s2(struct kvm_s2_mmu *mmu, struct kvm_vcpu *vcpu,
 		.hva		= hva,
 		.esr		= PRE_FAULT_ESR(level),
 		.mmu		= mmu,
+		.mmu_seq	= vcpu->kvm->mmu_invalidate_seq,
 	};
 	struct kvm_s2_fault_result result = {};
 	long ret;
 
+	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
+	smp_rmb();
+
 	if (kvm_is_error_hva(hva))
 		return -EFAULT;
 

-- 
2.53.0


