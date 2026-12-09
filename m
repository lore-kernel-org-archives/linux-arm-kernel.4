Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B48F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aRPx8ahn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiozImAK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A3N4aJGR2BYpByQIqeVVMCkgbSs1/muQ1r6lfrThqO4=; b=aRPx8ahnjQRLGFrQQSF+hwNpFQ
	YK9UE4vNoWvRTmZtjkBuWiroQ3WoUXfvNg9NEXu8GhGJR3hh6zRHJJD6PbLm4+iUgGMB9gk+SFQxN
	M/zpY2NOSYx/lm/X6sXP3fyTsyhtM2BR/ijDu2tosCb1Jfg0dDc2sQfiX2zZHEfSZ6jkVCj0Ecymt
	7+2qbuNwodR/EW63lmKzdVs4Rck3B1Y57kq0XWdwguT5Ol+FtdCYoGjr10sVY6Y1oy9iScz3CUo5Z
	Ux1RdE42QTKheWr+CsqYRNzhIAnP8HD8KAGYPFJqN4hBlt3KS7RYOj/QSmvCwoRDv3f6UB7u+Rhq6
	VoeO8crw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOd0-0000000DHnN-3LyT;
	Wed, 09 Dec 2026 20:51:06 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOcz-0000000DHnH-3R0R
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 20:51:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 00408618FF;
	Wed,  9 Dec 2026 20:51:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 298BB1F00936;
	Wed,  9 Dec 2026 20:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849463;
	bh=A3N4aJGR2BYpByQIqeVVMCkgbSs1/muQ1r6lfrThqO4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RiozImAKByXQNpqUgE4+YZ8psfumkulUGeggX64Hf+vmbXlQRmTiTEqSydciSZBAk
	 MX5z7f3dEWHizrliY3XUEsrIbLLysiQixeEgebQMpPqmOpGRIcvK9mB3ELH+byDrnu
	 DCf45+4FAtmbT+gFt5f0TxLMkndIdvuR+6DBAapXqyTdyLZLC6q+cW4z2163+WRzr7
	 SIayWOggK568+yXOmQuGuvAT3IUJypbD9TrjFKKZ3PJwrjQrQWwZe3Ts8y5FjtAzH+
	 EHtfhS+7mfIkuCIx814BHyuY7x6AUxvUUncijJKE3mzPp+/4WorAsZlEZIDZNK8nXq
	 VI6tDpz2JqNuQ==
Date: Wed, 9 Dec 2026 13:50:58 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Nick Desaulniers <ndesaulniers@google.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the
 compat vDSO
Message-ID: <20261209205058.GA535184@ax162>
References: <20261209092740.1055831-1-fuad.tabba@linux.dev>
 <CAKwvOdnfxExr5EAuy6Hc7hoodUBY30w3SyYKJ8oJd==ZiEB9wg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKwvOdnfxExr5EAuy6Hc7hoodUBY30w3SyYKJ8oJd==ZiEB9wg@mail.gmail.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 09:41:49AM -0800, Nick Desaulniers wrote:
> On Wed, Dec 9, 2026 at 1:27 AM Fuad Tabba <fuad.tabba@linux.dev> wrote:
> >
> > Commit 41503c80bfc1 ("arm64/nospec: implement __ternary_nospec() and
> > __ternary_nospec_eq()") added two inline asm helpers to asm/barrier.h
> > that take operands with the "rZ" constraint. The compat vDSO includes
> > that header and is built as AArch32 code, for which clang rejects the
> > constraint:
> >
> >   ./arch/arm64/include/asm/barrier.h:118:16: error: invalid input constraint 'rZ' in asm
> 
> Ack, Mark _did_ report this to us. Would be helpful to have this in
> the commit message.
> 
> Link: https://github.com/ClangBuiltLinux/linux/issues/2127
> Link: https://github.com/llvm/llvm-project/issues/162567

Not quite the same issue. Those issues are that clang targeting aarch64
accepts "rZ" in the frontend but does nothing with it in the backend,
IIUC. Maybe Bill's "rm" work could help with that?

This current thread is basically about '--target=arm-linux-gnueabi' not
supporting "rZ" (since that is the target for the compat vDSO code),
which seems expected since I don't see it as an option in GCC's docs?
As a result, this code cannot be shared between both vDSOs in its
current form.

-- 
Cheers,
Nathan

