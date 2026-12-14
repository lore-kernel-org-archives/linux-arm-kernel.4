Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D12606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JCJIA2L/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEeipCc3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aXLrV2k2HyJC18YgUyumfagSIL0AyGN8/K1TKJNjX5Q=; b=JCJIA2L/jPTb2o
	f3hvb3zQJIeYwDBEAvam51YxiOSiALI/6ROKKuofx5jlft8WQuU/L5ZdVlJqO5hY+ulcZPVvy4Mpn
	sd5y8fPVG49gHJgYmHxjiacHBuGZEILthgirJ0gh7YfbYdKsJJnA+T/HQvkuhzbZe/dEMrTqUr6fp
	vocK6iFhzUYBj+R9PrV/zFsHb5yhCaxZvnm1dcuBAYjTpIOtYNHElaqMZzbSkHKrejRP8FlVwsqJU
	64myESbOATVy6u8jDOg133NeX1467fl8+wX04JLo0kECDhlvXedBUO7P03MUgNLtdiPxFLA7+WpaK
	5diuhFnXAU1rFHFEMrBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9UQ-00000008Kpf-00vy;
	Mon, 14 Dec 2026 17:05:30 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9UN-00000008KoC-0hPu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:05:28 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so5123139a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 09:05:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797267924; cv=none;
        d=google.com; s=arc-20260327;
        b=LcpfTFhJmRwfF7ZJovnA20at578xX/SCKN7rLBIve9hVU9C8Vd2UQ0IyQEuJeLcpY/
         x9kLmh0C8jgB7vVlQn8RCtSzJ7j2SRfN+ru7I+IlIPiMpT400tTVFBfLHgB8kq4ri0tB
         zLTCwcd+TaANyweJ8E5haceMYFAgpKSvE/3wEy3r5dNDWk8QmzQ4zNB4P1ae7225k4yP
         HqU+/JtRGdwHq3IMZV1R2xis2MfwaFMb7x7Qn0Fr5dF/wNhkHUQgrUQMF3Jushi9aVl9
         Wfq+DOxZnnRP/rrF5GHmPrp4Ovj/8JI1xygCyZB9OQKwHnTsvINGxckVpwJR16ESZdMf
         4QDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aXLrV2k2HyJC18YgUyumfagSIL0AyGN8/K1TKJNjX5Q=;
        fh=54Z00NfbGMWNvuUEjL5I14HNpJmbX2bWWVXy8PAdIkg=;
        b=LMYGPnGAt6VBKgtJnuiYDSdem26gmbyeQF6+yuKgWzQWMmXbJBbFNzxa57wtsWMD4e
         K+tDIOyFcESVf9JiObwJR8u/zmOn+Y1YAeighjTnfackQ6JtziaURcILAI7P7Zhfl/O9
         B4f/8pqGoAqmv9S9y7cAuYvNzejW/+xJ15J8A5GXY5riNsA3Sp5GoWAn81PIYZpHdIc+
         jKU9Vc8IarHsSyspHPdQGgz8QWJGFuIRI5lvPMwN8/ka+x85BkBZSI/nnQPZ1byHTewC
         M3tCr95Qge+gVRTndUa3ts80+4sYXIpe/CrHA40NQACZZuFfAbBEyXVSWpQrgGdTcpzT
         9dkA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267924; x=1797872724; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aXLrV2k2HyJC18YgUyumfagSIL0AyGN8/K1TKJNjX5Q=;
        b=aEeipCc3Fv6s7EakFJuzya3TTh984o0ZlA5oDkcDeaFoM97TyNQFysdWUiGUEFMP3c
         GCgZi5Nq4Z4Us4JsAsXWP+qCQ4T7MfE3oeWKCtYGewWRnCBCZ1bPxMZvWQ8yr2c1kyX5
         Wgdi7GaO98TZFNv4bl+teUtLjoBEXQEqPww2jBzl3ExclOWCxDAR4CZziJC+0qgE7u+C
         z51oTapYEnGCzgDDMdk4A505uftT6/yd+isbk06yYzP3G19Hf4T3Cbucc2TfMEnTu5sB
         h3monfMVHIHSS2+/htOlrRp4+AarY3Oede/zoOS488d4o1KWGsX6oaBMRoF45mEkaM+T
         YuyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267924; x=1797872724;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aXLrV2k2HyJC18YgUyumfagSIL0AyGN8/K1TKJNjX5Q=;
        b=HQW63Szau+Ct230Dgb5ZAlvzXwqcAnSMamL1WRptJKiIPfCBfRzJlLFJn1n2kfz4CM
         vCoU3UepLMkxD0ORZqk9qM4kC2mXbzKG8y6RQJ2EteR1xY6LK8w8LGC6+SzgipMgl3wd
         Y9gKRjN4M2PZnW0j37427zt0wIAuU1aWkH82MH17DlZJlDe5qFnOYjTPhHH3eqJoHrNz
         KGLlg1iOcPU9qS8cX6SZh7pYLAAIW1Wt+8ruwTSLQOdteig1vH12Er3TSorIzhJquus9
         eQW+9P8F8ze3Jgaz6iY3lwFdYZ001/gSi3lKiD2DRk2TTc+CmmMgMWVYH90b0GL5wRgh
         awIA==
X-Forwarded-Encrypted: i=1; AL+hErH+59jwFKSbyDi0ehe/XNaSfBIknxXts5MPGvdWPvTBpYx1sG8297NeEDrIPOiSzqCwApsY/HK020YQ3u+VWarV@lists.infradead.org
X-Gm-Message-State: AB4q+uFsIKNkd7hXCEfOjv+h8FDoe5PVmmMjoHrmSashBi4G086QqUoA
	3daGoVoxBHwHtFywoVDd4hfV2C4iA9yeHVCPUSR+Ad9krmPsaUQJiQRuNNqsVcBMVM4EbtnZkJv
	a37Z0hyX8YFh6Qi0Lf+HWcWhw/Wrl1k7iZw==
X-Gm-Gg: AZFdTZdxnVMDB07W3jCt5oI61BlmEwIxjC1tDzJoY0C4cie3wRztodnbkrUyAeTOS65
	UkT0F1oKp61RfS2GA1dhTWIt1KqltT4aatKR2BMNLAJu/pK4xyuK29M1Z34k3ZCTyhMx3A9PExO
	V84Tfs3eJujEPtd/OXuHrYzzVFzFoGgbRLfFCXdtZLwpOCNj0M6U+QYfL88BusV9QvUePP112xX
	DNziu4mpswGvJ6Q+y12uxOla9HKuXyowmB00ZFp3mZ+fgJtNkvsV4iGEkMiFafu3s/4lFPGusSo
	MVTDyvM0MFatjTXmKvTL55mTzBqc/XEbiAQmfuiIyqxSDLQmgYCmgf1Yiq/3FGdDonhmln/bxA+
	wbDbBhfHH+clTTlg+cx3x3MKLuAb5DI0zOEI+GlxhHrKtUwxQx/QTLZsZmHQ=
X-Received: by 2002:a05:6402:ce49:20b0:6c4:3497:40d5 with SMTP id
 4fb4d7f45d1cf-6c434a68495mr2496489a12.20.1797267923800; Mon, 14 Dec 2026
 09:05:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213053924.408770-1-16567adigashreesh@gmail.com> <20261214034811.GB2112@sol>
In-Reply-To: <20261214034811.GB2112@sol>
From: Shreesh Adiga <16567adigashreesh@gmail.com>
Date: Mon, 14 Dec 2026 22:35:12 +0530
X-Gm-Features: Aa3M54oR8Inmt_nlzfPALtG-k50XPgaEJ5I8hM2cd_CUA_u-PGupcFyD7Kk7pcI
Message-ID: <CA+-x59Y8+oOsY-ebpxJ=1iYt6jtGK84yq7_aomgN=fakTAoyAQ@mail.gmail.com>
Subject: Re: [PATCH v2] lib/crc: Improve Barrett reduction for arm and arm64 CRC-T10DIF
To: Eric Biggers <ebiggers@kernel.org>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-crypto@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_090527_261816_2E632C83 
X-CRM114-Status: GOOD (  23.32  )
X-Spam-Score: -1.4 (-)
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
X-Spam-Status: No, score=-2.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_STARTS_WITH_NUMS,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Eric,

On Mon, Dec 14, 2026 at 9:18=E2=80=AFAM Eric Biggers <ebiggers@kernel.org> =
wrote:
>
> On Sun, Dec 13, 2026 at 11:09:23AM +0530, Shreesh Adiga wrote:
> > Use 64-bit polynomial structure to implement the Barrett reduction
> > sequence with 3 PMULL rather than 4. This is based on x86's
> > implementation and is described in the Intel Whitepaper for 64-bit CRC
> > reduction.
> >
> > The fold constants are kept as 16-bit values, as they are shared with
> > the non-PMULL (p8) code path. So unlike x86 crc-pclmul-template.S logic=
,
> > x^128 mod G(x) can't be taken from the 16-byte fold constants, and is
> > kept as a separate final fold constant instead.
>
> This should say `x^48 * (x^80 mod G(x))`, not `x^128 mod G(x)`.
> `x^128 mod G(x)` is already in `.Lfold_across_16_bytes_consts` (0xa010).
>
> > -     // Load G(x) and floor(x^48 / G(x)).
> > +     // Load '(floor(x^80 / G(x)) - x^64)' and '(G(x) - x^16) * x^48'.
> >       ld1             {fold_consts.2d}, [fold_consts_ptr]
> >
> >       // Use Barrett reduction to compute the final CRC value.
> > -     pmull2          v1.1q, v0.2d, fold_consts.2d    // high 32 bits *=
 floor(x^48 / G(x))
> > -     ushr            v1.2d, v1.2d, #32               // /=3D x^32
> > -     pmull           v1.1q, v1.1d, fold_consts.1d    // *=3D G(x)
> > -     ushr            v0.2d, v0.2d, #48
> > -     eor             v0.16b, v0.16b, v1.16b          // + low 16 nonze=
ro bits
> > -     // Final CRC value (x^16 * M(x)) mod G(x) is in low 16 bits of v0=
.
> > -
> > -     umov            w0, v0.h[0]
> > +     ext             v1.16b, v0.16b, v0.16b, #8      // high 64-bits t=
o lower lane
> > +     pmull           v1.1q, v1.1d, fold_consts.1d    // *=3D (floor(x^=
80 / G(x)) - x^64)
> > +     eor             v1.16b, v0.16b, v1.16b          // + high 64-bits=
 * x^64
> > +     pmull2          v1.1q, v1.2d, fold_consts.2d    // high 64 bits *=
 (G(x) - x^16) * x^48
> > +     eor             v0.16b, v0.16b, v1.16b          // + low 64-bits
> > +     // Final CRC value (x^16 * M(x)) mod G(x) is in upper 16 bits of =
v0.d[0].
>
> Unlike x86 pclmulqdq and arm32 vmull.p64, arm64 has no cross-lane pmull,
> so shuffling v0 with ext puts an extra instruction on the critical path.
>
> Moving the constant instead (duplicating floor(x^80 / G(x)) - x^64 into
> the high lane off the critical path and using pmull2 directly on v0)
> avoids that.
>
> For example, with .Lbarrett_reduction_consts placed before the final
> fold constant (untested):
>
>         // Load '(floor(x^80 / G(x)) - x^64)' and '(G(x) - x^16) * x^48',
>         // and load 'x^48 * (x^80 mod G(x))' into both lanes of v3.
>         ld1        {fold_consts.2d}, [fold_consts_ptr], #16
>         ld1r        {v3.2d}, [fold_consts_ptr]
>
>         // Fold the high 64 bits into the low 64 bits, while also multipl=
ying by
>         // x^64.  This produces a 128-bit value congruent to x^64 * M(x) =
and
>         // whose low 48 bits are 0.
>         ext        v0.16b, v2.16b, v7.16b, #8
>         pmull2        v7.1q, v7.2d, v3.2d        // high bits * x^48 * (x=
^80 mod G(x))
>         dup        v3.2d, fold_consts.d[0]       // floor(x^80 / G(x)) - =
x^64 in high lane
>         eor        v0.16b, v0.16b, v7.16b        // + low bits * x^64
>
>         // Use Barrett reduction to compute the final CRC value.
>         pmull2        v1.1q, v0.2d, v3.2d        // high 64 bits * (floor=
(x^80 / G(x)) - x^64)
>         eor        v1.16b, v0.16b, v1.16b        // + high 64 bits * x^64
>         pmull2        v1.1q, v1.2d, fold_consts.2d    // quotient * (G(x)=
 - x^16) * x^48
>         eor        v0.16b, v0.16b, v1.16b        // + low 64 bits
>
> That ordering also gets rid of the unused .quad 0 (optional; on arm32
> .L16x64perm would then need to move to keep its 16-byte alignment).
>
> > +    eor        v1.16b, v0.16b, v1.16b        // + high 64-bits * x^64
> > +    pmull2        v1.1q, v1.2d, fold_consts.2d    // high 64 bits * (G=
(x) - x^16) * x^48
>
> Nits: "64-bits" =3D> "64 bits", here and in the other comments.  Also,
> "high 64 bits" in this last comment refers to the quotient in v1, not v0
> as in the preceding lines.  Saying "quotient" would be clearer.  Same
> for the arm32 version.

Have incorporated the changes in the v3 follow-up. Instead of ld1 +
ld1r and moving the constants memory layout, I've retained layout and
used ldp which should save one instruction. I've left the arm32
version as is though. In case if I should use the ld1 + ld1r instead
of ldp then do let me know.

Thanks,
Shreesh

