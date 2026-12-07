Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A05606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JFvyOtcE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g09wD2dr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cFyZ7tahYf9EiwJb8eKt4atd7ZyZbruIbTnuk9Z2ONA=; b=JFvyOtcEBXde4C
	6tGdjigt6p1Cg+E2IWit32D3R+r/WuKIS5/Y4Jzp2+AzhtZ5mULgECOJOrdcZPuwMc1R4vmWfXPo5
	gycRsJ8OpIzgBjrt96jy5GT3zUVJQaBs559mR40JWPoXPAd9+YNF0zMjxGDKWThFrqMeOuRllTruo
	zuYsqMaKzuw7KzYPfBSJyp6luwyjeSojqNlNl73N2YF2Devk0GEtji0yJw+pBBMFPvRmOe2fYNJwx
	mH9LivAh+kqbz5DTvGc0JTOuIo8HljHrInIJJWfhCyb/2p6ORgnPaTd2ps40roLFcDGsiT9cFiuW8
	94Rf9woKkjEjo7u+0zYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadkK-00000006wd1-07Wh;
	Mon, 07 Dec 2026 18:47:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadkI-00000006wcf-116l
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:47:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 050B64560A
	for <linux-arm-kernel@lists.infradead.org>; Mon,  7 Dec 2026 18:47:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE8871F00A07
	for <linux-arm-kernel@lists.infradead.org>; Mon,  7 Dec 2026 18:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669249;
	bh=cFyZ7tahYf9EiwJb8eKt4atd7ZyZbruIbTnuk9Z2ONA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=g09wD2drTYhTqcFGvBzUuBEw91dUt2VjyKHWLY6qBJNPo7JMWa3tBntFQLrhDUKml
	 OK9PZWNkMro4JGD6JB40PW0c9gZznXUGSWafiQVIJXaTjkQIRkEkHJc9RmmeHJ/2lt
	 2wFyOKDqM9LOtV3e0a8CpqzonkY8nvWBbldXH+zM2MmOwOmFYLoJNIGth6oL1egu+6
	 rCMLHVMng+JYRVDNWzSlaEf8lq6L89oI53iO71gfqjYHgJ1A7IXXX2Oe9xgP+Sgdin
	 ibVeoK5Xj5e5+0u+mqNjQCZhYOOV1AMg5v9tBhV5Ik4MR9VYItOmnG/qPTVDNN6oTe
	 oFLrkIGFIJ8Zg==
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-92106d5371dso1507586d6.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:47:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF0iDTl8lsEN8sdaGUWExqCdAwwX8VRCd+mBuG7UbyITMHNZXaqUCqiM3Opy7OH6P2lRiKr7JJklQ7/UhYDZ1aS@lists.infradead.org
X-Gm-Message-State: AB4q+uHx/eY3CpZfslGYk9dYaGao0yJpyNynaJ/jVuxRtD725tyYji5+
	6/ZHajtCCgQUgjsygFcbmHuQaLrh3ZwoHPf986xcKemGbgfYuZAtdjH30zfEIDl2Md0AaWwvTkM
	8CLmaURBpaBV7X3ZKkkXhKkYp2QdExb8=
X-Received: by 2002:a05:6214:21a4:b0:921:7c22:8187 with SMTP id
 6a1803df08f44-923b47b1b40mr6443296d6.2.1796669248978; Mon, 07 Dec 2026
 10:47:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
 <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local>
 <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
 <undine-1796351292985256604-4bff1b4983af2813@undined.local>
 <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com> <undine-1796398914565982910-3410a3bada702b0f@undined.local>
In-Reply-To: <undine-1796398914565982910-3410a3bada702b0f@undined.local>
From: Song Liu <song@kernel.org>
Date: Mon, 7 Dec 2026 10:47:16 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
X-Gm-Features: Aa3M54oezBwpJIIr_hWUgj-vKbff3FolV4PwI8-1ds9UTOFT_h4tW64dyEBCyHU
Message-ID: <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
	bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 7:42=E2=80=AFAM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
>
> On Thu, 3 Dec 2026 20:44:17 -0800, Song Liu <song@kernel.org> wrote:
> > Hi Masami,
> >
> > On Thu, Dec 3, 2026 at 6:28=E2=80=AFPM Masami Hiramatsu (Google)
> > <mhiramat@kernel.org> wrote:
> [...]
> > > On the other hand, if notrace is removed from inline macro without st=
atic
> > > verification, an un-inlined "inline" helper called from notrace or
> > > ftrace pre-recursion paths has no such safeguard. That is why I belie=
ve
> > > we need compile-time validation (similar to noinstr checks) before
> > > changing inline globally.
> >
> > However, it appears that we are using "inline" as "notrace", which
> > seems wrong. IIUC, recursion avoidance is the requirement for the
> > tracing subsystem, but "inline means notrace" applies to the whole
> > kernel.
> >
> > Shall we review all the "inline" uses in the tracing subsystem, and
> > add "notrace" to functions that cannot be traced. Then, we can
> > remove notrace from "inline". Would this work? AFAICT, we may
> > or may not need a static analysis tool for this.
>
> Yes, I think that approach should work. In any case, I believe it would
> be better to introduce a post-build tool that performs static analysis.
> Steve, what do you think?

Thanks Masami!

To ensure we are on the same page, the next step would be:

1. Thoroughly review all instances of "inline" in the tracing subsystem.
   Add necessary "notrace" to functions that should not be traced.
2. Move notrace from "inline" to "__always_inline". This is just like the
   set does now.

Did I missing anything?

Steven,

Does this plan look good to you?

Thanks,
Song

