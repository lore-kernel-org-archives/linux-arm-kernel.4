Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712E1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sbwu5O6l;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUc5LAQV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FPlw34GDprIZlhinkWX6HaVzFshExORfiV69msB8psk=; b=Sbwu5O6lewmo1wewcIZXjWELYw
	llCLSocR5dpZ3LmDCyZrV5I0a4H45B7xhQP+ATO4nwdT8t0+5yKv1pnmMU+3RwPNklwFAjfdGQzd/
	v+aEhDG8Kj6Qj1Atn8Zeq0hxLjNBOwm6riEoCKVIb6Erg8Tdw/NaTtGZPXaB8RROHsg1mqHwq3hDK
	QLVoETp4kIXku6Uc0iKEIwGA/s4Rnc23cWLCE8+/R4IO7XR7vMI66x9hxz8IayJQyqWlutaEL8vvk
	UGAzqKv7ydFGIAcf77uezUP44yIbKmpxD/drN7OCkse81XDLo8s9XlJXXtxQPtwDrmi28jTLlS1wH
	kZvD8ZrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxD9-0000000APpK-1XB2;
	Tue, 22 Dec 2026 10:35:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxD8-0000000APpE-3ZOn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 10:35:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6120F41416;
	Tue, 22 Dec 2026 10:35:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9C701F000D9;
	Tue, 22 Dec 2026 10:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935714;
	bh=FPlw34GDprIZlhinkWX6HaVzFshExORfiV69msB8psk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=oUc5LAQVvSZUh4SuCYV32Zs0CSbYB2XCKojgA8U3H4OdBZ4AumlgHsX6yMuaUGKic
	 e6hc0sIwgR/PhriIILMQl53D11BfVNNc0RdF9bqTdunLCdlAapMapd2DbWverV3zm8
	 MZ/7NYULJMeGhjC39blp2qVJ/3DOlZHU8JTQdHlFZauBZI+yKnh/IyZgi5W7vg2W6y
	 lZ8rgfOBwOMIijWB6pryXi34rgepWR0Ubkq3iqChdwtYljAi4jblD/RLqDDzQ+4Wr4
	 g6fxvRLFG38iS0FnO+JRLqkRtObXBif/eoxh8YRb4I8pfRtEFQu5drAY45W8wD1gY5
	 6niODsAE21dZQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: linux-coco@lists.linux.dev, Vasily Gorbik <gor@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian K?nig <christian.koenig@amd.com>,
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
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	x86@kernel.org, dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev, linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 04/37] s390/mm: Clear memory before making it shared
In-Reply-To: <e7605911-0d29-4b57-b265-de3588513178-agordeev@linux.ibm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-5-aneesh.kumar@kernel.org>
 <786914c9-1d5c-499a-91c5-7f77aa97f958@linux.ibm.com>
 <e7605911-0d29-4b57-b265-de3588513178-agordeev@linux.ibm.com>
Date: Tue, 22 Dec 2026 16:04:58 +0530
Message-ID: <yq5azetxk3hp.fsf@kernel.org>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alexander Gordeev <agordeev@linux.ibm.com> writes:

> On Mon, Dec 21, 2026 at 08:17:40AM +0100, Christian Borntraeger wrote:
>> Alexander, Heiko, Vasily,
>> 
>> can you take this via the s390 tree standalone?
>> Catalin is right that we should memset before sharing.
>> Can you add
>> 
>> Fixes: 64e1f0c531d1 ("s390/mm: force swiotlb for protected virtualization")
>> Cc: stable@vger.kernel.org
>
> Added the tags and applied.
>
>> Am 16.12.26 um 06:37 schrieb Aneesh Kumar K.V (Arm):
>> > The comment in share() warns that sharing operates on whole pages and
>> > can expose unintended data to the hypervisor. Memory whose previous
>> > contents must remain private therefore needs to be cleared before
>> > uv_set_shared() makes it accessible to the host.
>> > 
>> > The common CoCo allocator masks __GFP_ZERO because a private-to-shared
>> > transition may modify memory contents, and currently clears the
>> > allocation after sharing. On s390, that ordering could expose previous
>> > contents before the clear.
>> > 
>> > Clear the range in set_memory_decrypted() before calling
>> > uv_set_shared(). This also establishes the zeroing guarantee that
>> > subsequent patches will use to remove redundant caller-side clears.
>
> The commit message does not entirely pass for a stand-along fix tough.
> Whether e.g. this wording holds?
>
> uv_set_shared() makes a page accessible to the hypervisor with its
> current contents. dma_direct_alloc() and the dynamic SWIOTLB pools
> clear the pages only after set_memory_decrypted(), and the atomic DMA 
> pools do not clear them at all, so the host can read stale guest data.
> Clear the range in set_memory_decrypted() before sharing it. 
>
> @Aneesh?
>

Looks good. One small nit: allocations from atomic DMA pools are cleared in
__dma_alloc_from_pool(). This may not be directly relevant to this change, but
the proposed commit message suggests that atomic DMA pool allocations are not
cleared at all.

-aneesh

