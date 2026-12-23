Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F9C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 14:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KdcUM4UF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiy9A1Cz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qvfLZTnAM7KWKasXV3knlVGp0vzu6nnmfEJe5VtwMtA=; b=KdcUM4UF09xhY7
	UFV9HcfEI8XRe/Q8BzDPa8WcdUvh+fBZa0osLfjW+lh0ZSA/YOVAwCqtTSXKQxV7qZlNDTYe594w/
	U7mjh7ljRdD6nymJteK95D/5ufFI5a0cjjhmxTYbtjFReckql9mZKsVui0ziMjJgzp0XY8D3cry6z
	f3WkohByFDQi3qPsyLMQnhZGs9Dl1ldauuloyPniAxgNICP7osOyMJv4jLJclz/3+oaKlmzI5twUZ
	w1tE5fKotP0d0ZgxYbLHeKHB2c2W7EOctvwQ4kkWt8Lkt1k2M0CBCI+YJQWJYuQhtYv+Pthc3LSz0
	QL4XHCMZhvO5T337dR/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNV8-0000000Df6J-0Dvz;
	Wed, 23 Dec 2026 14:39:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNV6-0000000Df61-23RM
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 14:39:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D9F894024E
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 14:39:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE2431F000D9
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 14:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036771;
	bh=qvfLZTnAM7KWKasXV3knlVGp0vzu6nnmfEJe5VtwMtA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kiy9A1CzSppwXFT8YSrFr8Myj0vOH5lGKyXaM5cktygG4i0R/rPdrwVFkbJHZ2GUQ
	 in6DqCiwkKHusdhKpWaS9xsbEI35+gPU7sf39qiqImaWrjWjHmW3r1oCe9rwjC7uFo
	 os3/hYGWWEaK9d0XjL0aIQgxH973axyzC3Tjr2jER8Hb6e3qY7Zb5lgup2bGJbDeBx
	 ROoeXB/dANft9PpkZaUL26+D2H3MuuFuLVsZagzDyc4AIFi9Hba3ez8lyBQxiOI6Ix
	 YScAE+JQfNQefeozGLqUK3MNP42m44wLY5r6m3xKAqhPwK0f9o4UP9937h6Um0oZSP
	 7V9plcujr5vMQ==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c5ae7750edso1293431e87.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 06:39:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErETWAuvFtFXmNr0sOhph3B3Tahq9/XSZOwf5GBbew11SZPD32zQoCgulZ9QY5lmi8stsfpusIuPDNVgKjQoxJx/@lists.infradead.org
X-Gm-Message-State: AB4q+uG1yYHesoCbu5Ay1ce79J3AAuyzupPBpoPODhnK93wsHkRGfKou
	HtXweocGfwigs0vaL/ex18F2Cr8bA6ddwOQjkQrru5yWdHF9x/MbRBz16Sa02M5jWjUxpR1zZNJ
	wh08pkxdIbXwhsrR5sRj6f1V535ju2lU=
X-Received: by 2002:a05:6512:1243:b0:5c5:566d:f050 with SMTP id
 2adb3069b0e04-5c5a3d09496mr1353894e87.49.1798036770546; Wed, 23 Dec 2026
 06:39:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117-arm-lazy-preempt-v1-1-b5a9b0824b59@kernel.org> <CAMuHMdV0dGTFA08beu16LNS28RHYY6yDjjmuC42rP4izMTwddA@mail.gmail.com>
In-Reply-To: <CAMuHMdV0dGTFA08beu16LNS28RHYY6yDjjmuC42rP4izMTwddA@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 23 Dec 2026 15:39:17 +0100
X-Gmail-Original-Message-ID: <CAD++jL=bqO+cvAH=kTNedOyLMGBmXs9aXXhoGOhviOg=RjKUSQ@mail.gmail.com>
X-Gm-Features: Aa3M54o_hfuz6B3noJv7CWFE84s3g71Rm-pS1lzc9V49cvJ_GKK1p5wtxR2iiOM
Message-ID: <CAD++jL=bqO+cvAH=kTNedOyLMGBmXs9aXXhoGOhviOg=RjKUSQ@mail.gmail.com>
Subject: Re: [PATCH] ARM: enable PREEMPT_LAZY
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Russell King <linux@armlinux.org.uk>, Mark Rutland <mark.rutland@arm.com>, 
	Arnd Bergmann <arnd@arndb.de>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	Linux-Renesas <linux-renesas-soc@vger.kernel.org>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Geert,

On Tue, Dec 22, 2026 at 5:21=E2=80=AFPM Geert Uytterhoeven <geert@linux-m68=
k.org> wrote:

> > Tested with Debian armhf on QEMU virt with four Cortex-A15 CPUs, in
> > both lazy and full modes: 45 futex, 21 POSIX timer and 12 nanosleep
> > checks passed, along with CPU/syscall, affinity and signal stress.
> > A temporary test module verified scheduling on lazy-only syscall
> > return requests. Single-CPU lazy-mode boot and stress also passed.
> > ARMv5 and Thumb-2 static-lazy return-path build checks passed.
>
> Cortex-A15 has the arch timer...

I tested on stuff with TWD as well (such as the U8500).

Also on Gemini (custom timer drivers/clocksource/timer-fttmr010.c)
and IXP4xx (custom timer drivers/clocksource/timer-ixp4xx.c)

Tested again on the Gemini now, and managed to enable all the
RCU tests and it worked fine.

> On R-Mobile A1 (Cortex-A9, sh-tmu instead of arch timer), the boot
> hangs at:
>
>     Running RCU Tasks wait API self tests

So the RCU self-tests.
CONFIG_PROVE_RCU=3Dy
CONFIG_TASKS_RCU=3Dy
?

This requires CONFIG_RCU_EXPERT and kernel debugging
to even get here, right.

Does this mean the system actually boots fine and works if you
don't enable expert debug options? (They should work of course,
just checking how serious this is.)

Were these RCU tests even *configurable* and *runnable*
before this patch? I.e. is it really a regression in the sense
that something that used to work is now no longer working?

> Presumably this hangs because the test is run before the sh-tmu timer
> is initialized (timestamps are still "[    0.000000]").

Yeah... I think it is safe to assume the RCU tests think they
have a clocksource when they run.

> ARCH_HAS_PREEMPT_LAZY has impact on kernel/Kconfig.preempt:
>
>     choice:
>          prompt "Preemption Model"
>         default PREEMPT_LAZY if ARCH_HAS_PREEMPT_LAZY
>         default PREEMPT_NONE
>
> and on kernel/rcu/Kconfig:
>
>     config TASKS_RCU
>         bool
>         default NEED_TASKS_RCU && PREEMPTION
>
> and on kernel/rcu/tasks.h:
>
>     #ifdef CONFIG_TASKS_RCU
>             pr_info("Running RCU Tasks wait API self tests\n");
>             tests[0].runstart =3D jiffies;
>             synchronize_rcu_tasks();
>             call_rcu_tasks(&tests[0].rh, test_rcu_tasks_callback);
>      #endif
>
> Before, I was offered:
>
>     Preemption Model
>     > 1. Voluntary Kernel Preemption (Desktop) (PREEMPT_VOLUNTARY)
>       2. Preemptible Kernel (Low-Latency Desktop) (PREEMPT)
>     choice[1-2?]:
>
> The default was PREEMPT_VOLUNTARY, and TASKS_RCU stayed disabled.
>
> After, I am offered:
>
>     Preemption Model
>       1. Preemptible Kernel (Low-Latency Desktop) (PREEMPT)
>     > 2. Scheduler controlled preemption model (PREEMPT_LAZY)
>     choice[1-2?]:
>
> The default is PREEMPT_LAZY, and TASKS_RCU becomes enabled,
> thus the RCU Tasks wait API self tests are run =3D> hang.
>
> Note that chosing PREEMPT triggers the hang before/after, as it
> enables TASKS_RCU, and thus runs the test.

I had to select the self tests manually, it sound wrong that the self
test are run constantly, maybe this is a Kconfig issue then?

> On Cortex-A9 MPCore with working global timer (e.g. R-Car H1, SH-Mobile
> AG5), everything works fine.

OK nice

> On Cortex-A9 MPCore with broken global timer (RZ/A2M), I have
> PROVE_LOCKING disabled (the bootloader cannot load kernels larger than
> 4 MiB), so NEED_TASKS_RCU is disabled, and the test is not run.
> But the ostm timer is initialized earlier than sh-tmu anyway:
>      subsys_platform_driver(sh_tmu_device_driver);
>      TIMER_OF_DECLARE(ostm, "renesas,ostm", ostm_init);

OK looks safe

> BeagleBone Black has Cortex-A8 and is not affected, as dmtimer is
> initialized early:
>      TIMER_OF_DECLARE(systimer_am33x, "ti,am335x-timer", dmtimer_systimer=
_init);

OK looks safe

> I guess sh-tmu should be switched to TIMER_OF_DECLARE(), too?

Yeah you bet it should. :D

To me the entire implementation in sh_tmu.c seems to assume that
there is another timer available.

Then there is this:

static struct platform_driver sh_tmu_device_driver =3D {
        .probe          =3D sh_tmu_probe,
        .driver         =3D {
                .name   =3D "sh_tmu",
                .of_match_table =3D of_match_ptr(sh_tmu_of_table),
                .suppress_bind_attrs =3D true,
        },
        .id_table       =3D sh_tmu_id_table,
};

subsys_platform_driver(sh_tmu_device_driver);

#ifdef CONFIG_SUPERH
sh_early_platform_init("earlytimer", &sh_tmu_device_driver);
#endif

Eh... if this is also used as the *only* timer on *ARM* systems,
why is this only early initialized for superH?

#ifdef CONFIG_ARM
TIMER_OF_DECLARE()
#endif
should do the trick I think.

> Regardless, I expect more fall-out on other SoCs lacking the arch or
> global timer...

I have just tested on Gemini and it has neither.

The real issue is lack of early timer, which is something of a bug,
because at least one timer should by definition be available early.
The affected systems should be possible to patch up like above
I think.

But I have been known to be overly enthusiastic.

I will ask an LLM to analyze the situation for a second opinion.

Yours,
Linus Walleij

