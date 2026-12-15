Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B0C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 07:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lJ+BuZ1J;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JUS/S3G0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UHQ7mbRwbvaFe8VBC+3Z/ZssQWS7tXz66Zyfz+v9WxE=; b=lJ+BuZ1JVfcD1ddU+U/wMPlvlw
	bjadjFqwuiWRTvdkF6KQ24A4jtT8DMSVYt0b2o7AFQIQJT6O+1M2n2vEEyc1C9P/ojiYR4TNykwcW
	z2Yj5lrzAXtxakQC25KCzYbtYpdwi/quZISsVAlFVQ7m98wxwLPXw+psPAp1PYYAFYszDLevDvFb8
	CRCVzVZLkNVZbuoNW1oaeNZyfObZxB2RGWiJ3Sf134WJsMu9yjNETFn43poYma27+MGFDxN42/7A9
	DybK/uhTkfszVUajS5zj5kJJ7+g+k1nPYfnJ1hZuLiEej0fYpanRZd4ID79wgGEr+qzSuQdQVHLs+
	yc6zJcBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMbA-00000009laR-1pMq;
	Tue, 15 Dec 2026 07:05:20 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMb8-00000009la1-23NX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 07:05:19 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 199B21477;
	Mon, 14 Dec 2026 23:05:15 -0800 (PST)
Received: from localhost (a085714.arm.com [10.164.19.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0D9033F632;
	Mon, 14 Dec 2026 23:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797318317; bh=7hXSKO2rfrD5puDAgg32ufcZSMP1smcMA7oAmo8q5Yo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=JUS/S3G0qgure8nyQP6gfxoT/eTcjHzOnD3YGoNZd8L7fVRT969KApAWbAq16KWG5
	 O7Nw4AqsgARtWN4AGZZwJ3OFlbZEm9qGOELOP595c+JKYOin9QJ4jxJvGJASAQta0Z
	 lcokEG/EdgOroswY74BAqWAyCxSWqFErkCkDfeZU=
Date: Tue, 15 Dec 2026 12:35:14 +0530
From: Anshuman Khandual <anshuman.khandual@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Ryan Roberts <ryan.roberts@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>, 
	Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>, Linu Cherian <linu.cherian@arm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch
 before filling private shmem PTEs
Message-ID: <rd6x7nxo354u24ztw7sv3xorbtttfyqnwatowstssvy3xzkle7@7anatdssmv3p>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-3-ryan.roberts@arm.com>
 <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
 <64cfe338-9699-4900-9e12-99840fed2f5d@arm.com>
 <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_230518_663088_A5E88E13 
X-CRM114-Status: GOOD (  26.34  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 08:51:42PM +0100, David Hildenbrand (Arm) wrote:
> On 12/14/26 18:25, Ryan Roberts wrote:
> > On 14/12/2026 16:50, David Hildenbrand (Arm) wrote:
> >> On 12/14/26 17:41, Ryan Roberts wrote:
> >>> Reclaim can clear a read-only PTE mapping that maps a shmem folio and
> >>> release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
> >>> mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
> >>> containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
> >>> zero page. Neither operation needs the old shmem folio's lock, so either
> >>> can complete before reclaim flushes the old translation.
> >>>
> >>> On x86 and arm64, a thread can therefore read the old shmem data even
> >>> after the ioctl has returned and another thread sees the new contents.
> >>> On arm64, installing the replacement PTE before the old translation has
> >>> been invalidated can also violate break-before-make requirements.
> >>>
> >>> CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
> >>> =======================  =======================  ======================
> >>>                                                   Cache VA -> A (RO).
> >>> Clear the PTE for A.
> >>> Batch the TLB flush.
> >>> Drop the PTL.
> >>>                          UFFDIO_COPY takes PTL.
> >>>                          Find the PTE empty.
> >>>                          Install VA -> B.
> >>>                          Drop PTL and return.
> >>>                                                   Load VA through the
> >>>                                                   cached mapping to A.
> >>
> >> I think I argued somewhere already why we don't really care about it, and why i
> >> skipped this (and more similar things, like during UFFDIO_MOVE). In short:
> >> that's not how UFFD is used. UFFD users either zap or never fault in in the
> >> first place.
> >>
> >> Otherwise your UFFDIO_COPY / MOVE / ZEROPAGE will just fail unpredictably.
> >>
> >> So I don't think we have to worry about this in the context of this series.
> > 
> > Hmm, I think you're saying that if user space does dumb stuff with the API, and
> > end up losing coherence, when we don't care? Dev has a reproducer that shows the
> > user definitely can do this.
> > 
> > I guess on x86 the user is only hurting themself, but on arm64, this also
> 
> Ah, yes, that's what I meant. "nobody cares" but in fact "arm64 cares for
> different reasons" :)
> 
> > violates BBM requirement, so left unfixed, a rogue user could theoretically
> > force amalgamation in the TLB, which would be a security escape.
> > 
> > I can look into fixing it only for arm64 if that's preferred?
> 
> I guess we can fix this here for all. I was just confused for a second why we
> should care ...

Agreed, actually it makes sense to fix this in generic MM.

> 
> Would it really hurt if we just unconditionally flush_tlb_batched_pending() and
> get rid of mfill_sync_tlb?

But would not it increase the cost overhead on certain paths ?

> 
> -- 
> Cheers,
> 
> David

