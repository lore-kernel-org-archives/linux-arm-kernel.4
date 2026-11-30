Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3139606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 22:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lvsjdRHO;
	dkim=pass (2048-bit key) header.d=aashishsharma.net header.i=@aashishsharma.net header.a=rsa-sha256 header.s=google header.b=HRsqHOvC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/qMJn7f4GNKXxy9p7DkUy6uRMfy150kv3I57ycUgeeU=; b=lvsjdRHOFshUFqq5TdHT9c+ibj
	ywwn+y4zHibir8vwO/wnzVBppVpYbZL4WGCm7DFIZk7XFf3MhM2xuAolgHQJLnJGsBujHLY2eOgfl
	+BS7Gs9EKvA6ei3o8UGEgy8sOGqM7Lmv+OKfcEWiFn5Unln9wrWWDD8jeKWaEECKo/VwkrUwznrr9
	VdRA2lIT85vPICi/B9XMwZsRdQS+JIqYFZKyoRX0NgTX+0K7LaupLy5KxZaXwFlU5ibWx0Nz3zbaO
	sFJvzg67cil2i798Tc+pnO0UuoOA1dU045vKgYYwlI8A38UXyCODth3YSA0F2fzwgSEpeSf+Z4rw9
	9MMFCfZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9gA-00000005xnw-0cQW;
	Mon, 30 Nov 2026 22:16:58 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9g1-00000005xmj-2Ldl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 22:16:54 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38190551625so20820878eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 14:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aashishsharma.net; s=google; t=1796077008; x=1796681808; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qMJn7f4GNKXxy9p7DkUy6uRMfy150kv3I57ycUgeeU=;
        b=HRsqHOvCMBdmzY+cykSD6WZCTZuNTxaRcJuOkmHofzCD1bOtknJI7yXvZ5QoGJxbq2
         jN+CDLqjRyJRhLR+q/Xugd0QB+BevnN1Ac59Jlaw4B0PnP1rQn4XXW0cqM1i16ysn6Yg
         3Hbldk3gBLcThfOaZmKzmBc0mGi+ASn79mftxOsbl0YfMWxDWNr32Sa5AON2D1uvVAZD
         ySfq1LlYGg/xia/vOF9Liba56cZ2MN1GGupmfGMlJ5GdDAJhudyAIZ+LGKvMyPRgEG/O
         WfN2QwEYsGnCuMmNiPUAEzsyJFz8z3Q3vFBG5opdBNpjrxqCl0VmgYrYkWCd3f3Ig+CL
         xAEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077008; x=1796681808;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qMJn7f4GNKXxy9p7DkUy6uRMfy150kv3I57ycUgeeU=;
        b=dp9VMWOt+V3/coK5g2+2Kw8b8Ap3MHU2X8NcZocc1qL56F0yPdsYl70YUHa22yL2nI
         RnPnmihwCJ5RWneNEFFrS+3a/MsM23c/XoYv/Z94UHguD/QB+36uTTZ8taFQyTufTm3y
         ERnHNyP8NG5L/Zvmv64o4JYPTxoCVrc6uaP9oqlsu5dRM05MD693CfjHnP2WCOxB1fcl
         Ad6awLmUwb7duEXlsRJhRh/3KDc/tqLPmYYVyEBoyBrPvDvokcLnHNFXe20iWcW/jhdQ
         08S48crVFN5UaJvZ8Y8mJsnEqig2i22/BzTqRJ933lVGYbAwguFNMKhr4LYvPSYXO/CS
         14DQ==
X-Forwarded-Encrypted: i=1; AL+hErGRoC+9IqTrAFHYfIUY1BzpeaYmr1zPjTUw1urNNf0cxOz1MROb/b4fXJI2g4wCosNqAQ0rQyg5RAeE0rmWnTtT@lists.infradead.org
X-Gm-Message-State: APuU4Z+5+tEaPFqEQVhn5zG7bBtFWaWx+EZObVTImdm+fjkTI7c6VRLo
	r2e6HJMWsReW1iR/6q9CWbWs7w9P+EQ3d2xKk54/P/g5ictfc7KdalpqR1Irajb8pQSzojdMumD
	XttbggiWjQA==
X-Gm-Gg: AZFdTZd3r5eep3CMbAQdZ8/YWg3pk8vkXhxRR1nihUKmvd96+7CRnvnB5JQoyyNp9Qo
	aeocxj8Di2iqrUMwsRJQhMtZXpQFBLyrjgcDyJ6bQhot0R41bbXiTZYd/ODWIKQnxekUzKuz/HB
	6O7Q2xF7uiRAA5Es0ZBa4iSQKefVbiIfzbhvFc0y9RcW0NUX+PbGr5OYhoRWFqx929gxNE9bqsF
	qnY4Ce8spZWtfghTCBVGVZxI98ucG/+opprUThXS56TjlmQTgAIIrXfYqhAAepB065R/zanACTo
	PISEMSxybBDKEHg35zwkjBg8prnWj9z+LQz/CEUFL+1Hwi1tsUIzB3wo3WOr8yRkcxLPEDDHjFO
	O31sGJsK+NJZoq26vyI6pdVrfZfXLKVmrL+pqRF2Q8GT+tvb9lksNElJs1LZd52/akKhLWtRQB2
	ZA4OwSDKhndcdsZYiIWd0hSJ6ePXdTiZdKRCGKWjv9gxiCkn2rPTIwsJRqOq5wNSW4Gtjvisbr+
	OR7rrBuf/Rv25AF5vJMMEAnOWumyqipLJNUpLN7Hd8OcJL0a7pkxaD/h/Zv5Ng8oKOkh1wjG+MU
	EzssSYaipKufMlloexkCgiuHJrJZrXBz9eNYjWAlHPnhJF+cMONzCq5UfkxNx7KZ4pKUgToiKH1
	X2c0x71v1Vd3g8dUlRg==
X-Received: by 2002:a05:7301:c089:b0:372:14fb:2573 with SMTP id 5a478bee46e88-3856fd5bf76mr33988410eec.20.1796077008177;
        Mon, 30 Nov 2026 14:16:48 -0800 (PST)
Received: from shraash.sjc.corp.google.com ([2a00:79e0:2ebe:8:f95b:a166:96e2:f1d2])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm115404203eec.24.2026.11.30.14.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:16:47 -0800 (PST)
From: Aashish Sharma <aashish@aashishsharma.net>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ricardo Koller <ricarkol@google.com>,
	Shaoqin Huang <shahuang@redhat.com>,
	Gavin Shan <gshan@redhat.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aashish Sharma <aashish@aashishsharma.net>,
	stable@vger.kernel.org
Subject: [PATCH v2] KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all()
Date: Mon, 30 Nov 2026 14:16:38 -0800
Message-ID: <20261130221638.3810805-1-aashish@aashishsharma.net>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_141649_636883_A559E77B 
X-CRM114-Status: GOOD (  13.70  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kvm_arch_flush_shadow_all() is called from the MMU notifier ->release()
callback, which can run concurrently from __mmu_notifier_release() and
mmu_notifier_unregister() when the last mm and KVM fd references are
dropped at the same time. Calling kvm_uninit_stage2_mmu() there invokes
kvm_mmu_free_memory_cache() without locking, which is not thread-safe
and can double-free split_page_cache.

Remove kvm_uninit_stage2_mmu() and call kvm_free_stage2_pgd() directly
in kvm_arch_flush_shadow_all() and on the kvm_arch_init_vm() error path
(where split_page_cache is still empty). Keep freeing both the stage-2
PGD and split_page_cache in kvm_arch_destroy_vm(), which runs once after
mmu_notifier_unregister() completes and all VM references are gone (see
commit a3ca3bfd01b7 ("KVM: arm64: Destroy stage-2 page-table in
kvm_arch_destroy_vm()")).

Fixes: e7bf7a490c68 ("KVM: arm64: Split huge pages when dirty logging is enabled")
Cc: <stable@vger.kernel.org> # 6.6.x: a3ca3bfd01b7: KVM: arm64: Destroy stage-2 page-table in kvm_arch_destroy_vm()
Cc: <stable@vger.kernel.org> # 6.6.x
Suggested-by: Wei-Lin Chang <weilin.chang@arm.com>
Signed-off-by: Aashish Sharma <aashish@aashishsharma.net>
---
Changes in v2:
- Remove kvm_uninit_stage2_mmu() completely (including its prototype in
  kvm_mmu.h) and inline its remaining callers, as suggested by Wei-Lin
  Chang.
- Drop the inaccurate claim in the commit message that VM ioctls can
  race with ->release() (pointed out by Wei-Lin Chang).
- Link to v1: https://lore.kernel.org/all/20261124224959.685002-1-aashish@aashishsharma.net/

 arch/arm64/include/asm/kvm_mmu.h | 1 -
 arch/arm64/kvm/arm.c             | 5 +++--
 arch/arm64/kvm/mmu.c             | 6 ------
 arch/arm64/kvm/nested.c          | 2 +-
 4 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
index 32392abf2e21..69de28228c7f 100644
--- a/arch/arm64/include/asm/kvm_mmu.h
+++ b/arch/arm64/include/asm/kvm_mmu.h
@@ -189,7 +189,6 @@ void kvm_stage2_wp_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t e
 
 void stage2_unmap_vm(struct kvm *kvm);
 int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type);
-void kvm_uninit_stage2_mmu(struct kvm *kvm);
 void kvm_free_stage2_pgd(struct kvm_s2_mmu *mmu);
 int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
 			  phys_addr_t pa, unsigned long size, bool writable);
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 157bf4b81202..9dfa1a81e5c2 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -303,7 +303,7 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 	return 0;
 
 err_uninit_mmu:
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 	kvm_destroy_nested(kvm);
 err_free_cpumask:
 	free_cpumask_var(kvm->arch.supported_cpus);
@@ -354,7 +354,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
 	if (is_protected_kvm_enabled())
 		pkvm_destroy_hyp_vm(kvm);
 
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
+	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
 	kvm_destroy_mpidr_data(kvm);
 
 	kfree(kvm->arch.sysreg_masks);
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 1db10d8d6db7..8610c9d091c1 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1117,12 +1117,6 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
 	return err;
 }
 
-void kvm_uninit_stage2_mmu(struct kvm *kvm)
-{
-	kvm_free_stage2_pgd(&kvm->arch.mmu);
-	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
-}
-
 static void stage2_unmap_memslot(struct kvm *kvm,
 				 struct kvm_memory_slot *memslot)
 {
diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 4d83281a7a28..2440ad9fed87 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -1472,7 +1472,7 @@ void kvm_arch_flush_shadow_all(struct kvm *kvm)
 		if (!WARN_ON(atomic_read(&mmu->refcnt)))
 			kvm_free_stage2_pgd(mmu);
 	}
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 }
 
 /*

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.911.g883d8bcb20-goog


