Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8403A606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 06:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m7p2W3vm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eCBKC/BCW/VloBzvdI0iX7r6Gbu4jIzeA1N8YVOSBwM=; b=m7p2W3vmkPtCLqgQcy2nR5s5Sc
	hJxiVnuODQnkh1PEGelUW0Cu9HW0akf9BCxCr2/csIxPZg+6fBoGN3x/0LR/oTXJQQzXZ1RXt+MkA
	VeKYY5y58tf7x6p9+di+Zi0YPG3Wd/+vrqF6p587QqE3p96w61Z45/Vo611m8hslHFiZzuMWs+PkV
	bgrk29fu0+M34xPwHK98+Kps7lr0Zw4p3mOsR5CfRwrb3P2gN8OnzvWtGLXArY8JQTSlnhISl+j/K
	pX5+1exUWompw+2sAkykF3ttbVuC3ptX4dAW4C8yxSNKN37DgwcxLwFHUTWv/Y6Q+pO5B0h275fM3
	xH8p/XSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQos-00000003Tpf-0qdc;
	Tue, 29 Dec 2026 06:36:26 +0000
Received: from mail-pf1-f173.google.com ([209.85.210.173])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQom-00000003TpC-3JJV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 06:36:25 +0000
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so2483712b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 22:36:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526179; x=1799130979;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eCBKC/BCW/VloBzvdI0iX7r6Gbu4jIzeA1N8YVOSBwM=;
        b=bMRn4wyWULe8uugwdWamPwDhKDSe4fGtlXTYHK6LUiqahub8dJf3jWptXM+WIOva9G
         gifOr9BpV4hFt0yXduTjeKF7uggcA1eDquJQlU1pCpSH5MHPABpHkh5mGTah//7gl623
         DMdKOLsV9N70pGvDGQTYmksAOWdfo2vMI6uKxYOSEixnpn+kGtoV0F+8aCCl1zjlAeEN
         MkeHhELwQ+GTiPE7GUGlHGiSryQVlgwZhPczeYQWGLaYfSr0qFUEvP+/PYNzkA1sgWo6
         eGTykJyqpHGEoZcz/0UP3XoRvgDzLRo5cY/aeQjrOtdzdQwlGMWPspTLP5g3z6Yy9lgj
         O90Q==
X-Forwarded-Encrypted: i=1; AL+hErErkpTYucWLvYesHV54Jc3irRBTVrQQagJTmHBjCAqDXrDDL7pzEUO6SWq+wErPGDhzC8PME75LIANHgdIMfrmx@lists.infradead.org
X-Gm-Message-State: AB4q+uH3XWDQZGXQPz9J+onNWdnYHxQi3d9vsCnkM/v1s1b+ogDl9dPz
	mGZDuL3PcESHPTWNgb0WhxkY69ktC3eX2jcXfJLmOjSrkWIGANiXoFuN
X-Gm-Gg: AZFdTZe8Dk13XEIumy+UD/EZ1770MwDP9JDAjneC6+fs1IAu3XvuWBmg/mYmAk1Gzyt
	KYqLv1KkUkoelJV6x+w4wIqODkz2jOre/Iwltm4+gbBCejSuYHnc6QGdT/i6eQUGqIFo/NfOTC2
	GabQNW3+jGpY5GLgyXogBcpQAop1q8yYPSPVjohPlnkI7nliloQbUj5OdYZxoKs6oGgi+2Lp6lb
	un0Tpe+45Gb7ctAb4/QTp4AvnBKZU3vrQ57Hz58KjYjNHUyRsZ909tTuM50iDmYZjt41pxfepU7
	mKR6L9GhKB0CG/Cyhb+jeyK2dCoFJXKR7tmYMx/UiUceVBpwjneUmzQq9MiYXMSQABWXc3e62RD
	4Z5+GcUyAgkKAdfYv18yhuwFS1IbcAJbZt94I6buSzxohaE1rmeiu9GyZu8OdU4oEzWjEj6GNNz
	BiqH+EhX1WIow6sIG2JCeY8wOs2VFm4+2L28u6FBpg8bKT1V4jvxP7HbAN8XZnOe4CcoqTAubqc
	IhY7K+H9Ew0VGk0NgDouw+nPyNC/1eesKLgmKWS5ObZgmkFqAGF+nqGpo1uinpcjvWVRPDQj2QV
	S05uSiKk9xeNyhkL4fwjcjg8qjgrB52psC8Nz5zCx4CaO3t7pS+FhePVPDGQASbZ9rMEp8vdVz0
	S
X-Received: by 2002:a05:6a00:2d04:b0:8e0:8606:43d7 with SMTP id d2e1a72fcca58-8f274d89399mr16481569b3a.35.1798526178933;
        Mon, 28 Dec 2026 22:36:18 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm22178098b3a.21.2026.12.28.22.36.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:36:18 -0800 (PST)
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
Subject: [PATCH v4 0/7] arm64/watchdog: close hardlockup detection and debuggability blind spots
Date: Tue, 29 Dec 2026 14:36:00 +0800
Message-Id: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_223620_861497_50F4E653 
X-CRM114-Status: GOOD (  15.47  )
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This v4 series addresses all 33 confirmed findings reported by sashiko-bot
on v3 plus 7 additional issues caught by our upgraded per-patch blind
multi-domain review pipeline:

- Patch 1 (watchdog touch budget): reset hrtimer_interrupts_missed on
  touch-state reset, avoid persisting missed-adjusted consec on rejection,
  preserve buddy monotonicity without fast-forwarding, fix buddy_grace
  progress tracking, and close buddy hotplug RMW races with per-CPU check
  locking and buddy-check disable before hrtimer_cancel().
- Patch 2 (arm64 paravirt PV_TIME_ST): widen burst run-time gate for
  timer jitter, refresh baseline at 1Hz during normal execution without
  latching on cumulative steal, cap thresh_ns against rcu_cpu_stall_timeout,
  align with x86 per-vCPU guest-paused semantics, drop unused export, and
  define arm64_pv_steal_thresh_ns() before use for CONFIG_KUNIT=n builds.
- Patch 3 (WDOG_STOP_ON_PANIC / sbsa_gwdt): publish WDOG_HW_RUNNING
  before wdd->ops->start() (clearing on error) to close the cold-start
  panic race window.
- Patch 4 (cpu/hotplug AP stall): pass explicit ap_thread selector into
  wait_for_ap_thread() so parked st->thread is not dumped when AP is still
  in idle.
- Patch 5 (arm_pmuv3 cycle counter reservation): fix signed-to-unsigned
  cpu >= nr_cpu_ids bug killing cpu < 0 path, fix partial-NMI PMU check,
  avoid stale hw.idx in chained-counter validation, replace sticky global
  fallback flag with per-CPU state, serialize reconfigure/cpumask readers
  locklessly via release/acquire counters, and add O(1) fast paths.
- Patch 6 (cross-CPU idle diagnostics & nohz_full heartbeat): switch
  monitor to unbound system_dfl_long_wq and unpinned mod_timer(), sample
  jiffies inside mon->lock, return int (-EINVAL/-EBUSY) with kernel-doc,
  validate !cpu_possible(cpu) across all APIs, document hotplug lock
  ordering, and tighten EXPORT_SYMBOL_GPL hygiene.
- Patch 7 (KUnit & LKDTM tests): use local_irq_disable() in
  lkdtm_HARDLOCKUP_WFI() to preserve pseudo-NMI, eliminate all
  migrate_disable() + cpus_read_lock() ABBA deadlocks via
  smp_call_function_single() kicks and proper lock ordering, add mutex +
  msleep_interruptible() in lkdtm_NOHZ_HB_STALL(), and align commit
  message count (11 KUnit cases).

Verified on arm64 (CONFIG_KUNIT=y, CONFIG_KUNIT=n, and
CONFIG_HARDLOCKUP_DETECTOR_PERF=y: 0 errors, 0 warnings), QEMU KUnit
11/11 PASS, checkpatch 0 errors, and per-patch blind review 7/7 APPROVED.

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
 arch/arm64/kernel/paravirt.c                  | 287 ++++++-
 drivers/misc/lkdtm/bugs.c                     | 166 +++++
 drivers/perf/arm_pmu.c                        |  36 +-
 drivers/perf/arm_pmu_acpi.c                   |   1 +
 drivers/perf/arm_pmuv3.c                      |  86 ++-
 drivers/watchdog/sbsa_gwdt.c                  |  12 +-
 drivers/watchdog/watchdog_core.c              |  76 ++
 drivers/watchdog/watchdog_dev.c               |  10 +-
 include/linux/cpuhotplug.h                    |   7 +
 include/linux/nmi.h                           |  52 ++
 include/linux/perf/arm_pmu.h                  |   2 +
 include/linux/perf/arm_pmuv3.h                |   5 +
 include/linux/watchdog.h                      |  30 +
 kernel/Makefile                               |   1 +
 kernel/cpu.c                                  | 132 +++-
 kernel/watchdog.c                             | 698 +++++++++++++++++-
 kernel/watchdog_kunit.c                       | 479 ++++++++++++
 kernel/watchdog_perf.c                        | 119 ++-
 lib/Kconfig.debug                             |  15 +
 26 files changed, 2282 insertions(+), 78 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 arch/arm64/include/uapi/asm/kvm_para.h
 create mode 100644 kernel/watchdog_kunit.c

-- 
2.32.0


