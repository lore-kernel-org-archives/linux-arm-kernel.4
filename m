Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAC1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 16:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yBvkyAmu;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vdfYVKS9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JRDdtsZCXeDfRYirGnstUcpKkKP3c7reXr53jOkUrJ0=; b=yBvkyAmutw+jOLnEbqeA6Qzhad
	y3MIyesTWVW9la5pBqFmiVROTA6WUBec054iK4qwSrnAwHiXzSY3Kz/MDZh2X4dUJWK+jP81hgeF2
	BWmhLXe3UUcmSAhLGr0DmNM1lgW12n00Sblwxeexa3wfwMcjdv5ektSoZmZ4vJtjNZQsslJVF6sVu
	xaNqY9HtxCVXr7e9xzDixfJ4D4w305oyDLhNkX+PPZbf5ZpyxCjgC3CSU4PwY625ETjLZIjRCE/sG
	P0myTueRZaMu4W13nA6qsPFMmuspxNytA6K0WcSxIAgecMEU3T/XbSBVCQLXJoYxO2lzPZgbEZbje
	iuWae4Wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdV9t-0000000B8vU-2X11;
	Tue, 15 Dec 2026 16:13:45 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdV9r-0000000B8uc-2Tu2
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 16:13:44 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7547A497;
	Tue, 15 Dec 2026 08:13:38 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 251CC3F632;
	Tue, 15 Dec 2026 08:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797351221; bh=FVb5e+j1S5UOKei1zvFYIT38m8/KNk9zcIT209uSZ8g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=vdfYVKS9figsWbVp4McWdVXNX6nx5TnEB1C3tf3X5yont39bp2V4JzQ1WPgDByONl
	 qGxQcAV69nm08vgia/ocMtOe61QaYPk6fHvTaHFe2xh/LkdnyRj3uenDLMRsXr/XDT
	 uo64cuI68whJG7b3l6Z8gEm0YfkW6udcLZNDtw6E=
Date: Tue, 15 Dec 2026 16:13:35 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: Yu Zhao <yuzhao@google.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ard Biesheuvel <ardb@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	liulhong617 <liulhong617@gmail.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: mm: Reserve unmapped sub-page gaps in map_mem()
Message-ID: <ayFnLzHvpB8I-nyc@arm.com>
References: <20261211011419.3785272-1-yuzhao@google.com>
 <7908eaf3-e0b9-465d-b0e0-7392c1c6acad@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7908eaf3-e0b9-465d-b0e0-7392c1c6acad@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_081343_665227_6381C9F2 
X-CRM114-Status: GOOD (  18.85  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 01:26:51PM +0000, Vladimir Murzin wrote:
> On 12/11/26 01:14, Yu Zhao wrote:
> > Commit 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map
> > reserved memory") rounds each memblock range inward to page boundaries
> > in map_mem(), so that a no-map reserved-memory region that isn't page
> > aligned doesn't end up in the linear map.
> > 
> > However, the sub-page fragments that this leaves unmapped at either end
> > of a range are still free in memblock. An early memblock allocation can
> > then return memory that isn't in the linear map, and the kernel faults
> > on the first access to it. For example, a 128-byte no-map region at
> > 0xffb87000 on a MediaTek MT8189 board leaves [0xffb87080, 0xffb88000)
> > unmapped but free, and the kernel crashed early in boot when it zeroed
> > memory that alloc_reserved_mem_array() got from there. The page
> > allocator isn't affected, as memblock_free_all() only frees whole pages.
> > 
> > Reserve the unmapped fragments in map_mem(), so that memblock doesn't
> > allocate from them.
> > 
> > Fixes: 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map reserved memory")
> > Cc: stable@vger.kernel.org # v7.3+
> > Signed-off-by: Yu Zhao <yuzhao@google.com>
> 
> There is another issue with sub-page NOMAP still remains [1] open.
> 
> Ard, Mike,
> 
> It seems that conversation on [1] ended up without any conclusion, or I've
> missed something?
> 
> [1] https://lore.kernel.org/linux-arm-kernel/20260908162033.74509-1-vladimir.murzin@arm.com/

I'd rather go with Ard's suggestion of rounding outwards in
memblock_mark_nomap(). IIUC it fixes both this crash and the
pfn_is_map_memory() problem. With the rounding in place, I think we
could also revert 7ace06a01efa.

-- 
Catalin

