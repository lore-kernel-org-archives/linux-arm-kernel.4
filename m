Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F97606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 06:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wphuuxzc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYKxaAGB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rAvwSMfU59v0UskX4PSwUfvMdZIGlYHIYT+9Gfhogsk=; b=WphuuxzcjLGb2paakrV/9CoiPv
	4jvV91NolwHzHdSRT8Od7rPii94AGAPmXzQgkocUHSZ2O57qFkPcmzpy3tYIG7mtnhJKOX7jjEo5l
	zxOdGIY5GiiavXVl6ntCwhV/CYV+3WkillFEAYzAvCEo744cuOB7cr/5m+53X2OlEskRPh+EUjiyV
	1ZmqQ5x0z91G338zBAN0faAh6s41N0nXXWfnpLe8SvgMeH+NOAWeFqDgdlQwjT0uzFmdFwe1EFWX+
	Y3sYLVvhiunG/OyU1eK8TRy6txxj5EFRzFFwLPScmFikzTlmfGg5+JgHpcG3+dW3HLUlpAr8R5wXl
	OcAzqjPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xccgV-000000040Bq-1RKW;
	Sun, 13 Dec 2026 06:03:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xccgT-000000040Bi-3guN
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 06:03:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D92E040E26;
	Sun, 13 Dec 2026 06:03:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EB341F00936;
	Sun, 13 Dec 2026 06:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797141824;
	bh=rAvwSMfU59v0UskX4PSwUfvMdZIGlYHIYT+9Gfhogsk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=JYKxaAGBWn9q5hVesmAtG+P9mydKdfpkE1HU0XPmp6tWwi1m+HQHhSlB5FGShMdXj
	 mMEimcnmsURFHnYKYkmSWPRaEnHA8e1AHxR8IOvKYxszvuVNsNPq6GaYdIkS4pT1+F
	 ybw9NuyE1YBvSi0hWMG8nozZpb2aBrSRuOinCREFv5MiBHF09W+4QcUBpFMPkTS1nG
	 9rV5jd9uEiCbKfEvaVFtR9mJyhCnxAtTVOA+AML5La3HiWqR1clqKmhF/AViW6+TY7
	 wuqFYXLA9/43T7qkT+QiTdpqneuX830qym4tKzFG8D6NxvcQKFJVKWYMfGoFg7KjEn
	 VbPhI8BkYdATQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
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
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
Date: Sun, 13 Dec 2026 11:33:28 +0530
Message-ID: <yq5acxr5ra33.fsf@kernel.org>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Borislav Petkov <bp@alien8.de> writes:

> On Wed, Dec 09, 2026 at 12:58:32PM +0530, Aneesh Kumar K.V wrote:
>> For x86, clearing after __set_memory_enc_dec() succeeds ensures that the
>> final shared mapping contains zeros.
>
> Sounds to me like something you decided. And you're changing the behavior of
> an interface which might not need to zero the memory. Instead of adding the
> *choice* for callers of that interface to make and not touch existing users.
>
> Or better yet do explicit clearing calls where it is absolutely needed.
>
> So no, not what you're doing now.
>

We discussed this previously. The zeroing is an intentional API contract
change based on that discussion.

I initially tried making zeroing caller-selectable with CC_SHARED_ZERO,
passing the flag through cc_make_shared() to set_memory_decrypted() [1]:

set_memory_decrypted((unsigned long)addr, size >> PAGE_SHIFT, flags);

The followup discussion suggsted always zeroing in the backend as the
simpler approach, with a separate API for content-preserving sharing if
needed. No in-tree caller requiring preservation was identified in that
discussion [2][3]. We can add a separate API to cover that requirement
when a caller needs it [4].

You would also notice that, by the end of the series, we have very few
code paths calling set_memory_decrypted() directly, as we move
allocation callers to the higher-level alloc_cc_shared() API, which
zeroes memory by default.

Having an agreed contract at the API level lets us remove redundant
clears. Otherwise, callers needing zeroed shared memory can end up
doing:

alloc_pages(... | __GFP_ZERO, ...);
set_memory_decrypted(...);
memset(...);

[1] https://lore.kernel.org/all/yq5aa4p82sqt.fsf@kernel.org/
[2] https://lore.kernel.org/all/arOspFxWZ1DjgcAr@arm.com/
[3] https://lore.kernel.org/all/20261116140259.GL2532299@ziepe.ca/
[4] https://lore.kernel.org/all/CA+EHjTywWTaKLtM6OPF_0ETv29-m8JsHdvF3BeW9Xa=h713eEg@mail.gmail.com/


-aneesh



