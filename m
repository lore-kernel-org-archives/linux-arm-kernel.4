Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3961606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 08:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K6umVGAr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abVmyLdL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=REZidI2LU9Epm3ytDC3IWSZJEfopR6bRB4rDar2Hrk0=; b=K6umVGAr8b3YIodMxisqHb0J1V
	pkC2ing2DpdEjcJwvdawQAWHgjbVZtwQruk/XrgbWg5gRKtOypx0kqHwc/Ih3cMjopvSEIhFfQclJ
	6vtwDXcmmiem+F6vi7BjfYf9Ylg3KufM0OcFgEPPG5mlKLaSWuC/TIuQ525lpgAJxk+aDx3BW0XK+
	p3SKbdcosiu4RZ7xNUyc9hcddTcBeT4VmfG5HpFWTr1zXDW5rdsjlQQsw7xOUkY27ubbUWttYMvim
	KRL0b8VMfE1HwaxO43BybiEh3Z4RTE5NBAAWWGKVBa//tDx/47DKeJUbNeFCwvqAEca5nkmCgXyVJ
	DDnww+vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgeA8-0000000Eg0L-2KOQ;
	Thu, 24 Dec 2026 08:27:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgeA7-0000000Eg0F-2E5a
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 08:26:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A02F4600ED;
	Thu, 24 Dec 2026 08:26:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B96261F000D9;
	Thu, 24 Dec 2026 08:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798100818;
	bh=REZidI2LU9Epm3ytDC3IWSZJEfopR6bRB4rDar2Hrk0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=abVmyLdLwBKJHnNfRLuN7KemETvUf99WsPUFjke5EWD2f1pSHXPy7fg+ZYi+oOIaR
	 vUl6z5khUu/zcHnHts9rtIGAgS5sALKhmpxAG+2tC0OUIm3sLDiecquBgbdXhZ+nM1
	 b5Ak8IKYlRykN43kEEsXCfS6E0yPixv1+thqtv6RiG7UYH5Om0vciWRZUouPX5sKr5
	 GXpnyvpV+rWgk0buRnjNYDwFaU7M+ScD24qcf9sbHirN+oOLSz8IEkNDEVp79BjbQD
	 0qvXZTxvuUSLXS82Z2LDBBd8Jam4DGmOuSqhZc5tgBsI/H5WEGgiCAWfLGUNrMDhhY
	 xCfnt4xF+tVsw==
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
In-Reply-To: <2929e574-d04b-4cc4-b618-40f5f0aee83d@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-17-aneesh.kumar@kernel.org>
 <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
 <yq5ao6alkazv.fsf@kernel.org> <yq5ald5pk82x.fsf@kernel.org>
 <95fc9bb4-bafc-4ef8-934e-5239eb5c0912@amd.com>
 <yq5a1p7gjsga.fsf@kernel.org>
 <2929e574-d04b-4cc4-b618-40f5f0aee83d@amd.com>
Date: Thu, 24 Dec 2026 13:56:43 +0530
Message-ID: <yq5ajykz3wzg.fsf@kernel.org>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alexey Kardashevskiy <aik@amd.com> writes:

> On 17/12/26 18:07, Aneesh Kumar K.V wrote:
>> Alexey Kardashevskiy <aik@amd.com> writes:
>> 
>>> On 16/12/26 18:17, Aneesh Kumar K.V wrote:
>>>> Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:
>>>>
>>>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>>>
>>>>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
>> 
>>   [ ... 141 lines skipped ... ]
>> 
>>>
>>> Back to my patch, I thought since we say "SWIOTLB is always shared",
>>> enforcing it right away would be easier to follow.
>>>
>> 
>> We currently use shared SWIOTLB memory in CoCo guests, but we track that
>> explicitly through io_tlb_mem::cc_shared. I think DMA addressing should
>> follow that field rather than assume that every SWIOTLB allocation is
>> shared.
>
> sure but returning modified attrs from an allocator is just weird imho
> - the caller asked one thing and got something else. thanks,
>

Another option is to reject allocations from a decrypted swiotlb pool
when the device's allocation request requires private memory, instead of
changing the requested attributes to match the pool.

The pool's cc_shared state would then have to match the allocation
request; otherwise, the allocation would fail. We do this already.

struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
...
	if (mem->cc_shared != !!(attrs & __DMA_ATTR_ALLOC_CC_SHARED))
		return NULL;

-aneesh

