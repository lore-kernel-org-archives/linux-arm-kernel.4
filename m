Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F78606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 04:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rEqB5Biy;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qecXtzmf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xu8beRFCgySojCCbcnVHrc4W2s7QAVX77GsOS75g6Cg=; b=rEqB5Biy6yE2MMXXnPM/DKeA4B
	+Vo6Paqa0MezpFs75tTj80iEBoi16vkzZWboSXLn6+8aeZBOGjHbv4NlXCmlIAlCTa5rMYQ5gT/3O
	MmJOth3+dOryUAKHhOfoQiVCvwLqueloyH9MIYz+bvYXx/EweXKJaZE5CCB/m5frXSpok/54630T6
	VTb4F3V7fN1H/OR4kZUpwwVekXp3lHYImUwU3rVSZKcxeY6ikJlPXQ3zjNBj5qZGL8fxve8CyesIU
	huc5affGMVqdHUSgfwn3wRARicEU7Gfy4iEYlE44ntFz55AF58pTAds8U29B+gpGk1fKA0GK7xNdG
	7G2q+Jtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtEf-00000003DYK-18br;
	Mon, 30 Nov 2026 04:43:29 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtEb-00000003DXp-25TY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 04:43:27 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C931B1575;
	Sun, 29 Nov 2026 20:43:19 -0800 (PST)
Received: from localhost (a085714.arm.com [10.164.19.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DFC743F7D8;
	Sun, 29 Nov 2026 20:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796013802; bh=8W61PpKghoKe3VY+hgUdMXB0rTHigLbi2PnusNrfRg4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=qecXtzmf3frOBWqZNvx29cEjlCvHUtpaHXOFo/kME5/KOQkV+Lw+p7OisQMn850/O
	 N3G5ZSULnye1jyJEQT4tbawcDaN1PLAxrNKELI5BOD0wm2FsIVcf0sZwvII1sZc6SF
	 JBBs5f17k6tQ1h0JUw9Hi+P9ksUXFIBwEDmY+5Yc=
Date: Mon, 30 Nov 2026 10:13:19 +0530
From: Anshuman Khandual <anshuman.khandual@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Daniel Cashman <dcashman@google.com>, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64/mm: Limit ARCH_MMAP_RND_BITS_MAX to 24 for 42-bit
 VA
Message-ID: <gedlae3zajr2zxq2q5llklbukyudrupz3nnvxrtpqvrhyxlyar@76cqk5bdcpy3>
References: <20261111042027.1541604-1-anshuman.khandual@arm.com>
 <awhyxoPzCmO0grrN@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awhyxoPzCmO0grrN@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_204325_756965_07710C25 
X-CRM114-Status: GOOD (  15.20  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 05:56:22PM +0000, Catalin Marinas wrote:
> On Wed, Nov 11, 2026 at 09:50:27AM +0530, Anshuman Khandual wrote:
> > diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
> > index 1075bc661833..8d8b1331178a 100644
> > --- a/arch/arm64/Kconfig
> > +++ b/arch/arm64/Kconfig
> > @@ -300,7 +300,7 @@ config ARCH_MMAP_RND_BITS_MIN
> >  config ARCH_MMAP_RND_BITS_MAX
> >  	default 19 if ARM64_VA_BITS=36
> >  	default 24 if ARM64_VA_BITS=39
> > -	default 27 if ARM64_VA_BITS=42
> > +	default 24 if ARM64_VA_BITS=42
> 
> Why not 23? The comment above this config entry was meant say it's
> calculated as VA_BITS - PAGE_SHIFT - 3 since commit 8f0d3aa9de57
> ("arm64: mm: support ARCH_MMAP_RND_BITS"). However, you changed it to
> "... + 3" with commit 51ecb29f7a65 ("arm64/mm: Define PTDESC_ORDER"), so
> you may want to fix the comment as well with this patch.
> 

Sure - will make it as 23 instead and also revert back the original
comment although as VA_BITS - PAGE_SHIFT - PTDESC_ORDER.

> -- 
> Catalin

