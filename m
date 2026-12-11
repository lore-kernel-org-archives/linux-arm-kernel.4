Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CF0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 12:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G2Foaop9;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nYQXFml+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7q7hgxmD9jGdsCTP35DYCAJqquuB2zx3f4b5Ab8+Wxg=; b=G2Foaop9mtnWS3gUjp0urrpBT4
	lGk6le3thV8MIHxT2VRJ4h0872fB54MJOlcENKiGmy0MZ2eSTg3jQELQhRyR3E1BlvhlXcuGm8Zpv
	m9H9tz9A1E9B6B3S1yYrwHuxTf+3/lJL3YIIDwi4CRhQPb0xXIAfYsKYOEv93TQ/XcK3f3IAbneg9
	Q2EBDrVw0yW9ChOYmUGJ3Y2zte1Wps0EI74ZTKHIoZg6r9DX3qXf7bUOI+lHzjjgIUdR9gVc6B7ds
	6taLKROiVCZYOwrA2JUkeiN9QM8znR1q7HOp+vu0ZhFLQ52v9EAmwc2bkYb9xZhy32kZ7/VLsr8nE
	Mk8ZSQwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc052-00000000k21-218H;
	Fri, 11 Dec 2026 12:50:32 +0000
Received: from mail-wr1-x446.google.com ([2a00:1450:4864:20::446])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc050-00000000k0j-0eSp
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 12:50:31 +0000
Received: by mail-wr1-x446.google.com with SMTP id ffacd0b85a97d-4e3359d4d4eso606065f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 04:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796993427; x=1797598227; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7q7hgxmD9jGdsCTP35DYCAJqquuB2zx3f4b5Ab8+Wxg=;
        b=nYQXFml+IfVh0gFwhT20uaT2ScARzDtXwttiUVF8H1t/CGmNb+hIieLU3ujUOQc7Ty
         T4ON+vbDvzlDBhmU7/yvf8tF1zcpYc8LTaFCiUoEO37uivGSUCLZcC1HhRI08ULJ9zkQ
         bgHDl+8d8a1/fUbKOVwXqTxD4cPrqRXptjSp9CN0s7rxBrXRsqC1zjjfVnSESnyHfTIv
         6SfepUrXrM39BAMK4FGGzZp63IKLTtIlRUqSHUhjpaPkbaV/bfdAZ91Zk5utRkR6krii
         jWxc4LROXiRXxDn278JA2/bLgq52iqJoWkHV+o9BLUkTDJrGmkV/9yl+Nl0sA2lmLUNK
         MwHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993427; x=1797598227;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7q7hgxmD9jGdsCTP35DYCAJqquuB2zx3f4b5Ab8+Wxg=;
        b=TL0vXM4fE3B/QeX16yKiETuJdXONKTtKxwJmrxsN6yfD9O110XfSPlqVAysFFl8OM0
         2spO5lrMTYaAy0SN7ZFPv3mnCkED3r872O21buNhrW48nxj8nt4fp4BRmYRwcZZW6yuz
         H7/E98xnElE3dwqcrpYuFiKNm3jX1UULxXCnWAhaRa4HvwAw6LTXOOPL3EQnH2pWgL76
         Qs8X4c/agAeWkOihPfRT1b6K9mtJ7CzRXlxPN+wOwltNcALwcAOTNx9wp/QkZXLwn5ss
         vD+qEUNYVV8CNDNe/r36YKMGq8YHrFxPVvH/gnyLT0SS9lShtedVHCT0Y1tKCKz8plwN
         tDIQ==
X-Forwarded-Encrypted: i=1; AL+hErG4rlwdbJFNIg1rzeLNa7vRrzlg0IG5GeqCii31GpOjoj6w9nKXiOcqbTNi6DmgfdhojH+SYD8qBCRjazrXGmCE@lists.infradead.org
X-Gm-Message-State: AB4q+uHzl/pB8n6bIDVfgwmI9ZeQ1YFcw48+W7qWHeJE8lVVLmz21+X4
	RNjTETsgMM3YjBomX9FS5o9bxby1m57AuawPIb6WyYwntZUazBWpdvRS5YYDizhtEHE0dxI/x7z
	9B/esAWMgoCIvH8Dr9Q==
X-Received: from wrbdn1.prod.google.com ([2002:a05:6000:c01:b0:4e4:46f8:6b70])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:adf:e012:0:20b0:4cb:c4a9:d4ba with SMTP id ffacd0b85a97d-4e339d664damr3248513f8f.2.1796993427433;
 Fri, 11 Dec 2026 04:50:27 -0800 (PST)
Date: Fri, 11 Dec 2026 12:50:26 +0000
In-Reply-To: <20261211120006.199386-1-tomo@flapping.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211120006.199386-1-tomo@flapping.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211125026.517049-1-aliceryhl@google.com>
Subject: Re: [PATCH v2] rust: core_builtins: Implement __aeabi_uldivmod() for arm
From: Alice Ryhl <aliceryhl@google.com>
To: FUJITA Tomonori <tomo@flapping.org>
Cc: Alice Ryhl <aliceryhl@google.com>, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, ardb@kernel.org, arnd@arndb.de, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, chrisi.schrefl@gmail.com, dakr@kernel.org, 
	daniel.almeida@collabora.com, gary@garyguo.net, guptarud@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux@armlinux.org.uk, 
	lossin@kernel.org, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, nathan@kernel.org, nsc@kernel.org, 
	julianbraha@gmail.com, linux-kbuild@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_045030_247136_2D5C8CBB 
X-CRM114-Status: GOOD (  20.61  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 09:00:06PM +0900, FUJITA Tomonori wrote:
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
> Fixes: ccb8ce526807 ("ARM: 9441/1: rust: Enable Rust support for ARMv7")
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Looks good to me! I checked the AAPCS register/stack handling, unwind
tables (.ARM.exidx), Thumb-2 interworking, and kCFI/mitigation
considerations (this is only called directly, so no kCFI preamble is
needed even if Rust+CFI is enabled on ARM32 in the future).

Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Alice

