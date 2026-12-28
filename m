Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38680606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 23:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lAve+0Y0;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JZYXiXv7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NOI1QlGbEWo9ivNQLrs7PupGWba6Qh0m+4wypLrHP+Q=; b=lAve+0Y0oct/c464xHU7QzlFtW
	N9y1X8QKbOmVajzH/ODTwai2QsRhVNRCkMWx3JoM+4IQOASWv5c1ro4Un9yAMNxilDAAFYayumlLZ
	yZ7dnJrpgi9/qg/7+H+7m+N+wuVuLgBs0JBWCQpFhSoMmRxQhsDPaaMoljsOYegxUGlDKXvGyo5HS
	Tuf0af1XknFJDHh+lsc4S53EQ8M4eNuYN8wBaokdBh0dgiqzaGN1+14K3Ov0KyahHlZ0shmg48d7E
	tTXbnOOjFGGlcOUhy2O9sYZ1L0DyWguF9S+OW4IJ51NB8xAEhdH/OQWByApBiVrftlumijgNkmNvy
	8P+MbGhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiKcK-00000003Be4-2pUN;
	Mon, 28 Dec 2026 23:59:04 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiKbS-00000003Bd2-1n14
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 23:59:03 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-ccca948203aso1870641a12.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 15:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798502288; x=1799107088; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NOI1QlGbEWo9ivNQLrs7PupGWba6Qh0m+4wypLrHP+Q=;
        b=JZYXiXv7TqxceO3iB+CBqCHD++6oKNQ4NvqhvoCBnVGsqEsO3d7PkCH59b/NQc+Yrd
         KSOtH7qaqg4zTev/q/9+91JeR/y2BuPqa0Ck57CDNdlTRtykO3qLmSvm9fYamP0jeNfl
         z9zk+HwipYLS7Vcc22dqlzDVO9eDK00AwKA4wJzvvD1Z74/Nis3mgR/S3OP/8fK46CD2
         WwE+nQvl6s7BT+xujxb2WpApJS4UxqpLH+HKeITvSx0yOgHeBECpOQo9l1q+ti4siS2F
         oQZxEVfH5i8SuZF+ivBeIZrnwfnqGHsFIhYDJpgJh2hz3rXJt3CWGp8c17HEp3RlSDAa
         nEKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798502288; x=1799107088;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NOI1QlGbEWo9ivNQLrs7PupGWba6Qh0m+4wypLrHP+Q=;
        b=meufL0QhFtiak6p5nqnnztWPmiHrBl7XYUwW9faKd/pmQwuflhMYXQP4Tkq2Qk/0nL
         X5fCNret+S1HopzwVXtYmyrmVwPTO+PBUAbF4NNQ8qO5Va/2StQvvLLkuPsBUsvtXF7d
         T05cyo1u+3JjzDW6EpF4UyvmVVZMQsQk0T7F5Jnwp1X5XQu4PC/XMJgkioe+JfTTJP24
         9rn416hJm/+PARXJWbGRkyqOxCan/7TtXC9Ql2TUrKesQoZb1wp+fBPgGWMFGvei5U1h
         ysLjq1h4lCjIB8X0VFUm4d9juk5Wo6ifOmmUpFsCuYKcuZ0A5Xq7RnOfukBp+L+Y+9Pa
         1j7w==
X-Forwarded-Encrypted: i=1; AL+hErH04aIstHfL51UqzqzeQU9KgZ7Del31VJYOEEaN4/jjLC3JrCEcLw2XW5bm7DulykErxIqJl1+WqXWPeWc3VMRD@lists.infradead.org
X-Gm-Message-State: AB4q+uGj+lC5DLxrPOz3iL4Mt3i4t9gu0ZRuIPjGRc2bsi+1/qI1G9O6
	kPwNsk3ZcCmsFRMioWLgYinL6ItO9zMg3M6RbEYTSzqsaPHq0NvKozIiaCkBJwbdUg==
X-Gm-Gg: AZFdTZfmYUsfKe2NZvsDx+ilmxr3mjvHyXU5oTGzEgBPV1ns7zc6qzlDf2Oflz0owwH
	Vzp9NCCLn8az956BRLE0AYIN5XyODmy1RBz8/HxSEQ3u+jh5/+QOFFldPnye3FcIT3j//6SiEwo
	vnfuKMN8YRfEJZxQNpdAjqevuNnQv8Xg9PGRR/9jSH458JnEJ7nNxZeCyKdEfxQOzu4KyMZYsD2
	i/znKzld5q8mY/QOuq6lkq2al0V+bA9bm3tIRtFuc9t9WE7PIVXwdlFcjS0zYLxYXZMUNsNDi+H
	2oR8ZuBfjDzm11tZaaBENTtBEQMwB+GXiCDBXqEUjdr9z7ceFjodsIJZlSaoRo0W3MY65xZD/RG
	aD17MU5DmkNpbnKSsAGvA7Svt+QPuuruDjJk7OygisqGQyDPgxNCZtRqhWp9yWRPRm/QxrAnVKH
	X2uz5Iu9JPnq7gIvheep5/k6a6Xl0inVp4ZkGBcx/tl5FebL2WzOXDPILLbjCk/lKLQWUh4jyNg
	/0F1H2i1hNh2seM5ZxN9Yg4jUTHZ58MWRhZ2QIk+atDTAZrq89l2rkRTwO4t0rT4rO548IYLfmy
	hvj2ZzaJEmOi5QczlTZiXoiYO2CU4UNQHoUts4qaZbDgvOPGr63cvG3UtmrCRMR8yHUc/vWGSVg
	EzntfZSd2belgvWf2
X-Received: by 2002:a17:90b:1c09:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3bbbb4a87a5mr16683570a91.42.1798502287537;
        Mon, 28 Dec 2026 15:58:07 -0800 (PST)
Received: from google.com (174.29.83.34.bc.googleusercontent.com. [34.83.29.174])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm49094422a91.12.2026.12.28.15.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:58:07 -0800 (PST)
Date: Mon, 28 Dec 2026 15:58:02 -0800
From: William McVicker <willmcvicker@google.com>
To: Leo Yan <leo.yan@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, kernel-team@android.com,
	linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v1] arm64: errata: Work around Cortex-A520 STALL_BACKEND
 PMU erratum 3006395
Message-ID: <azL3inxQcvciiPoU@google.com>
References: <20261210214539.127240-1-willmcvicker@google.com>
 <20261211205307.GG7232@e132581.arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211205307.GG7232@e132581.arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_155810_497680_69DC5E33 
X-CRM114-Status: GOOD (  23.07  )
X-Spam-Score: 2.0 (++)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Leo,

Thanks for the review!

On 12/11/2026, Leo Yan wrote:
> On Thu, Dec 10, 2026 at 01:45:36PM -0800, Will McVicker wrote:
> 
> > Erratum 3006395 is a Category C erratum affecting 17 PMU events on
> > Cortex-A520 r0p0 and r0p1 (fixed in r0p2). This workaround only addresses
> > STALL_BACKEND (0x0024), which is the only affected event mapped to a
> > generic perf hardware event (PERF_COUNT_HW_STALLED_CYCLES_BACKEND) and
> > the only one with an available software workaround.
> > 
> > Hardware testing on affected Cortex-A520 r0p1 silicon confirms that
> > enabling an event in 0x003A..0x003F in PMCNTENSET_EL0 ungates
> > STALL_BACKEND regardless of its PMEVTYPERn EL filter bits, including when
> > all exception levels are excluded.
> 
> A nonzero STALL_BACKEND count can still be too high or too low. For the
> consistent counts, the doc [1] recommends enabling STALL_SLOT_BACKEND
> (r3d) and at least one other backend-stall event, such as
> STALL_BACKEND_MEM (r4005).

I tested this on Pixel 9 which has the Cortex-A520 r0p1 (with an
unaffected Cortex-A720 core on the same SoC as a control), comparing
STALL_BACKEND (0x24) alone, with STALL_SLOT_BACKEND (0x3d), with
STALL_BACKEND_MEM (0x4005) alone, and with both 0x3d and 0x4005.

Surprisingly, adding STALL_BACKEND_MEM (0x4005) actually causes STALL_BACKEND
to significantly overcount, whereas enabling STALL_SLOT_BACKEND (0x3d) alone
(without STALL_BACKEND_MEM) produces exact architectural counts across all
workloads I tested:

1. Without any event in 0x3a..0x3f, STALL_BACKEND always reads 0 -- even when
   STALL_BACKEND_MEM (or any of 0x8164..0x816c, 0x00e5, 0x00e6, 0x00ed, 0x00ee) is
   concurrently enabled.

2. With STALL_SLOT_BACKEND (0x3d) (or any 0x3a..0x3f) enabled and no Level-2
   stall breakdown sub-event active, STALL_BACKEND satisfies STALL_FRONTEND +
   STALL_BACKEND == STALL (0x3c) to the single cycle, stays within
   STALL_SLOT_BACKEND / 3 (SLOTS = 3 on A520), and matches exact cycle counts
   across 0-, 1-, 2-, 4-, 5-, 14-, 15-, and 53-cycle stalls (L1D/L2/DRAM/TLB
   misses, store stalls, ALU/mul/div, VPU, and kernel syscalls).

3. Adding STALL_BACKEND_MEM (0x4005) alongside STALL_SLOT_BACKEND causes
   STALL_BACKEND to overcount by +1 cycle per non-VPU-queue stall episode,
   violating STALL_BACKEND <= STALL, 3 * STALL_BACKEND <= STALL_SLOT_BACKEND,
   and even STALL_BACKEND + STALL_FRONTEND <= CPU_CYCLES:

  Workload        Config      CYC      STALL    SF       SB       SSB/3
  --------------  ----------  -------  -------  -------  -------  -------
  dram (300k it)  +0x3d       16.41M   16.11M    1.7k    16.11M   16.11M
  dram (300k it)  +3d+4005    16.16M   15.86M    1.9k    16.16M*  15.86M
  l2 (1.5M it)    +0x3d       10.99M    9.49M    0.5k     9.49M    9.49M
  l2 (1.5M it)    +3d+4005    11.03M    9.53M    0.5k    11.03M*   9.52M
  add_lsl (1-cyc) +0x3d        8.0/it   4.0/it   0.0      4.0/it   6.0/it
  add_lsl (1-cyc) +3d+4005     8.0/it   4.0/it   0.0      8.0/it*  6.0/it
  mul64 (4-cyc)   +0x3d       20.0/it  16.0/it   0.0     16.0/it  18.0/it
  mul64 (4-cyc)   +3d+4005    20.0/it  16.0/it   0.0     20.0/it* 18.0/it
  int_div (1.5M)  +0x3d       48.00M   43.50M    4.0k    43.50M   45.00M
  int_div (1.5M)  +3d+4005    48.00M   43.50M    0.5k    46.50M*  45.00M
  kernel (:k)     +0x3d      123.73M   64.34M   31.00M   33.34M   48.77M
  kernel (:k)     +3d+4005   120.13M   61.24M   28.39M   54.56M*  48.25M

  (* violates SB <= STALL and 3*SB <= STALL_SLOT_BACKEND; on dram,
   SF + SB = 16,160,630 > CPU_CYCLES = 16,160,452; on l2, 4.5M ops
   retired with SB = 99.995% of CPU_CYCLES; on kernel, SB jumps +66%
   over STALL - SF.)

In fact, *any* Level-2 stall sub-event alongside 0x3a..0x3f triggers the
exact same +1 cycle/episode overcount -- including STALL_BACKEND_*
(0x4005, 0x8164..0x816c, 0x00e5, 0x00e6, 0x00ed, 0x00ee) and even
STALL_FRONTEND_* (0x8158..0x8162), regardless of EL filtering -- whereas
general events (0x03, 0x04, 0x08, 0x10, 0x16, 0x23, 0x3a..0x3f) do not.
On the Cortex-A720 control core, all combinations match identically.

Could it be the case that the Errata says "count most consistently" (rather than
most accurately) simply because once one Level-2 stall sub-event is
enabled, enabling further top-down sub-events no longer causes
STALL_BACKEND to jump between the two modes?

> 
> > Register ARM64_ERRATUM_3006395 / ARM64_WORKAROUND_3006395 through the
> > arm64 cpu_errata framework (matching Cortex-A520 r0p0-r0p1) and work
> > around the erratum in arm_pmuv3:
> 
> Would event group meet your needs?
> 
>   perf stat   -e '{stalled-cycles-backend,r3d,r4005}'   -- run_test
>   perf record -e '{stalled-cycles-backend,r3d,r4005}:S' -- run_test
>                                            `    ` STALL_BACKEND_MEM
>                                             ` STALL_SLOT_BACKEND
> 
> If so, I'd have the driver warn once that counts may be inaccurate when
> hit erratum 3006395. Driver could continue counting, so allows the
> tooling to choose the companion events for STALL_BACKEND.
> 
> I'll leave the decision on a kernel workaround to the maintainers.

Event groups work for targeted `perf stat` runs (using `{0x24,r3d}`
without `r4005`), but they fall short in a few practical ways for
generic `stalled-cycles-backend` users:

- Portable profiling tools and telemetry daemons requesting generic
  PERF_COUNT_HW_STALLED_CYCLES_BACKEND would each need Cortex-A520
  r0p0/r0p1 MIDR detection to inject a companion group member rather
  than silently reading 0.
- Not all perf clients support leader-only `:S` group sampling. For
  example, Android's `simpleperf record --group
  raw-stall-backend:u,raw-stall-slot-backend:u` samples both events,
  adding ~3.4x unwanted PMI samples from STALL_SLOT_BACKEND and more
  than doubling runtime overhead in my test.
- On heterogeneous SoCs, grouping `r3d` in userspace for task-wide or
  system-wide profiling wastes a PMU counter slot on unaffected
  mid/big cores too, whereas the kernel helper only consumes a counter
  on affected Cortex-A520 r0p0/r0p1 CPUs (with all ELs excluded and
  interrupts masked).

Let me know your thoughts on the data above and hopefully the maintainers can
provide some insight in what they'd like.

Thanks,
Will

> 
> Thanks,
> Leo
> 
> [1] https://support.arm.com/documentation/SDEN-2444153/0000/Errata-descriptions/Category-C/3006395-PMU-Events-might-be-inaccurate

