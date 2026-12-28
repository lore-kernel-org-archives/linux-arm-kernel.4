Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D5E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uhn0Zfcl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ejNJdqYncCdBoVS9jUxaca0hmAccqAg8L2w2YsX0HP8=; b=uhn0ZfcluRrSNn
	lUaP/cNUl9KLPgbc0Lur2uUYuOR567bN2iyiX1PIJWkyPXja01UH6oMA0nUR6IGsUOAfRR48CjU1U
	LzLGlkuA9j5HNqPN6IasKNSf2fZugrxN66YTWTB7iTDjKVxqQZGvycFl1iXs+7H7NFBAK6RdUQVOf
	hbAm0vJAJzeKtz9ZGL6f9tP7gNEiAvILE3/UEooMRLaIhyxx3RQXJG1N6ZasUK8NguAa6nkF9STDb
	cYpQBkjVZTJZAw6BADY6Yhf/p0VBUfJg7knaUqvlqXC1SaI4jgiHv1GaQomQCFOYYWNtM76HdaGZc
	A7LoZSPGgcH9p/Vf6Kug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8pU-0000000266L-0AEv;
	Mon, 28 Dec 2026 11:23:52 +0000
Received: from mail-pj1-f43.google.com ([209.85.216.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8pL-0000000265L-46xS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:23:49 +0000
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bb73499772so3318279a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 03:23:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457023; x=1799061823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ejNJdqYncCdBoVS9jUxaca0hmAccqAg8L2w2YsX0HP8=;
        b=bAC0LeW9y4qIsOL+zjVp2AgMDj23KuTUe7pEr9656H3JEwE7KYiS+j6+50zTv4+OIt
         B1CzDEIUDZYlENq0BKZ1cyykiMJtZHvYAA40aQ4hN+nRY1yXGqsa3pCZnmT9cBWyT8gD
         3k6LGzS1/FQZyZ+CxoWl0lfqw3KRAV4ohVuMFlcaD1Mcjo3FdhfrWPrbQGRyEloTTe0x
         l1hYhot0oOhF6n4eWql8SB5pnc0tVHWgbKKCywwWAlVWefVkQ3JmP18pO+TE66QKxrIm
         XNbgOLXNfssKyZIiap8y0OYNiHKkXNdJvYf8yShGmxUhh1Vw5HZzMnFoKRpA6FWH11oH
         5wKg==
X-Forwarded-Encrypted: i=1; AL+hErEwJLrpl9nXlNYDnVh8ncoXKjUcqR8gUWdNFrslvC369+RrmegFWCV6hG1adq6eQoTQ4C0srdnnaR2zKHr56xqq@lists.infradead.org
X-Gm-Message-State: AB4q+uHrRAmfDTRcqbtEspY841KaazUJf8mtY+qyVCR7JSUbPjvQV5Y8
	V8s6l2zCqRokwGovjxmwkoynskT1jKZb3mQ0WPND/FN8ANT8dPMxnz95
X-Gm-Gg: AZFdTZei4xoTj4CfFZC34VAuoXQ7JOAfbiRTuoL9KSWOjqW2hRC3lOVLPW4UJzGAOO8
	sYM15j5iiDbVHip5ppqGPsBuU293Gz9rtqRk6a3hRMJezaFDFfuBWfW40nZr6JkwURgiAgjTIQS
	vhs4QHQt6JeiJcFUMptnB17T0hBryE1kjq6D10Mc/bvx5wN+o0i3ybqNsvn9HoAwli/S2ABMdFm
	5Rm0kCpMW7Vth8hAwxaz9BR1JcP6J2lXIUoAO7IghpLdqm/MRVqZH6IUk5BWV+Nay66gzbKzg54
	mm2abBqvOgWZUeau/V0XxCe0qE6yzjkXq9XcNd+ADzn9suM43KrT2DiGtVgEXozFm6w83uPToc3
	SX6nazsKFwagrLShDb/FDSG2ZgtvQP0tvs/RCitc+9IYZqg9HJms4K+AM7ir31O40klgBGWMS7/
	UBSR0ksgqU/YrRQPX8iGBaade6fOVmDQIxX6+2U1CE/roPehySaF6Fqpyg6YSyGmgIMY0SDlRWV
	8Rjesc3IJ67JLy7TvhDiw+5SrJkjsvKHuuVR7K+taAcnB6Pzpw2VUcsHCfNLBH/GJ1muYrJk1s8
	fCpWAWx8fLElakH8zANHA1gqDAzVCMicdaOdRemM7XNSHDu2j9kJBSfiAaVSQDhEvSPIH1jHod8
	fBec4gsXq0wdWouwni4cA2w==
X-Received: by 2002:a17:90b:2681:b0:3b9:5ce0:fe90 with SMTP id 98e67ed59e1d1-3bbbbbc887dmr14536624a91.64.1798457022639;
        Mon, 28 Dec 2026 03:23:42 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm15611552a91.7.2026.12.28.03.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:23:42 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH v2 0/7] arm64/watchdog: close hardlockup detection and debuggability blind spots
Date: Mon, 28 Dec 2026 19:23:02 +0800
Message-Id: <20261228112309.71726-1-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_032344_577571_C9DB0676 
X-CRM114-Status: GOOD (  16.07  )
X-Spam-Score: -1.6 (-)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64 servers running Linux mainline (v7.4-20045-ga79543c10b20, commit
a79543c10b20) with the Buddy hardlockup detector, SDEI cross-CPU NMI
service (drivers/firmware/arm/sdei_nmi.c), and SBSA GWDT resume WOR
restoration (commit 2c79eb9cc6b6 ("watchdog: sbsa_gwdt: restore WOR on
resume")), several structural blind spots and lifecycle gaps remain:

  - Touch livelocks: IRQ-disabled loops calling touch_nmi_watchdog()
    can blind the hardlockup detector indefinitely.
  - Virtualized guests: arm64 lacks kvm_check_and_clear_guest_paused()
    and can emit false-positive lockups after host steal bursts.
  - Panic/kdump window: hardware watchdogs such as sbsa_gwdt lack
    WDOG_STOP_ON_PANIC to avoid resetting the machine mid-kdump after
    a kernel panic.
  - CPU hotplug stalls: wait_for_ap_thread() waits indefinitely without
    reporting the stuck cpuhp step name or dumping the wedged AP stack.
  - PMU counter contention: pinned userspace cycle events can steal
    PMCCNTR_EL0 when CONFIG_HARDLOCKUP_DETECTOR_PERF is enabled.
  - Idle / nohz_full blind spots: remote hardlockup reports omit target
    idle/tick context, and isolated nohz_full cores lack a zero-jitter
    external heartbeat watchdog.

This v2 7-patch series closes each gap without touching steady-state hot
paths, updates sysctl/kernel-parameter documentation, and adds 12
per-patch KUnit unit/white-box tests plus deterministic LKDTM
fault-injection triggers.

Changes since v1 (addressing Sashiko AI review feedback):
  - Patch 1: Default watchdog_touch_budget to 0 (opt-in) to preserve
    the legacy touch_nmi_watchdog() contract; scale the budget by
    watchdog_hardlockup_miss_thresh so buddy and perf modes align;
    avoid 3x hardlockup_count inflation after exhaustion; clear
    watchdog_hardlockup_warned on touch recovery/grace handoff; remove
    remote touch_consec write race; pass sampled hrint to update_reset;
    use SYSCTL_ONE_HUNDRED.
  - Patch 2: Provide arch/arm64/include/uapi/asm/kvm_para.h instead of
    generic-y wrapper; guard with CONFIG_PARAVIRT; call
    paravirt_steal_clock() for Xen compatibility; initialize/reset
    per-CPU steal baseline at CPU online/down_prepare under
    local_irq_save(); require >80% steal burst (overflow-safe) so
    moderate overcommit does not mask real stalls; reset only local CPU
    watchdogs to avoid O(N^2) resume storms; re-touch once after
    jiffies advances past the pre-pause value so wq_watchdog_touch()
    does not record stale jiffies.
  - Patch 3: Separate WDOG_ATOMIC_PANIC_STOP from WDOG_STOP_ON_PANIC so
    watchdog.stop_on_panic=1 never invokes sleeping/locking ops->stop()
    callbacks; register panic_nb at priority INT_MAX; set
    WDOG_HW_RUNNING before ops->start() and check
    watchdog_hw_running() || watchdog_active() in panic stop to close
    start/stop transition windows; clear WDOG_HW_RUNNING before
    ops->stop() matching watchdog_stop(); log effective
    WDOG_STOP_ON_PANIC status in sbsa_gwdt_probe().
  - Patch 4: Re-read cpuhp_ap_timeout inside the loop with overflow-safe
    clamping; guard trigger_single_cpu_backtrace() on cpu_online(cpu)
    and cap retries to 3; also dump st->thread via sched_show_task();
    annotate st->state read with data_race().
  - Patch 5: Make reserve_cycle_for_watchdog read-only (0444); gate on
    arm_pmu_irq_is_nmi() and presence of GP counters; use
    !is_default_overflow_handler() and permit PERF_TYPE_RAW cycles
    (nmi_watchdog=r11).
  - Patch 6: Decouple nohz_full heartbeat monitoring from
    watchdog_timer_fn() and CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
    into an on-demand 1 Hz delayed_work under CONFIG_LOCKUP_DETECTOR so
    polling works independently of sample_period/watchdog_thresh and
    runs in process context (avoiding hardirq backtrace stalls and
    32-bit jiffies wraparound); track registered CPUs in a
    hotplug-gated cpumask with unified lock ordering; use per-CPU
    WRITE_ONCE() instead of atomic64_inc(); guard KUnit-only helpers
    with #if IS_ENABLED(CONFIG_KUNIT) for CONFIG_KUNIT=n + -Werror
    builds; add proc_watchdog_nohz_thresh() to rearm/cancel on writes.
  - Patch 7: Update KUnit tests for v2 overcommit, atomic-stop, and
    raw watchdog cycle event checks.

Architecture compatibility:
  - Baseline: complies with the arm64 single-image model and runs on
    ARMv8.0-A and later without compile-time architecture version gates.
  - FEAT_PMUv3p5 (ARMv8.5+): arm_pmuv3 probes 64-bit counter support at
    runtime via armv8pmu_has_long_event(). On pre-ARMv8.5 PMUs, standard
    CPU_CYCLES events fall back to 32-bit GP counters while 64-bit
    direct user-access cycle events return -EOPNOTSUPP/-EAGAIN rather
    than truncating; arm_pmuv3.reserve_cycle_for_watchdog=0 restores the
    legacy PMCCNTR_EL0 allocation policy if needed.
  - PV_TIME_ST / firmware / GIC: kvm_check_and_clear_guest_paused()
    short-circuits via static_branch_unlikely(&paravirt_steal_enabled)
    on bare metal or hypervisors without SMCCC PV_TIME_ST. GICv3
    Pseudo-NMI, EL3 SDEI v1.0, and SBSA GWDT are probed/enabled on
    demand and do not block platforms lacking them.

Testing:
  - Build: arm64 cross-compile with KCFLAGS="-Werror" passed for all
    modified translation units under both CONFIG_KUNIT=y (buddy and
    perf detector configs) and CONFIG_KUNIT=n.
  - KUnit: watchdog-hardlockup-debug suite passed 12/12 on QEMU arm64
    (pass:12 fail:0 skip:0 total:12).
  - Fault injection: QEMU arm64 EL3/SDEI/SBSA-GWDT fault-injection
    scenarios verified touch-budget exhaustion & zero control,
    no-pseudo-NMI buddy+SDEI, nmi_watchdog=0 sysrq/GWDT, nohz_full
    heartbeat stall, PMU pinned-buddy & perf cycle-counter reservation,
    early-boot GWDT handoff, cpuhp AP stall backtrace, suspend/resume
    GWDT, panic stop_on_panic + ramoops, DAIF.I SDEI penetration, and
    all-CPU freeze WS0/EL3 FIQ/BERT recovery.
  - Static checks: scripts/checkpatch.pl --strict (ignoring
    FILE_PATH_CHANGES) passed with 0 errors, 0 warnings, 0 checks;
    scripts/kernel-doc -none reported 0 warnings.

Hongyu Xie (7):
  watchdog: add touch budget limit to detect touch_nmi_watchdog()
    livelocks
  arm64: paravirt: implement kvm_check_and_clear_guest_paused() via
    PV_TIME_ST
  watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt
  cpu/hotplug: add AP state transition stall timeout and backtrace
    diagnostics
  perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
  watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat
    monitor
  lkdtm/bugs & watchdog: add KUnit white-box and arm64 hardlockup
    fault-injection tests

 .../admin-guide/kernel-parameters.txt         |  48 ++
 Documentation/admin-guide/sysctl/kernel.rst   |  32 ++
 .../watchdog/watchdog-parameters.rst          |  11 +
 arch/arm64/include/asm/kvm_para.h             |  33 ++
 arch/arm64/include/asm/paravirt.h             |   9 +
 arch/arm64/include/uapi/asm/Kbuild            |   2 -
 arch/arm64/include/uapi/asm/kvm_para.h        |   2 +
 arch/arm64/kernel/paravirt.c                  | 151 ++++++
 drivers/misc/lkdtm/bugs.c                     | 103 +++++
 drivers/perf/arm_pmuv3.c                      |  53 ++-
 drivers/watchdog/sbsa_gwdt.c                  |  12 +-
 drivers/watchdog/watchdog_core.c              |  75 ++++
 drivers/watchdog/watchdog_dev.c               |   4 +-
 include/linux/cpuhotplug.h                    |   7 +
 include/linux/nmi.h                           |  23 +
 include/linux/perf/arm_pmuv3.h                |   5 +
 include/linux/watchdog.h                      |  30 ++
 kernel/Makefile                               |   1 +
 kernel/cpu.c                                  | 118 +++++-
 kernel/watchdog.c                             | 416 +++++++++++++++++-
 kernel/watchdog_kunit.c                       | 521 ++++++++++++++++++
 lib/Kconfig.debug                             |  14 +
 22 files changed, 1639 insertions(+), 31 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 arch/arm64/include/uapi/asm/kvm_para.h
 create mode 100644 kernel/watchdog_kunit.c

-- 
2.32.0

