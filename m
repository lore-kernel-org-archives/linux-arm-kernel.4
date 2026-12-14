Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDA8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 03:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Apbuo6BU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7obMvz9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8EDko4EIuzIroqz6riv2vRtis7b2HcRMYjC4JjukuFY=; b=Apbuo6BUjDBnnHyfxECsZc53KS
	kVHIN/VlP3yinJwccBtr5aekW+jn2opEVicX4EDEmJuLutNyCAvwgZnjE5ynQkQ5T2VgKuXryeX6y
	uJyneW8a0o3Rp0EAHQt07LoY24dqxYAQY1pGU7zTSxwJQ+VmVaT+yVAgQaeKQh7wlNSNThYsVw7mV
	jMx2TzqAMyY9RacqmWN0+jcZAyMOWqXCrC96JyrbtEcRAZh6doGuSudlho5+TcDDV95yB9gI+U1aK
	05/ju3cLhdC1K8hFKedr1d2H7voPb37EOykzsQ1r9AMw7sbxImCwVQTjZyGJjQ3A1cIqXiPW9L/0g
	1IoNJxOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcx2t-000000068ln-1fAA;
	Mon, 14 Dec 2026 03:48:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcx2s-000000068lV-1kYf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 03:48:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7C71F600C8;
	Mon, 14 Dec 2026 03:48:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1479E1F00936;
	Mon, 14 Dec 2026 03:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220093;
	bh=8EDko4EIuzIroqz6riv2vRtis7b2HcRMYjC4JjukuFY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G7obMvz9Ea1kzsqjoMIsV9yTXwu4cXHLvSTGUgZTyBDmqmA/SOY4lLIZ5FObKmhyN
	 lybThu0mGGTFn7A0aEJRXkSKw2kRw48VzpV43DbeHzjp4+yOG/XKmPHH9GjvqwXv8Z
	 V9OuXfIKj/QcZOQ5X6jFz5wnKcSv3Kc+mbXrPmBzeozz6EWwg/Pr4c5jjp9tEznnD2
	 gMJJ7ZseUci0wxeLvRffJ7gkf/0xQyYwUHEm3O1ue+WAQv5p0GjFJFgOVE77TKWg0F
	 dOQurHcEHi24428kmLWQmtsjIETI5pBv3hmvwIM5xJAy7VJok8lkCY+Z3kGVC6H1uB
	 rmFi1sFcJ6o+Q==
Date: Sun, 13 Dec 2026 19:48:11 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Shreesh Adiga <16567adigashreesh@gmail.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH v2] lib/crc: Improve Barrett reduction for arm and arm64
 CRC-T10DIF
Message-ID: <20261214034811.GB2112@sol>
References: <20261213053924.408770-1-16567adigashreesh@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213053924.408770-1-16567adigashreesh@gmail.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 11:09:23AM +0530, Shreesh Adiga wrote:
> Use 64-bit polynomial structure to implement the Barrett reduction
> sequence with 3 PMULL rather than 4. This is based on x86's
> implementation and is described in the Intel Whitepaper for 64-bit CRC
> reduction.
> 
> The fold constants are kept as 16-bit values, as they are shared with
> the non-PMULL (p8) code path. So unlike x86 crc-pclmul-template.S logic,
> x^128 mod G(x) can't be taken from the 16-byte fold constants, and is
> kept as a separate final fold constant instead.

This should say `x^48 * (x^80 mod G(x))`, not `x^128 mod G(x)`.
`x^128 mod G(x)` is already in `.Lfold_across_16_bytes_consts` (0xa010).

> -	// Load G(x) and floor(x^48 / G(x)).
> +	// Load '(floor(x^80 / G(x)) - x^64)' and '(G(x) - x^16) * x^48'.
>  	ld1		{fold_consts.2d}, [fold_consts_ptr]
>  
>  	// Use Barrett reduction to compute the final CRC value.
> -	pmull2		v1.1q, v0.2d, fold_consts.2d	// high 32 bits * floor(x^48 / G(x))
> -	ushr		v1.2d, v1.2d, #32		// /= x^32
> -	pmull		v1.1q, v1.1d, fold_consts.1d	// *= G(x)
> -	ushr		v0.2d, v0.2d, #48
> -	eor		v0.16b, v0.16b, v1.16b		// + low 16 nonzero bits
> -	// Final CRC value (x^16 * M(x)) mod G(x) is in low 16 bits of v0.
> -
> -	umov		w0, v0.h[0]
> +	ext		v1.16b, v0.16b, v0.16b, #8	// high 64-bits to lower lane
> +	pmull		v1.1q, v1.1d, fold_consts.1d	// *= (floor(x^80 / G(x)) - x^64)
> +	eor		v1.16b, v0.16b, v1.16b		// + high 64-bits * x^64
> +	pmull2		v1.1q, v1.2d, fold_consts.2d	// high 64 bits * (G(x) - x^16) * x^48
> +	eor		v0.16b, v0.16b, v1.16b		// + low 64-bits
> +	// Final CRC value (x^16 * M(x)) mod G(x) is in upper 16 bits of v0.d[0].

Unlike x86 pclmulqdq and arm32 vmull.p64, arm64 has no cross-lane pmull,
so shuffling v0 with ext puts an extra instruction on the critical path.

Moving the constant instead (duplicating floor(x^80 / G(x)) - x^64 into
the high lane off the critical path and using pmull2 directly on v0)
avoids that.

For example, with .Lbarrett_reduction_consts placed before the final
fold constant (untested):

        // Load '(floor(x^80 / G(x)) - x^64)' and '(G(x) - x^16) * x^48',
        // and load 'x^48 * (x^80 mod G(x))' into both lanes of v3.
        ld1        {fold_consts.2d}, [fold_consts_ptr], #16
        ld1r        {v3.2d}, [fold_consts_ptr]

        // Fold the high 64 bits into the low 64 bits, while also multiplying by
        // x^64.  This produces a 128-bit value congruent to x^64 * M(x) and
        // whose low 48 bits are 0.
        ext        v0.16b, v2.16b, v7.16b, #8
        pmull2        v7.1q, v7.2d, v3.2d        // high bits * x^48 * (x^80 mod G(x))
        dup        v3.2d, fold_consts.d[0]       // floor(x^80 / G(x)) - x^64 in high lane
        eor        v0.16b, v0.16b, v7.16b        // + low bits * x^64

        // Use Barrett reduction to compute the final CRC value.
        pmull2        v1.1q, v0.2d, v3.2d        // high 64 bits * (floor(x^80 / G(x)) - x^64)
        eor        v1.16b, v0.16b, v1.16b        // + high 64 bits * x^64
        pmull2        v1.1q, v1.2d, fold_consts.2d    // quotient * (G(x) - x^16) * x^48
        eor        v0.16b, v0.16b, v1.16b        // + low 64 bits

That ordering also gets rid of the unused .quad 0 (optional; on arm32
.L16x64perm would then need to move to keep its 16-byte alignment).

> +    eor        v1.16b, v0.16b, v1.16b        // + high 64-bits * x^64
> +    pmull2        v1.1q, v1.2d, fold_consts.2d    // high 64 bits * (G(x) - x^16) * x^48

Nits: "64-bits" => "64 bits", here and in the other comments.  Also,
"high 64 bits" in this last comment refers to the quotient in v1, not v0
as in the preceding lines.  Saying "quotient" would be clearer.  Same
for the arm32 version.

- Eric

