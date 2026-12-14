Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B381B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mCwi3Xqg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDqSacds
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Re2rE8qSSrg74hyNCftw+9XiXldOBIhRIDRpO6Q87x4=; b=mCwi3Xqg5T25Lh
	DC89gSIPpynIqtDOT5bhsM3N9zZCPZU+CHYqAqT38M20Q26PSs0blLxLoPz6bbslcT4S0CwFFW2m0
	iNKG+YR6wcOCPkZnQg9zFXb/hKJSy7pbCsOdkQQVxN+4UQ7j5do1gwAentPerdXqGxI6AURgdGP69
	sCcgcUKSKmaZ4g6YYjHBNmcCG8XPcz//b2FsFqdH1GU969N1aAVrnE6mIZKHzEC8DRQFfTT7EFzSb
	aLio2BW2LqgI9r3jBU3ZezNAMrqL+Ytu1y+f6A8n4hraQrwXSBXzzw+ZYWUD9LCyMbBS2oqLSDRbw
	WMM/vnaDNPLA8GQkpliQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd622-00000007f6U-2b4t;
	Mon, 14 Dec 2026 13:23:58 +0000
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd61z-00000007f4q-2yo2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:23:57 +0000
Received: by mail-lj1-x234.google.com with SMTP id 38308e7fff4ca-3b025eca586so2886241fa.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 05:23:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797254633; cv=none;
        d=google.com; s=arc-20260327;
        b=gYUeL208D/wdbT1VIeecaYcycjVnb4ZYqUulfd3s9LZpcYyuIR1QcoEtc/0rSsnKA3
         nzG02vtQmmk7X6395pltppsSKHHx/ycoCG6Q3SY1dgXoeshxfv+LVCYouq2cggfNHRJo
         4Wu4+XVSVp3ee22u1wnjUk8Phv6ztFS3u1oPWWKloYx6udqhfGn86fvfmJfqpCbG2Rgo
         WoLifl6T7z1yFC5jjPBKmZ2kJex/Uh4b50FdELV8h+3hp25BquWbe/tvvBUktckRxSVN
         Y8OncJ39O5HlPsQ7LsmTOxLb8bLYTHc+VnPXwBza1O3e99I5Q0+nDvw1oBFhbiTAnqMF
         koMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Re2rE8qSSrg74hyNCftw+9XiXldOBIhRIDRpO6Q87x4=;
        fh=8Mo/FPl0DCaAW0hHMSPmbcKhrVMMlfujiQRBCyXe3Bw=;
        b=hIERw8aUJCGZOVyT++40EExmEmjq4lDPhJmJm4dh0q6DluD2JijSpkHqu5fhQkZwmP
         FUO5Or4IdB0k+qA1YMj+RQXFQdbAownBSC9ZReawuvoFXUGBb4KI7mUlyVZi3X2x2dQK
         794GhX+0rzqqn2DaiDAcNVV6qtbhOJV0SJvhYK4JonBQGugOp+fytvASP6p6IC8xkunQ
         ik4RdZaUtdlzxoPqi5Ij1P+ccy4VAMRYzYdwuXKBEI/hUJU3OyXa087JyDcqgXDojdl9
         KMCr1i9S5XlXAiH2L9bxQPT6eGea+Ov5HTWkyhHwTlKreoQ1HBtUo24141KCiFQw3J7P
         F0yA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797254633; x=1797859433; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Re2rE8qSSrg74hyNCftw+9XiXldOBIhRIDRpO6Q87x4=;
        b=DDqSacdsX4GHoQkqUb99D44CrkZqOa5MOqaSq7PGP2xEtPqwQOqVLHqr1cGM6hABf6
         kEu8Vmfb4fynYdQyKFA4L37ZolBtBHDB9hGXfIjSxXytWu9IRpR/LgFT874w1QRVLtFb
         5d+rssSyiGAyScxk63CS0N9zq2AAC0viw11y8fhQ283hLiPyYJU+EjvP4TosuXCVQtK9
         IwDkTyBwcbeDWCkZfruJm2NGglucGkzNnERzDDSvA1uxbuYnu701059uxdpSxS0owLcD
         wsnBSrnxza7wgXDQwOfO1hYhvuUwKFPxSnabb+HiVnZCKW0G1PxjunbNz8QtwkQK9XJV
         oLIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254633; x=1797859433;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Re2rE8qSSrg74hyNCftw+9XiXldOBIhRIDRpO6Q87x4=;
        b=nkoGW0VZU6M9x0EPm+2oAGwA7YLY3FztkbHt/vVkxu3sxsRRg+uB3vUBDK7cvrhxKa
         d20oKMW94tsgZR32gBgl8SuPvH0YylefoGexB3ZEO4Rcdls90XhoySn1xUpQWNblSKWz
         H980y5QlJUsGr1zHHC7MTif1f6OTnspjoMQUFHYvjcO/iK1oar+6o4z+j066n6IbaDXX
         D6TpWEjp94wrdNq7KK0CuihG/W1kryBdQYeOizz/f0zUVCewGNzCZQWAFvys/gBT8GH4
         R6YTPPGgsFzpl6zGhtRzK7jFzTcPS3bLEKTsFdCKu3qNax6IbpJZNqhKdWWAS5KZ8YtT
         ICGg==
X-Forwarded-Encrypted: i=1; AL+hErGkJPqPeoi/BbwwkQicc5ez7EkdhLBLMdrqvOSiET8cPMfbcWNJ2tsc1YQ/vgAVC5aadcMyly/x6yhpjc+5iENT@lists.infradead.org
X-Gm-Message-State: AB4q+uGmM81xkcPqoOJ3OoD2Ywv31ZSOVKlU3GPJDX6zu0Gt+j0brVex
	93Gc6oGh6Ep5/fs2mdX7WJwCQMfQ/Y2ZAwScgJsHL/fZWxj5fq+kK4Vw2iHQRLPmEfVQUBQZNnV
	o2JWARGcWHZobtf6sQ3Ra30hE/+jq2YY=
X-Gm-Gg: AZFdTZcgSIpfub+zMjSzuKSKFZHowecl01PilKVXvoy7HThCsWiusEaSAlc431YhuvP
	Ee44jAsdMbbMxsJGhsfhrnj7fqrFaAZySe4xLCPI1QGQNraYLSCxsU56sTnDYTSVr107SiA5qP8
	IfNWoCf5KtJj8lX/fyMUUSLw9IJIFD1lQvdI7Qi45DMIVRFUQqZ6Qmvk1MgolD2n+U6x21sz1uF
	DP/v+4XLQ4l7owqEapluySq8PsQo/a8ftakk7GZP45Ll1lZumbkeRu/4e4fl/zuBzeYo0VVAnKY
	EqjU08YQeYMpl5AKYQHXLIArfnFy04h8Qzin8lG6/3JWKh0fktjjRAGewamSZ0Lpu0MP91Vj2Xj
	HQ9t8fvE8rjd2XJcjkEYPup6KC3c0WR64/61nUspZKQCbxGE5ItHyi0JH507ZEUbl2CA87zG4Qu
	45A3+M3uKiq5mbXGYEOp2E2Qhc1oG7AFfpMM7fR6CGS46sTObfGDtcE4g8ycLqwcLvo4kSRe6P8
	x/ld4d/zmYjVS8gwTjNqnX9FZ2dxWbBmI0DL0bZUQ3EuKACcTGUgFGI2WW/sC545SZ18SrNh1QK
	LgIV44fZaRPGEA5z
X-Received: by 2002:a05:6512:2528:b0:5c3:a201:eff4 with SMTP id
 2adb3069b0e04-5c50df0e8cbmr2430922e87.6.1797254633100; Mon, 14 Dec 2026
 05:23:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214021223.716905-1-tomo@flapping.org>
In-Reply-To: <20261214021223.716905-1-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 14:23:41 +0100
X-Gm-Features: Aa3M54ro1Oz1FxQBmShOCcuOf7BRyj2Q1Ricnys_TmO4jJWtn0GP9dJl3Xt4MDM
Message-ID: <CANiq72kK9jwN1CO9He08znuXbSPJcK7h5G4RM9=Y9wijcBF0AA@mail.gmail.com>
Subject: Re: [PATCH v4] rust: core_builtins: Implement __aeabi_uldivmod() for arm
To: FUJITA Tomonori <tomo@flapping.org>, Russell King <linux@armlinux.org.uk>, 
	Ard Biesheuvel <ardb@kernel.org>, Christian Schrefl <chrisi.schrefl@gmail.com>
Cc: ojeda@kernel.org, a.hindborg@kernel.org, acourbot@nvidia.com, 
	aliceryhl@google.com, arnd@arndb.de, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com, 
	gary@garyguo.net, guptarud@gmail.com, julianbraha@gmail.com, 
	lossin@kernel.org, nathan@kernel.org, nsc@kernel.org, tamird@kernel.org, 
	tmgross@umich.edu, work@onurozkan.dev, linux-kbuild@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>, 
	Linux ARM <linux-arm-kernel@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_052355_790863_0FAF8100 
X-CRM114-Status: GOOD (  23.16  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 3:12=E2=80=AFAM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> On 32-bit ARM, core calls __aeabi_uldivmod() for u64 division, for
> example to format integers. The kernel does not provide it, so the
> calls from core are redirected to __rust__aeabi_uldivmod(), a stub
> that panics. As a result, printing a u64 value of 1000 or more, such
> as pr_info!("{}", 1000u64), crashes the kernel:
>
>   rust_kernel: panicked at rust/core_builtins.rs:92:1:
>   __aeabi_uldivmod called: `u64` division/modulo should not be used
>   ------------[ cut here ]------------
>   kernel BUG at rust/helpers/bug.c:7!
>   Internal error: Oops - BUG: 0 [#1] SMP ARM
>
> Implement __rust__aeabi_uldivmod() with div64_u64_rem(). Only calls
> from core are redirected, so u64 division in kernel code still fails
> to link, as in C. The ARM run-time ABI returns the quotient in {r0, r1}
> and the remainder in {r2, r3}. A normal Rust function cannot return
> values this way, so the function is a naked function written in
> assembly.
>
> Naked functions were stabilized in Rust 1.88, and the attribute changed
> from #[naked] to #[unsafe(naked)] at that time. The minimum Rust
> version is 1.85, so add CONFIG_RUSTC_HAS_UNSAFE_NAKED to select the
> attribute.
>
> Add two KUnit tests on ARM. One formats a u64 value. The other calls
> __rust__aeabi_uldivmod() directly and checks the quotient, the
> remainder and that r4 is restored. The assembly has no branches, so two
> cases are enough. In the two cases, the high and the low halves of each
> register pair are all non-zero at least once.
>
> Any 32-bit architecture has the same problem. Besides ARM, the only
> 32-bit architecture that supports Rust is PPC32, where core calls
> __udivdi3(). It is not fixed here.
>
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Acked-by: Arnd Bergmann <arnd@arndb.de>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Fixes: ccb8ce526807 ("ARM: 9441/1: rust: Enable Rust support for ARMv7")
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Applied to `rust-next` -- thanks everyone!

I have added Cc: stable since we would normally backport a thing like
this, but it doesn't apply cleanly of course, and I am not sure how
many "real users" we have for arm32 in LTS -- up to the arch
maintainers and interested parties (Russell, Ard, Christian...)
whether they would want such a backport.

By the way, with recent Rust versions (e.g. 1.100.1),
`test_u64_formatting` passes even with the old panicking way. `{:.3e}`
seems to work.

Cheers,
Miguel

