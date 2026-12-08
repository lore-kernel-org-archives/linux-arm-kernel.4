Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49146606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 07:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=brfQGZHY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMhcIuH6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C9PyPDkZJ1+pvdFZEea3NBqepfXf42PgqJTyNHiqH8Y=; b=brfQGZHYJYpvMd
	nK7fPozHCWfmEeUIZFRQsxuaumDG4gatCe/ey+8F2+KGmQUs0B2BQbdouBTkUl+cpELgHRDXAh5RF
	/BWTN6JYxFWDKuO/l9OHH4RHjnnaMFsXrLg4CAbkVJPgCCJH54gS9Aw2iP5Iib/bZ86kUkDiLVD7s
	vrIsuUKzIt+helMeStDsS5NYwV3dLu5vg0d7pR2uInKznYPaw8tHkjA0Be4eT0meA4O878AAZQBfc
	NqDYkF2z6Llv2YeVgJlW/xwBQg9dxv1gX/GQ9U/EWVSIOaabOos3AJYxjaP4zLkbleF7n+Bt/NgAo
	HKjXd6SLCWOegkJMqa/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapI1-00000008NBF-1Irk;
	Tue, 08 Dec 2026 07:07:05 +0000
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapHz-00000008NAP-0Uj3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 07:07:04 +0000
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f3f8e00920so3678735ad.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 23:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713622; x=1797318422; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C9PyPDkZJ1+pvdFZEea3NBqepfXf42PgqJTyNHiqH8Y=;
        b=kMhcIuH6GsES1025GX3jobvGgzICD+3WUvo79PwBfREkgLa8lXgoeg1uAmEDNf+AbA
         qnBVob5jGHTVQ2bfNktz4lguAfAAIdS+3+EJsu91koSX3EGw4wRWnNHICXrgSk8m245L
         uDh3wu+N5vRCxcO/byV34SA5oEUahrYmwqZb31ZuyGucvNwujKqLgFBzs+j3beCcboWf
         V+Po74HLVnUefYvLkkZTFSS7gAbCkZo3OFaf2A7Uicv4VENigizARx7pdBlLSYkQXg2Q
         lxjIXIq2HIIIC7xte+f/hPtrNHN7E027+yFHgAFcV86qs1Zmdwx7gzb9Y40LzrOrJ/s7
         Encg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713622; x=1797318422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C9PyPDkZJ1+pvdFZEea3NBqepfXf42PgqJTyNHiqH8Y=;
        b=Xp78ojq7gc89ioxaFrqwUPfEZQ/W/dmLHwrd2AWqvdb7RjLdKpFm9hS9txuLZr+zad
         kmONrAj/tlZO8WuYL2rL4HHK9zUUV0qKRh+5L62sECPYmaKX7Dh/mWwXrZ4Vr59Lea59
         qRvL94mgLPbXMnmL6uttomwJ14P48GJcob4FyM7RdHO5gkOwHFEq84ZcCFX1tGSH57Sb
         z+fAJF+9BtHSMvDJlUXXQnsBS2PyWDXNRBu9RR4TGrUcAPq5CeClOIfokbqCT733fiOy
         o6qS0tjlmz8GQiU5gtSSFTAcgawrSQt4qUj1u1VGmJhDjSup3csxWHonvGiVVSzNrq82
         MYHA==
X-Forwarded-Encrypted: i=1; AL+hErHLHiWR0MMfPXMcAinXgKD3z3cV7EyBRkvnl3vqB4YjmtsLOyQ+5/kAWhpzGa683IM6oPs9Z3/B8SdwyZAl1lIf@lists.infradead.org
X-Gm-Message-State: APuU4Z9+GjBrE5DxIsHBw5jrvumfGaKhBFmtkwlJVxOFymzhIb+Jdfwr
	/ii2nW02eh2SMPJfQQ3RqOqQDxYcCUZrzwxbgIf2LOHsAiGtzz71RL9d
X-Gm-Gg: AZFdTZeG50OcwbeulyHk96e1zqZ75nYh8EekqpYeWnyf52Ob6n6zwfzzIC6EkynjNyo
	FvKg5CY7e+oRw2mXcghKJ3ZownMXt2Qzy6Hy/Zp5xRxHi8cQF3LuNlt7BuiWks7AvalD89HLRh+
	vbgnYl3D1/uW5ukwTXIbCj7+t3LmNbXiCFK9uw22fjpU7VBXkkjo0vGGQiLVm/7As9wjXhbFBmO
	pu4+xwxWOZAZdmYMWuR4v8DgH9fGFppeZIrNoCxjnMmmgEWUP8u+yP89Ff2IG0mHcnmUjb6QjzW
	CNYA9DpIzcvNdyGL88jtxwv5iPxWUgkpAYDHa4TlGXFFjQwDE4SC24hSrMNgoP+WLf9/hx7lQgh
	kI5tQQ5JvMCXO3XVMGIpV7Gavh6Ny1Cdog7JxL5EQPkgQLHkEURA1AkUqNDbJ33wqX8ZiNabx7h
	fd0Y9K6mOEZN9kz/pw8Q3G6aqOpBf6jlbd3P1IUw00VwjkeivuhbpdUIPpDDUZmCljRhxitnyse
	T/9mb3MjTLNXCuA89MQi7LnN9dpJ/HMnZaiF0ZtsBeCmRq8U30UNd2bRqd1gdhuaB2kBkzda3mb
	IbackZsp4YuTkHLqILmaXJENUxebrCECL+H3RUOjVPuYiLr7aAzPXiQCeQdx0WRouQeaxA==
X-Received: by 2002:a17:903:4547:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f3fe78a846mr11095775ad.42.1796713621672;
        Mon, 07 Dec 2026 23:07:01 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e842sm63750095ad.4.2026.12.07.23.06.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:07:01 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: "Paul E. McKenney" <paulmck@kernel.org>,
	Jinjie Ruan <ruanjinjie@huawei.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Russell King <linux@armlinux.org.uk>,
	Oleg Nesterov <oleg@redhat.com>,
	Yoshifumi SHU <envzhu@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] ARM and ARM V7M generic entry
Date: Tue,  8 Dec 2026 15:06:21 +0800
Message-ID: <20261208070621.3238020-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261123-arm-generic-irq-entry-v7-1-v4-0-49d245498f72@kernel.org>
References: <20261123-arm-generic-irq-entry-v7-1-v4-0-49d245498f72@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_230703_168471_5F76CFAA 
X-CRM114-Status: GOOD (  11.06  )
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested patch 1/2 on real hardware instead of QEMU: ASPEED AST2600
(dual Cortex-A7, ARMv7-A, SMP, GICv2, arch timer). The series applied
cleanly to v7.4-rc6; I compared v7.4-rc6 with it against v7.4-rc6
without it, same config, both CPUs online. Config: PREEMPT_VOLUNTARY,
CONTEXT_TRACKING_IDLE, RSEQ; no lockdep, no DEBUG_RSEQ.

Workload: a small static test program, each test 2 s, 5 repetitions
per kernel:
- cross-CPU pipe ping-pong (IPIs)
- 10 kHz timerfd
- cross-CPU RT signals delivered into an rseq critical section
- page faults interleaved with VFP computation
- affinity flips with an rseq cpu_id check
- the tests above run concurrently
- an lm75 hwmon read loop over I2C (8074 reads) for device interrupts

With the series: 0 lost signals, 0 rseq violations, 0 cpu_id
mismatches and 0 VFP errors in all 5 repetitions, and no dmesg
warnings. Without it: the same. A negative control with the rseq
descriptor not armed produced violations on both kernels (51197 with
the series, 51302 without), so the check does detect failures.

With / without the series (5 runs each, too few for a performance
claim):
  pipe ping-pong:  11904-12544 / 12032-12160 round trips/s
  getppid():       3.94-4.02 / 3.82-3.96 M calls/s
  timerfd:         10000/s on both
  arch_timer irqs: 125040+118805 / 105802+123070 (CPU0+CPU1)
  IPI function call: 97556+78517 / 101934+73466

Not covered: patch 2/2 (V7M) and its v4 rseq fix, since this is
ARMv7-A; the preempt-on-IRQ-return path (PREEMPT_VOLUNTARY build);
kprobes, ptrace and seccomp. One board only. The test program is not
public; I can post it if useful.

Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com> # patch 1/2, ARMv7-A

Eric Yun Lin Chiang

This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.

