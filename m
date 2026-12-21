Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E4B606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 19:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=smTTsetF;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=FnrGJ4u7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=; b=smTTsetFtG9/HQ2v3rpHuq/N1T
	mnSXAlSFNLQU5yMTkTQPV6UzccuFNoiPY0EaPa0vBz09KYN026bz2QJRDIFO7TNTdNDoLhm2Qh1KU
	IXgObbsgkIkdDdNseD7QG9e7nnPmKfmDYoKdVepWub5wKSXRyQWNU9T5uG0Kzf1njywraluPvVJKR
	6BGCzlM1+328IvnvJTgxqtIky7U0Y2sUcSScrnFTV7NVvu4yb52mb2VzZNJoy0lTpUIo0BjaHaFN1
	lRwZx30A3BcAWI0cQJUUwSXrxqTEmR/dt525UDScFUeneI80z/sEhX5oAEbDUQosKSDkMT+vZGzNO
	gqRAon3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjMX-000000098gn-09LO;
	Mon, 21 Dec 2026 19:48:01 +0000
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjMU-000000098fy-11mI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 19:47:59 +0000
Received: by mail-qk1-x72d.google.com with SMTP id af79cd13be357-94f7bb4890dso594868785a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 11:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797882476; x=1798487276; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
        b=FnrGJ4u7Y3ton7wpQohcEMrSoinhflVUEzAtNmZLpvy+BfcwXE3YpocgyYAKconI3e
         QJyIa9c0zUvUDm5LUSEtoYamitL5HOMty5cilcB5Gkm3Hvm2q2q7hIO7ahfun3K7yvel
         T9txdHHtW9Bwnhmpxv6VCbdXzSSTt/XRs9eohOvuaQQq1Ru11HE2JpjPYHxZtTKXBt/v
         FD0qDfkjLARlIcs8eA59OMqrHTQJ/CaD6z3aldWJBlznV9g0YZMaUDF2Lto5Zk/onwHV
         ddh23CmCUvqLNq1QIFxuHtVavPuoTSj2Jkb0glQjFBcopLKreCyo0AiUDedyxFYdr92J
         6spA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882476; x=1798487276;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
        b=OgMLHHh/3hZsKWAybU2KnJMRC3qGY4tZuPVzFT3cO8MLKcObVR5WMCz9suP34RS3Td
         Y1Rd6+C855ZimI6nGDQ6pldt0xYRNtilTR0COAUiPJ3vxfkE+wFpkL7Ib3aM1jO2Xw3L
         QBT0kDYXDvRKmEbbwGY4V1CsIYz91tjaOCTOAqd1seF4oNNT//e6wjRTMeZTqsppEXkV
         2ziWCBrib1aRNALx6Jvrhv4bqgdltYZjcTnnT3L+gQHIUaAdiZq6vxR5viiIHYUdvziY
         UXHF4lflwgr5QEfcudWBY4ETopFH0JaeI843I2kZk0LlXPu7BoBrd9rJKizx/MiQVN5d
         r5Rw==
X-Forwarded-Encrypted: i=1; AL+hErEWI/ZxQTkKluc6h3kr79FGymRGI+yDbdUHlsKR3uIdgXAKeu3yoKAAw3j81JJPoeyxw1YTbiI1/24TTMAwNKXu@lists.infradead.org
X-Gm-Message-State: AB4q+uFR+04S7iVAPgPDwo4r76j+bWcJDMac9nMdNj0yzA/D2BfxO4eE
	EMtXJ8krrM//cd9qJC9+nFJJUj6ENrvztjgaTqbej2gzNsEQaLGcfpaKshsWNENoh7c=
X-Gm-Gg: AZFdTZdD/XOIUNIyqGSBOQt9c8dZQMlXe4Zv3lboAQLfLgCs5uj2i0Gy7RbDNPETmZ5
	6qBhpqUfCos86sawPSoA7bL5YHHP4ZOk73w1lrQlJnd480d5ucDlI5ZlqfDwvFGgD/ZoocxqOfs
	MYqpzv+UoIdo1LC9NdLhT5gamSbhM90+WMhW8moBlaZeMu+rjwdK7DzVdbv23evx5QBnbTjlQvk
	TAhuOW5yBCpMfEe2JOfi/E2HFbcaIJOO2IWpef/L1OCm1HNNx+OOFyuesVgXDDgbPu/rydbV/yS
	T+GmQn1uG00FxuKWZQOyrggrCC9NIVdnIrTdL8EVByYY97Qg+X1wEG+xyh6DgTtb2f8A61wyR0l
	q8TAJ4dCi9p9JZ2XTBnrISl9YYASuJ0t3C48S9VbfD0YQU65/8FLY3eg062RbjLaqQCpioMVRDW
	Rvk4C0Pcuz6DPzfo+mGvjn80uUdpyIlvE4yqJGl34pwgkuLY857zNa+BeLHVyUM5P4zLt9cw3jH
	7Q4t3Z7nHHHJ6v+qwzv+t4YdL89wMOuwdmMn4Q2fNH6UvSUfeV74nCpdT4qp5Qkn4V8EQvUHnxQ
	WgQN6oBdNXkEZ8lu4fgjeR/HjK6Sare7RPHDuJ6Hio8xSfk4GL5Mn0VjidhrzPyuY72ovWjWLQz
	dnd2fzAbguycR/egf+NZYC5cYjFQYkJM=
X-Received: by 2002:a05:620a:44cc:b0:955:7112:6f8 with SMTP id af79cd13be357-95571121151mr329571385a.71.1797882476362;
        Mon, 21 Dec 2026 11:47:56 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm626413585a.13.2026.12.21.11.47.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:47:55 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjMR-00000001OJT-1BBs;
	Mon, 21 Dec 2026 15:47:55 -0400
Date: Mon, 21 Dec 2026 15:47:55 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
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
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 00/37] coco: guest: Add a shared-granule allocator
 for host-shared memory
Message-ID: <20261221194755.GF134039@ziepe.ca>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
 <yq5av74rj4gm.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5av74rj4gm.fsf@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_114758_315878_A344CE16 
X-CRM114-Status: GOOD (  17.30  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 09:15:45PM +0530, Aneesh Kumar K.V wrote:
> "David Hildenbrand (Arm)" <david@kernel.org> writes:
> 
> > On 12/16/26 06:37, Aneesh Kumar K.V (Arm) wrote:
> >> 
> 
>  [ ... 300 lines skipped ... ] 
> 
> >>  mm/Makefile                                   |   1 +
> >>  mm/cc_shared.c                                | 245 ++++++++++++++++++
> >
> > Looking at the diff ... this feels misplaced in core-mm.
> >
> > As discussed off-list, it's just a coco-specific wrapper around the basic page
> > allocator interface.
> >
> > Is there maybe some place in drivers/virt/coco ? Or if that's for some reason
> > not doable, something new in virt/coco ?
> >
> > Long story short: I don't think core-mm should be involved in this :)
> 
> How about moving the allocator code to drivers/virt/coco/page_alloc.c?

It seems weird to put an allocator that alot of built in code will use in a
drivers/ directory..

So I'd go to virt/lib/ probably

Jason

