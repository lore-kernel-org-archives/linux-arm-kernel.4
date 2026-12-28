Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61516606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 23:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NJsabk7S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTc2ux8T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xas/TH0po9sctbBobOJZ+lZ53WFkBsoo26+cBNhrWug=; b=NJsabk7S1lk3/H2TKnqpj5MsvE
	EGOGNN2rjVn1qxp46ZXegXLG4LRe+9tZDphkGSsxItQAmzJl2eIURhk+YHR1jY1xjPWsboOb5m4Be
	W/TCpk7/wXBfQq5PJbCvMMCNhNSttMz0eK3ZIhO5vJZWY7BV0Jss01wKJrxvdhrmGlQujODXqBQyM
	ZG7aCu06JlUeJSga1AuzVh8ufXTQ3A7cI5pugIlUwUWsuk2ahR937AwUhKA8nRESmwSTlfjGowS1A
	ruaJf4RdMesJZgByDjRsZHkiP/etxHweINbZHuKSgSnKi0zKwymn0cZDC3/pSvpVH0tCIJrJtd9yB
	UBla84jQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJtO-000000038Cu-05yX;
	Mon, 28 Dec 2026 23:12:38 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJtM-000000038Co-42st
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 23:12:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1A67B61228;
	Mon, 28 Dec 2026 23:12:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46C5B1F000DA;
	Mon, 28 Dec 2026 23:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499555;
	bh=xas/TH0po9sctbBobOJZ+lZ53WFkBsoo26+cBNhrWug=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OTc2ux8T94xtTYXoYBIoMnQKfD7xdfGnjjzH4tgpSgKQeNBYLBbFXIiwyxl9KAZ7B
	 oP4mfVnaR3MlpLENwPYUnkBMOzf7jnAXUTPcP7gf7hBADE2u583n2/GmvydZ5kP9sU
	 de6hRtxyrFeoPodlXn2VxtBSXO4FlmaDWfN9AfcLaaSvVeF/uAGejdC3xLTdFP0nT7
	 JAuDTWHkqoDrwiPFQJ06cWzwQKBRcvDe7UVe1oGQlucgbIlRxxDqnrY05g4F34e0RY
	 dwKqS3z4plvtrIJHar/30vW3fwdiCxbkvmkAbX+muCq4wl1iLcoV9ZRqptUus8DMG1
	 FD28CGIhMNKdQ==
Date: Mon, 28 Dec 2026 15:12:28 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	=?us-ascii?B?PT9VVEYtOD9xP0JyZW5vPTIwTGVpdD1DMz1BM28/PQ==?= <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: Re: [PATCH 00/40] Migrate remaining arch-optimized AES modes into
 lib/crypto/
Message-ID: <20261228231228.GL2550@sol>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <sashiko-outbox-290954@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-290954@kernel.org>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 10:43:19PM +0000, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 40-patch series:
> 
> - Patches 2-7, 10-12, 14, 17-20, 27-32, and 36-39: no issues found.
> - Patch 1 ("crypto: aes - Prioritize library modes over template..."): 2
>   potential issues (1 Medium, 1 Low)
> - Patch 8 ("crypto: arm64/aes-neonbs - Use 32-bit registers for..."): 1
>   potential issue (1 Low)
> - Patch 9 ("crypto: arm64/ghash-ce - Use 32-bit register for 'in..."): 1
>   potential issue (1 Low)
> - Patch 13 ("lib/crypto: arm64/aes-cbc: Migrate optimized code in..."):
>   2 potential issues (1 Medium, 1 Low)
> - Patch 15 ("lib/crypto: arm64/aes-xts: Migrate optimized code in..."):
>   1 potential issue (1 Medium)
> - Patch 16 ("lib/crypto: arm64/aes-ccm: Migrate optimized code in..."):
>   1 potential issue (1 Medium)
> - Patch 21 ("lib/crypto: arm/aes-ecb: Migrate optimized code into..."):
>   1 potential issue (1 Medium)
> - Patch 22 ("lib/crypto: arm/aes-cbc: Migrate optimized code into..."):
>   1 potential issue (1 Medium)
> - Patch 23 ("lib/crypto: arm/aes-ctr: Migrate optimized code into..."):
>   1 potential issue (1 Medium)
> - Patch 24 ("lib/crypto: arm/aes-xts: Migrate optimized code into..."):
>   2 potential issues (1 Medium, 1 Low)
> - Patch 25 ("lib/crypto: arm/gf128hash: Add 64-bit PMULL accelera..."):
>   1 potential issue (1 Low)
> - Patch 26 ("lib/crypto: arm/aes-gcm: Migrate optimized code into..."):
>   2 potential issues (1 Medium, 1 Low)
> - Patch 33 ("lib/crypto: powerpc/aes-ecb: Migrate optimized code..."): 1
>   potential issue (1 Medium)
> - Patch 34 ("lib/crypto: powerpc/aes-cbc: Migrate optimized code..."): 3
>   potential issues (1 High, 2 Medium)
> - Patch 35 ("lib/crypto: powerpc/aes-ctr: Migrate optimized code..."): 1
>   potential issue (1 Medium)
> - Patch 40 ("crypto: aes - Drop obsolete per-architecture priorit..."):
>   1 potential issue (1 Medium)
> 
> Detailed reviews have been sent as separate replies to patches 1, 8, 9,
> 13, 15, 16, 21-26, 33-35, and 40.

11 of the 21 findings are for the static algorithm priorities, which are
intentional and fix a lot of cases where drivers/crypto/ was incorrectly
overriding working and faster code.  It can be revisited if needed, but
for the already-migrated code it's been working well so far.  Sashiko
also often overlooks cases where drivers/crypto/ couldn't have been used
anyway, for various reasons like incompatible flags or algorithms.

The rest is mostly a combination of known low-impact tradeoffs and some
minor things that are worth fixing (though some belong as follow-ups).

powerpc not supporting VSX in softirq context is a pre-existing issue in
the kernel's powerpc support.

The powerpc AES-CBC alignment finding, which was the only High finding,
is the only really interesting one.  It looks to be a pre-existing bug
that affects OpenSSL too, and it's well-hidden from the tests...  If it
needs fixing, which it probably does, it will be a separate bugfix.

- Eric

