Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42105606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OMqTgDnQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr06h3p+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jQ6tbfPTViDtqnb/fSQfktQMepggWJPxKfncFroc+3M=; b=OMqTgDnQv/wmjk3sdYWmC6lyeR
	fnzGLiH0+/5UnLQulv4wKdwSEnTm0L3WHf1hmXmnuifD+8IBj7xH27QYFh+7t7Jfp11A1GPR+C1CH
	dj7CC92kRNBk1ZAWFbb6kqe5Ptnkbd1oDmaNUBJB8e8ju1uLdreWb1xNPhFnH8P/AtbQOzrO4b4IE
	5PINKBr36ei9iN8duXccLb9uIjHXSI8mdHZuqWnAb+olik7wTjvVHA0cJ/VnmFvTxIDpG2EfsBhZ9
	hVLe21t7XiOwOsOoPebKWDC+pE65bMcm14Aq787u/VzI/lGtWxhokJNBZQdEkXCBVXhGDDGZdngzD
	+U00gLhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYPu-00000005k4t-3nfE;
	Mon, 07 Dec 2026 13:06:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYPt-00000005k4S-31OT;
	Mon, 07 Dec 2026 13:06:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 75D2E42A3B;
	Mon,  7 Dec 2026 13:06:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2200C1F00936;
	Mon,  7 Dec 2026 13:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648765;
	bh=jQ6tbfPTViDtqnb/fSQfktQMepggWJPxKfncFroc+3M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xr06h3p+IUaqeEgKfHvgZOzLg5N0g0552IRIzBL1UrOjt3o7btqSLsO10nVdrG+MW
	 rzut/fnwHmFYUoOiGr9/4eqrbGNxCRuRsOmoPrTjY9lTyqf2ZB/Xk2+vpAM2QOdmHS
	 ZfurNVe0hm5dIK9vpBiC2ll44CaLLjhDuPFAXKkr4GlOWRPUYVUZl76AO9ERZUhPdV
	 matZnpReHVtmWypua3U31bzYqpbRazBoqP5+h3USErS5YlPdeO33b+nMgk2X6F9cQ/
	 7RtGsgAVIR7NahzrPuLs87tI1IN8CGllQHul7UQxNLrmwJooQbswHjSVY0ovJh2J2U
	 H0IKWuLljKWrw==
Date: Mon, 7 Dec 2026 15:05:51 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>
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
Subject: Re: [PATCH RFC v2 00/54] arch, mm: create a generic
 set_memory/change_page_attr core
Message-ID: <axavL84eu2wEA5t1@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <4304e697-55f4-4676-aeb4-4c3cd742972b@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4304e697-55f4-4676-aeb4-4c3cd742972b@intel.com>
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

On Tue, Dec 01, 2026 at 04:09:55PM -0800, Dave Hansen wrote:
> On 11/26/26 03:14, Mike Rapoport (Microsoft) wrote:
> > x86's implementation is the most versatile and most battle tested and as
> > such it is the best base for the generic implementation: it preserves large
> > mappings when it can, it splits when it must, it handles the direct map
> > alias, it serializes against itself and it sanity checks the result. The
> > others are catching up one bug at a time 😉
> 
> This is so sad. It's such a mess. :)
> 
> To be honest, I wonder if we should just start fresh. Use the x86
> implementation to build a nice set of comprehensive tests and then try
> to build a new, generic set_memory from scratch.

Regardless of how we do the generic core, the cleanups set I sent earlier

https://lore.kernel.org/lkml/20261112-fixes-x86-v1-0-791adb8d6670@kernel.org/

and patches 6-14 in this set have value on their own. 

-- 
Sincerely yours,
Mike.

