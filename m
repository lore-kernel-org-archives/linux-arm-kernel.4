Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD85606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ko9IcCgo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jn5OqtI+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I9YzzugNG8oLZUqrfWWE9djOFMKDhufbaPKCVbSgis8=; b=Ko9IcCgoIU3cVr
	6X1rZ+xCZbpSLEkW15PxXfw+1hwbh3cu3couHOUujll6SR1BUmzNJ9J2pJzwQioiK3mxt9XwePMoe
	OkFGfH2arXGaTxs2AhsgnQEgb6KFWzbZJt9plOHX9yor9BksEp8QpEbLwIzP/xsJ0pPmxRVeWalk7
	Gfs273kZDb626XoCbZd48uUrfY62x62Jlk5xfeYTEnUxEqYHrLptrkj9i0byTWRkdagRmJI3VABW3
	yLRz69tqq0CGjToJOOvzT+mie9YxEWRJSU/Meni6zt35S2u1GzIG0ILI2x0788Yk0nv3R4r3/2QCe
	jtHYrb5O0Gu2Wt8MlPLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdGZ-0000000EzSB-0INM;
	Thu, 10 Dec 2026 12:28:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdGY-0000000EzS5-1AVa
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:28:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C723D41836
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:28:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC0B41F00A04
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905733;
	bh=I9YzzugNG8oLZUqrfWWE9djOFMKDhufbaPKCVbSgis8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jn5OqtI+3z8r/E7X2SdzaTuzqaLXTL7oH7xFwdmyxeb4BN4Ld2RS7ATgBDTH4/S4p
	 xe3HOR/lNxrbmpK+yQaRmlwruia+VwxeLy9JU+xM9ilMFszeR/5WLLXDF2ntz27PBy
	 fSy0EnbSXjX8806IZ75Auy+5Yi5FlaXD9auYm0CzByLq0aoNjrbl5neB/WG2QcFWKb
	 p048rySx4HNx8pTFNq0zqKvX9H0s2tyxqk/8ldW4AzaMrYlEKW0bS3Ze40IWy3F1Bk
	 r53IMhs1mtC0WIhHE4eECI2pHI8AkxJF6EX8nZfH3EuejUJKdbrlZ1qmTMeR9gqa1l
	 qbb+pFoNI9m0w==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b0082525edso5411331fa.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:28:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF9O+xrwOhY5bF8S1wpy5ht77N9vbqaVvgcT3M5hBQSgR7PFgl/FCf7OXSW0fG+lG2xjJQFcrH0wLW60m3xI96V@lists.infradead.org
X-Gm-Message-State: AB4q+uGqW2N4erC9TVk8U41asHGj2zY3TAKvhxEzQALhjRcQvW+f2ZJd
	vkxFHdP9utBXSTj8eztT6j/4vNvwjIaJ6Z+ekPm2Ad6h1J4FCuK2UHSUOL0RjAM3tazwY+8Y9e5
	w23V2PzUpKYxuuuKlCjy4Ort2Y6f73+w=
X-Received: by 2002:a05:6512:3416:b0:5c3:3dfd:c4cd with SMTP id
 2adb3069b0e04-5c3b4b7220dmr1472476e87.44.1796905732480; Thu, 10 Dec 2026
 04:28:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210083159.82775-1-ebiggers@kernel.org>
In-Reply-To: <20261210083159.82775-1-ebiggers@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:28:39 +0100
X-Gmail-Original-Message-ID: <CAD++jLnBX4-YdHq_aiHwW03zU=Y4HymDDxMLY8c0Pkd1GsuyWQ@mail.gmail.com>
X-Gm-Features: Aa3M54r6tp6jeHljUzb3wiahgAVvO5fu8mKj_MlCTJCPamzppGJxIPctqLoggZs
Message-ID: <CAD++jLnBX4-YdHq_aiHwW03zU=Y4HymDDxMLY8c0Pkd1GsuyWQ@mail.gmail.com>
Subject: Re: [PATCH] hwrng: ixp4xx - Remove driver providing no entropy
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org, Herbert Xu <herbert@gondor.apana.org.au>, 
	Olivia Mackall <olivia@selenic.com>, Imre Kaloz <kaloz@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 9:33=E2=80=AFAM Eric Biggers <ebiggers@kernel.org> =
wrote:

> Per the "Intel IXP45X and Intel IXP46X Product Line of Network
> Processors Developer's Manual"
> (https://www.intel.com/content/dam/www/public/us/en/documents/manuals/ixp=
45x-ixp46x-developers-manual.pdf),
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

That's hard facts and can't be reasoned with so:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

