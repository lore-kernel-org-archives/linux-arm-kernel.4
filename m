Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA534606A680
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 05:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K3ilc/xx;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Rsej35AX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gJZP14Vh4BkaeUWKLSyeOG18seoZPNtnjSCCXnHIO4E=; b=K3ilc/xxET7LcSJnuCSpqRVWU8
	AgoscZfMqvC8sICZfTkyO+gXohMfv7xZn6gULlV0pLB4CqG4Y86G8v4pYbcgQjWWHjBZ0BOO4Df3Z
	FDAxxaUh673NGIiIfyauQQVekllOJfEuEnsGxeQCmHGol79N7s6i2AOsQA3TLXhBVbBP/vfUbZNJo
	XmNEmvijm+dw51ZHie0lgT9Q6z86JlkJ90LjVVu/1hrwvVLyJPLjqq3d/GiyFY4/s6e1E97x4/9Zh
	bOz4Z8X897rqTle5xn0Szazvl9QeoEC8FQ4T6VDlU47XpZwssoNuNsodpr5w3Z1rKS7mfdBOoWhTB
	NkvB4czg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanQD-00000008D2x-31n1;
	Tue, 08 Dec 2026 05:07:25 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanQB-00000008D2c-0K5H
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 05:07:24 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2930C1476;
	Mon,  7 Dec 2026 21:07:17 -0800 (PST)
Received: from localhost (a085714.arm.com [10.164.19.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2D20E3F7B4;
	Mon,  7 Dec 2026 21:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796706439; bh=xDVT6H90lUM2X6Q/rBLkonG7iOPqmcSDdZUVzzcQpDs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Rsej35AXLSL+6eF98j/a7goB9cQ7Aq2kP0eGmrTGnV6T1BLhOX6y6JuCmBVKkKfZY
	 dlTcfAcvieuR9qa4UlmgW0C4Yph7YIFru/naCsHk3T38zKOH/AgAr0f0DPluRnALPR
	 UAkvcsZ9Z8X3m9/Nt9ucZqk9qC4bFM716mcOIwAQ=
Date: Tue, 8 Dec 2026 10:37:16 +0530
From: Anshuman Khandual <anshuman.khandual@arm.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Ard Biesheuvel <ardb@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, Vladimir Murzin <vladimir.murzin@arm.com>, 
	Carl Worth <carl@os.amperecomputing.com>, Linu Cherian <linu.cherian@arm.com>, 
	Yeoreum Yun <yeoreum.yun@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH 2/2] arm64: mm: Convert the temporary KPTI pgd address
 for TTBR1_EL1
Message-ID: <wimyq52syc52syzvbj3fzwy4fbrhief7xmkpvziv7pjxkdhkx5@szujdgjjhe3w>
References: <20261203132517.428942-1-fuad.tabba@linux.dev>
 <20261203132517.428942-3-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203132517.428942-3-fuad.tabba@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_210723_178628_A99E6480 
X-CRM114-Status: GOOD (  17.97  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 01:25:17PM +0000, Fuad Tabba wrote:
> Since commit 47546a1912fc4 ("arm64: mm: install KPTI nG mappings with
> MMU enabled"), idmap_kpti_install_ng_mappings() writes the address of
> the temporary pgd to TTBR1_EL1 without the phys_to_ttbr conversion. For
> a pgd above 2^48 with CONFIG_ARM64_PA_BITS_52, the CPU walks from the
> wrong table and the boot hangs.
> 
> The kernel image is kept below 2^48, but this pgd comes from the page
> allocator. Systems aren't known to have RAM that high.
> 
> Use load_ttbr1, which does the conversion.
> 
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/mm/proc.S | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/mm/proc.S b/arch/arm64/mm/proc.S
> index e122622838ff3..5b95489152a78 100644
> --- a/arch/arm64/mm/proc.S
> +++ b/arch/arm64/mm/proc.S
> @@ -313,9 +313,7 @@ SYM_TYPED_FUNC_START(idmap_kpti_install_ng_mappings)
>  
>  	/* Switch to the temporary page tables on this CPU only */
>  	__idmap_cpu_set_reserved_ttbr1 x8, x9
> -	offset_ttbr1 temp_pgd_phys, x8
> -	msr	ttbr1_el1, temp_pgd_phys
> -	isb
> +	load_ttbr1 temp_pgd_phys, x8, x9
>  
>  	mov	temp_pte, x5
>  	mov_q	pte_flags, KPTI_NG_PTE_FLAGS
> -- 
> 2.47.3
> 

Reviewed-by: Anshuman Khandual <anshuman.khandual@arm.com>

