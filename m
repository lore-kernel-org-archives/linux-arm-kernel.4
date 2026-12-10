Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D701606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PW6ra1CV;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=fSqglE1b;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BNqvvgGN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Mime-Version:References:In-Reply-To:From:Subject:Cc:To:
	Message-Id:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sWk9+ybZPJXok5oPaT7RDfvhXXvEQ4FSFSUEty9Qmpg=; b=PW6ra1CVe5XUdIgol1wiTgi0rP
	sePxI4rnxHE/Ogh29f7qX5xmt1+2zgaVU3R7fvh+ESdhO4ln5/MSbJg25z5Bf2uy3AeN31krQLi2y
	Ny9EF6MZLYVltPJfqtiedWatFnxjO/y3Uxs5ohH710vMBGNM5TlH++nRqZ2nmbQTagMN1k0lelU3Q
	M+7I/0eGI+lnO4qiNeuDRJF3P+ssK7ldqc1Y0JP7y5ikeAF4dTpPKWLiFh95CUowdaOg155epZsZs
	Liih6JXKXBPZ2XuFWlZfXaZRF/aYc3wRY7JYUjG7lTy4Zzl6O4+HSpeJjrMQcpjahhHtxH0ylodzL
	boKjSoZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdr4-0000000FAMs-0Ce0;
	Thu, 10 Dec 2026 13:06:38 +0000
Received: from fhigh-b4-smtp.messagingengine.com ([202.12.124.155])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdqw-0000000FAL6-3F7W
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:06:37 +0000
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id E61017A0385
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:06:28 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Thu, 10 Dec 2026 08:06:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796907986;
	 x=1796994386; bh=sWk9+ybZPJXok5oPaT7RDfvhXXvEQ4FSFSUEty9Qmpg=; b=
	fSqglE1bKy+iQj+h3dCjOz2jAiEzSb9oZatxeVnXKU2o85DuFCMKlEhVhoPWz/vt
	01Sy3HP5Bof7apxhV07sDULbZvzL6XArLh6SDZjbPDGHQNfduY7ng5ZwZp9STMqV
	iril+n+9y83yN23DHM8yE7ctQJEPUxRrUKaoAVCVlY5LChMY+OCd90WsP3e905oT
	XUazJayp1nkYHher8jEpjesEYf6foHwm3EXHoL3FzJhRJHsG+bjXBpJHRKIKA+Q5
	Qggf7/328oRP2U+chHo00vSyKAZ3NFOLpsyAdf9Fsgk2ryzmkfGbMXOPnYsiav98
	r28Ts1wdkB/otb5CC4pnJA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796907986; x=
	1796994386; bh=sWk9+ybZPJXok5oPaT7RDfvhXXvEQ4FSFSUEty9Qmpg=; b=B
	NqvvgGN8/ulmHI+cs3CfFHLl0+tpDv0i+dP/ds+nLlBJX3owBFnim/fDe3sOG0tc
	Fj5sdpc4AqGag7j2uiKP+mFVCnaq2VvaGKQH+x5lCXTGbMV0fr7G5Q1eWCn0nbPB
	qNzejK6iOs7mw8YEz4wGC6rj+ck0H6bjdxFjQpM/GQmktfbpGtc1OXV7cxXKnU4B
	8tVW6gH+fk4jGpnRZ0O1QstSSC03SPeTr7EPMSFzWP830NFVfxRsepUhqKRYceLf
	apKcD+9yTOQLp21iQWMIuALf1yP1O+lMmHxHmPjKvP6HydO5MCj0inEchI/Y9qHM
	kq8vKp0OQO2oYenHtcW6Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796907986; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm2:rsa-sha256:nuyT60zg6Lro46RmhsPz3tUxT/oAh30A2ywBZ+jRGEWJCQL
	pMRbyAlc65jn1ezL9S3PKDJ5iRgr3a8yTd4gf/J1Hs8x4hml3Z2knmgBkd/V/V1C
	Aq9CxGWAHIeq8f2qF8Np5ocrHQzf7hvlw1E9hCMAaMWIpNwKxfBAXMo6+MnpREaq
	G1s1zf696oYvdKxq2sIO+srf8cBZlr4WdXvnGsZu0yhsmB1cmxQdSp8k62h8rYgI
	BV1sBzXunMf5vyfLX+wlLaHmflP444R8/ov9RcekvqzB4JCfdPHRklKhtcfEk0FH
	HM31j+0zEABm4BO1DE9OGuoLzrWOqbVTmUkD+Yg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:O/9lkbiXjmI1eoAvaRr/RrQdgiQ2RHJzl5EcvuCvQGE=:nEATXme+YtKDQf7HnlL7ubysCKeYCXHzs42o1+P0u9I=;
X-ME-Sender: <xms:0qMaa_cbSwoHGqawxEwNoUp6GZZ5n0GzGkyqu36OIE0NJQzkgkX-jQ>
    <xme:0qMaa_t5ioGLZCKNptAI0ubfg0L-spcaPmpqOj9lir3WuLCwodEJRb1jhvQ5nqDE1
    4xp3C1jTcTgUXPEQX-Zfq69KzXnEH53W-1hyAg9UFg894KjSR0Nd14u>
X-ME-Received: <xmr:0qMaa1cPF_WBRvoSrkhL_7ZzSqAMbN7ISqMOBNuPXsAn5t0ygBYRjISv7UiJrvbIcE5Qdl2a8rPsVemCD1k8dRWw>
X-ME-Proxy-Cause: dmFkZTFnrwTwA29YKarL9EVIZUp2Vp/WzvHzKqqo/cqfxrEcdmZNSIkRonVAOU9O3dkqOz
    hdCmVgeKjBF4ddtS78N03M0MnSCQhi2I+FQXhkGJjq2kh4IuPzTgEj3Q/w5Hvo7lFopOvB
    TK+hXASZXBJDsuBIcRSuSCeYA79jKcQp4ThDGUUN6BZgQWs/1psUf/VwWLgjEGYg1KsOfl
    hRB3sjHe/LX5HL+1Hkf9eEoRMj01Ye2eG+i9qDXg7iIG4HTj49Wc789d40z3z2/yqN2Mrh
    5qccj5CJkRCioPQGNMVfcdvftfl6UDJguL0OagMVXcol1+w4jx6VodKZZHWbYEj9iUy6Be
    P2EbXqkMmZZsHIeNuqrQ+qTKI8IwdZExUelJOkHCAARQaK1ii413KVoQflqyaC+dj/Wx1Y
    vECsoG7sAelLCPOCr7hT/S3eW0A/fAEVBPxVwIvNo/rg4zlL+xTjsADyt3wNj9KCEr2Vi1
    llKZRpG4cGvecsR/ceeKqYcoLP5s0PX0fErOogpjfQdySESy6NpIRIFaxE/qTb/RBe7o8l
    F9XJoKuYyW/FgVM4/xEqc+/7HgnLKP055KcDIJKznqd7Ar5wO2VLni1p9/ng+pMbePshtX
    atb7MwLu8TpfVHrNM3Rx4qGXtuiYP18BtiMgB9GegJySDv89i8uJIPiqsgFA
X-ME-Proxy: <xmx:0qMaazp5OsRrMs0DMQxIuGsiIvRbct-m_PnaRTHCMtt1Pa3qpUzagQ>
    <xmx:0qMaaz_9BfjOZi49OGQDuUNd3ojAMnVPaqtw_sWd7bBZfTXtgIIY4w>
    <xmx:0qMaa87EXyp5Qhenvnx1FFswhqSk0_HlxtTi1CR3cw4GvOToinScHA>
    <xmx:0qMaa1hYNx-tp4EvqcrT1s2k1Vxf5K6yLSp3RkJyKZNqsQdcGUlWMg>
    <xmx:0qMaayZXuFp2pybq7_gX2AzmObcLa3O3M-EeLsMFOcxMOeglRg0mkZWu>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 08:06:21 -0500 (EST)
Date: Thu, 10 Dec 2026 22:06:18 +0900 (JST)
Message-Id: <20261210.220618.1920756906143909074.tomo@flapping.org>
To: gary@garyguo.net
Cc: tomo@flapping.org, ojeda@kernel.org, a.hindborg@kernel.org,
 acourbot@nvidia.com, aliceryhl@google.com, ardb@kernel.org, arnd@arndb.de,
 bjorn3_gh@protonmail.com, boqun@kernel.org, chrisi.schrefl@gmail.com,
 dakr@kernel.org, daniel.almeida@collabora.com, guptarud@gmail.com,
 linux-arm-kernel@lists.infradead.org, linux@armlinux.org.uk,
 lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu,
 work@onurozkan.dev, rust-for-linux@vger.kernel.org,
 fujita.tomonori@gmail.com
Subject: Re: [PATCH v1] rust: core_builtins: Implement __aeabi_uldivmod()
 for arm
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <DNH1QHQ00UKC.1O0I3H55CY059@garyguo.net>
References: <20261210115726.68522-1-tomo@flapping.org>
	<DNH1QHQ00UKC.1O0I3H55CY059@garyguo.net>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050631_109701_06D81522 
X-CRM114-Status: GOOD (  14.53  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 12:20:10 +0000
"Gary Guo" <gary@garyguo.net> wrote:

>> +core::arch::global_asm!(
>> +    ".pushsection .text",
>> +    ".globl __rust__aeabi_uldivmod",
>> +    ".type __rust__aeabi_uldivmod,%function",
>> +    "__rust__aeabi_uldivmod:",
>> +    ".fnstart",
>> +    ".save {{r4, lr}}",
>> +    "push {{r4, lr}}",
>> +    ".pad #16",
>> +    // div64_u64_rem() takes the pointer to the remainder as the third
>> +    // argument. r0-r3 hold the two u64 arguments, so it is passed on the
>> +    // stack at [sp]. The remainder is stored at [sp, #8].
>> +    "sub sp, sp, #16",
>> +    "add r4, sp, #8",
>> +    "str r4, [sp]",
>> +    "bl div64_u64_rem",
>> +    "ldr r2, [sp, #8]",
>> +    "ldr r3, [sp, #12]",
>> +    "add sp, sp, #16",
>> +    "pop {{r4, pc}}",
>> +    ".fnend",
>> +    ".size __rust__aeabi_uldivmod, . - __rust__aeabi_uldivmod",
>> +    ".popsection",
>> +);
> 
> Let's use naked_asm instead of open-coding naked function definitions.

The attribute changed when naked functions were stabilized in 1.88:
`#[naked]` before 1.88 and `#[unsafe(naked)]` since then. The minimum
version is 1.85, so we need a Kconfig symbol and `cfg_attr` for the two
versions. If that is fine, I'll use a naked function in v2.

> The inline assembly itself looks good to me. `bl div64_u64_rem` could in theory
> be `bl {div_fn}` with `, div_fn = sym bindings::div64_u64_rem`, although it
> probably doesn't matter because that function is in a different codegen unit so
> LLVM doesn't need to be able to see the dependency, but it is good to have
> anyway.

Sounds good. core_builtins does not depend on the bindings crate, so
I'll declare div64_u64_rem() in an extern block and use `sym` in v2.

