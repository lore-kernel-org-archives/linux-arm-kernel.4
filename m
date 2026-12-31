Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C62606A698
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 07:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J6x4N8ZA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EieZCqlB4QVDAlTB7HmYDCppEQqEIgQQop8Y05M9bIY=; b=J6x4N8ZA7l4dcOqjns/v8w8bgS
	bnj7spaOnVFiAmnJRBFOnMyzEEUeWeKgQLmjzZydN8V9DeTyAsO/xgxQXWU8/n24snY+rJ1NYaC2f
	jI9B08moDGSydnF9aeXMIK0YOIaFPkor002rthvnTItUJQBtBFGkicr/kGPnBE+8Jg9MOzST8h45G
	19XwCkr21+552s89bYv5A6MXNfYsNgUnDy/JGCy/GbCN0napruvvKD7hE/1tx5TfWiWWsp5gp+SWC
	xFgp2fMbu0DJMnj5+FqgdEF61KCKIqCe+eHZlY3/zmANvDq09SqRohIWwOrddy1mH0ajNtYSfyRQN
	yMJbMcoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAdI-00000006zsw-2bYy;
	Thu, 31 Dec 2026 07:31:32 +0000
Received: from mail-pg1-f176.google.com ([209.85.215.176])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAdB-00000006zsJ-0zws
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 07:31:31 +0000
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd69954c755so6022339a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 23:31:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702284; x=1799307084;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EieZCqlB4QVDAlTB7HmYDCppEQqEIgQQop8Y05M9bIY=;
        b=zk5VPnw0X/plPf0BAnfvPxl3kWrUCgb3TXO46Xo5AychQikSDrFHl5bBNsv+Gn1ztk
         DleoyG/pZ9BnhJ7M8NuK0T1bULMS38hT+VWYHPdlENo/cbQfh0EkwQRck0eMGaRU7Jq/
         JgblbeCjbs8y6V41IxiRegDHx9vGyQBzdvEzImI/KfS/rq3Z6cGnYk7tY9ysZN5Pf75Z
         VyNH7ZDPTUloHu5qML4Y7EIQKWLFE4aWThoTO9ec+ESYZIH1DR5mvGH207Dpl6AEDTVm
         AW2aruL0HYsEMJVOwjMy7ho5g1PxMWf0LFZQOE266ZogNMwDR6KAySblke5v+Zwr+aBI
         +kQg==
X-Forwarded-Encrypted: i=1; AL+hErHv0mSfOqZ07TyfxMqmH0Im31P4/Cc2klOafu1x1kZ9sUL/wlbxu620NiBDJPGU+0E0Wa1Er5DYT3Cmt21qe8p/@lists.infradead.org
X-Gm-Message-State: AB4q+uFmZ1QZLDaZ1ftAygsjbfMArRpFYrnpf0NRXWFsdRwy+eTwrYWM
	oSGV8xNGD0i9KPRXuV1q6gqg01Kkgyg7bk48dFKeTveoMtJxrnHo/0FXYRYeZXNEbgw=
X-Gm-Gg: AZFdTZcFsl/VKrMloC5oCqWYmak6ugy3WPFYkYVglVbWZh7OtshG9YzVFcyrqvmkzXo
	QDhEtfmaotbBcRjo1W7SfYgeSO05ADuoYs46fBtJP0LB+HLp1u5LEM96dPEdmybfogvgYPo1app
	HXpAv9YIPfTQLFUm0mHbFSrWbKfl65lPb0mBBLH1zuVt3kdapav/jpn2ORISIs1ZWZ+KGOxTQWM
	EtXRGeeeu0eeOrqDrjm4810LKJm9RUT2NSdynGgINzxxxpPdYZ9pr743CGJ0+lzrkKzjZnhhz0P
	t2q7c809h7RRftj4i5oqyAJ5giDZjXquvg8yc/5IW56pQ3HEyseV3JoZjwKay9K1MC6r+9wgE6o
	MyBnBIfxzWY0fWdpID7MHEHM4W/azwQCr5LvUJLPXkt5pl2zy9IpZXBUsjfU7Bk3zlf6atvF/Yp
	UyqJgl46Xz+BFeaE3gUuZnfihbFyLXWlQx269CU6vQ+2tfbPCJcx146XRxfUGLfWoMY38QM9oPe
	ybna1mwwGsWfBXOuRwlQED7gtWdJ87V622vhbDuAmnuT0bC6QHQd3yOYz/RTwm7hR8vj0zgDnKx
	4RRB6+BaMPz+JNNbexfeknJV2bQTEegkXPeaUQV/Hh7Ufc1pL9rdN8PzEEigivbqoTFT6Potw5n
	VsQ==
X-Received: by 2002:a17:90a:c10f:b0:3bb:f26d:4b56 with SMTP id 98e67ed59e1d1-3bbf26d4c06mr19443641a91.13.1798702283604;
        Wed, 30 Dec 2026 23:31:23 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm45676663a91.11.2026.12.30.23.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:31:23 -0800 (PST)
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
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH v5 0/7] arm64/watchdog: close hardlockup detection and debuggability blind spots
Date: Thu, 31 Dec 2026 15:31:04 +0800
Message-Id: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_233125_286314_9F0B9C1A 
X-CRM114-Status: GOOD (  13.51  )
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

This v5 series hardens all 7 patches based on multi-round per-patch
blind review, module/Kconfig build-matrix verification, and QEMU
regression testing:

- Patch 1 (watchdog touch budget): default watchdog_touch_budget to 0
  (opt-in to preserve legacy touch_nmi_watchdog() semantics), scale
  exemptions by watchdog_hardlockup_miss_thresh across buddy and perf
  detectors, serialize buddy per-CPU state updates, and gate buddy
  checks around CPU hotplug teardown.
- Patch 2 (arm64 paravirt PV_TIME_ST): initialize per-CPU stolen-time
  baselines before publishing reg->kaddr under raw_spin_lock_irqsave()
  (unpublishing via RCU before teardown), sample (stolen_time,
  monotonic_ns) consistently, cap the pause threshold against lockup,
  RCU CPU stall (rcu_jiffies_till_stall_check() / 2), and workqueue
  watchdog (wq_watchdog_thresh_secs() / 2) timeouts, and drop stray
  static_key redeclarations.
- Patch 3 (WDOG_STOP_ON_PANIC / sbsa_gwdt): add WDOG_ATOMIC_PANIC_STOP
  so only lockless, atomic-safe ops->stop() callbacks execute from the
  INT_MAX atomic panic notifier, publish WDOG_HW_RUNNING before
  ops->start() (clearing on error), and document
  crash_kexec_post_notifiers.
- Patch 4 (cpu/hotplug AP stall): select st->thread vs
  idle_thread_get(cpu) strictly by caller context independently of
  cpu_online(cpu) while gating trigger_single_cpu_backtrace() on
  cpu_online(cpu).
- Patch 5 (arm_pmuv3 cycle counter reservation): make
  reserve_cycle_for_watchdog read-only (0444), document
  arm_pmuv3.reserve_cycle_for_watchdog= in kernel-parameters.txt, add
  memory-barrier pairing comments for cpu_irq/cpu_irq_ops release/
  acquire ordering, and tighten per-PMU NMI and chained-counter checks.
- Patch 6 (cross-CPU idle diagnostics & nohz_full heartbeat): report
  factual remote idle_cpu= and tick_stopped= state without heuristic
  labels, and prefer HK_TYPE_KERNEL_NOISE / HK_TYPE_DOMAIN housekeeping
  CPUs with an unpinned 1 Hz timer and unbound system_dfl_long_wq.
- Patch 7 (KUnit & LKDTM tests): keep upstreamable LKDTM fault-injection
  triggers (HARDLOCKUP_TOUCH, HARDLOCKUP_DAIF, HARDLOCKUP_WFI,
  HARDLOCKUP_ALLCPU, CPUHP_AP_STALL, NOHZ_HB_STALL) and 11 KUnit test
  cases verified both built-in and as loadable modules.

Verified on arm64 across 4 configurations (CONFIG_KUNIT=y buddy,
CONFIG_HARDLOCKUP_DETECTOR_PERF=y, CONFIG_KUNIT=n, and CONFIG_MODULES=y
with CONFIG_LKDTM=m + CONFIG_WATCHDOG_KUNIT_TEST=m + modpost: 0 errors),
QEMU KUnit 11/11 PASS plus runtime fault-injection scenarios, and
scripts/checkpatch.pl --strict (0 errors, 0 code warnings).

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

 .../admin-guide/kernel-parameters.txt         |  55 ++
 Documentation/admin-guide/sysctl/kernel.rst   |  33 +
 .../watchdog/watchdog-parameters.rst          |  11 +
 arch/arm64/include/asm/kvm_para.h             |  32 +
 arch/arm64/include/asm/paravirt.h             |   9 +
 arch/arm64/include/uapi/asm/Kbuild            |   2 -
 arch/arm64/include/uapi/asm/kvm_para.h        |  11 +
 arch/arm64/kernel/paravirt.c                  | 509 ++++++++++-
 drivers/misc/lkdtm/bugs.c                     | 173 ++++
 drivers/perf/arm_pmu.c                        |  48 +-
 drivers/perf/arm_pmu_acpi.c                   |   1 +
 drivers/perf/arm_pmuv3.c                      | 122 ++-
 drivers/watchdog/sbsa_gwdt.c                  |  12 +-
 drivers/watchdog/watchdog_core.c              | 106 ++-
 drivers/watchdog/watchdog_dev.c               |  14 +-
 include/linux/cpuhotplug.h                    |   7 +
 include/linux/nmi.h                           |  53 ++
 include/linux/perf/arm_pmu.h                  |   2 +
 include/linux/perf/arm_pmuv3.h                |   5 +
 include/linux/rcutiny.h                       |   1 +
 include/linux/rcutree.h                       |   2 +
 include/linux/watchdog.h                      |  30 +
 include/linux/workqueue.h                     |   4 +
 kernel/Makefile                               |   1 +
 kernel/cpu.c                                  | 136 ++-
 kernel/rcu/tree_stall.h                       |  12 +
 kernel/watchdog.c                             | 820 +++++++++++++++++-
 kernel/watchdog_kunit.c                       | 536 ++++++++++++
 kernel/watchdog_perf.c                        | 166 +++-
 kernel/workqueue.c                            |  13 +
 lib/Kconfig.debug                             |  16 +
 31 files changed, 2849 insertions(+), 93 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 arch/arm64/include/uapi/asm/kvm_para.h
 create mode 100644 kernel/watchdog_kunit.c


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.39.5 (Apple Git-154)


