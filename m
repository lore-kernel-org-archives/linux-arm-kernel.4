Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B3E606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 06:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U7E/ZmM1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9bKXhpL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QHvNclXhRrAxe1cBF+mKtjSax583M9K+w6VlJDK7DAU=; b=U7E/ZmM1rJ92QByv3dclkLYX+B
	tc64x69ICDfPkDw1KCIDuzafOqCcFV849BkCn6ZcZ725OgLWAPaNMjUm/pRa1QDsTDr2wihb6i02v
	T78KkcLiVxGZ8KStLaFcNqPBbd3mSkzAf7k/y1ivjI6rkrrXXj8PqLsAZKn3dEe/ZZmWKNIO75cUi
	Bac8iddULShP4yZe7KYZg+q/6nheYvU8VdvGZQIEB2JqCRDEYo+DOscETZSFzR5ID8+u7yzUqhsB/
	yt2NDZ6rBdYFjFKYS/GyqHu6vzDyRpAG+P1Bw//Ag8WSu425YESLs+HlA399ZCT9RuqmkPUOB6gQ+
	IaDVXdTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiI5-0000000Cgr5-3LEh;
	Wed, 16 Dec 2026 06:15:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiI4-0000000Cgqx-268V
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 06:15:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 87BEA44F5B;
	Wed, 16 Dec 2026 06:15:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1EB81F00936;
	Wed, 16 Dec 2026 06:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797401703;
	bh=QHvNclXhRrAxe1cBF+mKtjSax583M9K+w6VlJDK7DAU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=c9bKXhpLSBdI8DFRqvWOjdyBCpyPj9nCbzgzFuIlelncgFAWrbfuZPKruPFUSN1Jr
	 ro9lEBPOBdKev3+R9SQCu4+6j7mejp6DWDfUjYaKMB5cpEgXaF9wSYu1IMuiFUbCbc
	 WqRo0hU3BzPoZUjbSYhJPjLdvPCutgom9lli7AJmUEaeMSQjeowiCRTL/DpTcMeJR3
	 TNV1zZbausKogpRCG3wmAB1VblYWKojWGmrgaUBUv3zL81lossNr6f28xN3hkxPNkX
	 Z6ZplhIVRW0WeHZhdkr/gbo0AByqmx4kauAXuDR+wxPdQEc7QD7wD9Y1uI0U5fK1Vq
	 In5afHjeN1l6A==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Alexey Kardashevskiy <aik@amd.com>, linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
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
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 16/23] dma-pool: Align shared atomic pools to the
 CoCo sharing granule
In-Reply-To: <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-17-aneesh.kumar@kernel.org>
 <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
Date: Wed, 16 Dec 2026 11:44:44 +0530
Message-ID: <yq5ao6alkazv.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alexey Kardashevskiy <aik@amd.com> writes:

> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:

 [ ... 59 lines skipped ... ] 

>> @@ -92,6 +95,21 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>>   	int ret = -ENOMEM;
>>   	pgprot_t prot __maybe_unused;
>>   
>> +	if (dma_pool->cc_shared) {
>> +		int err;
>> +
>> +		err = cc_shared_round_size(pool_size, &shared_size);
>> +		if (err)
>> +			return err;
>> +
>> +		pool_size = shared_size;
>> +		min_order = get_order(cc_shared_granule_size());
>> +		if (min_order > MAX_PAGE_ORDER)
>> +			return -E2BIG;
>> +
>> +		attrs = __DMA_ATTR_ALLOC_CC_SHARED;
>
>
> am I correct to assume I can ditch https://lore.kernel.org/r/20260916115159.1938195-10-aik@amd.com now?
>


It is not clear to me why that change was needed before. We should
already be marking things correctly. This patch passes attrs to
dma_alloc_from_contiguous().

>
>> +	}
>> +
>>   	/* Cannot allocate larger than MAX_PAGE_ORDER */
>>   	order = min(get_order(pool_size), MAX_PAGE_ORDER);
>>   
>> @@ -99,10 +117,10 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>>   		pool_size = 1 << (PAGE_SHIFT + order);
>>   		if (cma_in_zone(gfp))
>>   			page = dma_alloc_from_contiguous(NULL, 1 << order,
>> -							 order, 0, false);
>> +							 order, attrs, false);
>>   		if (!page)
>>   			page = alloc_pages(gfp | __GFP_NOWARN, order);
>> -	} while (!page && order-- > 0);
>> +	} while (!page && order-- > min_order);
>>   	if (!page)
>>   		goto out;
>>   
>> @@ -111,8 +129,7 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>>   	 * shrink so no re-encryption occurs in dma_direct_free().
>>   	 */
>>   	if (dma_pool->cc_shared) {
>> -		ret = set_memory_decrypted((unsigned long)page_to_virt(page),
>> -					   1 << order);
>> +		ret = cc_make_shared(page_to_virt(page), pool_size);
>
>
> cc_make_shared() is "if (!cc_validate_transition()
> set_memory_decrypted()" and all the checks in cc_validate_transition()
> seem useless as just above cc_shared_round_size/cc_shared_granule_size
> were called, and then memory allocated (so page is valid) and so on...
>

The sequence here is
__dma_alloc_shared_contiguous()
	cc_shared_round_size(size, &size)
	page = __dma_alloc_contiguous(dev, size, gfp, attrs);
	cc_make_shared(addr, size)


I wanted to avoid using set_memory_decrypted() directly here and keep
the calls within the cc_shared namespace. If the additional validation
is a concern, I can add __cc_make_shared() that skips it. I guess the
overhead is small enough to continue using cc_make_shared() for consistency
and simplicity?

-aneesh

