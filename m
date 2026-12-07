Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E525D606A69F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S2BhFEPa;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=jUryGrG6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=; b=S2BhFEPaT87JXQ9sPnG1IQf95S
	lmK+1noC/7CfUYsLt7lIWDwlUpfqGrLlYv8U59h4DDiMMG2tTesCBy+9IzYw6DJo43g0abUDCly5A
	8Ws3l7PBL9yVXNavFNRxFI6ubQ6jPVZTJAtyh9vm9OoILnVoRQ61i411frYKXNjwSc/dCuqWN8wMG
	TTtRx3ebQ4R1TeTM4R5EAWmVhir93RFM6Lh5ct9evU5lmjMOeOxNmZy4/qR6U5ZCXM0PWdQK1v2yS
	WgOg3+4CB2SATNC/9ypn99dV1C6GIENjFE/EXvvkc3lux5raYtr2/1J+1MBjqrUND0A0mCOGtUiPy
	giF1F3Sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabLV-00000006Qbu-3gBs;
	Mon, 07 Dec 2026 16:13:45 +0000
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabLK-00000006QWn-357m
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:13:44 +0000
Received: by mail-qt1-x82b.google.com with SMTP id d75a77b69052e-5569551d19dso47077481cf.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796660013; x=1797264813; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
        b=jUryGrG6eRXeKjBhOR/GcRzDHciXjnbNo6QfehD1OFMVxqPeTbkGL/jJ9nKzPU4qqC
         xNjc/DNND4Gg8kNMJEHf3kHlIzDiPL6VvOec+natz+fTmlLwMXMmHd/BuZ1osWhXZa0c
         d7VUMSNBGJHdyziIGG+SAZw0v8pKLZoJICb4676teHifCloil3jgwRXWt/8EzbtlHZxF
         Q5QG+uEWTc6YneS2qwGl4uG054e9hIpaoqmES/2HBI4MV+Vd1JH4iZ0b0k+lBvyBfPbQ
         vQDIXvh0sJASVnJsC1Um+2q1eaC4LUSgzrmUzCqwMUSKL30kSFCLrg31T3ccJ9xRGe+4
         M3oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660013; x=1797264813;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
        b=gekOky2y4xQystzjhKLeTxDuYjWoEa1ZTqW1ETPFHMYJfh305FKqAb6pbxbg15Owb+
         oUA6dE+CGXPzX4Ja+d9oX3h4lb0ECYub8e9lnXZgPDqs9/MO1YP0clieq2UmqMormGzv
         KWhxt1sPoaepT2JMsP6fhSHVWmaU7RQxPAn5EXk0oi62fPVvyNnceGGh1OL890qPwKet
         MRmvvdYO9zxh5qU2isGzld2cp04jcahtHUFDWEB7yBT8+KKkpQr2UxklipuaILDD5d2x
         F8GQe6trXFptSmdKsJp3uJs98GPAKpkIfbC5CDnZbijhBykiq9xL8O4I0f7FZVrNYxu6
         /GGQ==
X-Forwarded-Encrypted: i=1; AL+hErEdUjjmYJOuktYETIvwL1sRBthb53piLHv4ja+hrcEgW10D40uek1Ia8rNMhwm3YuRQ65cBbNft9pUNAtvYrm1F@lists.infradead.org
X-Gm-Message-State: APuU4Z/eKLV+BYekSc0z2cBulhD5uqych+HMXV1TwoEfIBR6DqW6Seap
	TEl8jmbWLPBzAGFN9zQppF+g79tYPH1lialvjRfDI4WtjI+sitIwP26PGuWijdRP2EU=
X-Gm-Gg: AZFdTZeeUar3qEdmP0RTvozghhcMqgj3uofmY5WgH34NQCtXIhpr6gbAXxszkBPqsgx
	L07V/Gw6fmGZbNO8L4l9iCif0iBbycD9dZRZ/gVKpcBUqNxUcEfFLczg1juag2n1mZqaRfyOWHu
	aFNmvjqiyPABW7k2Ni2uvWipDdusjW6JyNfypGAOvWudSIyyDS7GpaWrmNpbPI20PagEJXuCOFK
	8KGe3S/L2jrmFb+hyB8Cb02K2aKTzL0kpXJsN15bkGs/Pw98R6ZyDFEuKorezybSmMGlJds8Vou
	EiEGkCNbNrxFGn1x6gx4CQ1QJ7R2Qzx31eV+NVTarnGYrPajozrUXij9UKpmdshqndnFXZKHt5a
	mSQVIyRosVi1vQsFZAHwegmj3ZRsQJf0gpLrNwJs57TDSYnSQqQrpJPNW/sUIhuLfBpIjXmTirD
	KVmO8sLIeduUA3n9nwYSaR4xu5Pkrdk1mu2u+IOhCe7YAGTxevpNvE7mPggSQRwouMfC/Ma1oCm
	ZolTE7FtnlsSfqNreJsmA0j/rKpQRJIYaq7r+5UPEd2NF1AQ0aLx/Yaxz3qgLMix18aMfqGr5Cw
	ie4wUU2ojruZYnWnXFEDNFI=
X-Received: by 2002:ac8:5cc8:0:b0:535:22e8:2fd3 with SMTP id d75a77b69052e-55e282568a1mr199551851cf.10.1796660013195;
        Mon, 07 Dec 2026 08:13:33 -0800 (PST)
Received: from ziepe.ca ([130.41.10.206])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057e490sm95177576d6.20.2026.12.07.08.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:13:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xabLH-00000000Lt8-3iuL;
	Mon, 07 Dec 2026 12:13:31 -0400
Date: Mon, 7 Dec 2026 12:13:31 -0400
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
Message-ID: <20261207161331.GO1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <20261203153644.GA1074888@ziepe.ca>
 <yq5aa4mhterq.fsf@kernel.org>
 <20261207133015.GL1074888@ziepe.ca>
 <yq5a7bhlt750.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5a7bhlt750.fsf@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_081334_820704_5BA39D74 
X-CRM114-Status: GOOD (  13.65  )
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

On Mon, Dec 07, 2026 at 09:28:19PM +0530, Aneesh Kumar K.V wrote:

> If we replace the buddy fallback with alloc_cc_shared(), the shared
> free path would conceptually become:
> 
> 	cma = find_cma_area_for_page(dev, page);
> 	if (cma) {
> 		if (cc_shared_round_size(size, &size))
> 			return;
> 
> 		if (cc_make_private(page_address(page), size))
> 			return;
> 
> 		cma_release(cma, page, size >> PAGE_SHIFT);
> 	} else {
> 		free_cc_shared(page_address(page));
> 	}
> 
> Here, find_cma_area_for_page() determines whether the memory was
> allocated from a CMA area, allowing us to compute the correct size for
> cc_make_private() before calling cma_release().

It should be cma_release_shared() and it should have the same API and
do the find_cma_area_for_page() internally so you keep the same flow.

Again the overall point was to move the manipulation of the
shared/private into the allocator functions.

Hacking shared/privates into the DMA API is only because we didn't
make proper entry points for CMA.

Jason

