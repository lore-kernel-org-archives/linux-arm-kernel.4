Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34115606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 10:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LkwAxwhZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6LtDsOF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EHwh6GxQQPeSXbB0UqMLFghQGfjfmYUnXQeT19VKtl4=; b=LkwAxwhZ3tlYBhzp4uSdmNsF8E
	kS5ngrRERXltbkhJc9gMCEsqdl2OJdBEODocX4D4ZwTG8/fctx7JgKfee8OfTxxjsP8DVOhT9TDur
	mshFuSOwrb4D+q7EIeHI2aGySXnL89EWJTrkXJsUhG8pD90TfNjV9wHepwh3cjKgn/pxWEpuC74bK
	aa9+hEK0vWlEqub03/EQuufBMKP06PcPYkEdERPcW/Ete1yNF4Zj/eB0Zryvk4316rGYfc2ouENvK
	sNbEUo4+mrQkwAhG2grStjgxBnAkNd1mTsHgVyEhbTLoFkioBia7+gvrUnMq9yc+6y5Y13FKstsbt
	7caCTVIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3lJ-0000000E7oG-1yEY;
	Thu, 03 Dec 2026 10:10:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3lH-0000000E7nu-0RxI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 10:09:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B031E6129F;
	Thu,  3 Dec 2026 10:09:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77D531F00893;
	Thu,  3 Dec 2026 10:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796292597;
	bh=EHwh6GxQQPeSXbB0UqMLFghQGfjfmYUnXQeT19VKtl4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=M6LtDsOFu4bVoOONHtzqo7XBkYRqoHToH0MmMtQ0Db9Ml4D+pJbzkoMmPYg4Jmu/S
	 tsZEKGXzxLU9pNdJ9r4x1ShJ4nClvGGAuvdDqqRtd+J2q6ZTG78NWFfX6DoA9fRgwh
	 96X5BGekjV2dhC3LBmuzChWi4tjUPgZbaAPoQwpbID1YPr6vAk+uPbvgE2IhAJnaM4
	 a8dDJasybarK+IPNSLWIPCNYSx8ezOwevBaZl4+x/r0mT7WbDfrHZcQFr4pm452xWA
	 jkCdhTAKffYP9rbVUGlhH+dOOrC1kBYWQajfDY920DuovR9bwFt1xsn+5D2sTzcRbb
	 QOOKJAUI2sQ+A==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>, linux-coco@lists.linux.dev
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
Subject: Re: [PATCH v11 00/23] coco: guest: Add a shared-granule allocator
 for host-shared memory
In-Reply-To: <dc5bc322-0967-47d2-b279-464abd706e22@intel.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <dc5bc322-0967-47d2-b279-464abd706e22@intel.com>
Date: Thu, 03 Dec 2026 15:39:42 +0530
Message-ID: <yq5aik1a3cbd.fsf@kernel.org>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave,

Dave Hansen <dave.hansen@intel.com> writes:

> On 12/2/26 01:54, Aneesh Kumar K.V (Arm) wrote:
>> This series tightens the alignment requirements for buffers that are shared
>> between confidential-computing guests and the host, and adds a common
>> allocator for host-shared memory.
>
> Thanks for splitting things out. So, serious question here: Have you,
> Aneesh, the human, gone and looked through this series?
>
> Because, I suspect that you want me, Dave, the human to go through
> these.
>
> There's already quite an asymmetry between submitter bandwidth and
> reviewer bandwidth. If you're not looking at these, in detail, before
> they go out the door but you expect me to do so, I'm not sure wor that
> could possible work.

Yes, I wrote this series. I used Codex to improve the grammar in commit
messages and code comments, and as an additional check when reviewing
changes I made.

This is v11 of the series and incorporates feedback from earlier
reviews. It has evolved through those discussions and is not an entirely
new series.

Was there a particular change, comment, or commit message that prompted
your concern? 

-aneesh


