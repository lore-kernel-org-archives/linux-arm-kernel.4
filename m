Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9D6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hZln7/0I;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BjeiVKr3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l27eegzYWCQbdeoVcCgfFz7gCMRpTDmFKD9irOrtjn4=; b=hZln7/0Iu58Zp+VzMZO1mxhC/b
	Va5KQkkKXoingM5XsQmle8ebNy0lTVxg4AX8PaDOv12gedWmLrAK9QPcLKCCxO9kZwLP8mtzNWUWr
	vHPHEG7qBKRZLBZgtdV1Hf5/parnJIl99KDiFQL6mR7ElevOPqFnzWrRy24OtadkZF3DUhb3wcqEP
	7hLlAqGu9jJ3+1jqrLr8eFyMEnQJUJVtuS9l5v1kNHO0wnxByPA4+jLBwufMYXoUJ2sjNyRXtS/uD
	rIZVXgnD2MPPVky7T9ABYSx2uhiVa0tYk+i2WhFYfpkL4Op1lWxN6+Xr/w9YkLPkolm6Q8tSaBjg1
	jPw9HSRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbakd-0000000EQSA-1bAD;
	Thu, 10 Dec 2026 09:47:47 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbakX-0000000EQRE-43XD
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:47:46 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4C8101476;
	Thu, 10 Dec 2026 01:47:37 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4F4973F86F;
	Thu, 10 Dec 2026 01:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796896060; bh=u6sXAh9Q4SOcVPUbB6g6yXNF2RegmAF1JxuoOiuzWCM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=BjeiVKr3SxMV5mkOe8EWM7QIxnpdUEi/MQPMKp7ScATUM1gwXpztRgd/uW2mWsLdk
	 +o58VALozkS95JdoO9p7wyTxtrkXYWjy8MUA9yyB+jxGirQLBVrs9jsdM6zohl/J+e
	 XdlMKa5P/Uhq+tgSef9tkSY92wNAjTV1UDDfRlOk=
Date: Thu, 10 Dec 2026 09:47:35 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the
 compat vDSO
Message-ID: <axp1Ny1zqFzmAPIv@arm.com>
References: <20261209092740.1055831-1-fuad.tabba@linux.dev>
 <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com>
 <axmg3oYcGYkp9Z0w@arm.com>
 <CA+EHjTx2FZWr8Swg4s5_pWaRPhtGBKu6e86TLjjP1YB9_76CGg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CA+EHjTx2FZWr8Swg4s5_pWaRPhtGBKu6e86TLjjP1YB9_76CGg@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_014742_048901_342C94C1 
X-CRM114-Status: GOOD (  14.69  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fuad,

On Thu, Dec 10, 2026 at 06:55:42AM +0000, Fuad Tabba wrote:
> On Wed, 09 Dec 2026 18:41:34 +0000, Catalin Marinas
> <catalin.marinas@arm.com> wrote:
> [...]
> > I think we should limit how much we include in the vdso, or at least the
> > compat one. Something like below (claude helped crafting it and
> > testing). Not a fan of the guard in asm/barrier.h but we could introduce
> > a generic vdso/barrier.h and include that instead of asm/barrier.h in
> > the vdso code. Anyway, the quick hack, without dedicated vdso/barrier.h:
> 
> FWIW, I built your diff with clang 23.1.4 on top of mainline, which
> now has this patch, and again with this patch reverted. The compat
> vDSO builds both ways, and its disassembly is unchanged from mainline.

Thanks for testing. I'll post some cleanup here after the merging
window, it's not urgent now.

-- 
Catalin

