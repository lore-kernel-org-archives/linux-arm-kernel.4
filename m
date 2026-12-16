Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3748E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kWbG2PdG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ttuc5ojG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ozq/oMn8tyjBAa8QXSnSxeP8Rco4WHwbnKuTtilJFNc=; b=kWbG2PdGDpXXaf
	e11DgYZSFXgd0Vr6mqViDwDweOtY+RBtMsWux4iA1mGEKTnTH+DuSB0EvQBkmK90avvClOMNBpvnm
	bz1KmRhNiL+rws2hgDs02vhWRSwICQZiP2ahn6lm3qKNjcFS6WX7TYsWyaeA7GvL4zhoh6GEo8Vbp
	wgu+D4Stzp12IjCmbZbMYZn/UJASz5lL8oQna031XRWtgjvUCmiwbsO7/DujP/KPgdhQuPq2hgmoy
	42IeOnmR2Me1v4/zbse2/pGm0ZZvRnBbsM/ZdNWn4wl147Z14kCJMdQcWcJ8H/PAB95mbU8+Ndibp
	0snm3jT4CGw2aPdYC8kQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhmT-0000000CaQa-1oGn;
	Wed, 16 Dec 2026 05:42:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhmR-0000000CaPq-36kS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:42:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 29FAD60DA4;
	Wed, 16 Dec 2026 05:42:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F9EB1F01567;
	Wed, 16 Dec 2026 05:42:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399742;
	bh=Ozq/oMn8tyjBAa8QXSnSxeP8Rco4WHwbnKuTtilJFNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ttuc5ojG54W1DnchVIt0mKUu7jw9i6NpfLgChfWryiUUZSBye8hysuQ3Uux43cGCa
	 oTLow0CqOTNO4Tq7jg5cU/y/pRmHwyWHH33mVJ8EF4A9bm0yBZHwfqEPRBnPxQzG1b
	 2vAyBh6Wz2+bymbv1NzD2g5iUWjhW9h8YsOx/mjwLQf9wH8P03O8f2/VioT1O8A236
	 CBER6REFF6hpIAAnfhGVH2kx4gSUZ1S1SVSC25ox8277nCt9LaPVNRosFQ3JGg9Xq3
	 aQ+pPClNAYDvgrhGJUc8W5axQGovDbrB2ZOLkRpPiGDBkE+HfA3g1gPo8iu5cc4yJW
	 WwPHYg5WOlu+w==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	x86@kernel.org,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	patches@lists.linux.dev
Subject: [PATCH v12 16/37] x86/kvmclock: Allocate clock memory with alloc_cc_shared
Date: Wed, 16 Dec 2026 11:07:46 +0530
Message-ID: <20261216053807.127524-17-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use alloc_cc_shared() for the dynamically allocated KVM clock array.
Remove the separate memset() because the allocator supplies zeroed clock
array both with and without memory encryption.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/x86/kernel/kvmclock.c | 32 ++++++--------------------------
 1 file changed, 6 insertions(+), 26 deletions(-)

diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
index cb3d0ca1fa22..bb429a7141f3 100644
--- a/arch/x86/kernel/kvmclock.c
+++ b/arch/x86/kernel/kvmclock.c
@@ -3,6 +3,7 @@
     Copyright (C) 2008 Glauber de Oliveira Costa, Red Hat Inc.
 */
 
+#include <linux/cc_shared.h>
 #include <linux/clocksource.h>
 #include <linux/kvm_para.h>
 #include <asm/pvclock.h>
@@ -15,8 +16,6 @@
 #include <linux/sched/clock.h>
 #include <linux/mm.h>
 #include <linux/slab.h>
-#include <linux/set_memory.h>
-#include <linux/cc_platform.h>
 
 #include <asm/hypervisor.h>
 #include <asm/timer.h>
@@ -225,40 +224,21 @@ void kvmclock_disable(void)
 static void __init kvmclock_init_mem(void)
 {
 	unsigned long ncpus;
-	unsigned int order;
-	struct page *p;
-	int r;
+	size_t size;
 
 	if (HVC_BOOT_ARRAY_SIZE >= num_possible_cpus())
 		return;
 
 	ncpus = num_possible_cpus() - HVC_BOOT_ARRAY_SIZE;
-	order = get_order(ncpus * sizeof(*hvclock_mem));
-
-	p = alloc_pages(GFP_KERNEL, order);
-	if (!p) {
-		pr_warn("%s: failed to alloc %d pages", __func__, (1U << order));
-		return;
-	}
-
-	hvclock_mem = page_address(p);
+	size = ncpus * sizeof(*hvclock_mem);
 
 	/*
 	 * hvclock is shared between the guest and the hypervisor, must
 	 * be mapped decrypted.
 	 */
-	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT)) {
-		r = set_memory_decrypted((unsigned long) hvclock_mem,
-					 1UL << order);
-		if (r) {
-			__free_pages(p, order);
-			hvclock_mem = NULL;
-			pr_warn("kvmclock: set_memory_decrypted() failed. Disabling\n");
-			return;
-		}
-	}
-
-	memset(hvclock_mem, 0, PAGE_SIZE << order);
+	hvclock_mem = alloc_cc_shared(GFP_KERNEL, size);
+	if (!hvclock_mem)
+		pr_warn("%s: failed to allocate %zu bytes\n", __func__, size);
 }
 
 static int __init kvm_setup_vsyscall_timeinfo(void)
-- 
2.43.0


