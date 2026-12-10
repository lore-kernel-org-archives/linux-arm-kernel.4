Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA329606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=le2r5D7c;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQYJqsHQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SCruSbSLOeDqwpnxGnWFb+L7E/+hfqa7H7BwwLD1vEY=; b=le2r5D7cct4e3Ara5Z8WlvA/JS
	TYBA5+x6uQcYc8wjloeguxo5680mWKIHQ0by7TFy7enduljTA2OwHg0COk29t+GR5DKPhiNtx5KS2
	C3WUUIP2A1zLzzD7OYknn5d9tlSu4VV1jXZ5CWGaVgkOmRbGnoaN/5NqofMY1sD+LhQEYhIJoZzif
	6a+tuk75jmL4+KpDTewDZjbEDbEe30aCAO68kGlQWOPUO9V8ZvYYKYGtoXx328m5q9TWPnnYKimAY
	UHX6cO5z7UxxNMvjdy1QdAsDPNCKK+JyNAiWYq/wUGj9dFTzAkJpssDtO9lGmXOsdLiGO4rerzDkM
	A/zWKigA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdM3-0000000F0Br-3bAN;
	Thu, 10 Dec 2026 12:34:35 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdM1-0000000F0BM-0fhZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:34:34 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso5949735ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906072; x=1797510872; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCruSbSLOeDqwpnxGnWFb+L7E/+hfqa7H7BwwLD1vEY=;
        b=qQYJqsHQIK+BUoVZ9sRwcwl4NjUngfJxCTalApU6eem6mYp8FH8NrgxtaRk3FtMB/f
         yhHNBk/vDZtpN1TmaTdEmma810xIz1dzH6Y+Q+OBGVFQ/V/+JUFBoFvUos/C0E4JQi9j
         7LmNpMJHxeJ/dcuzC+rcTMja+FcleNtRm2TJHuJ07LW/k9ibQ9sAxO8bZAOQKMERSv44
         V9XmPxuq0S6KXWTMnZkUBhCFWg0EgH0wgg4NWdrXaF3k80S/Ym+LSB+XOs68Gt8jwZ8Z
         bx40aSywpQBkIW0xXbC3RnwFiF5y6Q6sLvreN+Yp8mtb3Usi1P3eRCRPU7zmks7Zsubk
         A3zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906072; x=1797510872;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCruSbSLOeDqwpnxGnWFb+L7E/+hfqa7H7BwwLD1vEY=;
        b=BZzVGDjjDFiam33lZsZ/2vcvsXPD//mKfM9WYNMFsMdjC1kgVxjD31FDIR/1BzqvDH
         ivF836CkeCOJBPMZ2bUlY3sfCs+n8tEKpn03CWCmFfQYj0En6OrzNI2ZbRbLfxVVFNx8
         cjA/UD2A8RNhyjNjVHG9aA/XedY55081AJffXHs27RohY2/x7Zwd+SF0FbvGPr4FYL7d
         73z8pQ4pzcnKEUM6rWqNbFoNdwneT5D3MTBptfmsYJEYZXBiDc8ulSaQrq5x07iQGvnk
         sMveUC+LPhTMA6m7x3ICWq0iHDd0l8eHSAiL2O3Kxtx7E6Tnaw2mSWKOTZH6QSlk4WWX
         Iogw==
X-Forwarded-Encrypted: i=1; AL+hErE0K9jCSoMAEjbSJHm9Q44rGrV9MaGgiYm5h/W7DIVVSDh1gdeFC1rKuvB2R/pJco8ZJHyofuoe0E1pwm9GZIH3@lists.infradead.org
X-Gm-Message-State: AB4q+uHqfyRQYBrHsrsHBJWPsEl1msbGSxFgAKDuoYi9Fsn3q+NH0blj
	JOASIdgY60fHJX+NdeVXcc0iJomSkyLcMRqcu0zzF4PjnWPQAxCovRmY
X-Gm-Gg: AZFdTZeCj1gAUwrdvYsAfP3mje1Ucprt+3D5htA481rqi4L913Oh3d9s92xzV6JjuB7
	bh6fvNG57zh1UlXUUj2aii38qe/nz6fXyXC+gomHgK1/09yfchF7Ag2zlmBNBD22HKNGkvN/DM7
	n8aH2BM8I6DqOjUurDou6QUloIHPmL8iqXFM39ubiEwl9po1+N4kAklgF+u6BsySgfpmc8GVMbO
	+70vzEqnxaL4KSM2KP5XJbI2cdgf5SJnzhDnbeJ+EcWy5x5Cy+4dZa0tIDOwwV7bpUNbiI5+wtg
	2NEjSMEJObPg6AEURVwtRkxwB7Ptvvj2cojsUP9ofpu0GuWC6Y0bjq+bHEKEYlgLSZ6ETUfg3AK
	NtUISuWu2IQNXjy5k96r03Q107eynZS5JhtCHT5ZljfeElQpFYAmloVRcYQodwRE8M7nM85XI3E
	je6DvsXyqqbZxVCHJkblv1SRVvgAnltM5SiBpqMFM3Gt3pMXQdrdOjnHFb6LNziEhriJvNt6W9N
	d7EB/6o9bHkw14mPH4ZuhCb7VfAZZQTrzB3Krwe8wP9FEeauChXm+ttH+QXZyFWh3TFF/7P/giP
	xJ/KzMIEI5pYxQLDIOv6jzFmXu2C1Y+f9mMYXb5w74gk35cX2Q==
X-Received: by 2002:a17:902:d984:b0:2f3:fcc0:24e2 with SMTP id d9443c01a7336-2f45738fd7fmr20254735ad.9.1796906071135;
        Thu, 10 Dec 2026 04:34:31 -0800 (PST)
Received: from server227.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b585bsm39257835ad.22.2026.12.10.04.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:30 -0800 (PST)
From: Zxyan Zhu <zxyan0222@gmail.com>
To: Richard Cochran <richardcochran@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	Zxyan Zhu <zxyan0222@gmail.com>
Subject: [RFC net-next 0/3] ptp: zero-syscall PHC time read via shared-memory mmap
Date: Thu, 10 Dec 2026 20:34:18 +0800
Message-Id: <20261210123421.2340826-1-zxyan0222@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_043433_224249_4493FF1A 
X-CRM114-Status: GOOD (  17.19  )
X-Spam-Score: -1.9 (-)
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reading a physical PTP hardware clock (PHC) today needs a system call:
the PTP_SYS_OFFSET_PRECISE ioctl.  For code that timestamps every
packet, that syscall dominates the cost; on an arm64 board we measure
~576 ns per read, ~1.68M reads/s.

This series adds a generic PTP-core facility that publishes the PHC
time on a read-only shared page.  A process maps /dev/ptp_mmapN once
and reads the time with no system call, interpolating the last
kernel-refreshed counter/time pair via the system counter (cntvct_el0
on arm64, TSC on x86) under the same seqlock scheme the in-kernel
vmclock device already uses for virtual clocks.  Measured ~21 ns per
read, ~47.5M reads/s, i.e. ~27x lower latency.

The kernel keeps the page fresh with an hrtimer (default 10 ms,
tunable via the ptp_mmap_period_ms module parameter).  The trade-off is
a small interpolation error bounded by the refresh period and the drift
between the CPU counter and the PHC.  A driver opts in by setting
ptp_clock_info.has_mmap and providing a cross-timestamp callback
(getcrosststamp); the PTP core only exposes the page when the system
counter can back it.

Layout:

 1. PTP core facility: a new UAPI struct phc_mmap_abi, a per-PHC
    miscdevice and the refresh timer in drivers/ptp/ptp_mmap.c.  It
    needs the cycle-to-ns factors of the monotonic clocksource, so this
    patch also adds mult/shift to struct system_time_snapshot (a core
    timekeeping change, Cc tglx/jstultz).

 2. A generic cross-timestamp fallback for stmmac, so a PHC can drive
    the shared page on any architecture (stmmac currently only has an
    x86 ART cross-timestamp).

 3. Documentation and a kselftest.

Measurements (arm64, dwxgmac2):

  method                latency     throughput
  ioctl syscall          576 ns      1.68M reads/s
  shared page (this)      21 ns     47.5M reads/s

The 10 ms hrtimer refresh costs ~960 ns/tick, ~0.01% of one core.
Break-even: beyond ~173 reads/s the saved syscall time already exceeds
the timer's CPU share.

Open questions:

- Should the page be a separate /dev/ptp_mmapN, or an mmap() on the
  existing /dev/ptpN?
- Is a new phc_mmap_abi acceptable, or should we reuse vmclock_abi?
- Is the fixed 10 ms default refresh period sensible, or should it be
  derived from the PHC/counter drift?
- Is adding mult/shift to struct system_time_snapshot the right way to
  expose the counter frequency, or is there an existing helper?

This series was drafted with the assistance of Claude Code. I reviewed
all generated code and performed the hardware measurements.

Zxyan Zhu (3):
  ptp: add shared-memory mmap for physical PHC
  net: stmmac: add a generic cross-timestamp fallback for PHC mmap
  ptp: document PHC mmap and add a selftest

 Documentation/driver-api/ptp.rst              |  21 ++
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.c  |  74 +++-
 drivers/ptp/Makefile                          |   2 +-
 drivers/ptp/ptp_clock.c                       |   9 +
 drivers/ptp/ptp_mmap.c                        | 317 ++++++++++++++++++
 drivers/ptp/ptp_mmap.h                        |  18 +
 drivers/ptp/ptp_private.h                     |   3 +
 include/linux/ptp_clock_kernel.h              |   5 +
 include/linux/stmmac.h                        |   1 +
 include/linux/timekeeping.h                   |  17 +
 include/uapi/linux/phc_mmap.h                 |  32 ++
 kernel/time/timekeeping.c                     |   2 +
 tools/testing/selftests/ptp/Makefile          |   2 +-
 tools/testing/selftests/ptp/phc_mmap_test.c   | 148 ++++++++
 14 files changed, 646 insertions(+), 5 deletions(-)
 create mode 100644 drivers/ptp/ptp_mmap.c
 create mode 100644 drivers/ptp/ptp_mmap.h
 create mode 100644 include/uapi/linux/phc_mmap.h
 create mode 100644 tools/testing/selftests/ptp/phc_mmap_test.c

-- 
2.34.1


