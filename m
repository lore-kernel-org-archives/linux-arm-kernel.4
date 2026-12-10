Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15505606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pQaEn0aS;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NPaFY1Aj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=APBXFebgZmoBfiJJgo5bzIab7ycJKOCqhg0TObdmLYg=; b=pQaEn0aSFwP87xdzjiDgQ89XJD
	20rL/jSA1ssBGK8EEYIRpxBdVWVhF1o40rCsdoVBKhgCLJWeIvik6iF6wZbhddhkZV0ArkEWBD0r8
	Nn+7fvD0YvH7WowDyqD/0Uq2R4Zex0FagtnQyC3lhRqnUXz4VTrO3mRkAa3wtJEEvVhan1qzHRWak
	ZnctPjdd2GCg2PCabj9KvBHVdwdXFriB8TuVzPhJ+ycb9pdPFsHTGTfn5EPh4zljRz+lIJXdlph0l
	Yr+KP55A/TEUncmh84P3SOXo2PVN/kKN6hn8kUUAScHgmDdFYrkpWIkR7ZpbrheKFd8vhV1SXC4xv
	b0lJtiZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkey-0000000GWdL-0H4V;
	Thu, 10 Dec 2026 20:22:36 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkev-0000000GWck-0s8P
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:22:34 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EF8C81476;
	Thu, 10 Dec 2026 12:22:26 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7480D3F632;
	Thu, 10 Dec 2026 12:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796934149; bh=7Y/x2Bff1YwMMWA9PLivOoqvaVWRO1jSEQMbKruCmjo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NPaFY1AjGmkBVMQQWuFrVNHeTE0h2X2qwgD7f+/lzEUMXHaM5+Pzf/Lu4ikSxTCGe
	 9NATmYY35A9RGj531juVBQsHTbHq1GEmc8P7otKNmzVzoQtRU5ASxL+im5EhNQJac2
	 lj8GtsXUWeOPEHVouhv7oFHt0ECrx6OhJvUPNP5c=
Date: Thu, 10 Dec 2026 20:22:25 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	Carl Worth <carl@os.amperecomputing.com>,
	Linu Cherian <linu.cherian@arm.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH 0/2] arm64: mm: Fix a TLBI operand and a TTBR1 write in
 the KPTI nG rewrite
Message-ID: <axsKAb_DzqUgaeOm@e129823.arm.com>
References: <20261203132517.428942-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203132517.428942-1-fuad.tabba@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_122233_303382_0F4D4D49 
X-CRM114-Status: GOOD (  21.09  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>

> Hi folks,
> 
> This series fixes a TLBI operand and a TTBR1_EL1 write in
> idmap_kpti_install_ng_mappings(). Both came up while I was working on
> the ISB fix to the same code [1].
> 
> The first masks the TLBI operand in kpti_map_pgtbl(). Its upper bits
> hold a wrong TTL hint on 4K and 16K kernels, which can leave kernel
> mappings global. I couldn't find a CPU with FEAT_TTL that requires
> KPTI, so hitting this takes kpti=on. The Falkor workaround in
> tramp_map_kernel has the same unmasked operand. I left it alone, as
> AFAICT the CPUs with that erratum predate FEAT_TTL.
> 
> The second converts the temporary pgd's address before writing it to
> TTBR1_EL1, which changes the value only for tables above 2^48 on a
> 52-bit PA kernel.
> 
> Both bugs were introduced by commit 47546a1912fc4 ("arm64: mm: install
> KPTI nG mappings with MMU enabled"). I left out the Fixes: tags, as I
> don't think either is worth a backport.
> 
> Tested on QEMU (4K, and 64K with 52-bit PA) and on FVP, with "nokaslr
> kpti=on". The second bug reproduces on QEMU with RAM placed at 2^48.
> Without the patch the boot hangs, and with it the kernel boots. I
> couldn't reproduce the first, as QEMU ignores the TTL hint and on FVP
> the patch doesn't change which mappings end up global.
> 
> Based on Linux 7.4-rc1 (6628e7d4c6b25; also applies to arm64
> for-next/fixes a7e632493acf3).
> 
> Cheers,
> /fuad
> 
> [1] https://lore.kernel.org/all/20261120121638.194154-1-fuad.tabba@linux.dev/
> 
> Fuad Tabba (2):
>   arm64: mm: Mask the TLBI operand in kpti_map_pgtbl()
>   arm64: mm: Convert the temporary KPTI pgd address for TTBR1_EL1
> 
>  arch/arm64/mm/proc.S | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> -- 
> 2.47.3
> 

-- 
Sincerely,
Yeoreum Yun

