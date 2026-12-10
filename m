Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457DA606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zs1iXz8w;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Egl55nyM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xjYepXU+v40CFKAepEdHt90wF9M/ghCtPUlWN1EpcEQ=; b=zs1iXz8w0lFNfiERuPMxNvfdKv
	GJDsxO9ExPeAu3ihJYWzKsBdeVKDuqWT7X7BZvN2aVpLGkxg8duskMl2Pn6XuXbnfEHtG+MlQaNDQ
	zn61kG7/vt7y9iu7JF4UgfukLIw2jHn+KEE7dwaZrCRS+GiyADVB7970rbaXxCJuM/7Gh4gwiUmqR
	zv+ZPGihkZ5SIpU84x6dlo8pucMcynjBKkcWIKhoH5b8kK+9VLNhlvxHIxwR3b+EGLxFmdB+odK/X
	cruQ6mfuLFj5mLI16gaW0CfFRILw8bP0QFOAnMl7x906TqdPpuoxFInsKm2KY6k1RdnVjhO2xJcPx
	f43exPzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiJq-0000000GB3l-1r04;
	Thu, 10 Dec 2026 17:52:38 +0000
Received: from mail-wr1-x446.google.com ([2a00:1450:4864:20::446])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiJm-0000000GAyG-1EBH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:52:35 +0000
Received: by mail-wr1-x446.google.com with SMTP id ffacd0b85a97d-48e0461e040so27285f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925152; x=1797529952; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjYepXU+v40CFKAepEdHt90wF9M/ghCtPUlWN1EpcEQ=;
        b=Egl55nyMDyUS5wD97+Woo0+fPQepfuqXfT9lDmAwuKLAx+ERIDe/4l4X0p4pQZrmwB
         SgYZrmDQrinzSIld5796hT5ZpCPAfZxqcRpWVaz0rQyr8eh12r4qU1JnPMEVlGe4iKfa
         kOXpW0luwVPPY9KzWS8gMZjT0oEhMYbvOZyoXkhca4rRSdn3BKU4kSNVn0Q/VfMsAcnw
         U3ze6Ys/37430KO9+4sxKC0ByHvqjqWQk6k7ToDOFfa6I0Mp9MmcDzUWk1bBLXSxMbZx
         Q5KdsI5RyEVebdh4C2aZ3p83JQWn7k5+YYZcd/xfaj9vDBRGbil9A0dIOy7nsC0iLaje
         nv/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925152; x=1797529952;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xjYepXU+v40CFKAepEdHt90wF9M/ghCtPUlWN1EpcEQ=;
        b=siESTOfIkLyiMHv2OfcmCPPhO5NLJY2fG0CpJFR4EFPTgQG70QuA0YSWnM1cLj5yB/
         JgOT0NcTXI3nlTA0v7Gx4KT1XcGpu14u/k2nb4H+vh4h7tAHesTn9bzmH5azMycIAtjI
         gtLh7IMdQKkNk/nOYi5tOhq0+zXxiHvxoVrxQ6TD0/4/E2f+yOGyS3L7gUltGtYqG6M5
         BK9t4C9i/dePYlTCNzTTOUL5FJoxUrxyo1UzODnThSj1zGmmYllY10AQ1qe2PuaSXKjj
         7kY2M4PkvfpwYEQZkG03/gvo2dT7/mlIYHiNcChcJBSV9rMKvkkwxSFFM8MOa1qY/3lb
         d0Pw==
X-Forwarded-Encrypted: i=1; AL+hErGEGZ5RBZeVC5PR7jESpcDBhjxT92+NxUFx4Xo9N5PbOS9o5c1We/vHG5FMzZBl+gyiWNJkoVjzvLCIjsK6ye49@lists.infradead.org
X-Gm-Message-State: APuU4Z9Asw3kGvXW7nWjNsIA5Iy5Hab8WPA62bRChPDY9A0OOLRY7QIy
	Wkt2MtcOC1nv7vt/yvVHOmtfTeqnd8a8O9xvY/ppUVR/Bz1uKvUbcTZvR8ylG/MDo7MYriKPyvn
	yIHqJD8rE/bEuQ3GgLiMPUQ==
X-Received: from wrop11.prod.google.com ([2002:adf:f20b:0:b0:4b7:c81b:b8e8])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:474e:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bc27a1ffb6mr1907255e9.19.1796925152026;
 Thu, 10 Dec 2026 09:52:32 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:09 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-10-vdonnefort@google.com>
Subject: [PATCH v4 9/9] optee: Unmap dynamic protected memory from direct map
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_095234_356431_9D3187EE 
X-CRM114-Status: GOOD (  15.76  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When memory is lent to secure world, fatal CPU speculative reads can
still occur while it retains a cacheable mapping. Use zap_direct_map()
and restore_direct_map() to unmap pages before lending and restore them
upon reclaim.

If the architecture cannot modify the direct map globally, a
lendable-dma-pool reserved-memory node can be used to back those
allocations.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 drivers/tee/optee/protmem.c | 55 +++++++++++++++++++++++++++++--------
 1 file changed, 44 insertions(+), 11 deletions(-)

diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
index bf2c678108df..b6f698e25421 100644
--- a/drivers/tee/optee/protmem.c
+++ b/drivers/tee/optee/protmem.c
@@ -6,6 +6,7 @@
 
 #include <linux/errno.h>
 #include <linux/genalloc.h>
+#include <linux/set_memory.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/tee_core.h>
@@ -21,6 +22,7 @@ struct optee_protmem_dyn_pool {
 	u_int mem_attr_count;
 	refcount_t refcount;
 	u32 use_case;
+	bool unmapped;
 	struct tee_shm *protmem;
 	/* Protects when initializing and tearing down this struct */
 	struct mutex mutex;
@@ -32,6 +34,33 @@ to_protmem_dyn_pool(struct tee_protmem_pool *pool)
 	return container_of(pool, struct optee_protmem_dyn_pool, pool);
 }
 
+static int zap_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
+{
+	int ret;
+
+	ret = zap_direct_map(phys_to_page(rp->protmem->paddr),
+			     rp->protmem->size >> PAGE_SHIFT);
+	if (ret && ret != -ENODEV)
+		return ret;
+
+	rp->unmapped = !ret;
+
+	return 0;
+}
+
+static void restore_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
+{
+	if (WARN_ON(!rp->protmem))
+		return;
+
+	if (!rp->unmapped)
+		return;
+
+	restore_direct_map(phys_to_page(rp->protmem->paddr),
+			   rp->protmem->size >> PAGE_SHIFT);
+	rp->unmapped = false;
+}
+
 static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 {
 	int rc;
@@ -42,19 +71,15 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 		goto err_null_protmem;
 	}
 
-	/*
-	 * TODO unmap the memory range since the physical memory will
-	 * become inaccesible after the lend_protmem() call.
-	 *
-	 * If the platform supports a hypervisor at EL2, it will unmap the
-	 * intermediate physical memory for us and stop cache pre-fetch of
-	 * the memory.
-	 */
+	rc = zap_direct_map_dyn_protmem(rp);
+	if (rc)
+		goto err_put_shm;
+
 	rc = rp->optee->ops->lend_protmem(rp->optee, rp->protmem,
 					  rp->mem_attrs,
 					  rp->mem_attr_count, rp->use_case);
 	if (rc)
-		goto err_put_shm;
+		goto err_restore_direct_map;
 	rp->protmem->flags |= TEE_SHM_DYNAMIC;
 
 	rp->gen_pool = gen_pool_create(PAGE_SHIFT, -1);
@@ -75,7 +100,12 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 	gen_pool_destroy(rp->gen_pool);
 	rp->gen_pool = NULL;
 err_reclaim:
-	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
+	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {
+		rp->unmapped = false;
+		goto err_put_shm;
+	}
+err_restore_direct_map:
+	restore_direct_map_dyn_protmem(rp);
 err_put_shm:
 	tee_shm_put(rp->protmem);
 err_null_protmem:
@@ -111,7 +141,10 @@ static void release_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 	gen_pool_destroy(rp->gen_pool);
 	rp->gen_pool = NULL;
 
-	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
+	if (!rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
+		restore_direct_map_dyn_protmem(rp);
+	else
+		rp->unmapped = false;
 	rp->protmem->flags &= ~TEE_SHM_DYNAMIC;
 
 	WARN(refcount_read(&rp->protmem->refcount) != 1, "Unexpected refcount");
-- 
2.56.1.987.g2ec0ab4260-goog


