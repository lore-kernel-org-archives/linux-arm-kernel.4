Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A50606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 07:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hXf2UhS9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jthAPHOB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ntKXHdzgINh4BGig0FkiJmrCOZ5FBfY0ag3MD1D+JwU=; b=hXf2UhS9fHEeeHDYN4tzTUwXYh
	pQ6ugd5qXydSTxQqnSwbK/QQWBxxEHtNRH/3klPuQJxSyGsnGofapPsln/t7QW6T/sqpJqQcE4Zwv
	FAPrNZhvVbHShUfNhc33TLF1/Tg1UFRp+uQaP7Gsv75vt3HXcP0GwxECshN/ZHd+eHJxYnC6Sk6VQ
	aznBg41L5poU+k7UJZQxxFqfO+hShUX1FE5UhfEsywumpXs/cwdEzrg4IinnbfMGH99SY5BpL3Xfi
	K+zp8RUyu2zE78N4zDLJu4F9JKHZI1/+OfXeOIMf0fgs9NWf76SyVfxse0yPLRUlsXJF0pbTcidkc
	fVhJwcDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjYJ-0000000Cpu8-0448;
	Wed, 16 Dec 2026 07:35:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjYH-0000000Cptx-3cNZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 07:35:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6741A42D9D;
	Wed, 16 Dec 2026 07:35:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3157D1F00936;
	Wed, 16 Dec 2026 07:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797406553;
	bh=ntKXHdzgINh4BGig0FkiJmrCOZ5FBfY0ag3MD1D+JwU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=jthAPHOB/EEaMX4R84ygxDHedAEjKrjfKLwddr7Nl0dBovAYwTu0FrP4Hu4oHhVkA
	 jQH53DSnHdMD/twhy9c3mJUOO8ar7Sd79S5sxMv3qOzHMKyPwEfzdNbS9lQKFJyTL3
	 x/CJdZOjrB7EBNrxtN7HXShkwPEz++YfJZnuCqCn2QOetEptNByUeqlXN9TY5pm+LE
	 N+AvR/UZOFbgSYAO6MVKs0M78H+es9RO0B0PFhOnFHsseK+DuA8lLGgfiMcepfnM7I
	 VDoHJfQlzwN5KpoDVq7huCQyQui5xMqGDDmZwNxvKIsvkH8TrMAJRu4sNvioi8EY2U
	 lWk0Z2prVFtow==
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
Subject: Re: [PATCH v11 23/23] swiotlb: Make rounded shared pool capacity
 allocatable
In-Reply-To: <305d14a8-a67d-4ec7-8fa7-574633e03758@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-24-aneesh.kumar@kernel.org>
 <305d14a8-a67d-4ec7-8fa7-574633e03758@amd.com>
Date: Wed, 16 Dec 2026 13:05:35 +0530
Message-ID: <yq5ah5gdk794.fsf@kernel.org>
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

 [ ... 117 lines skipped ... ] 

>> @@ -496,14 +508,16 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
>>   		swiotlb_adjust_nareas(num_possible_cpus());
>>   
>>   	nslabs = default_nslabs;
>> -	nareas = limit_nareas(default_nareas, nslabs);
>> -	while ((tlb = swiotlb_memblock_alloc(nslabs, flags, remap)) == NULL) {
>> +	while ((tlb = swiotlb_memblock_alloc(nslabs, &alloc_nslabs, flags,
>> +					     remap)) == NULL) {
>>   		if (nslabs <= IO_TLB_MIN_SLABS)
>>   			return;
>>   		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
>
>
> The loop is trying to allocate 2 times fewer memory on every iteration
> but swiotlb_memblock_alloc() bumps the nslabs to the granule size if
> the requested memory for nslabs is smaller than
> cc_shared_granule_size()). Hardly possible in the real life I suppose
> (although I am considering making cc_shared_granule_size() return 2MB
> on AMD) but confusing, do I miss something?
>


No, you are correct. Once the request becomes smaller than the sharing
granule, reducing it further does not necessarily reduce the backing
allocation.

In the series, rounding to cc_shared_granule_size() is internal to the
allocation APIs. Callers retain their requested sizes and existing
fallback policies. After a successful allocation, callers that can use
the additional capacity obtain the actual size with
cc_shared_alloc_size().

The dma-buf system heap is the other example. alloc_largest_available()
tries the existing candidate orders even when rounding produces the same
backing size. Those attempts are still useful because the final fallback
allows reclaim and does not set __GFP_NORETRY.

Other examples are atomic_pool_expand(), which reduces the requested
order, and the SWIOTLB allocation loops, which retain their
IO_TLB_MIN_SLABS limits. swiotlb_init_late() also bases remap retries on
the requested order rather than the rounded allocation size.

So these loops still make progress through their requested sizes or
allocation policies. However, as you point out, some attempts can
request the same backing size after rounding.

-aneesh

