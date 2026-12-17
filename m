Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E4A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KFH6+XC1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q87Qd+e5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3CTzLjP1yXTAnT6KfwQ0Xuz5GTWQtVv9kY9+Z/8r6Nk=; b=KFH6+XC1F+9PzbfDhow39tDH4S
	CdM16K+VQ4/QxGHbrubdYtoA1/bUvFoYR9aOO7IWj7yTR3TZ9a+4s8QP76S2d+Mcw78UA4TxYKlFQ
	LbruFqX1A3fo9VsxVRi2wNfIZdDrWYRGVjXJesa9RpQd7YxZkddrFiZmBc62fcnMLnLjdc74wA1DG
	j/5J1Yo1w7R9mCIejIawJeXFfvxqdzlc2VyEOgP7pkpDG7FdX8jdYF/Ia68hfIe8/jHsrfWfUAwLV
	1bJar7pLiNcRHsoBa+LS3O4cqV4PtgWF15jBRjqFzU4w4E4NrBwwE9cS2d7urgEh9tHPYz9L/IoIb
	xKBoUWrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7RX-0000000GAD4-3Kk5;
	Thu, 17 Dec 2026 09:06:31 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7RW-0000000GACo-2wHl
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:06:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0CEFA611A9;
	Thu, 17 Dec 2026 09:06:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E6861F00936;
	Thu, 17 Dec 2026 09:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498389;
	bh=3CTzLjP1yXTAnT6KfwQ0Xuz5GTWQtVv9kY9+Z/8r6Nk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q87Qd+e5VFJ8vGuVWaQEN05KfkDbXhNMft7JLeZeXQeLt2OYh+v4HGSHYSo6/t0nE
	 F83J+SDIN5O7RkiF1pFl7w1sw8+PvzTqvLqsW81xXVtBssZiOhHVR1JX4UavnMof3A
	 7R5WGQxh1RUnAdDTF7x9B0PgvRhWSiPU7KNTeD6CfsesUYlyOPb4FzQNKzQD2z54fp
	 9IfeXcFQCYZel5q9NzPftp4/KCa+BcwpJPj58Ho8qDFhhbNIS4s3uPFa2C9ScNJ8ZJ
	 y8eXtHleG/5NEs3I2JqZHGpMnC0KJrsxJW147gSKyE/NG5IdU4Lqyrgcd1hphfQ02w
	 RwkNPMfAs0w0Q==
Date: Thu, 17 Dec 2026 01:06:27 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Cc: Corentin Labbe <clabbe.montjoie@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] crypto: sun8i-ce - add hmac(sha1) and hmac(sha256)
 support on H6/H616
Message-ID: <20261217090627.GA166480@sol>
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
 <20261216195526.GD2008@quark>
 <d0a18e6a-f10a-442b-bf4f-fafd40d7e146@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d0a18e6a-f10a-442b-bf4f-fafd40d7e146@gmail.com>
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

On Thu, Dec 17, 2026 at 03:15:25PM +0700, Woradorn Laodhanadhaworn wrote:
> On 17/12/2569 BE 02:55, Eric Biggers wrote:
> > On Wed, Dec 16, 2026 at 06:34:24PM +0700, Woradorn Laodhanadhaworn wrote:
> >> This series enables hardware-accelerated hmac(sha1) and hmac(sha256) on
> >> Allwinner H6/H616 in the sun8i-ce Crypto Engine driver.
> > 
> > Has this been tested with any specific kernel feature, with benchmark
> > results showing that it actually improves performance over the existing
> > optimized CPU-based code?  In almost every case this style of offload
> > driver has actually turned out to be slower, sometimes by a lot.
> > 
> > Also note that SHA-1 is very outdated and rarely used anymore.
> > 
> > - Eric
> 
> Thank you for the review and feedback.
> 
> I ran tcrypt (mode=400, klen=20/64/80) on H618 to compare 
> hmac-sha1-sun8i-ce against hmac-sha1-lib and 
> hmac-sha256-sun8i-ce against hmac-sha256-lib,
> and as you expected, the hardware offload driver is slower across all
> tested sizes.
> 
> I also ran tcrypt (mode=400) to compare hashes offload driver that already 
> exist on sun8i-ce against CPU-based lib, sha*-sun8i-ce against sha*-lib, 
> and as expected, the offload driver can't outperform CPU-based.
> 
> Given that, I'm curious about the longer term direction. Are we actively
> trying to phase out this style of offload driver when it can't outperform
> CPU-based code, and how should contributors think about existing hardware
> crypto engine like sun8i-ce going forward?

Most of them are actively harmful if used (slow, buggy, etc.) and should
just be deleted.  A lot of in-kernel code already opt outs of using
them.  Some of them are never used anyway, even if enabled, due to their
low cra_priority values, incompatible flags, or other reasons.

It's always been a bit of a mystery why so many drivers/crypto/ patches
get sent (and then accepted) without a technical justification showing a
benefit to an in-kernel user.

Perhaps you could elaborate on what led you to send these patches,
including with a false claim that the new algorithms are "accelerated",
despite them actually being slower than the pre-existing library code?
Was it just the lack of benchmarking, or some other reason?

It's probably time to add something to Documentation/ to steer people in
the right direction regarding drivers/crypto/.

It should not even be necessary though.  I mean, "Describe your changes"
in submitting-patches.rst already covers it:

    "... there must be an underlying problem that motivated you to do
    this work.  Convince the reviewer that there is a problem worth
    fixing and that it makes sense for them to read past the first
    paragraph."

    "Describe user-visible impact."

    "Quantify optimizations and trade-offs.  If you claim improvements
    in performance, memory consumption, stack footprint, or binary size,
    include numbers that back them up.  But also describe non-obvious
    costs."

    "When you submit or resubmit a patch or patch series, include the
    complete patch description and justification for it."

Anything without that should not be accepted in the first place.

But clearly some extra explicit guidance/policy is needed here.

- Eric

