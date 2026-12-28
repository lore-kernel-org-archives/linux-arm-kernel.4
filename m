Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8964D606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T0kt8yXo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Aq/lncOHFMJZekXBqobMZrysJGNSYSlwTtPD7ZjZquQ=; b=T0kt8yXoynoh56
	VrQuhn1kBO80Dhdff0xjbl3W00UGnLQwLnNUEtbhv4Hxp+Wf1ukQNAd8MbOJhAI0u8s3sIE81pxfP
	yVe97LMMbwxNvbHFAqPY7hyPPFCIj5GMnjU5R8Xez2T0b9BCadeuV121yolbRztipHGbMbTNhgh52
	jJt4pe9oD3fb/S2fIS0Hyk20RBPQ0cTnCGTgbY04wndKEOSAFUPnXt9omEL/8jrOH3pxu+KgJ+6mM
	hPClql5rM+suKBxXPjVj6mlIOtTgAOxqC1xwmo8WgrI61yUL98pYYYq0SU2h1KA9v6zv3T9m2YuUJ
	3CKb8wHGNwdR5OxB+jaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8rX-000000026wE-0aXU;
	Mon, 28 Dec 2026 11:25:59 +0000
Received: from mail-pj1-f52.google.com ([209.85.216.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8rU-000000026vG-22Fy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:25:57 +0000
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so3458959a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 03:25:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457156; x=1799061956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Aq/lncOHFMJZekXBqobMZrysJGNSYSlwTtPD7ZjZquQ=;
        b=WLSvoLREY784d0Fp3aHi4wdV5yEuRXVdWzSVngifo//YWmmV7Ixo3odlU3VGr6n0vd
         SPFM1lXCFRQqSOyyAIYzkYsMqvZIDvFS7Ad7GwaosfyFXVjSujWcwGU4Sha1QrjyzcGe
         yBRn0x9EFq6UI5SKgMNVaftWdP1Cg6Kv1wGtzaNbnwv40On5gRhFUwVf1W3B039xU+WY
         nfVjWWtliCtQo9fgyv8M1d6KuiveTIeCklxcs1EjUCMfLD3hzsQex4/A8rqLatkiSOxD
         uyfncW7WjOogEa8aLm94/66w7F56engyK4rdx+6vD/kli8SMWGgafDaTvGlEdYGzIwSh
         uYDQ==
X-Forwarded-Encrypted: i=1; AL+hErHDtd8z0vRweLvatcIPCAuCZd12u2rOtxXObkelxG24iisnYb5NGH1GMr2+rCHRdI3TMMTisSEYEgOgv9MatUkq@lists.infradead.org
X-Gm-Message-State: AB4q+uEZ04Pi0bVxtU/1YKb3FPnbFijeGo/XhXuUzIo7zA1F+cNGdWaN
	0gNQICWQFTl6DFE7VLozsKJ0si1ba/qtJ/o/xjJrP1NbstBzPUYLY2Fh
X-Gm-Gg: AZFdTZd0FFLg0zf+OMI/RlHRDXnE+hYeCZT7Qv2W72fW50aolAXV8eUkyTBacmiwaOH
	8GHbXdeKaVkSeEhBSSJBODh+gVIb3u8a27m7BRPMCXL3XefhtY0Gg78RK7OOz8uUJAdNDmqDQjS
	PnBPOb+is/Gol7I1kVgK+8ygM2Ve5JPKTPzqqBgk8zALnjegmqoIMAPOcVPep6/x3np6LWyQvhI
	soGmJ7OpoB3H4IGIqLPsK/vFa5Jy7JOHSnfFa5+GWaYUfbDAW9TcCiq3lx5jpa+eOMHlxPkP3bC
	L5rADnCXDfrygL0sOtfDY1IKRVv6j0fnHt0WkqFpdE++VLUq4Yt4aTy2i4yq7Cz+G7XdcYSRdKt
	JiYSuphqVRc63kRhC5U9xArT88kW8ApIFjKgfIeZ0jhpAAOGrMLb3SclF7X1wC16PiipQFDjwbc
	eHZDjpPyevBA6PRqB30udS3WsctJvhSZTCwPJaRRGhIomeHkpS9LlfPRw2s/v7o1TAfZKEZnpxZ
	NR2+ILglmGNpKcBv5+nD+Qz61Ze7rfS6/xBjbmxt75OCRkGC6Q6iBnOeZpyo1agehzqhnrpAPwx
	34o0fj0xiHhe2SlKHiVR6eC+2MsRX7UPcFieRTjYDjWuyMWFsU9/fZOLmUXer1ic3UKB3jj1hxt
	t
X-Received: by 2002:a17:90a:e70d:b0:3b9:4926:7df2 with SMTP id 98e67ed59e1d1-3bbbb6b57ccmr18410394a91.31.1798457155220;
        Mon, 28 Dec 2026 03:25:55 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm15611552a91.7.2026.12.28.03.25.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:25:54 -0800 (PST)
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
Subject: [PATCH v2 4/7] cpu/hotplug: add AP state transition stall timeout and backtrace diagnostics
Date: Mon, 28 Dec 2026 19:23:06 +0800
Message-Id: <20261228112309.71726-5-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228112309.71726-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_032556_530500_22466F0D 
X-CRM114-Status: GOOD (  26.17  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During CPU hotplug bringup or teardown, the lockup detector on the
target AP is offline or not yet active. Because wait_for_ap_thread()
waits indefinitely with wait_for_completion(), an AP wedged in a
CPUHP_AP_* callback causes a silent hang on the control CPU without
identifying the stuck state or capturing the AP's stack.

Add a configurable core parameter cpuhp_ap_timeout (default 15 seconds,
0 disables) and poll completion in wait_for_ap_thread() using
wait_for_completion_timeout() with overflow-safe clamping. Upon
timeout, log the exact CPU number, state ID, step name, direction, and
elapsed seconds, dump st->thread via sched_show_task() (covering
sleepable callbacks), and invoke trigger_single_cpu_backtrace(cpu)
when cpu_online(cpu) is true (capped to 3 attempts so an unresponsive
AP does not stall the control CPU indefinitely), while preserving state
machine integrity until the AP completes.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         |   8 ++
 include/linux/cpuhotplug.h                    |   7 ++
 kernel/cpu.c                                  | 118 +++++++++++++++---
 3 files changed, 117 insertions(+), 16 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index e2aa90614d71..a6869aca7697 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1050,6 +1050,14 @@ Kernel parameters
 				  keep the firmware configuration (default)
 			An unrecognized value is ignored with a warning.
 
+	cpuhp_ap_timeout=
+			[KNL,SMP]
+			Format: <uint>
+			Timeout interval in seconds for waiting on a target
+			AP thread to complete a CPU hotplug state transition
+			before logging the stuck cpuhp step and triggering a
+			single-CPU backtrace (default: 15, 0 disables).
+
 	cpuidle.off=1	[CPU_IDLE]
 			disable the cpuidle sub-system
 
diff --git a/include/linux/cpuhotplug.h b/include/linux/cpuhotplug.h
index 1b6dba159bb2..3906a79ae967 100644
--- a/include/linux/cpuhotplug.h
+++ b/include/linux/cpuhotplug.h
@@ -496,6 +496,13 @@ static inline int cpuhp_state_remove_instance_nocalls(enum cpuhp_state state,
 
 #ifdef CONFIG_SMP
 void cpuhp_online_idle(enum cpuhp_state state);
+#if IS_ENABLED(CONFIG_KUNIT)
+enum cpuhp_state cpuhp_ap_stall_state(bool single,
+				      enum cpuhp_state active_state,
+				      enum cpuhp_state cb_state,
+				      enum cpuhp_state cur_state);
+const char *cpuhp_ap_stall_step_name(enum cpuhp_state state);
+#endif
 #else
 static inline void cpuhp_online_idle(enum cpuhp_state state) { }
 #endif
diff --git a/kernel/cpu.c b/kernel/cpu.c
index cb08b1784f54..f2aa690411fc 100644
--- a/kernel/cpu.c
+++ b/kernel/cpu.c
@@ -8,6 +8,7 @@
 #include <linux/init.h>
 #include <linux/notifier.h>
 #include <linux/sched/signal.h>
+#include <linux/sched/debug.h>
 #include <linux/sched/hotplug.h>
 #include <linux/sched/isolation.h>
 #include <linux/sched/task.h>
@@ -27,6 +28,8 @@
 #include <linux/lockdep.h>
 #include <linux/tick.h>
 #include <linux/irq.h>
+#include <kunit/visibility.h>
+#include <linux/moduleparam.h>
 #include <linux/nmi.h>
 #include <linux/smpboot.h>
 #include <linux/relay.h>
@@ -58,6 +61,7 @@
  *		single entry callback for install/remove
  * @last:	For multi-instance rollback, remember how far we got
  * @cb_state:	The state for a single callback (install/uninstall)
+ * @active_state: Currently executing callback state, or CPUHP_INVALID
  * @result:	Result of the operation
  * @ap_sync_state:	State for AP synchronization
  * @done_up:	Signal completion to the issuer of the task for cpu-up
@@ -76,6 +80,7 @@ struct cpuhp_cpu_state {
 	struct hlist_node	*node;
 	struct hlist_node	*last;
 	enum cpuhp_state	cb_state;
+	enum cpuhp_state	active_state;
 	int			result;
 	atomic_t		ap_sync_state;
 	struct completion	done_up;
@@ -85,6 +90,9 @@ struct cpuhp_cpu_state {
 
 static DEFINE_PER_CPU(struct cpuhp_cpu_state, cpuhp_state) = {
 	.fail = CPUHP_INVALID,
+#ifdef CONFIG_SMP
+	.active_state = CPUHP_INVALID,
+#endif
 };
 
 #ifdef CONFIG_SMP
@@ -154,6 +162,19 @@ static bool cpuhp_step_empty(bool bringup, struct cpuhp_step *step)
 	return bringup ? !step->startup.single : !step->teardown.single;
 }
 
+#ifdef CONFIG_SMP
+static inline void cpuhp_set_active_state(struct cpuhp_cpu_state *st,
+					  enum cpuhp_state state)
+{
+	WRITE_ONCE(st->active_state, state);
+}
+#else
+static inline void cpuhp_set_active_state(struct cpuhp_cpu_state *st,
+					  enum cpuhp_state state)
+{
+}
+#endif
+
 /**
  * cpuhp_invoke_callback - Invoke the callbacks for a given state
  * @cpu:	The cpu for which the callback should be invoked
@@ -186,6 +207,8 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		return 0;
 	}
 
+	cpuhp_set_active_state(st, state);
+
 	if (!step->multi_instance) {
 		WARN_ON_ONCE(lastp && *lastp);
 		cb = bringup ? step->startup.single : step->teardown.single;
@@ -193,7 +216,7 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		trace_cpuhp_enter(cpu, st->target, state, cb);
 		ret = cb(cpu);
 		trace_cpuhp_exit(cpu, st->state, state, ret);
-		return ret;
+		goto out;
 	}
 	cbm = bringup ? step->startup.multi : step->teardown.multi;
 
@@ -203,7 +226,7 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		trace_cpuhp_multi_enter(cpu, st->target, state, cbm, node);
 		ret = cbm(cpu, node);
 		trace_cpuhp_exit(cpu, st->state, state, ret);
-		return ret;
+		goto out;
 	}
 
 	/* State transition. Invoke on all instances */
@@ -220,18 +243,19 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 				goto err;
 
 			*lastp = node;
-			return ret;
+			goto out;
 		}
 		cnt++;
 	}
 	if (lastp)
 		*lastp = NULL;
-	return 0;
+	ret = 0;
+	goto out;
 err:
 	/* Rollback the instances if one failed */
 	cbm = !bringup ? step->startup.multi : step->teardown.multi;
 	if (!cbm)
-		return ret;
+		goto out;
 
 	hlist_for_each(node, &step->list) {
 		if (!cnt--)
@@ -245,6 +269,8 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		 */
 		WARN_ON_ONCE(rollback_ret);
 	}
+out:
+	cpuhp_set_active_state(st, CPUHP_INVALID);
 	return ret;
 }
 
@@ -266,10 +292,70 @@ static bool cpuhp_is_ap_state(enum cpuhp_state state)
 	return state > CPUHP_BRINGUP_CPU && state != CPUHP_TEARDOWN_CPU;
 }
 
-static inline void wait_for_ap_thread(struct cpuhp_cpu_state *st, bool bringup)
+static unsigned int cpuhp_ap_timeout = 15;
+core_param(cpuhp_ap_timeout, cpuhp_ap_timeout, uint, 0644);
+
+VISIBLE_IF_KUNIT enum cpuhp_state
+cpuhp_ap_stall_state(bool single, enum cpuhp_state active_state,
+		     enum cpuhp_state cb_state, enum cpuhp_state cur_state)
+{
+	if (active_state != CPUHP_INVALID)
+		return active_state;
+	return single ? cb_state : cur_state;
+}
+EXPORT_SYMBOL_IF_KUNIT(cpuhp_ap_stall_state);
+
+VISIBLE_IF_KUNIT const char *cpuhp_ap_stall_step_name(enum cpuhp_state state)
+{
+	struct cpuhp_step *step;
+
+	if (state < CPUHP_OFFLINE || state > CPUHP_ONLINE)
+		return "unnamed";
+	step = cpuhp_get_step(state);
+	return (step && step->name) ? step->name : "unnamed";
+}
+EXPORT_SYMBOL_IF_KUNIT(cpuhp_ap_stall_step_name);
+
+static inline void wait_for_ap_thread(unsigned int cpu,
+				      struct cpuhp_cpu_state *st, bool bringup)
 {
 	struct completion *done = bringup ? &st->done_up : &st->done_down;
-	wait_for_completion(done);
+	unsigned int bt_count = 0;
+	u64 elapsed = 0;
+
+	for (;;) {
+		unsigned int timeout_sec = READ_ONCE(cpuhp_ap_timeout);
+		enum cpuhp_state state;
+
+		if (!timeout_sec) {
+			wait_for_completion(done);
+			return;
+		}
+
+		timeout_sec = min_t(unsigned int, timeout_sec,
+				    INT_MAX / HZ - 1);
+		if (wait_for_completion_timeout(done,
+						secs_to_jiffies(timeout_sec)))
+			return;
+
+		elapsed += timeout_sec;
+		state = cpuhp_ap_stall_state(READ_ONCE(st->single),
+					     READ_ONCE(st->active_state),
+					     READ_ONCE(st->cb_state),
+					     /* AP updates st->state with plain writes */
+					     data_race(READ_ONCE(st->state)));
+
+		pr_emerg("cpuhp: CPU%u stuck in state %d (%s) during %s for %llus\n",
+			 cpu, state, cpuhp_ap_stall_step_name(state),
+			 bringup ? "bringup" : "teardown", elapsed);
+		if (bt_count < 3) {
+			bt_count++;
+			if (st->thread)
+				sched_show_task(st->thread);
+			if (cpu_online(cpu))
+				trigger_single_cpu_backtrace(cpu);
+		}
+	}
 }
 
 static inline void complete_ap_thread(struct cpuhp_cpu_state *st, bool bringup)
@@ -763,7 +849,7 @@ cpuhp_reset_state(int cpu, struct cpuhp_cpu_state *st,
 }
 
 /* Regular hotplug invocation of the AP hotplug thread */
-static void __cpuhp_kick_ap(struct cpuhp_cpu_state *st)
+static void __cpuhp_kick_ap(unsigned int cpu, struct cpuhp_cpu_state *st)
 {
 	if (!st->single && st->state == st->target)
 		return;
@@ -776,7 +862,7 @@ static void __cpuhp_kick_ap(struct cpuhp_cpu_state *st)
 	smp_mb();
 	st->should_run = true;
 	wake_up_process(st->thread);
-	wait_for_ap_thread(st, st->bringup);
+	wait_for_ap_thread(cpu, st, st->bringup);
 }
 
 static int cpuhp_kick_ap(int cpu, struct cpuhp_cpu_state *st,
@@ -786,10 +872,10 @@ static int cpuhp_kick_ap(int cpu, struct cpuhp_cpu_state *st,
 	int ret;
 
 	prev_state = cpuhp_set_state(cpu, st, target);
-	__cpuhp_kick_ap(st);
+	__cpuhp_kick_ap(cpu, st);
 	if ((ret = st->result)) {
 		cpuhp_reset_state(cpu, st, prev_state);
-		__cpuhp_kick_ap(st);
+		__cpuhp_kick_ap(cpu, st);
 	}
 
 	return ret;
@@ -800,7 +886,7 @@ static int bringup_wait_for_ap_online(unsigned int cpu)
 	struct cpuhp_cpu_state *st = per_cpu_ptr(&cpuhp_state, cpu);
 
 	/* Wait for the CPU to reach CPUHP_AP_ONLINE_IDLE */
-	wait_for_ap_thread(st, true);
+	wait_for_ap_thread(cpu, st, true);
 	if (WARN_ON_ONCE((!cpu_online(cpu))))
 		return -ECANCELED;
 
@@ -1159,7 +1245,7 @@ cpuhp_invoke_ap_callback(int cpu, enum cpuhp_state state, bool bringup,
 	st->cb_state = state;
 	st->single = true;
 
-	__cpuhp_kick_ap(st);
+	__cpuhp_kick_ap(cpu, st);
 
 	/*
 	 * If we failed and did a partial, do a rollback.
@@ -1168,7 +1254,7 @@ cpuhp_invoke_ap_callback(int cpu, enum cpuhp_state state, bool bringup,
 		st->rollback = true;
 		st->bringup = !bringup;
 
-		__cpuhp_kick_ap(st);
+		__cpuhp_kick_ap(cpu, st);
 	}
 
 	/*
@@ -1330,7 +1416,7 @@ static int takedown_cpu(unsigned int cpu)
 	 *
 	 * Wait for the stop thread to go away.
 	 */
-	wait_for_ap_thread(st, false);
+	wait_for_ap_thread(cpu, st, false);
 	BUG_ON(st->state != CPUHP_AP_IDLE_DEAD);
 
 	/* Interrupts are moved away from the dying cpu, reenable alloc/free */
@@ -1457,7 +1543,7 @@ static int __ref _cpu_down(unsigned int cpu, int tasks_frozen,
 	if (ret && st->state < prev_state) {
 		if (st->state == CPUHP_TEARDOWN_CPU) {
 			cpuhp_reset_state(cpu, st, prev_state);
-			__cpuhp_kick_ap(st);
+			__cpuhp_kick_ap(cpu, st);
 		} else {
 			WARN(1, "DEAD callback error for CPU%d", cpu);
 		}
-- 
2.32.0


