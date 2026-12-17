Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A4C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 15:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UCSXuNZ8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D68P1CIj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=heunJ5Xv6UVzC5guhstnr4glj8rpCgDTKmDU/ZrW6hY=; b=UCSXuNZ8d1gqPOv46Go5lci+FI
	UTj72q7ang+kTELJhWCKwSlB1eILo0VccfB7w/Meh3oezNA8XpGEPUI1zB83Oi5o8jLuPJ2rzCY8u
	6LYlu7ZDPsS8UTXKxRTFjDEXGPD0TEsY4UA86NYvPPa8U0XlWLCOyHg3/DagZOu8dsMKn0M19V4Aa
	ZVioHPjTSd1pKzkVq3RmRKy0TZWG+u4PMBaYJmpch/mH9u6eTS07LmZGrx7zbqKv6kb2Ykoi5aA2p
	VMbzlvkG1HD3VqRqprhulQbedWln6nssLagSX4T62ENfe08h7TEqp9nTeZLaB3la2s7BjO8FlxuNU
	gCQhb6EQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDgF-0000000HF20-1dqN;
	Thu, 17 Dec 2026 15:46:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDgA-0000000HF1S-21Xv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 15:46:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CE46C4581B;
	Thu, 17 Dec 2026 15:46:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D4861F000D9;
	Thu, 17 Dec 2026 15:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522361;
	bh=heunJ5Xv6UVzC5guhstnr4glj8rpCgDTKmDU/ZrW6hY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=D68P1CIjikHHoRqMD55VBriixpjr9W+eMXKaWt1IoSIxBienPYrtWOHGjKN8EaWxd
	 Q8v0Nr4o9TnQS/Siie8gDX+D+o4a0JPf3pPp8JiyvmjYDhpI2nEU9fGjlE1k6wOAko
	 9tVG3ukhN2LPK8knPdUoCzPgflhXTNFQd6ZWy2xDOjuBufUGCTYUN8/tI25ZXohIvU
	 D1FLZqfjBYRuOa9bAJtn+I5vkpAqXHTMJt7/SHBuEXSzjYYnzloBQXUp4wBs0oWNk3
	 3+Ch5ubSEtNqplLpbc7QNfLnPvVuATv8TO0E4sVUKowz9p7LSunuajhkitwxwnomsH
	 zUOBe+W4X/ZAA==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>,
	linux-coco@lists.linux.dev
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
Subject: Re: [PATCH v12 00/37] coco: guest: Add a shared-granule allocator
 for host-shared memory
In-Reply-To: <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
Date: Thu, 17 Dec 2026 21:15:45 +0530
Message-ID: <yq5av74rj4gm.fsf@kernel.org>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"David Hildenbrand (Arm)" <david@kernel.org> writes:

> On 12/16/26 06:37, Aneesh Kumar K.V (Arm) wrote:
>> 

 [ ... 300 lines skipped ... ] 

>>  mm/Makefile                                   |   1 +
>>  mm/cc_shared.c                                | 245 ++++++++++++++++++
>
> Looking at the diff ... this feels misplaced in core-mm.
>
> As discussed off-list, it's just a coco-specific wrapper around the basic page
> allocator interface.
>
> Is there maybe some place in drivers/virt/coco ? Or if that's for some reason
> not doable, something new in virt/coco ?
>
> Long story short: I don't think core-mm should be involved in this :)
>

How about moving the allocator code to drivers/virt/coco/page_alloc.c?

-aneesh

