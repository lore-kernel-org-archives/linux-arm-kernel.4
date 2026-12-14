Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580C4606A681
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nDsnBaLs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=fflbsSgD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BI3c3pFcmHzPE2eeuarLi9p6N+M2U+IXlG77dB1HebM=; b=nDsnBaLsiZL7AxYKrkC262cFtz
	56+oDSht21nHImFPpVBtrl+qjp2gNOZGrhSMArBiRBRkERMfCuzu1cmsrrF0jXV/jjE6bG+YC+8o9
	B5hjQUDXbD/XLTy1kQjspjafmuQ7cZNvq1b4R4B940dMvRXT8ElKTa2iDMVnju9Nn2oUgE8YwSY44
	MFOGtsP4WtsZgnQvXcoztzNO1Z9OfrN4qPMUrTyiGnA8HJ7t0tyoK5gVFMaLvj5sDDuJtdpDH+Tp2
	vFA0ojbvBROYVS7pNeQTrzumSH+b56uEdm0we1Hc8WdQsYCgBv+lmLksGdTmugk0ZlI+voHlr1Pyk
	me3+5wKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd47R-00000007KdB-1nG8;
	Mon, 14 Dec 2026 11:21:25 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd47P-00000007Kd4-3pCC
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 14 Dec 2026 11:21:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=BI3c3pFcmHzPE2eeuarLi9p6N+M2U+IXlG77dB1HebM=; b=fflbsSgDyV0k1QgGO7e1eDScVL
	g4wLr4lLKdj8uQoYTUPhbUeM480o8CaGoy5j/1hJ39FzjTJbCvVsvUGImrfuv98P3iCvtnKe6EM3n
	wMYNvcF7fn87UdlWdqISJqnt8Cgp0t+CHxVHRp8EUDpHfXwyisbQyTc89aTrK7/LRHC1lEDoAs6T3
	t6DBRR5pwPsHUYzQyAaIq9RB82HiLgLQgER/V7PvuX/bC6cOrYiUV+5wd+wjhILjhWZjYQPdvJ+Dt
	itbKhstLxsbfzHXm7UWpYFcgd21YIZtjihICrAPl8Qpcuca78H11oz1Bx8QXbwnPm4FtU0pxYhuJf
	7srV40MQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd47O-00000004aU3-04FD;
	Mon, 14 Dec 2026 11:21:22 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id E3CF0300454; Mon, 14 Dec 2026 12:21:20 +0100 (CET)
Date: Mon, 14 Dec 2026 12:21:20 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Will Deacon <will@kernel.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, x86@kernel.org,
	linux-kernel@vger.kernel.org, live-patching@vger.kernel.org,
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>,
	ardb@kernel.org
Subject: Re: [PATCH v5 09/22] crypto: arm64: Move data to .rodata
Message-ID: <20261214112120.GQ2668804@noisy.programming.kicks-ass.net>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
 <ax_M3Ienu9ewumSO@willie-the-truck>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax_M3Ienu9ewumSO@willie-the-truck>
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:02:52AM +0000, Will Deacon wrote:
> On Sun, Dec 13, 2026 at 11:28:01PM -0800, Josh Poimboeuf wrote:
> > Data embedded in .text pollutes i-cache and confuses objtool and other
> > tools that try to disassemble it.  Move it to .rodata.
> 
> Sounds like an objtool problem to me... Can it handle compiler-generated
> literal pools? What about kcfi hashes?
> 
> Which tools apart from objtool get "confused"? What actually goes wrong?

So objtool does a linear disassemble of the entire section; it expects
everything to be a valid instruction.

How do things like objdump and friends know what is an instruction and
what is data on arm64? Are they 'guided' by the symbol table, or is
there extra magic?

Gemini seems to suggest AArgh64 ELF has "$x" and "$d"
STB_LOCAL,STT_NOTYPE symbols denoting start of eXecutable and Data
regions. So we'd need to honour those symbols while iterating the
section I suppose and toggle between X/D state.

