Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBED606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hm/IoPJa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVvQgI4G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=akglNamF/kLtbDMd8Bnc6bgnKpTojQka91kh//er1NE=; b=Hm/IoPJancfq6t
	/nm2WYPJzjBqSqC3unF542ndCMzrZ9BnWu8S0n1qksGT93FInivIiZVksgcLPX6cgiX3jaJ6gaX3R
	jODvGVyk23SnyFRWHz85Ndkpaddm4q+cqKrrYrw4dO+9RNJvl3kK4bkCzrwUUcXPENUPOhlK1KmzX
	Qa/ToSN+WPlUlWA75ixk8XK8nouP14QOORmdGX/PKt5tYLgxgKV9xS9XQ4LdBD3x5OiEai2rC3yyr
	WKt4uUwl1sB39edScHZhWJKeXCUu6FA7kahWxgVcHrsMQGxLT9WP9aPGupzJXSiYoRBhx6xPajwTM
	Oc4No1TtEf0NbtJOkaAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhmE-0000000CaKi-13KF;
	Wed, 16 Dec 2026 05:42:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhmC-0000000CaK8-36uc
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:42:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7BDBA403B1;
	Wed, 16 Dec 2026 05:42:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FB5C1F0156B;
	Wed, 16 Dec 2026 05:41:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399728;
	bh=akglNamF/kLtbDMd8Bnc6bgnKpTojQka91kh//er1NE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oVvQgI4GbFOw4gW0rjv8cJFb3Emby10BDTWU2/zlY+1pP1GtDPUnDCrGcViCoSZIf
	 2L5AccvQevvgdT2Pv6qYNcLAivsB+FiThpIa9PvUVspu/s/R4mT6+gJriAIl/tVGxW
	 SYJVOEOTCZK5SB582iP80GlP+sKZGOWbuzv6pSGNtg/UuNMwzoMGQQCnxoDa5lsJRU
	 CaF/+LCpRWSP2oD924af0bkbNqHqrZF6brUdhK+LytFXoSgImisbUDbJ+xcOH8qhqp
	 IhgCDDcm0vapLzNBbQyK/q7PUbLMO6+n4Ahof9OVg2QzcDBUfOeUta91hNumGrJ0h0
	 8zbbnIZZWyLRg==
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
Subject: [PATCH v12 15/37] virt: tdx-guest: Allocate quote buffer with alloc_cc_shared
Date: Wed, 16 Dec 2026 11:07:45 +0530
Message-ID: <20261216053807.127524-16-aneesh.kumar@kernel.org>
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

Use alloc_cc_shared() and free_cc_shared() to handle allocation, zeroing
and the shared/private transitions. The allocator rounds the requested
byte count and records the full allocation size, so the driver no longer
needs to calculate page counts for either transition or cleanup.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/virt/coco/tdx-guest/tdx-guest.c | 29 +++----------------------
 1 file changed, 3 insertions(+), 26 deletions(-)

diff --git a/drivers/virt/coco/tdx-guest/tdx-guest.c b/drivers/virt/coco/tdx-guest/tdx-guest.c
index 11d741da3b35..a7c1cf71f7a6 100644
--- a/drivers/virt/coco/tdx-guest/tdx-guest.c
+++ b/drivers/virt/coco/tdx-guest/tdx-guest.c
@@ -7,13 +7,13 @@
 
 #define pr_fmt(fmt)			KBUILD_MODNAME ": " fmt
 
+#include <linux/cc_shared.h>
 #include <linux/kernel.h>
 #include <linux/miscdevice.h>
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/string.h>
 #include <linux/uaccess.h>
-#include <linux/set_memory.h>
 #include <linux/io.h>
 #include <linux/delay.h>
 #include <linux/sockptr.h>
@@ -227,35 +227,12 @@ static size_t get_quote_buf_size(void)
 
 static void free_quote_buf(struct tdx_quote_buf *buf)
 {
-	size_t alloc_size = PAGE_ALIGN(get_quote_buf_size());
-	unsigned int count;
-
-	count = alloc_size >> PAGE_SHIFT;
-
-	if (set_memory_encrypted((unsigned long)buf, count)) {
-		pr_err("Failed to restore encryption mask for Quote buffer, leak it\n");
-		return;
-	}
-
-	free_pages_exact(buf, alloc_size);
+	free_cc_shared(buf);
 }
 
 static struct tdx_quote_buf *alloc_quote_buf(void)
 {
-	size_t alloc_size = PAGE_ALIGN(get_quote_buf_size());
-	struct tdx_quote_buf *buf;
-	unsigned int count;
-
-	count = alloc_size >> PAGE_SHIFT;
-
-	buf = alloc_pages_exact(alloc_size, GFP_KERNEL | __GFP_ZERO);
-	if (!buf)
-		return NULL;
-
-	if (set_memory_decrypted((unsigned long)buf, count))
-		return NULL;
-
-	return buf;
+	return alloc_cc_shared(GFP_KERNEL, get_quote_buf_size());
 }
 
 /*
-- 
2.43.0


