Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38119606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lrCbtsE2;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=G26qioVw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xhCiDBkR/VTQx9HSk8lpDz/zIoFedxohD4mY6oSdSVg=; b=lrCbtsE2dzRwa6hHwS9GqDLCXo
	ASYZy93JAfg1GxOvhaGHnx3G8/OmFND6w8OtyFNfzGrMhuL63K7zu0q67ZL0Mc5Fjh4C2GngBBHU7
	+HCCgLp1ijo6FAcwi/xY+222ipvlXlQTounT/sxyPUMsqi3bb51mpNSKi9Cfhc8M8ZnADbJA95Svp
	aDHHUBygcmojo1RrDkJmewKbNenS6D4c5HIuqJida4G6qsinDLqFnUiPB4kqMAa6Ua2adEVQoYj/j
	w6yl/MDVL7voyrvbV2GyZNzm6HoipJPYDNew7A5qgwB4ASkiCKmVeMaq6qRWxpCM0pQbPQbCZuG6K
	Pxt35UCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeANl-0000000Gh2m-1m78;
	Thu, 17 Dec 2026 12:14:49 +0000
Received: from abb.hmeau.com ([180.181.231.80])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeANi-0000000Gh1S-0y5R
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:14:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=xhCiDBkR/VTQx9HSk8lpDz/zIoFedxohD4mY6oSdSVg=; 
	b=G26qioVw6odhfCZGv7JtNL5AFbM/E7xq9mjtZqDaW0WlEZRLgUCqkqUbXERPKR2TZIFwdRyR2LN
	9Z7J4spDZu1o78P6VrQANZw3Mg1yDfHAmhEdQGpW9bQ6KagwlOsUtNWNSNwidKnZSnMYqc/YHjz2Q
	c6VqgJQYP68RMbDjZFu1cluA7UrNf+zfciBAcx49O4Y7LZVSToW1tbRESEScUEnp9kJXdfWK0v3He
	oah9I3DV+89A28HzwEA1XxhFar1XB2GVlX912h7e87vAlhmSZ6djT2cWkGZekLDC/zOQLAkMKbc8l
	09y+vIWmG8TxZDD7WTPKEH/yTlexV+vYuW8g==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeANa-0000000AK6Z-3Q8f;
	Thu, 17 Dec 2026 20:14:39 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:14:38 +0800
Date: Thu, 17 Dec 2026 20:14:38 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org, Olivia Mackall <olivia@selenic.com>,
	Linus Walleij <linusw@kernel.org>, Imre Kaloz <kaloz@kernel.org>,
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH] hwrng: ixp4xx - Remove driver providing no entropy
Message-ID: <ayPSLr9_q8aTzGHb@gondor.apana.org.au>
References: <20261210083159.82775-1-ebiggers@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210083159.82775-1-ebiggers@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_041446_428016_AEFFBBA4 
X-CRM114-Status: GOOD (  15.81  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 12:31:59AM -0800, Eric Biggers wrote:
> Per the "Intel IXP45X and Intel IXP46X Product Line of Network
> Processors Developer's Manual"
> (https://www.intel.com/content/dam/www/public/us/en/documents/manuals/ixp45x-ixp46x-developers-manual.pdf),
> the IXP45x/46x RNG is a purely digital PRNG with no physical entropy
> source (Sections 2.1.19 and 24.1).
> 
> It uses a 128-bit linear feedback shift register fed by a second
> deterministic 42-bit shift register, described as a PN (pseudo-noise)
> sequence generator with maximal period 2^42 - 1, shifting into a
> 16-word (64-byte) FIFO (Section 2.1.19).
> 
> On power-on reset, the FIFO pointers and all internal flip-flops outside
> the FIFO are initialized, and after reset clears the unit initializes
> itself and begins filling the FIFO (Section 24.4).  The hardware exposes
> only a single read-only FIFO register with no control, seeding, status,
> or health-check registers (Sections 24.1 and 24.2).
> 
> Consequently, as documented, it provides no true entropy at all.  After
> power-on reset, it deterministically fills its 64-byte FIFO with the
> same sequence on every cold boot and every chip.
> 
> Because ixp4xx_rng_ops left quality at 0, hwrng_register() defaulted it
> to 1024, crediting full entropy to the kernel CSPRNG from a
> deterministic PRNG.  Lowering quality is not a fix: any non-zero quality
> would still allow hwrng_fillfn() to credit 256 bits of fake entropy and
> prematurely initialize the CSPRNG, quality cannot be set to 0 to disable
> crediting, and /dev/hwrng should not expose a deterministic PRNG.
> 
> Remove the driver, its Kconfig and Makefile entries, and its
> MAINTAINERS entry.
> 
> Fixes: d7174bcb919c ("[PATCH] Add ixp4xx HW RNG driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  MAINTAINERS                         |  1 -
>  drivers/char/hw_random/Kconfig      | 13 -----
>  drivers/char/hw_random/Makefile     |  1 -
>  drivers/char/hw_random/ixp4xx-rng.c | 76 -----------------------------
>  4 files changed, 91 deletions(-)
>  delete mode 100644 drivers/char/hw_random/ixp4xx-rng.c

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

