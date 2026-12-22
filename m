Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66DD606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 16:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ibC5zbsZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4dsI3klslqR8cW0Adav/1tXtP+/9iUv29nfIBUDoowY=; b=ibC5zbsZCE/ODuc4dqKjJURgy5
	XqvWsiJNIvImYQdmr5RHmtcgbtvRgU+Wrs8FV3L0wMtl5QWg1QZA9jIaDtWj48wmvDO1DfWw7gBjy
	pRD/PWO+5uz9eXu4ebmv0HY4ff62IEz5n4hYyBbxzixxbhvYMAPAsKsCJsoTpMfbh6dghFUmQpuwY
	P8NfeygbYpm3mcd5ZI7l2g/hEAvAaIGgwCWQX26iGdR/TVqP/e4B4SnA1N6m8OvJC2dofh6p9Jccw
	zHhAMYffNCvZhoUY7HyJidO3OmuCRUdHLmNf1dvOexNe87tbjROu83lmj6yo743mifqiWGTzxylDx
	Qg/7bIpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2bm-0000000B3Rt-2eNP;
	Tue, 22 Dec 2026 16:21:02 +0000
Received: from mail-ua1-f42.google.com ([209.85.222.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2bk-0000000B3RM-3nma
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 16:21:02 +0000
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9a3703e7e96so454414241.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 08:21:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956459; x=1798561259;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4dsI3klslqR8cW0Adav/1tXtP+/9iUv29nfIBUDoowY=;
        b=avDw277NS80Qle3RB4jcpNtK4oVhxHsuExZx7jEbwLqox6r3ccdonAZiRQ71gwP18f
         EJCrJvA/X8FK1HjRbZaV0K5T0E1RryXO98ehm9ZTXk3XELhFTDi8/ZQZZgEXr1fBL9/7
         NBTuLkXP8q4VC0ORq2L2wsLpw7zl/ikKsP5kqAk4I+fDOt/U2u9/nOlsijAoj1/hPnpL
         ZdRHFGbtwN5iU7kNy7ubmhrFUtHakaoC1eFOElhVYsMieHQYz4C1leTw9GvmLX23nOmz
         PR70Rg/GyUCRPAYlRjsPgGXMrool6XWTsd74L852h462RrVPt45BWwDxXTMzhN5WDdr5
         Xjow==
X-Forwarded-Encrypted: i=1; AL+hErGCh3RKxtxxpD9cA5nwkOHtX4K31in5/1bqMU51a/e0plJX2M3iEuGIJSBbU2Y6XrPLuzwH5J4DF1NT0uMtCTmm@lists.infradead.org
X-Gm-Message-State: AB4q+uFzAv/6t1XjocIHY3CC79XNZaPEDk9kViMbGZrgOTOLVOonOkud
	Fh1K0Xq7GSTGryKOB2icalaQXuOQKjEacxm6fY0hSYkpHbDLL3tODoGu/E49U6ye
X-Gm-Gg: AZFdTZdhpbu8xzXAFaXmpZ2/bkgTteKLvG8s7Z1ZAYYzHftyAXaB9KMYPIOoMwWxoO2
	f6Hp84rmGcF8NVxYg50pEW5+OI2uBT9KOq56AZbL2lJ2Z420ot57NQviuqSqMZtROs00ei/koOT
	Kp4YFT+iMYFT/4XEoJODqjbGWq79X9u4wPUGqxq7oqdtpgs4ojMmDFb7SYYwUyxTZcL6s1UsBtc
	nGCpADGW5dEilnPWFG4jRPtv8oKlNhUXrYOARd1f0/ldGL+0bks5J59JgtLe3p7DKztBSnbQms9
	9mcn3opzwBc6AvrPluPwGM16MjlRIWtAL4vWHsGqGSJdnOGStvVK5wtsWkKMgjD1EuvC+Y8FsZC
	XWZSk9x4wJg0el9D4W4IU6l1K/yofSbhUgiIrxUb5v5k4NSAAI50cvd1RRSp4C6Mco4SFrw2iM9
	ga2tjc0e8joAXHqfR6jOS7kSSYlYQhaYt9k4Ux+RpTSmquJz+X2sEUs0EwkkKAHjNe7y34QvzHI
	qsB0V26nNBp9o/iTWneWpf/d9t05+ZHKUjrUSnbIh162fHopIuOFtBlYdWfjUl+wNUYMIKqq5nd
	oH9BXerASdbQaOd1oal4PBs6DjJ5sysS0KsvdusYns0zuIGwLoDpUKnhg3hEcgjbnbicz+IFrv4
	JIVVuOWSgVhXW
X-Received: by 2002:a05:6122:d18:b0:5f0:4ded:6152 with SMTP id 71dfb90a1353d-5f1f4b93e1cmr1108296e0c.4.1797956459129;
        Tue, 22 Dec 2026 08:20:59 -0800 (PST)
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com. [209.85.222.46])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9028806sm3084109e0c.7.2026.12.22.08.20.57
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 08:20:58 -0800 (PST)
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9a3703e7e96so454399241.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 08:20:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHkB5uVcQxEU7Wl+1nkbUjbuzIJ7RVDF46Nv+zMUdcUSU10gm9YCQjN0RcR4S5JvLPUekLEQ6L5GodoqcvzrPib@lists.infradead.org
X-Received: by 2002:a05:6102:4190:b0:7db:2e75:9dd6 with SMTP id
 ada2fe7eead31-7ddc0057e3bmr1071405137.17.1797956457686; Tue, 22 Dec 2026
 08:20:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117-arm-lazy-preempt-v1-1-b5a9b0824b59@kernel.org>
In-Reply-To: <20261117-arm-lazy-preempt-v1-1-b5a9b0824b59@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 22 Dec 2026 17:20:46 +0100
X-Gmail-Original-Message-ID: <CAMuHMdV0dGTFA08beu16LNS28RHYY6yDjjmuC42rP4izMTwddA@mail.gmail.com>
X-Gm-Features: Aa3M54o929TUpUOd7SyosxxXQbdMtCgc5-CfzaRQ4XQQ1lAyiXZNkY9FKOym_qE
Message-ID: <CAMuHMdV0dGTFA08beu16LNS28RHYY6yDjjmuC42rP4izMTwddA@mail.gmail.com>
Subject: Re: [PATCH] ARM: enable PREEMPT_LAZY
To: Linus Walleij <linusw@kernel.org>
Cc: Russell King <linux@armlinux.org.uk>, Mark Rutland <mark.rutland@arm.com>, 
	Arnd Bergmann <arnd@arndb.de>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	Linux-Renesas <linux-renesas-soc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_082100_979391_F63C7129 
X-CRM114-Status: GOOD (  26.28  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

On Tue, 17 Nov 2026 at 09:21, Linus Walleij <linusw@kernel.org> wrote:
> Add lazy preemption support following commit c8597e2dd8b6 ("arm64:
> enable PREEMPT_LAZY"). Define TIF_NEED_RESCHED_LAZY in the low flag
> bits inspected by the assembly return-to-user paths, include it in
> _TIF_WORK_MASK, and handle it in do_work_pending() by calling schedule().
>
> Keep kernel-mode IRQ return preemption restricted to TIF_NEED_RESCHED,
> so lazy requests can defer preemption until return to userspace or
> escalation by the scheduler tick.
>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

Thanks for your patch, which is now commit f5b2b08e715764c0 ("ARM:
9529/1: enable PREEMPT_LAZY") in arm/for-next.

> Tested with Debian armhf on QEMU virt with four Cortex-A15 CPUs, in
> both lazy and full modes: 45 futex, 21 POSIX timer and 12 nanosleep
> checks passed, along with CPU/syscall, affinity and signal stress.
> A temporary test module verified scheduling on lazy-only syscall
> return requests. Single-CPU lazy-mode boot and stress also passed.
> ARMv5 and Thumb-2 static-lazy return-path build checks passed.

Cortex-A15 has the arch timer...

> --- a/arch/arm/Kconfig
> +++ b/arch/arm/Kconfig
> @@ -21,6 +21,7 @@ config ARM
>         select ARCH_HAS_KCOV
>         select ARCH_HAS_MEMBARRIER_SYNC_CORE
>         select ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> +       select ARCH_HAS_PREEMPT_LAZY
>         select ARCH_HAS_PTE_SPECIAL if ARM_LPAE
>         select ARCH_HAS_SETUP_DMA_OPS
>         select ARCH_HAS_SET_MEMORY

On R-Mobile A1 (Cortex-A9, sh-tmu instead of arch timer), the boot
hangs at:

    Running RCU Tasks wait API self tests

Presumably this hangs because the test is run before the sh-tmu timer
is initialized (timestamps are still "[    0.000000]").

ARCH_HAS_PREEMPT_LAZY has impact on kernel/Kconfig.preempt:

    choice:
         prompt "Preemption Model"
        default PREEMPT_LAZY if ARCH_HAS_PREEMPT_LAZY
        default PREEMPT_NONE

and on kernel/rcu/Kconfig:

    config TASKS_RCU
        bool
        default NEED_TASKS_RCU && PREEMPTION

and on kernel/rcu/tasks.h:

    #ifdef CONFIG_TASKS_RCU
            pr_info("Running RCU Tasks wait API self tests\n");
            tests[0].runstart = jiffies;
            synchronize_rcu_tasks();
            call_rcu_tasks(&tests[0].rh, test_rcu_tasks_callback);
     #endif

Before, I was offered:

    Preemption Model
    > 1. Voluntary Kernel Preemption (Desktop) (PREEMPT_VOLUNTARY)
      2. Preemptible Kernel (Low-Latency Desktop) (PREEMPT)
    choice[1-2?]:

The default was PREEMPT_VOLUNTARY, and TASKS_RCU stayed disabled.

After, I am offered:

    Preemption Model
      1. Preemptible Kernel (Low-Latency Desktop) (PREEMPT)
    > 2. Scheduler controlled preemption model (PREEMPT_LAZY)
    choice[1-2?]:

The default is PREEMPT_LAZY, and TASKS_RCU becomes enabled,
thus the RCU Tasks wait API self tests are run => hang.

Note that chosing PREEMPT triggers the hang before/after, as it
enables TASKS_RCU, and thus runs the test.

On Cortex-A9 MPCore with working global timer (e.g. R-Car H1, SH-Mobile
AG5), everything works fine.

On Cortex-A9 MPCore with broken global timer (RZ/A2M), I have
PROVE_LOCKING disabled (the bootloader cannot load kernels larger than
4 MiB), so NEED_TASKS_RCU is disabled, and the test is not run.
But the ostm timer is initialized earlier than sh-tmu anyway:
     subsys_platform_driver(sh_tmu_device_driver);
     TIMER_OF_DECLARE(ostm, "renesas,ostm", ostm_init);

BeagleBone Black has Cortex-A8 and is not affected, as dmtimer is
initialized early:
     TIMER_OF_DECLARE(systimer_am33x, "ti,am335x-timer", dmtimer_systimer_init);

I guess sh-tmu should be switched to TIMER_OF_DECLARE(), too?

Regardless, I expect more fall-out on other SoCs lacking the arch or
global timer...

Thanks for your comments!

Gr{oetje,eeting}s,

                        Geert


--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds

