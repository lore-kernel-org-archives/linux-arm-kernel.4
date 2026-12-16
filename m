Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9970606A329
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 07:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xrC/S/VR;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=gB5GdmH/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=30UrNdjIyH4ngzngbhU/fzV0bQCyv9cgUubcUgdvfjg=; b=xrC/S/VRYSs3rRXwI6Vwqjw6ST
	BpwEGP55P2oW0VyQWvwhbwuYyGEJbFDKwhEA4n+UQNgQPAQyNxb7w2u+ICq80v96P/T1tUcD+6QJp
	pX6biAKANk8urWSlWqdiS4uxLeyYBSBYaTDIIM49i1TXvBZsNOyA5gUuGtLaT4fM0l+z0270YyLX5
	LV8RQJfwLYVoBiNkn1RL+pdiajp3FvNgvjsmIlTF7W6/JT8VXBQAo2vZBHRZ9gL9jCwuSXv/wAG/f
	GSYgd8yOTYUG7kFWueLR/MTGFK3dnsDkF+dle1olZD99nDQ1Rk+87Gmlowi+FtcHuMuBrxIlngyzt
	GnQLO5vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjJn-0000000CoSy-3Z2t;
	Wed, 16 Dec 2026 07:20:55 +0000
Received: from mail.alien8.de ([2a01:4f9:3051:3f93::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjJk-0000000CoRj-1eAH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 07:20:54 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 5B2CD40E021D;
	Wed, 16 Dec 2026 07:20:45 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id ISBVouOnCGW0; Wed, 16 Dec 2026 07:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797405641; bh=30UrNdjIyH4ngzngbhU/fzV0bQCyv9cgUubcUgdvfjg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=gB5GdmH/h604Rc/8HG1XwPZg/iKqujTHZra3O+l86ezfDPf/+0iNMwLOrlplaB4SR
	 YtbR70IsNVowk/pS5LS2vns1xvnauMtNp8yyHFI/DvfsI/ibGl9Y9qq2jIMC4K1SD6
	 aINGulnmTPXIgMHACynQc9tzWXzw+bNmG1yqUEC+cQ8qjAAspz4TcaIyjKSyJa2y5H
	 bOR4RmjLGncXwO3KiWSk8aBXN4qWoCZzLJxojEiELILx1mcRVlNE2MlZ8QyfugCh44
	 8ulCImpQCBjhQDpMcoh5/oAIPN7eE1spgzXbGITxWB4Se/OhR6Vw40vLR+MSxcaSAe
	 fy+q/MWujYywdGIMcKNpGXQ7yRFIUSiuj7wLViypS/fLmGvYUtmxlJM32cHeHGfZbF
	 AYDt/YUE1ck9y+S/0TeqNozuuJ4JSLU7EMfJlkGVjxvQTasj/kFMWpnv/TwEugS/Uj
	 AvlrNd2Kq5ThlueSIWYEbqzzhVgyucYHn0dd9sAY2qhFWwOgwVkGsO+0CwHHspX/fJ
	 pBR+1pEL8dpxwUTW6xYRVB8+9PDfZyv3hYLUIK3SvaO8Z025CDCYuEGiWYb8pcAbvx
	 gk/Ax9no6xHFjcpjQR+LImk+xqFSukfvAf4cw66ckCRjTAAloQn3FAhsFgTA2gZDiX
	 8erNPIpvqz9/4d16lNRAJWHY=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 5A5B940E01B4;
	Wed, 16 Dec 2026 07:19:58 +0000 (UTC)
Date: Tue, 15 Dec 2026 23:19:55 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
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
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216053807.127524-10-aneesh.kumar@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_232052_590006_F5DA4537 
X-CRM114-Status: GOOD (  25.71  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:07:39AM +0530, Aneesh Kumar K.V (Arm) wrote:
> Clear the final mapping after __set_memory_enc_dec() succeeds.
> Conversion may change the contents, so zeroing must follow the
> successful transition. This applies to the common x86 wrapper, including
> when no encryption change is needed.
> 
> Cc: Dave Hansen <dave.hansen@linux.intel.com>
> Cc: Andy Lutomirski <luto@kernel.org>
> Cc: Peter Zijlstra <peterz@infradead.org>
> Cc: Thomas Gleixner <tglx@kernel.org>
> Cc: Ingo Molnar <mingo@redhat.com>
> Cc: Borislav Petkov <bp@alien8.de>
> Cc: x86@kernel.org
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>  arch/x86/mm/pat/set_memory.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
> index 2aea3c72dd75..17379586093e 100644
> --- a/arch/x86/mm/pat/set_memory.c
> +++ b/arch/x86/mm/pat/set_memory.c
> @@ -2545,7 +2545,17 @@ EXPORT_SYMBOL_GPL(set_memory_encrypted);
>  
>  int set_memory_decrypted(unsigned long addr, int numpages)
>  {
> -	return __set_memory_enc_dec(addr, numpages, false);
> +	int ret = __set_memory_enc_dec(addr, numpages, false);
> +
> +	/*
> +	 * Firmware may scrub pages with nonzero values during private-to-shared
> +	 * conversion.

Which firmware? Where?

>	 * Clear the final shared mapping after the transition so
> +	 * that callers receive zeroed memory.
> +	 */
> +	if (!ret)
> +		memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);

So I looked.

Lemme see if I understand it correctly:

"Zero memory at the point required by each arm64 sharing implementation."
- that sounds like some ARM requirement.

So you're adding alloc_cc_shared() and basically making it a rule that if some
sort of memory encryption is in use, then memory should always be zeroed.
I fail to find an explanation why, maybe there is one.

Oh and caller should be careful not to zero it twice.

Why twice? Because you're basically saying, oh well, set_memory_decrypted() is
a good place to unconditionally clear memory - the name is fitting </irony>
- so let's do it there. You're basically dancing around a bad choice
- something I've been trying to explain so many times already - by toggling
 the GFP flags.

Dunno, I would've done the straight-forward thing:

void *alloc_cc_shared_node(int nid, gfp_t gfp

...

	if (encrypted && cc_make_shared(addr, size)) {
		...
	}

	if (gfp &= __GFP_ZERO)
		memset()

That's it. Plain and simple. Clear the memory when the caller requests it.

No hijacking of existing interfaces, no adding of a _nozero() new ones.
Setting memory to decrypted did not really have anything to do with clearing
that memory.

But maybe I'm missing an aspect and this needs to be that unnecessarily
confusing for some reason.

Thx.	

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

