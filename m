Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EEE606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 19:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jHMTHutx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGOzByQ2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MD82S1+FRuyfe5k6uZcW7ZIvveJ+CbPOBcICnpssa9I=; b=jHMTHutx5qWIcu
	52XFITI9nPJi/51f4t2Myy/yB0hPi7HeCp9qgpyMAHtS0xobOa5a4F69zwl2oKMYBU4vA6qzCE2D1
	Cyr1zHqoI8E7N5nT+775mrytNwdcqcWBMGgp5CHYh26BVlxHyj8KkJ1Uzh2Nw/7zYXSuAbY/17Ey7
	9VTyMCUc1pEx6KrE3xpTaS8v4IShs2F0pX2lYtbTPuT3fRo312ey2cJkHwQ/pQpNJ4ysF4pIv0UI5
	uCTn7ZOsNcThgTBd2G9CR5x61x/QGza6rpLWVIAN8OGlKRCFHOD3umOY9FCp/7UV3oraAG68M/n/s
	ojmrgSQ7HS91rCucRRcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpkf-0000000CbTy-2VSV;
	Wed, 02 Dec 2026 19:12:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpkc-0000000CbTU-2HHN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 19:12:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 44FE14584F
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 19:12:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26BE61F00923
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 19:12:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238742;
	bh=MD82S1+FRuyfe5k6uZcW7ZIvveJ+CbPOBcICnpssa9I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XGOzByQ2WiH8pS5JfN2LimaYtTLNer23eDcSH+4sFpC/hAR8k8BbklbieJLirbXYe
	 diHw+8J3ExxbPmsyp3qFFab/sE1+eeHOHWeJJt/BGAbOgNPgmfVmq22CR51TJGq7Zw
	 97iR1nANQxhBO3bh3eRpRx7dKjM0tjtULrCQQUKSRkk1V65SGoZQ3McsCEF1JpNDNm
	 JQEZNlx8zU7TdLU4XvROSdFXRrhz6HviLt/gzdqlWVw06pdpDdJD3G+iFJiG8ekoD/
	 6+QkyX6NzpgN2Nir3DW+aKAzbPF2PqTsnGqxbpSBs9x/oiv/trQLvT/uetPv3D5vp9
	 olKSyDYrfR+PA==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949589c1495so1205484285a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 11:12:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFLkfkWnYzMyXqHQSdWEaYcm/FoQjIL0ruPvY4WHNAn/d3qLstgCma0lKPpss9jqyl1VwJCBqT+blS277R+bvoO@lists.infradead.org
X-Gm-Message-State: APuU4Z/HA6OSRodm4vlA9izh+Xo/v6lVxYXR47jYVrc+CTtm8C2ZrVR7
	XiAQ9lVW5QnI98sNdtrLaCDsXNbUXX79NJOsD5Tm4TDcaTQY7lB8pBiFdEh5d1IwITMkvZVeJuV
	D5zAa87CDk7AGQYp5bI+6fY8fFX46Dq8=
X-Received: by 2002:a05:620a:29c5:b0:947:7857:bb7c with SMTP id
 af79cd13be357-949ba9e257emr7316034085a.33.1796238740973; Wed, 02 Dec 2026
 11:12:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
In-Reply-To: <undine-1796219381766788557-2cd50063816d16a4@undined.local>
From: Song Liu <song@kernel.org>
Date: Wed, 2 Dec 2026 11:12:09 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
X-Gm-Features: Aa3M54pI0o_OcGvkUgmuiuAITeRz_AxzB-OfeF7wAhHhaWl_Mkp97eXkiWBh-v0
Message-ID: <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, 
	frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	ojeda@kernel.org, kernel-team@meta.com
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Masami,

Thanks for your review!

On Wed, Dec 2, 2026 at 6:49=E2=80=AFAM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
[...]
>
> In my view, ftrace operates on the following assumption: it is always
> safe to call a standard `static inline` helper function from within a
> function marked `notrace` (or from within the ftrace recursion-
> protection path in code compiled for instrumentation).

Hmm.. Do we really have the protection today? For example, on x86,
__switch_to is marked with __notrace_funcgraph. But __switch_to
calls switch_to_extra, which calls __switch_to_xtra, and __switch_to_xtra
is actually traceable.  Is this a problem?

> If the `notrace` designation were removed from an inline function, that
> function - should it be generated as standalone code rather than being
> inlined - would become subject to tracing. This could trigger recursion
> within ftrace or fgraph. If this occurs before the recursion-protection
> flag is set, it could even lead to infinite recursion.
>
> In v3, there are still some problems here:
>
> - Patch 12 marks tracing_gen_ctx() and tracing_gen_ctx_flags() notrace,
>   but arch_local_save_flags() and arch_irqs_disabled_flags() that they
>   call remain plain static inline on arm, csky, loongarch, mips, and
>   parisc.
> - trace_test_and_set_recursion() reads current_thread_info() before
>   setting current->trace_recursion, yet current_thread_info() in
>   arch/microblaze/include/asm/thread_info.h is still plain static inline.
> - Patch 14 marks is_kernel_text() notrace for core_kernel_text() (called
>   by the MIPS function graph tracer), but in_gate_area_no_mm() that it
>   calls remains plain static inline.
>
> More importantly, there is a structural maintainability problem.
> It is impossible to know in advance whether a `static inline` helper
> function will actually be inlined or generated as standalone code.
> Unlike `noinstr` on x86, there is no compile-time check tool
> (such as objtool) detecting - across different architectures -
> calls from a function marked `notrace` to a function that is
> traceable.

To clarify, the motivation is not to trace functions marked with
"inline". We observed the issue when we want to livepatch a
function marked with "inline". If the function is actually inlined
by the compiler, we will livepatch the callers of it, which works
as-is. However, if the compiler decides not to inline this function,
we need extra work for the livepatch (basically apply a bunch of
s/inline/__always_inline/). This is not too difficult or too much
work. However, I still don't think "inline" means "if not inlined,
still not traceable/livepatchable".

Thanks,
Song

