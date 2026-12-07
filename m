Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B411C606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c4cLpCoo;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=NZKMdZVH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=; b=c4cLpCooPpGlVgK/Qv1DxNzggs
	hUvNT5cp5DCDVatmJPGzDMh6+zsepR/Yts8B94iTzNHitYWY2n5RRbN8HZhKpHYfSQMh5lEaHKx/o
	A1PHaJiUVJ32i9+0718SdwM5MI0z7C6Aeg+QtYudQlfpVrA8hMeemxcffpCWMwbYby1pdE4vieM6z
	Br/1vhq1fovzUzG0Umv3XUMxr3VbZqG5X2GYlpVJR0lbAleut5shkPBBLZtpNwoKG4f2b3j917kBw
	QCvDw7gR3A2lWktnfXEds7krptGEx0HFu7442vRQBk62BGqW9wMPOGew792XXgzRiEPb2NA36lQBZ
	Xe3LtGaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYnO-00000005oQh-2T3y;
	Mon, 07 Dec 2026 13:30:22 +0000
Received: from mail-qv1-xf2b.google.com ([2607:f8b0:4864:20::f2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYnL-00000005oPC-13Zw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:30:20 +0000
Received: by mail-qv1-xf2b.google.com with SMTP id 6a1803df08f44-92123971d1bso31603536d6.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 05:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796650217; x=1797255017; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=;
        b=NZKMdZVHNuX2v1cto4BCaMOkFHsMepgPSNWhyTbRVaVrZekZ4RWWn7+Bqq3Hj1W7W8
         wPux3meaPMukZrhFc97TnXIw2patk1HLcuyp4yAzgz4BHJw8rvyrGJLlAqXXw10FgWr3
         N2aZniqgmIdaqEnXP78AC/V73ZDYBo9qYbBHIjMjW3AQ0lCk/sNW9j16dekMdD9n8M8w
         GSut2T9gLcRvTIzIi0zR0ZBOE0Sy3UXCV538YZsCDBOdWk/jw1/B02hTF8bbmMxn4LYd
         ZAaV33LHZOhukAzH8bDBFvu/OrWHbRxrmlwGCpxGFbAjgxh6Y0Ak8z3ndrSPeR3IheNZ
         sLuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650217; x=1797255017;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=;
        b=RjE2E4LjbSUd7dUWjBzdMl+nKTTTLgC2o5aaKRwyRj8vE+cgPwU26KcnB7Gie22Lq3
         JAoMnN0w4LgYB0uTPwCWBNPgNS5qIcmDd638XCUVBZK3f2Pn860ZUuBC32srMCo225Jh
         S40pwOwz7gBX5ft+KLjVbT7OdcpKkfDbYom0DrQRRbOKAGvKNBI+ul33MkF7XMtzsC1Z
         B6+838SmAB5MF2tClboAftahEVn189LAeEALHXw7lOtMoE3Tfl/5ALrV40AQx5ySL8eD
         mvKJ+FyFhDn50uICaPEHPkN2djVVjK7PSo3TQIWElxU/9SCMNoUtD1y1PqfgYVpdtBCj
         JnQQ==
X-Forwarded-Encrypted: i=1; AL+hErHb1U+r5xOkjwqiV7f8zhbpcSaNd+/J5FMzvKw7zDM911rtUnbwKg79oNpSt2RuKcr8wE36YPD9kbNBtnxif13e@lists.infradead.org
X-Gm-Message-State: AB4q+uF50/S7UqT18wigQR0F1Ph/sZHJU6smvWPZjLUPfESQQUGDF7ek
	KMWZ8exK9RnsOQ0pOdE5bWfT+IfMU29CUiMm1Sikn+QkmsQuEPdimeONl4R29rSvxUg=
X-Gm-Gg: AZFdTZcYz9FIJUvZVSip3XljaeokPJKv9091mWwEQxMUP9eCLv/62J8ZcPQ+DR572xj
	yQ1jOq2iuu7bqcCj3JmXY5cBVXluyMKvAm6gijS4vzUBJYrZD2CbV4Nu5swR6xQdQrC83nsJHtt
	l+va/WGfmFPnOqmN6fJvHEVSX8s/HtmuFJDuYvaNtSD2JHPQCQ15BQ1V1v32xaqXLoXwN2k84M8
	BDbB/mPmmNcASzTR9Eq6fn0Rt5xaXaJxAB8M7i6rYL9g8dQyLgi4pCE1nlmo+myLhgRLvAP/4YT
	MtqIL3vdT1qjMYHrMA+2YM+JEzlK7Y8f9x6fmj1jvlWXo8ShOebjzmc9tpT5yBP6SWNrJXV4a4Y
	gSQnmExTwPVwSi6eIsMzx7Eh3u3YDu0+hxyH9z8zuJ652Zm/q2/+nSV+TBchXTLdPJy2ppfUa1s
	Cf1p7KtcxoqZ2dUZ+eKCNf5pdbHigaJkvzUNJZ/w8PM6cQnWUPWjI0bAqAsbdVQ2p6myaG6j7WN
	5WJ40vZvb+DL21tCvOsLDfqyA4qGiaKd4EDTl26GRAAcESqcLuTRy1OBKulOEEc60+HoBcG+T9m
	cWCMD9WkchTpegxIARGrZ0Eg900+e53hP9tneqsNY8yERla9L/JS8U/Fft3RCaWyXfR4XGLt0OP
	gh7sh7WEu
X-Received: by 2002:a05:6214:2507:b0:921:2e36:b781 with SMTP id 6a1803df08f44-921e244fc90mr159079856d6.16.1796650217258;
        Mon, 07 Dec 2026 05:30:17 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b8282sm90185036d6.45.2026.12.07.05.30.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:30:16 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaYnH-0000000HYyF-3VCd;
	Mon, 07 Dec 2026 09:30:15 -0400
Date: Mon, 7 Dec 2026 09:30:15 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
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
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
Message-ID: <20261207133015.GL1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <20261203153644.GA1074888@ziepe.ca>
 <yq5aa4mhterq.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5aa4mhterq.fsf@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_053019_404533_82B480B1 
X-CRM114-Status: GOOD (  17.79  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 06:43:29PM +0530, Aneesh Kumar K.V wrote:
> > This helper is quite close to what __dma_direct_alloc_pages() does, so
> > perhaps there is some room for further sharing in this twisty maze of
> > allocator paths we have :\
> 
> I can make that switch for the atomic pools. Backing memory successfully
> added to a pool is never released, so we only need to remember whether
> it came from CMA or alloc_cc_shared() locally, for pool expansion failure
> cleanup.
> 
> For dma_direct_alloc(), the allocations are freed later. On release, CMA
> backing needs its size rounded to the sharing granule, restored to
> private state, and released to CMA. Buddy backing from alloc_cc_shared()
> needs free_cc_shared(), which restores and releases the entire
> allocation.
> 
> Even if we open-code free_cc_shared(), the backing sizes can differ. CMA
> rounds to the sharing granule, while alloc_cc_shared() rounds further to
> a power-of-two number of pages for the compound allocation.

Just like the normal allocator this should all be hidden inside CMA's
API and not leak out.

Since the CMA free takes a size it should also be able to compute the
matching rounding that the alloc did.

> To use the same size when making either allocation private, we would
> also need to round CMA allocations to that power-of-two size. Otherwise,
> we still need to distinguish CMA from buddy backing before freeing it.

? We already have dedicated free paths from CMA, you need just to
trigger a CC free in all these case.

Jason

