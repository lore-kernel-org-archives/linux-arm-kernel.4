Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29CA606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 22:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uU7sP8+k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMXqIHHE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H9DnxuIb2FD7oEk5ToV3Bt1nsCILvKLu9WtTShx5BLs=; b=uU7sP8+k99073D
	Eh0Yl35pkK/SPY4bobnQE9XumfQ2nYNCSgKivViZYpCfWb+QdUVpOB9fTYp9kkMiha8XxdpFI4Q78
	TQS10Hq9BF93mcF2ZDQJZpbXz1K+921HxzvjZWAFsfXvU94hXvjhmuZ2vcwnasxwp+PEstH3EJILC
	SqeI1F3aNlriONdXD7/6AsS082c/L5jhxt37tTuiUtta/Y2zKSJQ7gjvqda/yC5a+5E9bDyQfBynA
	Ln0D4t+5Ix71iXJt4K2x1mcFT68kKmAzA4BlfG18LytAqsSD4tViRdSdFL0g+AvJEkqP8Rq7h4BMm
	9ZUcH/8JeCPHtQzv1SDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahdj-00000007hJf-25UA;
	Mon, 07 Dec 2026 22:56:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahdi-00000007hJL-08ik
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 22:56:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7EEB6437C5
	for <linux-arm-kernel@lists.infradead.org>; Mon,  7 Dec 2026 22:56:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6317C1F00936
	for <linux-arm-kernel@lists.infradead.org>; Mon,  7 Dec 2026 22:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684217;
	bh=H9DnxuIb2FD7oEk5ToV3Bt1nsCILvKLu9WtTShx5BLs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LMXqIHHEQXOE6JIicfRb001iR4pQpSrKF9yGj6ZbWSJcE5NaB7zBDiK2/5wKTBJxc
	 D+jMqv3Z4XoMXtX4GxhT+zTkWRYyIHNfKIivYT9Vsy/ZAoCX6X1vEA9eMiks+fBAyw
	 m8aGXvAkgV+5+FmxFq8n2C4e+QkeM3RUxRMjJDFXqs1y+gtU04QGguEVp2/iA3LJ6O
	 LcOD6hPtLaYEk7BofUuGKfK7df+NteNBb+UhJOT9PUjBBGpv9G+FVjqApzeLIgMzmG
	 3A2M7LYcHwXr58tGwhJj4qoORTXDc9rkZxVTiqpfp/8D4WOJUvO7mvGMywQl7IlqFH
	 FsNcXH+i31JDw==
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-92110499585so36098806d6.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 14:56:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF+hE1egAtTp78RyMBID4d92GOcWMniyc58BfUYNEYlBz8ZZhy2hNIk6pSsZo7sHHfMEy1yPl7zcxg1WRkYJbvm@lists.infradead.org
X-Gm-Message-State: AB4q+uF+UayD/yghvMUUrIxG7pcddH+Z/GpxcU7KFNDjGENfgb9u2w03
	uq0OYskLEU8Q7/Xr57Q3YZ5xW13GIvk+hsugzG146liy/eZ9JDcIx2xvGpxyJMHBX2MMh08RNk9
	t4J9MTelduy2Pv+duSpNp4kYHkMbJP9M=
X-Received: by 2002:ad4:5aac:0:b0:921:d697:9f51 with SMTP id
 6a1803df08f44-921e267fd2bmr167203346d6.48.1796684216672; Mon, 07 Dec 2026
 14:56:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
 <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local>
 <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
 <undine-1796351292985256604-4bff1b4983af2813@undined.local>
 <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
 <undine-1796398914565982910-3410a3bada702b0f@undined.local>
 <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com> <20261207150759.0c42485d@gandalf.local.home>
In-Reply-To: <20261207150759.0c42485d@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 7 Dec 2026 14:56:45 -0800
X-Gmail-Original-Message-ID: <CAPhsuW4C2LuYhgx49xxc8simnX9tU8H_khE8c77rjEDQ5KEP0w@mail.gmail.com>
X-Gm-Features: Aa3M54oUNi3y-EbRvpXI653lfcq5z1PL9fs4LNShBwGBy6AUA93cHi4GfiEMbhc
Message-ID: <CAPhsuW4C2LuYhgx49xxc8simnX9tU8H_khE8c77rjEDQ5KEP0w@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: Steven Rostedt <rostedt@goodmis.org>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>, linux-kernel@vger.kernel.org, 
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

Hi Steven,

On Mon, Dec 7, 2026 at 12:08=E2=80=AFPM Steven Rostedt <rostedt@goodmis.org=
> wrote:
[...]
> Note, all of kernel/trace has notrace by default, unless you enable the n=
ew
> config CONFIG_FUNCTION_SELF_TRACING, which does selective enabling of fil=
es
> in the directory and makes sure all functions that should not be traced a=
re
> marked with notrace.
>
> There are likely a few places in ftrace.h that needs no trace that
> currently has inline (like function_graph_enter()).
>
> > > Yes, I think that approach should work. In any case, I believe it wou=
ld
> > > be better to introduce a post-build tool that performs static analysi=
s.
> > > Steve, what do you think?
> >
> > Thanks Masami!
> >
> > To ensure we are on the same page, the next step would be:
> >
> > 1. Thoroughly review all instances of "inline" in the tracing subsystem=
.
> >    Add necessary "notrace" to functions that should not be traced.
>
> You shouldn't need to look at the kernel/trace directory, as that's
> something that shouldn't be bothered with it.

To confirm, we mostly need to look at ftrace.h and trace functions in
arch/*. Is this correct?

> > 2. Move notrace from "inline" to "__always_inline". This is just like t=
he
> >    set does now.
>
> Well, notrace shouldn't need to be part of __always_inline as an inlined
> function is never traced ;-)

It appears to me that __always_inline doesn't guarantee there is no
out-of-line version of the function. There are multiple reasons for this:
1. An __always_inline function can be called via a function pointer, for
   example, tcp6_gro_receive.
2. An __always_inline function defined in .c file can be called from anothe=
r
   file, for example, current_obj_cgroup.

Therefore, I think we still need notrace in __always_inline. 22/22 of v2 he=
re
actually includes this change. WDYT?

Thanks,
Song

