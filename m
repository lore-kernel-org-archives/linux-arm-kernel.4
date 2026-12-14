Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2BC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G1zhPErP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUbrfAiG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1J/vMEWUFs4BpgsqPeeSbUmd6M5u9IT375gnZR+VLyo=; b=G1zhPErPbGaKS/CQT0iSx1yJfV
	KRZ5Twu/ko8VPSM+rcOvmUYhQ1AabV5eaDRz+Z/blgFCk2Q4cuXuXhRAlraed59towlJA7dLLsyxO
	JsaTj61Ba8u1Bm+kCVnTAQ8ijOhdYPo1T+XfJjRw42Rh/NWlkAqB40h3X4sl2+OcVvF58ERH8Uezf
	EGXmZRneuDU6Jc1g1yyJeN24bDSX7THxK93a4BPpIk/49JSjUfT/d7xrgFSiFEqzhrSXGoHUa+N9o
	3iCxnM1UKSf6Ch3ZqjnVzIES55uhnPHuMXHAq2CNShniJthk5OPMnrXZWe0enV79I1ivpLQQnzFgf
	e7YPo2WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3pt-00000007FMB-3Mr2;
	Mon, 14 Dec 2026 11:03:17 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3pb-00000007FIN-3ehM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:02:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 37EFA62095;
	Mon, 14 Dec 2026 11:02:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134CD1F01563;
	Mon, 14 Dec 2026 11:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246178;
	bh=1J/vMEWUFs4BpgsqPeeSbUmd6M5u9IT375gnZR+VLyo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EUbrfAiGJKb1bGtBTlIjWBE9CsGTFEZe4YMUJaNQg6/BqiRo8kbCZWD3Ak4dJs9XM
	 hbidVJn2OPibYuKxzc6ON95g6RHMA5JkZh4MP/tuL5WVPdclTYVlLEVmzo2Y6zIg0G
	 M1qmrUXx6KI2HWTJJU92VSklfW6zfhWHch7c62djW4hi0hKDHgne/9rfH2JSnG+Q9V
	 NED5Ae6qfN9kvBBI7Rlm19AGy2jwQXK4an7kYMqvzcAtmBSbt3U3vyobyj4PVCXfLJ
	 ZNvrhtnSbYgRmOJrae+EvhAm0uHQz7jUNgI+LsiGXcLaNWqLT1VVbx8tAWxhapidsN
	 AOb7cKyOrnaFA==
Date: Mon, 14 Dec 2026 11:02:52 +0000
From: Will Deacon <will@kernel.org>
To: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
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
Message-ID: <ax_M3Ienu9ewumSO@willie-the-truck>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 11:28:01PM -0800, Josh Poimboeuf wrote:
> Data embedded in .text pollutes i-cache and confuses objtool and other
> tools that try to disassemble it.  Move it to .rodata.

Sounds like an objtool problem to me... Can it handle compiler-generated
literal pools? What about kcfi hashes?

Which tools apart from objtool get "confused"? What actually goes wrong?

> 
> Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
> ---
>  lib/crypto/arm64/sha2-armv8.pl | 18 ++++++++++++------
>  1 file changed, 12 insertions(+), 6 deletions(-)

Worth noting that this perl script is inherited from openssl, so it
would be nice to avoid changing if it possible.

Will

