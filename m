Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DD3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 15:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fAQ/t4ma;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WG2EIf8X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GYUa7b7u6iviVGKEy0j7yiv1toPa6/y6suHc3wC0tZQ=; b=fAQ/t4mai2loG2ajW/CwSIxp5Q
	k7/MHbnDvPZA1re3a9rVxYtH7xeD+MU19ZR/hiATm4gwQkE1bl5PPDOy1n8sjuZchq/cz3Y5ca8n0
	mp3dX3fLOzzDTUw3g43eyosDpjg1v3QFjOIH/ND22RGzx8waiE5KWWFf2HN5kIJTh+MOmARBd9fnd
	hAShmH05PSjW1/au0jWJYho+7u3ZY8hhRUXI6PmxZnhjalPZRvknVMg1pxQuf+UBjGPcB6RWJaCR5
	ggvt0vUF0l1wqcP/18VA8uG6Q3Jg1yfoFcwrDMyUwtEgsAEvIGnChuJW5svter2PEmHBbo3VAcyfv
	tG2gURmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcloI-00000005FqU-3MKy;
	Sun, 13 Dec 2026 15:48:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcloH-00000005FqO-3EpQ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 15:48:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DF0540F1B;
	Sun, 13 Dec 2026 15:48:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7BFF1F00936;
	Sun, 13 Dec 2026 15:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797176905;
	bh=GYUa7b7u6iviVGKEy0j7yiv1toPa6/y6suHc3wC0tZQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WG2EIf8XOtXXxPeYA7k38HKPXAjHjoCVzlsLg80cPkLUCFRoA6CDZInU2fYuRaBHm
	 iDavTqvqk60rBG7s7tAeaVHBzDaapRSUB1NKxn2INmhLIbQZwlnc5O4cjA6xjIrq7a
	 t8TcF2j8l1aD97PMu1yKocAAHf03Gm8D1ZWjtkrCNWFgwNp0/Ci+lN/W52lHIjVxOA
	 yI4rwrokO+G1qNZrqHDk13ztuKAzjUvHIWPUfAyIffbwzCbej0zv1pKhj71Lp1qo8M
	 zc92prVh7MFfbcWgCRPq7oRPpFZH1uViszCXlqT45bcOw6sO1e5o5sYvj167N4srM1
	 7gucXt4DIyBkQ==
Date: Sun, 13 Dec 2026 17:48:18 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Yu Zhao <yuzhao@google.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	liulhong617 <liulhong617@gmail.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: mm: Reserve unmapped sub-page gaps in map_mem()
Message-ID: <ax6-QlYFH91g1h-Q@kernel.org>
References: <20261211011419.3785272-1-yuzhao@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211011419.3785272-1-yuzhao@google.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 06:14:19PM -0700, Yu Zhao wrote:
> Commit 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map
> reserved memory") rounds each memblock range inward to page boundaries
> in map_mem(), so that a no-map reserved-memory region that isn't page
> aligned doesn't end up in the linear map.
> 
> However, the sub-page fragments that this leaves unmapped at either end
> of a range are still free in memblock. An early memblock allocation can
> then return memory that isn't in the linear map, and the kernel faults
> on the first access to it. For example, a 128-byte no-map region at
> 0xffb87000 on a MediaTek MT8189 board leaves [0xffb87080, 0xffb88000)
> unmapped but free, and the kernel crashed early in boot when it zeroed
> memory that alloc_reserved_mem_array() got from there. The page
> allocator isn't affected, as memblock_free_all() only frees whole pages.
> 
> Reserve the unmapped fragments in map_mem(), so that memblock doesn't
> allocate from them.

x86 uses memblock_trim_memory() for that.
 
> Fixes: 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map reserved memory")
> Cc: stable@vger.kernel.org # v7.3+
> Signed-off-by: Yu Zhao <yuzhao@google.com>
> ---
>  arch/arm64/mm/mmu.c | 14 +++++++++++---
>  1 file changed, 11 insertions(+), 3 deletions(-)

-- 
Sincerely yours,
Mike.

