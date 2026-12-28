Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9389606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fCdjWqc/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=07NOUB4IDqIiX/qzzsUJD7u1x36MMTNPHW6uZHdRIUw=; b=fCdjWqc/9uAxcLuh3KOgFxsID5
	za/BAlsF5qNQ4QJLe9wu9TXHJIuY/71TgyGptUtjD/5U/111t1CpgScCJ+mXEgOB5U/S79lqkJMAq
	TpEQN/4LSquCVIypDayYPNYJjSDKF01X+EQCURCuSnOqB/5KzzbsqcX9dNdeFaJJs44iTvZYNpyFF
	pH+LrvxlyF9NiWvNOelQF2DMjMW5xtDktmi7Gr178nkdZYwU/hYHg1ldaUainsDWE+yrDlUXEpHwz
	vW1OJgW30hEqmVKcfGFV1nxvzvFUOm1G3cM1+2N5zZiv9qEP0tUgl0uikXyyXrj9hrAChvwHRtfHx
	1teJ5ouQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJcm-000000036aQ-1jMo;
	Mon, 28 Dec 2026 22:55:29 +0000
Received: from mail-pl1-f174.google.com ([209.85.214.174])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJcj-000000036a1-2Qwi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 22:55:27 +0000
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso15914185ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 14:55:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498524; x=1799103324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07NOUB4IDqIiX/qzzsUJD7u1x36MMTNPHW6uZHdRIUw=;
        b=MD91kxMdFkz8L5Ni8lb+Ls6yUg/8enaO40bXP4Lmzzm1G7GoMt1mErZe1sCQnkF/IY
         DMOAITm6XqKaKKm9nlIQ3zPa00c/aFqe1TrRRNgPGmHGTG6o50pgKyZTmP9wGd/04XRS
         G3zXtCj5bNz+F4uUnL29wtOLexzxx1u5F5b9N2ZzkRzAx/B/e28r4sSa6/dNn0huKV4H
         nK3CaYnH3xUtzjFJc7byi0qvWNN58ae/8yOgCD/aaqe/Jdemzrh96jQTGIXjdsHxeBAe
         tGXOUSU7kasn+njXqNUJZxOhRVXJVp59b2YdkMCecTGRYF/xj7F8k1DOGa7j+SBobgka
         M/mA==
X-Forwarded-Encrypted: i=1; AL+hErEKiZ2UUNQM70QMuuolfAw6WYteGQtXmHGAgJ5xvcxLwwEbs6ZnemhFdkBjMrXBgTYZ+3JvXYkd6q2cj3R0lCMs@lists.infradead.org
X-Gm-Message-State: AB4q+uH9ntJpzzXCz9yy+O+cmcSe1apG6FhTOM6UbKgzMsEI+MXKl8eB
	uVcPyGM3lB+CPA8hiZQ+7swk3Wi0ot+njd9fBGzon6KAk7Ixn8IFvvKg
X-Gm-Gg: AZFdTZcpMGqnv9m6CK6bAAC/E7WmMa2z4JMJbfpZLNnczmKWX7RP8/yDQx34cAmzSiC
	z1F6TNq4iUNGlCGSuvtXn7S6NKGTmp0NU6IuLGJedVqm4s0/hhy2vDIa+gobUTfunEXIU8NRZ3P
	++DgzsIX2BKt9pTjko5oIrxm/YvOp7utAPDwS560zlqxF9Si5TSmCfEqJj3SvsACcOPTWnE4OP0
	BAEo8t/ocQwvgP0oV28F/i20z1QFLAC8RHmk7okfqKNDNERqSQmsirW67bMPejXXqrK8nA7l80D
	99jVSjaW6HDewlZvXEqQSyfgqh/Lk3z1IjGFyJX2PDLhK5RA7zWxyAFdXmhQFT+GjvXSLKO4wyT
	o3TSYFr6Hoa3EsmpYgkRRqI8rHR4XqFoisCw4StUSBy09w1Ixaj95uwbYNL0sGSUUNJqRSIONDL
	o64peQP+hw/JaoICz+Cl6cPtpi3QriRVIAO3srvXoLhwfq+csdN2hNUSSXWNxVARBGOyYAfqe2z
	F/4JR/dgn8+mShz0EvqBcLjipFiqDtC3kEV8LgBuyiBX/mHdpifhxTMKp//NSmLCbrVUVEPLjAe
	2TYXZf4Q705suIB9gCPBj6MD1jTZUKded2Impd6xMjXYDmBpU7kKj7W4QrniK5sx0QDvgaIhnKQ
	9
X-Received: by 2002:a17:903:41c3:b0:2f5:9ff9:5c53 with SMTP id d9443c01a7336-2f7722fed95mr167266365ad.31.1798498523961;
        Mon, 28 Dec 2026 14:55:23 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm178314165ad.53.2026.12.28.14.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:55:23 -0800 (PST)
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
Subject: [PATCH v3 0/7] arm64/watchdog: close hardlockup detection and debuggability blind spots
Date: Tue, 29 Dec 2026 06:55:05 +0800
Message-Id: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_145525_637570_FE4F9526 
X-CRM114-Status: GOOD (  15.85  )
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

This v3 7-patch series closes each gap without touching steady-state hot
paths, updates sysctl/kernel-parameter documentation, and adds 11
per-patch KUnit unit/white-box tests plus deterministic LKDTM
fault-injection triggers.

Changes in v3 (addressing Sashiko v2 review feedback and multi-domain audit):
  - Patch 1: Track per-CPU watchdog_hardlockup_touch_exhausted and charge
    intermittent hrtimer_interrupts_missed against the touch budget (with
    signed-to-unsigned clamping on raw_missed > 0) so runtime budget
    increases take effect cleanly without overflow/underflow; pair
    smp_load_acquire() / smp_store_release() on
    watchdog_hardlockup_buddy_grace across buddy CPU hotplug handoff and
    wrap cross-CPU accesses to hrtimer_interrupts_saved,
    hrtimer_interrupts_missed, and watchdog_hardlockup_warned in
    READ_ONCE()/WRITE_ONCE().
  - Patch 2: Provide standalone arch/arm64/include/uapi/asm/kvm_para.h
    without defining _ASM_GENERIC_KVM_PARA_H; gate
    kvm_check_and_clear_guest_paused() strictly on pv_time_active and
    stolen_time_region->kaddr so Xen arm64 guests (!pv_time_active) do
    not misclassify vCPU offline duration as a host pause burst; bracket
    per-CPU stolen-time baseline initialization/reset around reg->kaddr
    publication/unpublication under local_irq_save(); accumulate
    consecutive >75% steal intervals up to thresh_ns while rejecting
    sustained moderate overcommit; call rcu_cpu_stall_reset() alongside
    local per-CPU watchdog touches to satisfy check_cpu_stall()'s
    pre-call jiffies_stall cmpxchg contract and cross-caller steal-delta
    consumption while omitting unrelated global clocksource and
    hung-task resets.
  - Patch 3: Embed per-device wdd->panic_nb on panic_notifier_list
    (registered at the end of ___watchdog_register_device() and
    unregistered in __watchdog_unregister_device()) for safe
    CONFIG_WATCHDOG_CORE=m / driver module unload; clear WDOG_ACTIVE on
    successful atomic panic stop without invoking tracepoints in atomic
    panic context or altering watchdog_start(), and drop redundant
    pr_fmt prefix.
  - Patch 4: Measure elapsed stall seconds from ktime_get() rather than
    summing timeout intervals; clamp timeout_sec to MAX_JIFFY_OFFSET / HZ
    in unsigned long; record st->active_state in cpuhp_invoke_callback()
    so wedged bringup/teardown callbacks report the active step; dump
    idle_thread_get(cpu) (with a separate 3-attempt cap) when
    !cpu_online(cpu) during offline teardown stalls.
  - Patch 5: Maintain armpmu->irq_is_nmi via armpmu_update_irq_nmi()
    across armpmu_register(), arm_pmu_acpi_associate_pmu_cpu(), and
    armpmu_free_irq() so ACPI systems (where struct arm_pmu is allocated
    after IRQ parsing) neither dereference NULL *armpmu nor leave
    irq_is_nmi unset; require at least 2 GP counters when redirecting
    64-bit cycle events to chained counters on pre-FEAT_PMUv3p5 PMUs and
    reject 64-bit direct user-read (rdpmc) cycle events that cannot be
    chained; keep PMCCNTR_EL0 reserved across
    lockup_detector_reconfigure() and CPUHP_AP_PERF_ONLINE..
    CPUHP_AP_WATCHDOG_ONLINE windows, cover nmi_watchdog=r11 and
    fallback_wd_hw_attr, and resolve raw_smp_processor_id() for
    task-bound (cpu == -1) events scheduled onto isolated CPUs outside
    watchdog_cpumask.
  - Patch 6: Drop the illegal-WFI heuristic classifier and keep concise
    remote (idle_cpu=%d, tick_stopped=%d) context; eliminate preemptible
    housekeeping_any_cpu() calls and replace WQ_UNBOUND delayed_work
    with an on-demand 1 Hz DEFINE_TIMER(watchdog_nohz_mon_timer) pinned
    via add_timer_on() onto an online non-monitored housekeeping CPU
    (migrating off newly registered or offlining CPUs) paired with
    DECLARE_WORK(watchdog_nohz_mon_work) on per-CPU system_long_wq;
    serialize all (sysctl_watchdog_nohz_thresh, watchdog_nohz_hb_mask,
    watchdog_nohz_mon_armed) transitions under raw_spinlock_t
    watchdog_nohz_mask_lock; use unsigned long heartbeat counters and
    export watchdog_nohz_heartbeat_is_registered() and
    watchdog_nohz_heartbeat_thresh().
  - Patch 7: Remove debugfs watchdog_bench microbenchmark code from KUnit
    (keeping 11 focused KUnit unit/white-box tests using
    VISIBLE_IF_KUNIT / EXPORT_SYMBOL_IF_KUNIT with depends on
    WATCHDOG_CORE || !WATCHDOG_CORE); mask both PSTATE.I and PSTATE.F
    (msr daifset, #3) in HARDLOCKUP_DAIF and HARDLOCKUP_WFI on arm64
    (reporting XFAIL on non-arm64); serialize CPUHP_AP_STALL via
    lkdtm_cpuhp_stall_lock and guard NOHZ_HB_STALL against pre-existing
    registrations.

Changes in v2 (addressing Sashiko v1 review feedback):
  - Patch 1: Default watchdog_touch_budget to 0 (opt-in) to preserve
    the legacy touch_nmi_watchdog() contract; scale the budget by
    watchdog_hardlockup_miss_thresh so buddy and perf modes align;
    avoid 3x hardlockup_count inflation after exhaustion; clear
    watchdog_hardlockup_warned on touch recovery/grace handoff; remove
    remote touch_consec write race; pass sampled hrint to update_reset;
    use SYSCTL_ONE_HUNDRED.
  - Patch 2: Provide arch/arm64/include/uapi/asm/kvm_para.h instead of
    generic-y wrapper; guard with CONFIG_PARAVIRT; call
    paravirt_steal_clock(); initialize/reset per-CPU steal baseline at
    CPU online/down_prepare under local_irq_save(); require high steal
    burst ratio (overflow-safe) so moderate overcommit does not mask
    real stalls.
  - Patch 3: Separate WDOG_ATOMIC_PANIC_STOP from WDOG_STOP_ON_PANIC so
    watchdog.stop_on_panic=1 never invokes sleeping/locking ops->stop()
    callbacks; register panic_nb at priority INT_MAX; log effective
    WDOG_STOP_ON_PANIC status in sbsa_gwdt_probe().
  - Patch 4: Re-read cpuhp_ap_timeout inside the loop with overflow-safe
    clamping; guard trigger_single_cpu_backtrace() on cpu_online(cpu)
    and cap retries to 3; also dump st->thread via sched_show_task();
    annotate st->state read with data_race().
  - Patch 5: Make reserve_cycle_for_watchdog read-only (0444); gate on
    NMI delivery capability and presence of GP counters; use
    !is_default_overflow_handler() and permit PERF_TYPE_RAW cycles
    (nmi_watchdog=r11).
  - Patch 6: Decouple nohz_full heartbeat monitoring from
    watchdog_timer_fn() and CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
    into an on-demand 1 Hz monitor under CONFIG_LOCKUP_DETECTOR running
    in process context; track registered CPUs in a hotplug-gated cpumask
    with unified lock ordering; use per-CPU WRITE_ONCE() instead of
    atomic64_inc(); guard KUnit-only helpers with
    #if IS_ENABLED(CONFIG_KUNIT); add proc_watchdog_nohz_thresh().
  - Patch 7: Update KUnit tests for overcommit, atomic-stop, and raw
    watchdog cycle event checks.

Architecture compatibility:
  - Baseline: complies with the arm64 single-image model and runs on
    ARMv8.0-A and later without compile-time architecture version gates.
  - FEAT_PMUv3p5 (ARMv8.5+): arm_pmuv3 probes 64-bit counter support at
    runtime via armv8pmu_has_long_event(). On pre-ARMv8.5 PMUs, standard
    CPU_CYCLES events fall back to GP counters (requiring >= 2 GP
    counters for 64-bit chained counters) while 64-bit direct user-read
    (rdpmc) cycle events return -EOPNOTSUPP/-EAGAIN rather than
    truncating; arm_pmuv3.reserve_cycle_for_watchdog=0 restores the
    legacy PMCCNTR_EL0 allocation policy if needed.
  - PV_TIME_ST / firmware / GIC: kvm_check_and_clear_guest_paused()
    short-circuits via static_branch_unlikely(&paravirt_steal_enabled)
    and pv_time_active on bare metal or hypervisors without SMCCC
    PV_TIME_ST (such as Xen). GICv3 Pseudo-NMI, EL3 SDEI v1.0, and SBSA
    GWDT are probed/enabled on demand and do not block platforms lacking
    them.

Testing:
  - Build: 5-matrix arm64 cross-compile with KCFLAGS="-Werror" passed
    cleanly across (1) Buddy + KUnit + ACPI + PREEMPT + DEBUG_PREEMPT
    full Image/vmlinux, (2) Perf NMI + KUnit + ACPI + PREEMPT +
    DEBUG_PREEMPT full Image, (3) SOFTLOCKUP_DETECTOR=n + KUNIT=n +
    SYSCTL=n, (4) LOCKUP_DETECTOR=n + PARAVIRT=y + ARM_PMUV3=y + ACPI=y,
    and (5) full arm64 defconfig.
  - KUnit: watchdog-hardlockup-debug suite passed 11/11 on QEMU arm64
    under CONFIG_DEBUG_PREEMPT=y (pass:11 fail:0 skip:0 total:11).
  - Fault injection: 12 live QEMU arm64 EL3/SDEI/SBSA-GWDT scenarios
    (13/13 total runs with KUnit, zero DEBUG_PREEMPT or atomic warnings)
    verified WFI idle/tick diagnostics, no-pseudo-NMI buddy+SDEI,
    nmi_watchdog=0 sysrq/GWDT, nohz_full=2-3 heartbeat stall detection
    & clean unregistration, PMU pinned-buddy & perf PMCCNTR_EL0
    reservation, early-boot GWDT handoff, cpuhp AP stall task dump +
    NMI backtrace, s2idle suspend/resume GWDT, panic stop_on_panic +
    ramoops persistence, touch-budget exhaustion & budget=0 negative
    control, DAIF PSTATE.I/F SDEI penetration, and all-CPU freeze
    WS0/EL3 FIQ/BERT recovery.
  - Static checks: scripts/checkpatch.pl --strict (ignoring
    FILE_PATH_CHANGES) passed on all 7 commits with 0 errors,
    0 warnings, 0 checks; scripts/kernel-doc -none reported 0 warnings.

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
 Documentation/admin-guide/sysctl/kernel.rst   |  33 +
 .../watchdog/watchdog-parameters.rst          |  11 +
 arch/arm64/include/asm/kvm_para.h             |  32 +
 arch/arm64/include/asm/paravirt.h             |   9 +
 arch/arm64/include/uapi/asm/Kbuild            |   2 -
 arch/arm64/include/uapi/asm/kvm_para.h        |  11 +
 arch/arm64/kernel/paravirt.c                  | 168 ++++-
 drivers/misc/lkdtm/bugs.c                     | 139 ++++
 drivers/perf/arm_pmu.c                        |  39 +-
 drivers/perf/arm_pmu_acpi.c                   |   1 +
 drivers/perf/arm_pmuv3.c                      |  69 +-
 drivers/watchdog/sbsa_gwdt.c                  |  12 +-
 drivers/watchdog/watchdog_core.c              |  76 +++
 include/linux/cpuhotplug.h                    |   7 +
 include/linux/nmi.h                           |  52 ++
 include/linux/perf/arm_pmu.h                  |   2 +
 include/linux/perf/arm_pmuv3.h                |   5 +
 include/linux/watchdog.h                      |  30 +
 kernel/Makefile                               |   1 +
 kernel/cpu.c                                  | 129 +++-
 kernel/watchdog.c                             | 634 +++++++++++++++++-
 kernel/watchdog_kunit.c                       | 452 +++++++++++++
 kernel/watchdog_perf.c                        |  62 ++
 lib/Kconfig.debug                             |  15 +
 25 files changed, 1982 insertions(+), 57 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 arch/arm64/include/uapi/asm/kvm_para.h
 create mode 100644 kernel/watchdog_kunit.c

-- 
2.32.0


