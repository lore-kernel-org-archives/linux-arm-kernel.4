Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CBC606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oub8yRYD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngu2e6A7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/DQragIpps+Q1zyO2CVGZkhqDjE0zslRpKScakf13MA=; b=oub8yRYDZbB6q4
	MhNGtNgHIBHjxPQ/klrrAp6pEXEjIvScwLzgvjiKQJz4UtFcc5i1RgX0RU75u9lOj/6H9N5Iu1YlN
	dKQiYqtbxmWjx6wxrVTGv3ltGwdttsYBRgTONDS8L5W2v2TFn3+PMNAvPtvsLDCGNuRQDKWRbpRiN
	4PVU5ebzUwKLLHULx1lEADxO5PwHqfM2wjz4idC3nDn17v6iB7o/ldQlhPh7om5d16nkPfGl1Aunk
	HKg5ySluGPcEHK4hDsmX92w5K9XXvUWuZ9Bv4DYP8tlg7JLseMc2l4qjEQxkwhfETWvlgGRiKOB84
	SHzPUSlv+n8fiRLPIfBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW0e-00000002885-10C9;
	Fri, 18 Dec 2026 11:20:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVl6-000000026oB-3q4X
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:04:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A9346458BA;
	Fri, 18 Dec 2026 11:04:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 652621F000DE;
	Fri, 18 Dec 2026 11:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591860;
	bh=/DQragIpps+Q1zyO2CVGZkhqDjE0zslRpKScakf13MA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ngu2e6A7gVcG36c7qOzkDvd8kVPAyQbB5xBgNRavpuIynXNCaaBZduXwywk7H3RHv
	 F2IFuKCWonjcwIdJw5OQtfpoVn6aIjOMKEH9PyOb2/L2DqcbMORBgSU1InvBSF1Dzz
	 vGiYvVYK7oRbMGaYCsYPfNQvxf1sc6tKHmx7aXermX8RQ601m03bw4Lj4Mr6uM+oyn
	 boQmhmjNCLiMsoRevuyOHyYZ+fBYOzjKFn3OAlHzWUXmdPUu3k3k/bsYqZ2GkvYLbK
	 uPdh3ctAsxRQtp2hukG3h09HYC4vcKWEOxPBRRxKVuNglZgcJe2+LD2xYn5utlGUy3
	 cBOcGyprdl/sw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 9/9] optee: Unmap dynamic protected memory from
 direct map
From: Sumit Garg <sumit.garg@kernel.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
 akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
 sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
 thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
 linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
 iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210175209.224169-10-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-10-vdonnefort@google.com>
Date: Fri, 18 Dec 2026 16:33:54 +0530
Message-Id: <179759183488.13118.574574643652463018.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5131; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=Wd3rbetoButmABBbczElUUevotUIIHiqUTx2ZkFuX2Q=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVhVV+Vi12cziSkPxa3Uu4JnTCCekzr6rerv8wcUdHy
 cVnKt43O0pZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAi/bMYGT7c7g2of36VYZYP
 k3LS5faMeYbFR7VkvXdePhy6s+u1VibD/7JuE7E1nQz3rwl8sZq82DHPOSF4ad0xzgM9xY8/l9y
 fxQ8A
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> When memory is lent to secure world, fatal CPU speculative reads can
> still occur while it retains a cacheable mapping. Use zap_direct_map()
> and restore_direct_map() to unmap pages before lending and restore them
> upon reclaim.
> 
> If the architecture cannot modify the direct map globally, a
> lendable-dma-pool reserved-memory node can be used to back those
> allocations.
> 
> Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
>
> diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
> index bf2c678108df..b6f698e25421 100644
> --- a/drivers/tee/optee/protmem.c
> +++ b/drivers/tee/optee/protmem.c
> @@ -6,6 +6,7 @@
>  
>  #include <linux/errno.h>
>  #include <linux/genalloc.h>
> +#include <linux/set_memory.h>
>  #include <linux/slab.h>
>  #include <linux/string.h>
>  #include <linux/tee_core.h>
> @@ -21,6 +22,7 @@ struct optee_protmem_dyn_pool {
>  	u_int mem_attr_count;
>  	refcount_t refcount;
>  	u32 use_case;
> +	bool unmapped;
>  	struct tee_shm *protmem;
>  	/* Protects when initializing and tearing down this struct */
>  	struct mutex mutex;
> @@ -32,6 +34,33 @@ to_protmem_dyn_pool(struct tee_protmem_pool *pool)
>  	return container_of(pool, struct optee_protmem_dyn_pool, pool);
>  }
>  
> +static int zap_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
> +{
> +	int ret;
> +
> +	ret = zap_direct_map(phys_to_page(rp->protmem->paddr),
> +			     rp->protmem->size >> PAGE_SHIFT);
> +	if (ret && ret != -ENODEV)
> +		return ret;
> +
> +	rp->unmapped = !ret;
> +
> +	return 0;
> +}
> +
> +static void restore_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
> +{
> +	if (WARN_ON(!rp->protmem))
> +		return;
> +
> +	if (!rp->unmapped)
> +		return;
> +
> +	restore_direct_map(phys_to_page(rp->protmem->paddr),
> +			   rp->protmem->size >> PAGE_SHIFT);
> +	rp->unmapped = false;
> +}
> +
>  static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  {
>  	int rc;
> @@ -42,19 +71,15 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  		goto err_null_protmem;
>  	}
>  
> -	/*
> -	 * TODO unmap the memory range since the physical memory will
> -	 * become inaccesible after the lend_protmem() call.
> -	 *
> -	 * If the platform supports a hypervisor at EL2, it will unmap the
> -	 * intermediate physical memory for us and stop cache pre-fetch of
> -	 * the memory.
> -	 */
> +	rc = zap_direct_map_dyn_protmem(rp);
> +	if (rc)
> +		goto err_put_shm;
> +
>  	rc = rp->optee->ops->lend_protmem(rp->optee, rp->protmem,
>  					  rp->mem_attrs,
>  					  rp->mem_attr_count, rp->use_case);
>  	if (rc)
> -		goto err_put_shm;
> +		goto err_restore_direct_map;
>  	rp->protmem->flags |= TEE_SHM_DYNAMIC;
>  
>  	rp->gen_pool = gen_pool_create(PAGE_SHIFT, -1);
> @@ -75,7 +100,12 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  	gen_pool_destroy(rp->gen_pool);
>  	rp->gen_pool = NULL;
>  err_reclaim:
> -	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
> +	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {

+1 to Sashiko's comment here [1]. tee_shm_put() still returns these pages to CMA while they are
zapped from the direct map, and may still be owned by the secure world. The only safe option on
reclaim failure is to leak rp->protmem instead, something like:

  err_reclaim:
 -	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {
 -		rp->unmapped = false;
 -		goto err_put_shm;
 -	}
 +	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
 +		/* <warn here for secure world leak> */
 +		goto err_null_protmem;

Maybe just add a warning for the user about leak to the secure world.

BTW, freeing memory that is still lent to the secure world on reclaim failure is a pre-existing
issue since commit 2b78d79cdf96 ("optee: FF-A: dynamic protected memory allocation"). So shouldn't
this leak handling be a separate fix eligible for backport, with this patch on top of it?

[1] https://lore.kernel.org/r/sashiko-outbox-264198@kernel.org

> +		rp->unmapped = false;
> +		goto err_put_shm;
> +	}
> +err_restore_direct_map:
> +	restore_direct_map_dyn_protmem(rp);
>  err_put_shm:
>  	tee_shm_put(rp->protmem);
>  err_null_protmem:
> @@ -111,7 +141,10 @@ static void release_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  	gen_pool_destroy(rp->gen_pool);
>  	rp->gen_pool = NULL;
>  
> -	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
> +	if (!rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
> +		restore_direct_map_dyn_protmem(rp);
> +	else
> +		rp->unmapped = false;

Ditto, rather:

 -	if (!rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
 -		restore_direct_map_dyn_protmem(rp);
 -	else
 -		rp->unmapped = false;
 +	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {
 +		/* <warn here for secure world leak> */
 +		rp->protmem = NULL;
 +		return;
 +	}
 +	restore_direct_map_dyn_protmem(rp);

Rest of the OP-TEE changes look good to me.

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>

