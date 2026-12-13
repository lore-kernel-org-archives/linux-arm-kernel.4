Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26B8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 06:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e3Tcmzq8;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=R/7oKF8c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wQe0p+ZZnbFstJcxRz+A45n6/J29+3Zj8tmhIlPY7js=; b=e3Tcmzq833Q2ni219o/+cFbiX6
	CXr9jXXeRAeOgnhUGNY3Cob6/95OqDIutGKD6oRzc3y6VFtYTSdLq04SswXMKE5931h+Di4su0oLv
	tUIW5u2AY+TSa70AXtO0oeuz04lphxf2sz2nQq3wcApscNKpN5PF2rHG9jFslMoGXqWykJEuvNzCM
	3CoD50wvYhJydZQGJ9zt9O/r7UD6FWFWp/wPRbp+uOZ7mzYu9khnhm1uH7c5Tv7LpUkUihWh3eINt
	IXVy2artuoQLR46Jm6B5oQAxB0hSva+jRGaE4Nw+cN+t0EEEiTMy3+eIibFq8epDd5NgcaPBPsXBH
	N8OptbMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdHT-000000041sX-0ixz;
	Sun, 13 Dec 2026 06:41:59 +0000
Received: from mail.alien8.de ([2a01:4f9:3051:3f93::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdHP-000000041rR-3Uya
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 06:41:57 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 8801640E00DC;
	Sun, 13 Dec 2026 06:41:48 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id EXJFmNiEDy-u; Sun, 13 Dec 2026 06:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797144105; bh=wQe0p+ZZnbFstJcxRz+A45n6/J29+3Zj8tmhIlPY7js=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=R/7oKF8cS1RtfsSucgLu4JvzuxPEkP1OrVly/N+d0UteagGWsaoe8mW6zSLJFZO0F
	 pIV6R152QxAoDod3Ao6Zf3knZJOZW2oeGRBjJ8KQP6u6gkTwWJk5risIM7OlgLaq+8
	 nsla4Vi35aIRMgAMZYiquyvp3Z5N13qh6NR/QKtVw45tEgPBEqsPIA32NIKLOMSoc8
	 92KIMX/IMszYOYD9nAyJcqZUDWSxn+Dxg+h0cHhquUmLO50Lq7gE3hEobOkxFFnJVV
	 lDtagrV1OfHF9w6pz1VulJAdF43MFxc3b1nKqVokqdkIM/j4ZvQKdZczkxuwTAD1m0
	 qqfENw+50dvZ/bPTR2nnqebnv5mWz5sN78kFx9eheVSGKx/I8KpvKxmwu0RGRa/qUC
	 /bFeIaglP4n/RpB/ASV4am0SJo3rHEHQD8z1qI/MxBoDgEOKWhL06LKMTphXxXjX1h
	 VXljA/uw3PZ44kF1AZBMmFZyqIfx9dMxeS5l1lciWtD4rFuxRJCMV8bFuvj30d4au2
	 B1gXGQwoxR1CcqBRBwbsz03wsQFImLAVJKhajE6vNeXH73srYaZs74hlUI71iFcSc2
	 OJzqmGvEGw6Dv5IcweQ7SFLHOLuqXHYJrx7Pqkl6lAlNjHNqqUCv3Aix5J6b+zLIDS
	 abdQehNnL2VtfX8qrXXpjpIc=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 618AB40E00B8;
	Sun, 13 Dec 2026 06:41:02 +0000 (UTC)
Date: Sat, 12 Dec 2026 22:40:59 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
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
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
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
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <yq5acxr5ra33.fsf@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_224156_392998_384B5CA5 
X-CRM114-Status: GOOD (  10.22  )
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

On Sun, Dec 13, 2026 at 11:33:28AM +0530, Aneesh Kumar K.V wrote:
> The followup discussion suggsted always zeroing in the backend as the
> simpler approach, with a separate API for content-preserving sharing if
> needed.

What about those who do not have to or do not need to or want to pay the perf
cost of zeroing memory?

We don't shove mandatory and unnecessary perf overhead down the throat of
callers no matter how much you talk procedurals here.

Yes, it should be a very simple explanation why you absolutely must clear
decrypted memory unconditionally. However, all I have received are some
handwavy pointers to some threads...

So NAK.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

