Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7EA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 06:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4TnbUt5O;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SM5Ukexv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xHWIDBigPTOlHkNcGh+loDRTfdEpQqgTogyTQ0I1F8Y=; b=4TnbUt5OXr8PjE
	4sD66ztmlV/8qcZCa0rEScz+/Z+ClifjAfSDBoe7j+K+iF37oZwhYp/bGtjOFF9uOwoF54qr6ywwB
	udgkA0bxUq1VV3YyxB66KosadkbGSsMGBFdKIRnd70zqQxg6LHe/tEHmMEz1nopMas2NXUw5hyImD
	t+5TYofeeqVcpPnc3HmX9gfCG/dYhdoRoJyGletNBwqsmbViemTS7O46H1Cwx01V5e4R30xaOkfJf
	LFCnt2sRrtbxY6P9IW/FtUs9MYO3i5jvKmLyhDRwqSW1ZRyS7sNINkFQojg9y/vr89OBRQpvh7b7z
	seP1bASZ93aoml9hE6wQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5K3-0000000Fssg-150a;
	Thu, 17 Dec 2026 06:50:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5K1-0000000FssP-0nOE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 06:50:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D7056402F5;
	Thu, 17 Dec 2026 06:50:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A7941F00936;
	Thu, 17 Dec 2026 06:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490236;
	bh=xHWIDBigPTOlHkNcGh+loDRTfdEpQqgTogyTQ0I1F8Y=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=SM5UkexvV52ABcKDkpZLyH531b53Zgokw/Zx1eUZcTSaUxUctwIDLvrsSmwj7dXzV
	 GtwGHj8rB1RqhupX3vgDq7lvlS05SpM34cYI2PPEWDwF6NcoWCOJvPRooqFtfo09tN
	 e2kgj5TMfNZQKYSNFFvqc1N6jqiaTROImqL/3x0p6qKXDYpTvbosDCUDGct78DrusR
	 EQavonyrmsHI2MkVHcFnbw+YcitmQqus10jhjkzM4BXCCM3SSk/SgjFAsyhGptcslq
	 GLpUswy7cYLteEu4on9ynr0+lUz5zGOmblzvgN7qLX/vLXVBTxKgW+UT3Vd7L8leA7
	 muy81IfN4N6gQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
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
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
Date: Thu, 17 Dec 2026 12:20:20 +0530
Message-ID: <yq5a4iccjt8z.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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

Borislav Petkov <bp@alien8.de> writes:

> On Wed, Dec 16, 2026 at 02:05:19PM +0530, Aneesh Kumar K.V wrote:
>> I meant the CoCo firmware stack. As you can see from the existing x86
>> callers that need zeroed memory, they do memset() after a
>> private-to-shared conversion because the conversion can modify the
>> contents.
>
> What CoCo firmware stack and what does that have to do with zeroed memory?
>

By =E2=80=9CCoCo firmware stack=E2=80=9D, I meant the entity that assists w=
ith the
private-to-shared conversion. The connection to zeroing is that the
contents seen through the shared mapping need not match what the guest
wrote through the private mapping. I guess for both SEV-SNP and TDX, if
the allocator needs to return zero-filled memory, we need an explicit
memset() after conversion to shared, right? Clearing the private page
before conversion doesn't guarantee that the resulting shared mapping
contains zeros.

BTW, I am reworking the series to leave set_memory_decrypted() unchanged
and split the series into two parts:

1. Add the shared-memory allocator and convert its direct users,
   including ITS and dma-buf. Zeroing follows __GFP_ZERO.

2. Convert DMA and SWIOTLB allocations, including shared CMA handling,
   pool allocation sizes, and sharing-granule alignment.

Optimizing away multiple clears can be handled in a future series.

-aneesh

