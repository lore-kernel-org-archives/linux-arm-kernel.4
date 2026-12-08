Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7143606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AN2D36lR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7Rs1/+f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aJyQtWNYRGHGZUjUHNS2O4aMtqFCVPYHVp4HXBeDnw4=; b=AN2D36lRWJZvFGh8EJMsvyaS8S
	KZorrcDaj9zKCeOLGvevqkoqawly3JeyZdwv0+a4mcm9aR101UVSVe/Ka5p/9stlu28wXJqEUy5EX
	BFWcOYgYcvvT/W2jNFei82FIvALLSriWuTQBlAsxNpeRfKUg1nz21leaSEoKbBKg2rIJkObEv0vOK
	onJYLqC2QjbZDdsQ32qpSeKckdRr3TOavvdhjWlONXA0/eoeTuTZ4WXa7lQkmfnrk3apK7Yo7v9Co
	+lCFBwvjCFQzN6nSO5NZV0wArLzWVqNNaEzDs4TNCVml7N9Vr36pOv2gzfmOvulWVUVYtgUJazfly
	bq9+GcgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayDr-00000009fHT-2W3k;
	Tue, 08 Dec 2026 16:39:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayDG-00000009f4o-1KO7;
	Tue, 08 Dec 2026 16:38:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B978340C40;
	Tue,  8 Dec 2026 16:38:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 327301F00A10;
	Tue,  8 Dec 2026 16:38:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747925;
	bh=aJyQtWNYRGHGZUjUHNS2O4aMtqFCVPYHVp4HXBeDnw4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D7Rs1/+f670T5v1mDUJ1DibkJXj8lk3AdYOjeMd00TrHF/q1c89W4CiLv559srAPi
	 RjbQXZE1bqbpa5F1DJx+orCIEpDVgBiJN07JL+R8AfS33wzdkimb9bbXc1YvPmI7cp
	 KaqlbsVkK1A5pP+JZuh0Urqq748qlNuGS9ajJFx1dCvT86r+1Jj5OSqlQGu0CShsyv
	 Ihyt04a81A7BA+wvQ+F5fhw41jtLNdTkRQ/J/cfHKKlm7NM4QVxiCVOzXg3LjRXZMF
	 AY8J6xvf7jQyoz/uG2eDzJO/7VCwOInZnakJPEbkx8SWZ96/WVsaFkuHpF6ejVV5uW
	 3t2LmEf1jMgIg==
Date: Tue, 8 Dec 2026 18:38:33 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Rik van Riel <riel@surriel.com>
Cc: linux-mm@kvack.org, Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Borislav Petkov <bp@alien8.de>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Hildenbrand <david@kernel.org>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Russell King <linux@armlinux.org.uk>,
	Suren Baghdasaryan <surenb@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 09/54] x86/mm/pat: separate CPA request flags from
 internal state
Message-ID: <axgyiR2L3NJMBd_K@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-9-723f1e33c3d8@kernel.org>
 <39fe0404c231f984a87af2608183bb2be53afdcc.camel@surriel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <39fe0404c231f984a87af2608183bb2be53afdcc.camel@surriel.com>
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:21:53PM -0500, Rik van Riel wrote:
> On Thu, 2026-11-26 at 13:14 +0200, Mike Rapoport (Microsoft) wrote:
> > struct cpa_data has a mixture of flags stored in the flags field and
> > in
> > several bitfields, such as .force_split and .force_flush_all.
> > 
> > The use of plain flags and bitfields for caller-requested behaviour
> > and
> > internal state management is inconsistent: .force_split is a caller
> > request, while the other bitfields are managed internally by CPA
> > functions.
> > 
> > The same is true for CPA_ flags: CPA_FLUSHTLB is set internally when
> > a TLB
> > flush is required, while the other flags express the desired
> > behaviour.
> > 
> > Keep caller requests in cpa_data.flags and move internal bookkeeping
> > to
> > cpa_data.state. Replace the bitfields with CPA_ flags.
> > 
> They could probably be a smaller data type and get

I keep the two unsigned ints :)

> packed into the same unsigned long, but for cpa_data

I kept two members so that request and state bits would be separate without
the need for accessors.

> it really doesn't matter, so ...
> 
> > No functional change intended.
> > 
> > Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> > 
> Reviewed-by: Rik van Riel <riel@surriel.com>

Thanks!

-- 
Sincerely yours,
Mike.

