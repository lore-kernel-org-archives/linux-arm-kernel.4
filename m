Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08456606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U7WOx2dn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxhINCM4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HyiGca2yc9/wW0/jZsz9VBO2DSd0Q+REmDbWG6oB57s=; b=U7WOx2dnIlJIRUrgWqruZWp9vE
	v9zY12pzgds+Or4D6EIOlNdb8MGsKl11ispD0A7484ZRqQZhXkN8fTvyjfUe46ep/xC5V1oyTWOji
	d40g+0EMbbRCwH3YCCbYZYZe8bjc20xXaouy5ZQfMZac5MGxivYCEj7Sc1MsRiQTAhWp++YW+596W
	sdHC4QHNcHQIXrAoXcJ9YGtBwGltshoQuUZzeIg6WK/MtIsAiHsW5UDVv9R/iUL9KMscZp/a/Dv9W
	TV8kMplrTsGhJTZgtkD3tAHHKB/7cI75Nm1YrXbqfOeJoBIh4VyAwWsubl/zDDRGAeKDCZLPEzt8R
	lkp/92PA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYAe-00000005gfz-0GZi;
	Mon, 07 Dec 2026 12:50:20 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYAd-00000005gfb-24Q3;
	Mon, 07 Dec 2026 12:50:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 181E9412A9;
	Mon,  7 Dec 2026 12:50:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E68E81F00A21;
	Mon,  7 Dec 2026 12:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647819;
	bh=HyiGca2yc9/wW0/jZsz9VBO2DSd0Q+REmDbWG6oB57s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TxhINCM4Lp5R9fjhvwBscrH2Ipx6cpsyRqfwTsWhP/VYEISGKKGZ5WwSWOpL+0trQ
	 AmicyryTZCu/SEx3YlJeRcKmTTsm4TOET7MKcUb0USos5O9oR1ABAfJSn9EkCd+Pf0
	 wM9P9z6qzQb5FPT/q7VjhWH0llnogNKkmY+M8QcFkk5STfSBL+vc8Hh/O7W42E07NH
	 dK94AVkW4hPIthXHo5dG4oVVAV/kaChmSpsb5tx4dIcYVBu/amh0kK6/BdF6SwrT5I
	 NhIWzTA3foIbonWTfrrlpxrE8k2eUdUdKH4X988Vx4BSpfaujpYhM10d8z5kFKFHko
	 uYPh8TcGNY0kw==
Date: Mon, 7 Dec 2026 14:50:03 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Huacai Chen <chenhuacai@kernel.org>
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
	Heiko Carstens <hca@linux.ibm.com>, Ingo Molnar <mingo@kernel.org>,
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
Subject: Re: [PATCH RFC v2 34/54] LoongArch: stop pretending LoongArch
 supports set_direct_map APIs
Message-ID: <axare3cN4vYu_p-a@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-34-723f1e33c3d8@kernel.org>
 <CAAhV-H7jvB2MDa6OsmQBd0zoniYU44b2yvJgtj67Ys6-5957Dg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAAhV-H7jvB2MDa6OsmQBd0zoniYU44b2yvJgtj67Ys6-5957Dg@mail.gmail.com>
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

Hi Huacai,

On Fri, Dec 04, 2026 at 02:44:16PM +0800, Huacai Chen wrote:
> Hi, Mike,
> 
> On Thu, Nov 26, 2026 at 7:19 PM Mike Rapoport (Microsoft)
> <rppt@kernel.org> wrote:
> >
> > LoongArch selects ARCH_HAS_SET_DIRECT_MAP and implements set_direct_map*()
> > APIs to allow coexistence of hibernation with KFENCE, see
> > commit f04de6d8f252 ("LoongArch: Add ARCH_HAS_SET_DIRECT_MAP support").
> >
> > However, LoongArch does not have page tables for its direct map to begin
> > with. It maps the physical memory with a hardware window, so there is no
> > way to change the permissions of an individual page there.
> >
> > Protection of KFENCE pages is handled outside the direct map: they are
> > mapped in the dedicated address space area and their virtual address is
> > explicitly set with set_page_address() to keep page_address() working for
> > those pages.
> >
> > Selecting ARCH_HAS_SET_DIRECT_MAP enables secretmem on LoongArch, although
> > without the actual ability to modify the direct map, secretmem becomes a
> > limited memfd and does not provide the security it promises.
> >
> > After the rework of the temporary mappings in the hibernation code [1],
> > there is no need for LoongArch to pretend it supports direct map
> > operations.
> >
> > Remove the set_direct_map*() implementation and stop enabling
> > ARCH_HAS_SET_DIRECT_MAP.
> I want to keep it.
> 
> Yes, for now LoongArch does not have page tables for its direct map.
> The major reason is PALEN and VALEN are both 48, which means the
> virtual address space cannot cover all physical memory in its direct
> map and have a vmalloc space at the same time (unless enable HIGHMEM
> for 64bit, but that is a disaster).

Nobody is going to enable HIGHMEM for 64 bit. Even 32-bit support is
gradually being phased out.
 
> Things will change, new generations of our processor will support VA52
> or VA56, then we can move the direct map to the page table mapped
> area.
> 
> Current set_direct_map_* API needn't change, in future the direct map
> will be above vm_map_base.

Yeah, with the direct map above vm_map_base  it makes sense :)

I'm going to drop this patch from the next version of conversion of
loongarch to the generic core.

> Huacai

-- 
Sincerely yours,
Mike.

