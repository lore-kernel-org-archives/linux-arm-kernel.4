Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D30A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 06:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ir/8zgCT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzGo0tey
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gc9K21NLGpNHpQvg8ghxEr0IMIK29YcPJ2MyIRcSlj4=; b=Ir/8zgCTJJZMkE
	Bzrvk+1Tqeyb0wkzoWpD8bkqKSpbj67dgnf8Bh6mkD/sKL/5U9vQI8EnIyIDfGPdA6UjYd3FjHBn4
	omk/BY8e+WJwG3mcSNUMfeFQzshY56jHtIbgCEc/E4SJgU286FUlTTS7QqedzJpU+nHI5SWqIjHLJ
	i3TTiZV5u2gGvuSmYPInKaYjOkQfg2pT4J2ICl0qzAbI/t+s59Erxm0u+GaSKQ+bVJcdnMarkEuOL
	SVfY+OYN2asFdyHHygRCSxXDR8bxgGd+6nc2rQQgtYnU1r3UOLMz+jWeraee7nCRHtjst4Llun1Pn
	8ValnQY+JrzJIf81DdeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0W1-0000000DgBh-3Sng;
	Thu, 03 Dec 2026 06:42:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0W0-0000000DgBF-0rji
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 06:42:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A355A456FB
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 06:41:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88DDF1F0089F
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 06:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796280119;
	bh=Gc9K21NLGpNHpQvg8ghxEr0IMIK29YcPJ2MyIRcSlj4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AzGo0teykz4qz+AkljG7mg091pTO72xOwCqYZGW2cQohUkp5MU86DHr4jLLZnJm6f
	 tnSJsYp4s1pSQbFLysABHqqPq6wNXeT26L4uPTBoqB6ObaPyncRW1LwVf2S4NYXFYK
	 BSv/uOsF3nihZ8+j/WNpRhRiPgbXNnb7Q73zlB7jWPQ+3TPwVki8rTP79FtlLmhhUU
	 YXYJymVcT4wCHYmi2xuGyuGjIrSCT8sn7KZsZ7c2+alKkMoC34f3jujjU1wN3g9P/5
	 xw/9wt9DBVfk18c4t0BfueD13mj0CBETYvHRGNYTtsH1JSusaEWWsyBgfmJtiai1mt
	 nZI4iFkan0Bkw==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94965745d92so1363360985a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 22:41:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEdR8haFIhWa7DeLS92x7g43nmi50lm8nVY3nE/jEJv657qu7Cnx8awuHTl7T4A+faVLu1SODK/sVN3OvJvp9kJ@lists.infradead.org
X-Gm-Message-State: APuU4Z/s4ejemFceqILO9tiH6Hs8N0VMjzZERcivXF4WoutqTKXHoaNW
	xsQwZT2FhV8hSVmt9rBfJrTyZOpHPE1rB1sB1oWU2idZgtBaT51zv/PxQu3jTvpbO7pr7Wj+7qa
	nJOdZqoSq/uBJ4+MYbyOadMY9S4/c0dQ=
X-Received: by 2002:a05:620a:72c6:20b0:949:bbc8:4965 with SMTP id
 af79cd13be357-949bbc851b7mr5448041485a.60.1796280118513; Wed, 02 Dec 2026
 22:41:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
 <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com> <20261202225643.0004cfb1@pumpkin>
In-Reply-To: <20261202225643.0004cfb1@pumpkin>
From: Song Liu <song@kernel.org>
Date: Wed, 2 Dec 2026 22:41:45 -0800
X-Gmail-Original-Message-ID: <CAPhsuW4xRuQBwV6vJB3NJ9j16nkzzAQUhCc_YPVWF9GGgmD=VQ@mail.gmail.com>
X-Gm-Features: Aa3M54qw8-Bp7v8ylApu1SOGFbXPrqcjRkX3pylXqS_2-pWG_dmnqxr70LRv-Jo
Message-ID: <CAPhsuW4xRuQBwV6vJB3NJ9j16nkzzAQUhCc_YPVWF9GGgmD=VQ@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: David Laight <david.laight.linux@gmail.com>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
	bpf@vger.kernel.org, rostedt@goodmis.org, mark.rutland@arm.com, 
	peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, 
	paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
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

Hi David,

On Wed, Dec 2, 2026 at 3:56=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 2 Dec 2026 11:12:09 -0800
> Song Liu <song@kernel.org> wrote:
[...]
> > To clarify, the motivation is not to trace functions marked with
> > "inline". We observed the issue when we want to livepatch a
> > function marked with "inline". If the function is actually inlined
> > by the compiler, we will livepatch the callers of it, which works
> > as-is. However, if the compiler decides not to inline this function,
> > we need extra work for the livepatch (basically apply a bunch of
> > s/inline/__always_inline/). This is not too difficult or too much
> > work. However, I still don't think "inline" means "if not inlined,
> > still not traceable/livepatchable".
>
> Well, the compiler can inline some (but not all) calls to a static
> function and also inline calls to a non-static function.
> So unless you force everything either noinline or always_inline
> you'll always get multiple copies.
> Not to mention the 'constprop' alternatives it can generate when one
> argument is constant.

Yes, it is possible that a function can be inlined at some call sites,
but not at other callsites. This is very confusing for tracing. But
this is not an issue for livepatch at all. The binary diff algorithm,
used by kpatch-build and klp-build, can easily figure out which
functions need patching. For example, we have func_a called by
func_b and func_c, and it is inlined in func_b, but not in func_c.
When we livepatch func_a, the algorithm knows we need to
patch both func_a and func_b.

With current code, if func_a is NOT marked as "inline", this
livepatch works fine.  However, if func_a is marked as "inline",
the not inlined version func_a is not ftraceable, and thus not
livepatch-able. This is the issue we want to address in this set.

IOW, with current code, the following livepatch works:

static int func_a() { ... } /* we livepatch func_a */
int func_b() { func_a(); } /* inlined by compiler */
int func_c() { func_a(); } /* NOT inlined by compiler */

But the following livepatch does NOT work:

static int inline func_a() { ... } /* we livepatch func_a */
int func_b() { func_a(); } /* inlined by compiler */
int func_c() { func_a(); } /* NOT inlined by compiler */

The compiler makes the same inlining decisions for both
cases, but the "inline" annotation makes out of line func_a
not livepatch-able, because "inline" includes "notrace" at
the moment.

Does this make sense?

Thanks,
Song

