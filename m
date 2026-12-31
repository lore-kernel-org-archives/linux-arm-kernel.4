Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411C3606A683
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 12:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Iq5XYfX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcKuCs+x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hEHDpJrLMLgfSzTtk3DLxjFMQJIsD5agJjr/f2A//BE=; b=0Iq5XYfX/VsTr50zp3WMxJJdzz
	KVdG1PwBEB3HVeT3XDm14IYYVjbUD5kVwbgcos71Ax22YkCdBqUkwUqBttl1nGvIotaMMS8iHb+fr
	g/bs/oLgxwB1oOavsY2y57kG02wA8YzNyEnGVe4H6Hp1+i3xAe5ElFhgMcfsfWOd3n+A6JrN+W6Fi
	c1WCHv4y6aF2xW38a3pUfphZ/o87qKgzSUD96FRoa9dPgzPxqHxbeQNgfwPPo4PHE1NLthFs4T8UX
	G9hbEYQjGN0+QaJNeeuaoOOsoECQIB3Ony76X3rj7OO8ss/Ood9KNVjUCROAXF/wxl4zt1YLQ1brN
	4TZZkNyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjF7y-0000000054d-1RMD;
	Thu, 31 Dec 2026 12:19:30 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjF7w-0000000054S-2xEc
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 12:19:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E61CB601F0;
	Thu, 31 Dec 2026 12:19:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B46D1F000DB;
	Thu, 31 Dec 2026 12:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798719566;
	bh=hEHDpJrLMLgfSzTtk3DLxjFMQJIsD5agJjr/f2A//BE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EcKuCs+x8LN+tbMzBCRZrWbIkiyxSr4ixb4LZnc83gnNaeIYD4jroGdYxIhA+3Zcu
	 /g2dEB7f2Wy44/qvtnk5AUvQu+Fb92Ho062OROBrPYNBLqAq8lPeZjAwBqAqqFH5oX
	 PQ79rJ+xhf/Z5W0Z+ye2NOBRyjMfr81XOb4iL6xds+bXxxlqs+w2rE/yzj7aCHEHp4
	 SlB1wZgkQ/gAzM09wW2Sm5PwzFlDzTpZO7a6McQLj/hBGl9aX+7m+WMVwI00fgcjQz
	 KiPsZ/RKubC3J2W5fAFCOEZMO29dJFd9ZZViljHRTP6waOXh6/5XVoPwGWxGJUtWaJ
	 3L9DjBqNNZ4rQ==
Date: Thu, 31 Dec 2026 12:19:24 +0000
From: Harry Yoo <harry@kernel.org>
To: Wei-chung Hsu <weihsu@google.com>
Cc: Russell King <linux@armlinux.org.uk>, 
	Vlastimil Babka <vbabka@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
Message-ID: <azZDQfz06_GdF76s@kernel.org>
References: <20261222001419.2966196-1-weihsu@google.com>
 <20261222231206.482365-1-weihsu@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222231206.482365-1-weihsu@google.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 11:12:06PM +0000, Wei-chung Hsu wrote:
> Commit af92793e52c3 ("slab: Introduce kmalloc_nolock() and
> kfree_nolock().") introduced lockless slab allocation backed by 64-bit
> freelist cmpxchg. BPF subsequently adopted kmalloc_nolock() for
> bpf_timer and bpf_wq allocations in commit 5fb750e8a9ae ("bpf: Replace
> bpf_map_kmalloc_node() with kmalloc_nolock() to allocate bpf_async_cb
> structures."), for task and cgroup local storage in commit f484f4a3e058
> ("bpf: Replace bpf memory allocator with kmalloc_nolock() in local
> storage"), and for socket and inode local storage in commit 5063e7758899
> ("bpf: Use kmalloc_nolock() universally in local storage").
> 
> On 32-bit ARM, mm/slab.h leaves system_has_freelist_aba undefined unless
> both system_has_cmpxchg64 and CONFIG_HAVE_ALIGNED_STRUCT_PAGE are
> enabled, so SLUB clears __CMPXCHG_DOUBLE and __kmalloc_nolock_noprof()
> unconditionally returns NULL on non-debug caches. That breaks
> kmalloc_nolock() callers (including BPF local storage, bpf_timer,
> bpf_wq, and BPF program streams) on 32-bit ARM.

Just commenting on the underlying problem, for context.

There are a couple of different problems involved here.

First, kmalloc_nolock() is currently not supported on architectures
without double-width compare-and-swap (or LL/SC) operations.

On 32-bit ARM, yeah, adding support for system_has_cmpxchg64() would
fix that. On architecture that truely lacks such an atomic
operation, I think we could loosen the restriction as demonstrated in
https://lore.kernel.org/linux-mm/1315d145-49ee-412f-ad91-0f6c61c4c2c9@kxxt.dev
(Sorry. This fell through the cracks).

Second, kmalloc_nolock() is never menat to provide reliable memory
allocation. That said, even always-returning-NULL kmalloc_nolock()
should not _break_ anything, but the reality is harsh I guess.

Third, kmalloc() should be used instead of kmalloc_nolock() when we
know it is safe.
https://lore.kernel.org/linux-mm/CABFh=a6izEGZiQP=d2KC9AWBVPzq7HGeachEZ9L4jxtOuUNCbw@mail.gmail.com

> ARMv6K and ARMv7-A (!CONFIG_GENERIC_ATOMIC64, i.e., CPU_32v6K && !CPU_V6
> && !CPU_V7M && AEABI) already provide lock-free hardware 64-bit
> ldrexd/strexd compare-exchange via arch_cmpxchg64_relaxed() in
> arch/arm/include/asm/cmpxchg.h and already select
> ARCH_HAVE_NMI_SAFE_CMPXCHG.
> 
> Define system_has_cmpxchg64() and select HAVE_ALIGNED_STRUCT_PAGE under
> !CONFIG_GENERIC_ATOMIC64 (matching arch/arm/include/asm/atomic.h) so
> SLUB enables __CMPXCHG_DOUBLE and native NMI-safe kmalloc_nolock().
> 
> struct page size impact (measured on ARMv7 multi_v7_defconfig):
> - CONFIG_MEMCG=n, CONFIG_SLAB_OBJ_EXT=n: sizeof(struct page) stays
>   32 bytes (already 8-byte aligned; 0 bytes overhead).
> - CONFIG_MEMCG=y or CONFIG_SLAB_OBJ_EXT=y: sizeof(struct page) grows
>   from 36 to 40 bytes (+4 bytes per 4 KiB page, or +1 MiB per GiB RAM).
> 
> Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
> CONFIG_SLUB_KUNIT_TEST=y: slub_test passes (9 passed, 0 failed, 3
> skipped; test_kmalloc_nolock_and_friends_kprobe: 16029/16029
> kmalloc_nolock() allocations succeeded, 0 failures, 0 slab errors).
> Verified Kconfig and compile-tested mm/slub.o across ARMv7 (ARM,
> Thumb-2, UP, with/without CONFIG_MEMCG), ARMv6K (bcm2835_defconfig),
> ARMv5 (multi_v5_defconfig), ARMv7-M (stm32_defconfig), and OABI
> (assabet_defconfig).
> 
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei-chung Hsu <weihsu@google.com>

-- 
Cheers,
Harry / Hyeonggon

