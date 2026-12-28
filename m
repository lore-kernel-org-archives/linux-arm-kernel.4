Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED422606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 18:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zwJci85J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9uRd5mg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=upLnjIiBNvbN7Kuh/sHv6WY/kstNLQsajNG1K4P5g1U=; b=zwJci85JWjhmfKUXjQSoMFNdem
	RGi7+nvDJeQpsSgiBGji5ExBwga3+GfI6A9JYG5uM49MwdWHT3chvcLcS3ZIWjcXvffotcd+BYdrl
	e8gffoQOy8Zy40zmCXo7tNtKzZA1v/OtSZRAvFMOZAAtAxC0rqGNHUXGRCIz5oxgq7oWSDnB9wYt3
	Oln9ItLZG3+FPfa5fBa/ctWqhseYtqhOQhnqye9Vj0A7ajJMRdwwmhxtjb2Pfz+upeDYXmYz5JVul
	laCK2ZUSAWAaHXG5cK+vpNW9nOoR3M6Oi/dy9R3f/A7Gb0i7OLdNeuaq2FFOOI6/rhQ8ZSH4VfTuG
	nrVv0vaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFMe-00000002hsY-02AM;
	Mon, 28 Dec 2026 18:22:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFMc-00000002hsP-482q
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 18:22:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 73E9B42DA3;
	Mon, 28 Dec 2026 18:22:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 296471F000D9;
	Mon, 28 Dec 2026 18:22:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482150;
	bh=upLnjIiBNvbN7Kuh/sHv6WY/kstNLQsajNG1K4P5g1U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M9uRd5mgnMV6ivCawkPXyo7Px0IxqY8cphxSF8h2IphORZ3lDNC2UkM5ujIlfKQ1X
	 rb5LmFeiYqfO+BB87RaP+0Qtv9KbNsh+Lo1udlbsIym3+2wdS7pVQp1ollyVLsiZmm
	 AKN2g3gqkBb6I/aqfsIG9zt1vJCsXw6o/ZcXomPDdrzshZmhJrXTqliaP1haLeFRZO
	 +7wymuF72S5Fv2n47qRc8n0zjyW2SqDKktnNtWYbJeI6ZZfWO7JjYFBO9W0N98cZl/
	 VkpvQ1SaN0fFLG5+qjYaxYXOh7OPT+JEIcAhHxKKrmiXGZQCgobPngZSKste1suRz0
	 e49ZlHPUyzjPA==
Date: Mon, 28 Dec 2026 10:22:28 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH] crypto: arm/ghash-ce - Disable on big-endian kernels
Message-ID: <20261228182228.GA2550@sol>
References: <20261227190600.38497-1-ebiggers@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227190600.38497-1-ebiggers@kernel.org>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 11:05:59AM -0800, Eric Biggers wrote:
> arch/arm/crypto/ghash-ce-core.S has two big-endian bugs:
> 
> - gcm_aes_setkey() expands the AES round keys as CPU-endian u32 words,
>   whereas aes_encrypt loads them using vld1.8 rather than vld1.32.  On
>   big-endian kernels this loads each round key word with its bytes
>   reversed and produces wrong AES-GCM output.
> 
> - ghash_update loads the optional head block using vld1.64 rather than
>   vld1.8 before unconditionally running vrev64.8 on it.  On big-endian
>   kernels, the two byte-swaps cancel out and produce wrong GHASH output
>   whenever a head block is passed.  This affects split AAD in AES-GCM,
>   and in older kernels it also affects standalone GHASH.
> 
> For stable backports, just disable CRYPTO_GHASH_ARM_CE on big-endian
> kernels so that a working implementation is used instead.  A later
> commit migrating this code into lib/crypto/ will fix this to be
> endian-independent.
> 
> Fixes: b575b5a1e625 ("ARM: 9286/1: crypto: Implement fused AES-CTR/GHASH version of GCM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
> 
> This commit is targeting libcrypto-fixes

Applied to libcrypto-fixes.

Reviews/acks appreciated!

- Eric

