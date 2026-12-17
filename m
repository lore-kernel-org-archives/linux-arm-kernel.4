Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D89606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 07:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ndKwlc7I;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozrZFqUe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jayGdWNMd318ZtixiD8Q/Q7ZsUZqPth9VDWegWvaHjw=; b=ndKwlc7I15fbFpjKluikCTLUuD
	QAk2ZVBh7zmqx58ZhDa8WS6/dflPHgaNi8lSOLkSbfz1vEybemi3hhFPXWR93+2bYYFJiLknvlyXT
	Gn9PD0otgkEMUw0TpBXnz/u4fXqsW/oaRdhxfWxiQHIqWgcfKYwLt15pHV1IE5ZOBgZn++C2PwyU2
	rRTWWrquG+YDxPCw/JmHeOWfAYizeTULy0m9KOrP+bZ4/ELOf4eBMBcJXbDbaINXm6C27jIdhUs/1
	295g1CRAGGdysfNuUGYvVNNvYDkxEWi3U/EbZBZRzN6IsR86HRLo+ZRjmjSt5R3JSmDIYczqOHBM8
	wyJFhMqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5ai-0000000Fud5-3BkG;
	Thu, 17 Dec 2026 07:07:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5ah-0000000Fuci-1TsS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 07:07:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9F8B461135;
	Thu, 17 Dec 2026 07:07:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 380241F01564;
	Thu, 17 Dec 2026 07:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491270;
	bh=jayGdWNMd318ZtixiD8Q/Q7ZsUZqPth9VDWegWvaHjw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ozrZFqUeDrjusoKiXXf70MI/K7I5ro2SxyqteEgOexV2UGkmyOvSkW8yHpaYnx3JS
	 ccMiQ7BSc98y1m3LT0HtvYrvz1/rIYTV/yBR8NgT5gEZxfYTUFph8pkn1c9f4gkR4E
	 Ch6X2yx1Usx0RjJp8cwKeljc27xXHNkmombWj/zEC36FvZTZshPCCxQMMV2qQiAM0w
	 Dlh5WZB11cll23YKTsHXfN0WOecMR6W6PFgji4t9rmSOR0EZzrQpGm1HU0km3co3Qs
	 q4UQ0aTC4sdQVvCLDZiSvOVbw04EwFjVO2ntSgVkAJ5OcdoL+HilibQbEY7LcBejSy
	 MDA7HAOllSu1Q==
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
In-Reply-To: <95fc9bb4-bafc-4ef8-934e-5239eb5c0912@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-17-aneesh.kumar@kernel.org>
 <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
 <yq5ao6alkazv.fsf@kernel.org> <yq5ald5pk82x.fsf@kernel.org>
 <95fc9bb4-bafc-4ef8-934e-5239eb5c0912@amd.com>
Date: Thu, 17 Dec 2026 12:37:33 +0530
Message-ID: <yq5a1p7gjsga.fsf@kernel.org>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alexey Kardashevskiy <aik@amd.com> writes:

> On 16/12/26 18:17, Aneesh Kumar K.V wrote:
>> Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:
>> 
>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>
>>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:

 [ ... 141 lines skipped ... ] 

>
> Back to my patch, I thought since we say "SWIOTLB is always shared",
> enforcing it right away would be easier to follow.
>

We currently use shared SWIOTLB memory in CoCo guests, but we track that
explicitly through io_tlb_mem::cc_shared. I think DMA addressing should
follow that field rather than assume that every SWIOTLB allocation is
shared.


-aneesh

