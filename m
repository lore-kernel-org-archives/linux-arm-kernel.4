Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45947606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 04:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0b/XQ2vn;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AOkYlAbT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zLYzv9H+wKUhT5G1EwwLupxGNqOobXUhoUEZF/FvwTk=; b=0b/XQ2vnOk6k/nxk+zSHLoNGdV
	jjJrv9bfjfdICcwNgmO9cAQGnPHPBcPOixEqij1RRCynK+ko31HnB5sUkSJ4fu+IPGteH1nmGmQNZ
	2v6/tnsIxVJMRl5D0ryFdaMKwdoytYv/xy9xJ4BLKaDj2q2PwZyNbwGvHGBFBZBk593RpQfwY7Ve8
	DlU9Jea0pl3pzHUCOXVVyr0lC4zornoUCKMIjGHQOAZnlEXQIhPXHlE08KwIjlYCxWiaaTRFOZMzA
	nv1vGFdO697y9w8SOBk6j5POEOpNZW5s5BOsYM9WSYS6K9+3kiQLwKVcXmRfUq6tiseq7IFrerCXy
	wGzrWLnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xan3I-00000008BkO-0ZG8;
	Tue, 08 Dec 2026 04:43:44 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xan3E-00000008Bjz-2Jme
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 04:43:42 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 51C9B1476;
	Mon,  7 Dec 2026 20:43:34 -0800 (PST)
Received: from localhost (a085714.arm.com [10.164.19.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 583C13F7B4;
	Mon,  7 Dec 2026 20:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796705017; bh=8P3v/BAQlydIF/78Xv0ZJKFNxEues32vv6t26eTOr+8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=AOkYlAbTrdkPTQI5y9vgf0mxjBYtzo1hw+bgXCTGEBKWtTzdQKHsTAX9mNPdCvs3D
	 6PAg5wRb02TFnYuhoxQ80L1Oz2eNxCylU10gi6F4wVH7sewjjJUaS40eftXobr5vFR
	 Bpj6s+wNMggqePJYWdBP8x9C7hwGPMXvsAyukVG0=
Date: Tue, 8 Dec 2026 10:13:33 +0530
From: Anshuman Khandual <anshuman.khandual@arm.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Ard Biesheuvel <ardb@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, Vladimir Murzin <vladimir.murzin@arm.com>, 
	Carl Worth <carl@os.amperecomputing.com>, Linu Cherian <linu.cherian@arm.com>, 
	Yeoreum Yun <yeoreum.yun@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH 1/2] arm64: mm: Mask the TLBI operand in kpti_map_pgtbl()
Message-ID: <ml5zhp7s6ilqx47bpyzo65jirqdc5rfhpnhl7anaukew2eomiy@ljsro7fmwitd>
References: <20261203132517.428942-1-fuad.tabba@linux.dev>
 <20261203132517.428942-2-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203132517.428942-2-fuad.tabba@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_204340_639011_11C4511B 
X-CRM114-Status: GOOD (  18.28  )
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

On Thu, Dec 03, 2026 at 01:25:16PM +0000, Fuad Tabba wrote:
> kpti_map_pgtbl(), added by commit 47546a1912fc4 ("arm64: mm: install
> KPTI nG mappings with MMU enabled"), maps each page-table page at a
> fixed address near the top of the address space, after invalidating the
> address with TLBI VAAE1.
> 
> The operand is the address shifted right by 12, so its upper bits end
> up in the TTL field as a hint for a 64K level 3 entry. On a 4K or 16K
> kernel the hint is wrong, and a CPU with FEAT_TTL isn't required to
> invalidate the old translation. idmap_kpti_install_ng_mappings() can
> then read the previous table through it instead of the next one, whose
> mappings stay global with KPTI enabled.
> 
> Mask the operand down to VA[55:12], matching __TLBI_VADDR().
> 
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/mm/proc.S | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/mm/proc.S b/arch/arm64/mm/proc.S
> index 12aacc74f7647..e122622838ff3 100644
> --- a/arch/arm64/mm/proc.S
> +++ b/arch/arm64/mm/proc.S
> @@ -252,7 +252,7 @@ SYM_FUNC_ALIAS(__pi_idmap_cpu_replace_ttbr1, idmap_cpu_replace_ttbr1)
>  	str	xzr, [temp_pte, #8 * (\level + 2)]	// break before make
>  	dsb	nshst
>  	add	pte, temp_pte, #PAGE_SIZE * (\level + 2)
> -	lsr	pte, pte, #12
> +	ubfx	pte, pte, #12, #44

Might be better to add an inline comment here explaining how
the VA bits get extracted for TLBI operation in non-TTL mode.
Because significance of these magic numbers 12 and 44 might
not be obvious to someone reading these assembly code later.

	ubfx    pte, pte, #12, #44       // VA[55:12], TTL = 0

>  	tlbi	vaae1, pte
>  	dsb	nsh
>  	isb
> -- 
> 2.47.3
> 

Otherwise LGTM.

Reviewed-by: Anshuman Khandual <anshuman.khandual@arm.com>

