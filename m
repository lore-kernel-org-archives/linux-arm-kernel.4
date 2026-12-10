Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5724606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OIrEJ2a8;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=jz2CQU1U;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bAjVWoep
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dDB/YL9RPSW04SAd+CRoTdK4ssDmUQY007LjT5hcy3U=; b=OIrEJ2a80M/X6+
	EEXsUS7Q6/QJV27qPLQu+5x3FXzpuJm07kCzT4iDzx32QOkCl8e8KpeAjPnNHRmCvfV3nXWm8x3es
	IdBOS67uzlUjMrppuc0yfbV9wt51JywQLBktHwJ2UQNMc3OkNV0A7QW0CANRX+/s5igQLS4CYFIth
	00pGsBEAL7/tZpRyfH3PkQxDvQhSSXSH407iDkiZkb24Or4gf1zwCf/I/GwWte8CzCf8Hc1yayOf+
	7sECRpVIrx45E4IipzUOmp+cnSdBGKjem0YBdxBYDX0+TAEuLzGReRYU9UKFJ81wdRLMmin6BdiIF
	B6CIvWnBqp7mQK6Muhzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdDz-0000000Eyyp-3XEf;
	Thu, 10 Dec 2026 12:26:15 +0000
Received: from fout-b8-smtp.messagingengine.com ([202.12.124.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdDu-0000000EyyK-2RO2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:26:13 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id B64161D000C6
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:26:08 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 07:26:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796905558;
	 x=1796991958; bh=dDB/YL9RPSW04SAd+CRoTdK4ssDmUQY007LjT5hcy3U=; b=
	jz2CQU1U7CY5ItotxURUQgHI2U9sqigthNkxsToLnteCeRXNf+ko+oFN4tGT+tN+
	ROkr2ZGovdtTNrIPwvXe5zWNfN3LZM1PzahGvcCKuAQKGV0UIRLMxrXzvLX5a0Qq
	LcuJ1Hi7A9+zBzYdXzw/iQDRUxOMBtdXzRwhyr7rTEJH5ihabamBKZEpQBMivYyW
	Nsb0QwpJM2wsx6vcIuoFdEV6w1n2/K6W19osCYDCOlwDUsEi4+iOUvDX8E3kbTvr
	HaGunjEYBmb0IHSMCu6JNkEdyGHDIjbh8y8tX0CBmwX63pr2WG4vtifLYDyGQyqL
	pa2hY3+wINtXBBN9fj3XzQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796905558; x=
	1796991958; bh=dDB/YL9RPSW04SAd+CRoTdK4ssDmUQY007LjT5hcy3U=; b=b
	AjVWoepkFco3I6TEuVdNe+I8Ye0Dfp3Z0sTM5UtEy+w5Kvhlctnny7ARGnGc2Z8J
	SW+6ADGvExb3KHAglEq/KFGQstW1yxq59LAQ7H/Y+EcQYMiEBWDGSqPPpoNr3Zvp
	o6h3clA8UrcHXhv3Ujxv84dI5PW42p5UqDg5onaYjZZPiO8IbpFFJSBQqrA9C2H1
	vcJxXS6+eYlT4NQ9UQ4zin6GCYKqsBPdKHWxC12EALCUwgo9RqUnUOm6ml/qx8a/
	WjnGIyOpfzx+bI+Ilu5aNGkM8oldGjxcHtS1htul3Iptz07NJEdaNKEvyiK0NUsT
	hJImAVjHsTfcN2fjjoNyw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796905558; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:nOk+EObefR67gH7C/tG3sbdnTyg6w7DNIFoz8/AIExweuUn
	iO45a173Ss7R4Nvb9VI/4POgWpYAA1eO3o7NicRvA+86h9fOpscc3NSQo+vAFawB
	alH1875HQFoDX5iIu4eUPUmjlagUzQKpjo/PRIYcbKTTxPgEWPvjlEbVZMo7Wy+5
	Ot7eMUT48z7nLFCqUFL0fycmuVSO7Zpb1HwxRBQ35AfC8GRo65AUGRCK05ZvljnN
	X0MZmii+a7Mud2Ot2tIt9UvJ6yJJgnJ6fX0kzlb3/P8MUn5qG+zAXslg9wtX08+k
	z6Axq/DBu0p+AQd92iwgEwsZQA5HbY4lg16gumQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kdQMf/meA7zN63bQQJYSLagV42I0/pCpnOUNfZdU63I=:Hta5HgZ5vHOai20x0s2OVdMNsZhaCXEgvZlz0fMxS9Q=;
X-ME-Sender: <xms:T5oaa01yczOxTGxo5SkKG5brwPPTKnNITUlHqHDRLN_Nsa0FE-w4sw>
    <xme:T5oaa56sY6E_4I3AeA3kKnryDJuMlUg7NAKkALBEDUGtLeppVdvmc43PJ5iEdLec0
    8T6vrpn2Ep_kuKWbngomOvoXemsPiS_V70NxbZJNJG0t8UXsdYhtQiK>
X-ME-Proxy-Cause: dmFkZTG0QdEiEDO6e72yU0IwueIq7Q9NG3/yk3kxRWXPFzM/A1+TDIPWQu+sYaBww3u7G6
    zePxaLdzgtVIKKg4h7rMUgCeBmjOzRNL0WTIJeSL9dj4iBi10VNtF7UcWbpEocvxyfkdzt
    TRy6NMVfNQWthneRRsydxSIgYhXsPm2D85yoLtbXIsrkOGXp+cVD0Rg2tFHEFXHf0xEbHm
    0WbXMx1h7nLE2FVWpiCkHBcgMofSJNOYrdhf94AYj2vtnjOOVz+VcPYPPidiByx8E+maQq
    fed0y12vDR4Vcm3mKdrZ4S1+WgpdN33WqHWvvx3YHmlUq9E+7qGhWEk+HYfbsjlKiZB/gO
    Uf6WGK0fozd6+p9P1BCyPlM4GM1pvM/uc/UpGaIdMGZyzG2worGjBVbMJb+WCq563GbWmK
    NUE3V+qjziOzAFZq/suCwI9E4L+xmGVMvPbzxOk5WwDUaQ1uNwCCJ3slo5O9kZgB4aZpeE
    d387TL+/s2CSW8sNWUQyAH7nDmtjG6q7oxHvRx6gYnTL5g4t/yhz73CxXsyZAGAEHqCVEg
    7yEDEicWQsuBISTziOUhQD7eF7+CKgI3zG2BSuzIul0n3XqAZ5EJdpqZ9B5FXbsFMEcjAX
    DfzCO1n5Kb6d2/cge1V5uALrj+odQrv8wLoe7130/G83Xu3ovJCxe4XY9uZA
X-ME-Proxy: <xmx:UpoaaxPo1zMaHdPfxyvNm_P4TG3ZilBnUdnGe5NQeCWoksxGyqh6jQ>
    <xmx:Upoaa0WWAUNlyGbBIFc8w5fyss7WXW8hUGlgxV0StOgN2ho1BdK5cg>
    <xmx:UpoaaxYHBdEE5MA01VgflH2vmx0Kn9LfAxrBTL8B3yFA5eo9fHn1Bw>
    <xmx:Upoaa5t5m73hl7K56S0Q32a2bccuVH5DTC70UkBo9GY0U_EzINKjJg>
    <xmx:Vpoaa42QDnXC80POFPg_Iz5faqhyxKFXOKtzeke8d4XblR8mYeHaRlZ1>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 2744032A009C; Thu, 10 Dec 2026 07:25:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Ae-ht1vVzZUV
Date: Thu, 10 Dec 2026 13:25:30 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "FUJITA Tomonori" <tomo@flapping.org>, "Miguel Ojeda" <ojeda@kernel.org>
Cc: "Andreas Hindborg" <a.hindborg@kernel.org>, acourbot@nvidia.com,
 "Alice Ryhl" <aliceryhl@google.com>, "Ard Biesheuvel" <ardb@kernel.org>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 "Boqun Feng" <boqun@kernel.org>,
 "Christian Schrefl" <chrisi.schrefl@gmail.com>,
 "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>,
 "Gary Guo" <gary@garyguo.net>, "Rudraksha Gupta" <guptarud@gmail.com>,
 linux-arm-kernel@lists.infradead.org, "Russell King" <linux@armlinux.org.uk>,
 "Benno Lossin" <lossin@kernel.org>, "Tamir Duberstein" <tamird@kernel.org>,
 "Trevor Gross" <tmgross@umich.edu>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 rust-for-linux@vger.kernel.org, "FUJITA Tomonori" <fujita.tomonori@gmail.com>
Message-Id: <d43072cb-f9ef-4960-a351-cee7fabcdbf3@app.fastmail.com>
In-Reply-To: <20261210115726.68522-1-tomo@flapping.org>
References: <20261210115726.68522-1-tomo@flapping.org>
Subject: Re: [PATCH v1] rust: core_builtins: Implement __aeabi_uldivmod() for arm
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_042611_492041_C62FB537 
X-CRM114-Status: GOOD (  25.26  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026, at 12:57, FUJITA Tomonori wrote:
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> On 32-bit ARM, core calls __aeabi_uldivmod() for u64 division, for
> example to format integers. The kernel does not provide it, so the
> calls from core are redirected to __rust__aeabi_uldivmod(), a stub that
> panics. As a result, printing a u64 value of 1000 or more, such as
> pr_info!("{}", 1000u64), crashes the kernel:
>
>   rust_kernel: panicked at rust/core_builtins.rs:92:1:
>   __aeabi_uldivmod called: `u64` division/modulo should not be used
>   ------------[ cut here ]------------
>   kernel BUG at rust/helpers/bug.c:7!
>   Internal error: Oops - BUG: 0 [#1] SMP ARM
>
> Implement __rust__aeabi_uldivmod() with div64_u64_rem(). Only calls
> from core are redirected, so u64 division in kernel code still fails to
> link, as in C. The ARM run-time ABI returns the quotient in {r0, r1}
> and the remainder in {r2, r3}. A normal Rust function cannot return
> values this way, so the function is written in assembly.

Makes sense, the panic does seem like a bad idea.

What about the other functions that are listed the same way
for f32/f64/i128/u128 types, won't those still have the same
problem? While we generally discourage using those in the
kernel, there are some instances in C code, and they may be passed
into printk().

> Add a KUnit test that formats u64 values on ARM.
>
> PPC32 has the same problem with __udivdi3() when the kernel is built
> with CONFIG_CC_OPTIMIZE_FOR_SIZE. It is not fixed here.

I would expect the problem to be the same for any 32-bit target
and any optimization level, not just arm32 and ppc32.

> diff --git a/rust/kernel/fmt.rs b/rust/kernel/fmt.rs
> index 29582b053ab1..a63c5689975c 100644
> --- a/rust/kernel/fmt.rs
> +++ b/rust/kernel/fmt.rs
> @@ -295,4 +295,15 @@ fn test_ptr_formatting() -> 
> core::result::Result<(), crate::error::Error> {
> 
>          Ok(())
>      }
> +
> +    // On 32-bit ARM, `core` formats `u64` with `__aeabi_uldivmod()`, which is
> +    // implemented in `rust/core_builtins.rs`.
> +    #[cfg(CONFIG_ARM)]
> +    #[test]
> +    fn test_u64_formatting() -> core::result::Result<(), crate::error::Error> {
> +        let cstr = CString::try_from_fmt(fmt!("{}", u64::MAX))?;
> +        assert_eq!(cstr.to_str()?, "18446744073709551615");
> +
> +        Ok(())
> +    }
>  }

How about making this one !CONFIG_64BIT instead of CONFIG_ARM?

    Arnd

