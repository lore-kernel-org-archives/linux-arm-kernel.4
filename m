Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDCF606A698
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 07:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=12oEEMMq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c9diZhIzwcVaMvTQez/jEdlUWFb+P+gCOtd+VeeklcI=; b=12oEEMMqZq4ALv
	+XkciaO9T3pvHHRfVraOdTw3KKmalXsJ5IP/su1IzO97hsjGWSCTJRBfr7NQAPJRhx362+PJCAkWc
	+4JBW360oyDMogIgpv9MATeYfhLGx9sem/J1HDZ8+TpYQoAM3vjohAu9N/jl43G1u4BtOcxz5D/rf
	zpkdDvCnuDvXCuqY+5l0TZKmpFX5tMQ8lzvi1fUpgp1MhHDWSAngAA0vJBD76xy37G2GbNmfSpKSt
	T6uP+e1pWdgT7LkFTp0UAK3FyirRiTJN3DXp4ctImCRXtJzPjuRrTfUDoD6r53E4hd0Mmi8iu+4VW
	qNuEASjqm0l1Ei8ZWdKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAds-0000000709T-1I4B;
	Thu, 31 Dec 2026 07:32:08 +0000
Received: from mail-pj1-f43.google.com ([209.85.216.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAdm-0000000705z-3CXQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 07:32:04 +0000
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so3584698a91.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 23:32:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702322; x=1799307122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9diZhIzwcVaMvTQez/jEdlUWFb+P+gCOtd+VeeklcI=;
        b=FTW5VvNV9X+kt2lE91F8eCCujDTm9XT9iYlr4Wx/P6gSq2uGPmCffRGfDfYSo2wJgE
         rfgrGqPCoCTfesO3ugMaN4WYTrOP0GYfOoonVzNZOtOe6bEyoyJ2reoYnAOi+0Nx0nPs
         Js2ETJxQWQti4PbkRTT/voz/Mrzn79qZ5nVgfNZ1GUO3wmHzLBAF5dRmEU3Bzn2iUh0f
         yMn/NCadD5duD4hrvGYmrkKbPLbKZ6W2aJI3abAyIsRWtqnz9/HgiwE8pFEzwDmo+u3T
         QhJN+3EgQeomc0BF7UhLKuiCbAX6K5OR6Oc7z3LTozhnsDif59dSnJaYTYgWQ6V/u3DA
         9aYg==
X-Forwarded-Encrypted: i=1; AL+hErH1Zmt0fwu8PDKW3G5/Rwn1zX3q+c6b6XX4U394m1VfLURDmhvpI8/JdrVotojLcmYP4iaboEF73NICrY69grP8@lists.infradead.org
X-Gm-Message-State: AB4q+uHaJcbG3L30lA0Xxb4hUuw06kwTkP7IbhgI4slhBD0ThVD4bY2A
	anOIJEFCXmNUOUzpPAG0XLGio7tSCTO72dcQMhXuCT7e8jNZeaQggWMy
X-Gm-Gg: AZFdTZcK8//eBMpMQQoplbFLKuHdVuaYFiE3HU4Qat7FHmnGmZ0ddQ7Mdri59hjpmAG
	NySuWEAzJx5WRcOCplMS4fOZcLzfGukU1sUXg/jwSd/6dZpQVNFKxsClKYNWRzUd3eO40f0rQwK
	O/j/9gJFCUorf5SPQ3996JPLJyqjdOmZM4wIzJLsjoBanIenbJdBy7IQfq6bnkj5ajMimKjIj8o
	IfbZ7UANeLUAyWu+gv4/xNjc/w3zvSsVhJLDTLCQdxr5G7HsYkcfYMz253zAhA5IDTL84kABLKn
	PZjNwEafZsKQcYOkRghT9UH025ftI57qyA4zjwXpWjwn88AfkEbF2CVHv6VzlRDfIUVvcA3aTjf
	x3vSlz/uUsSSd6/KinNTMikqXJIcAbjLDs6DnWaoaoMvn1oDPyD4rmNzzlu3NitdPBfVnhmDgYZ
	saoO4hfzAobDs/Dk6S4TsQkk8+j39hH0g+VyVBlb6WHAW91JCpKP3uaQb8A5IKeLCarHlLTcHR8
	lIDjRGMExnVT08DiHx7dZg1JaoRWou/CNkp07DJ9I4i+rE7/iKvRcGuLfsj+DYLgws/z/d6U2T2
	QT/FmA4p8OGJLqt9d6F23Zu3JFA8RjpFFn2KSNw1UUwbO2ulCsHCt6WIuL/SWblTKBT8REXqq5j
	reKTC4MQjpUbcHkNEljJ5wQ==
X-Received: by 2002:a17:90b:39a7:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3bbbb7c8e04mr23360347a91.41.1798702321309;
        Wed, 30 Dec 2026 23:32:01 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm45676663a91.11.2026.12.30.23.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:32:01 -0800 (PST)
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
Subject: [PATCH v5 4/7] cpu/hotplug: add AP state transition stall timeout and backtrace diagnostics
Date: Thu, 31 Dec 2026 15:31:08 +0800
Message-Id: <20261231073111.22366-5-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
References: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_233203_417346_05DBA448 
X-CRM114-Status: GOOD (  27.36  )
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
elapsed seconds. Select st->thread vs idle_thread_get(cpu) according to
whether the caller is waiting on the per-CPU cpuhp thread or the AP
idle task (independently of cpu_online(cpu)), while still invoking
trigger_single_cpu_backtrace(cpu) when cpu_online(cpu) is true, capping
each diagnostic path to 3 attempts while preserving state machine
integrity until the AP completes.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         |   8 ++
 include/linux/cpuhotplug.h                    |   7 +
 kernel/cpu.c                                  | 136 +++++++++++++++---
 3 files changed, 135 insertions(+), 16 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 662097fa8b1f..9c4afd981d28 100644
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
index cb08b1784f54..0a297c0fa590 100644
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
 
@@ -266,10 +292,88 @@ static bool cpuhp_is_ap_state(enum cpuhp_state state)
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
+static void wait_for_ap_thread(unsigned int cpu, struct cpuhp_cpu_state *st,
+			       bool bringup, bool ap_thread)
 {
 	struct completion *done = bringup ? &st->done_up : &st->done_down;
-	wait_for_completion(done);
+	unsigned int bt_count = 0, task_dump_count = 0;
+	ktime_t start = ktime_get();
+
+	for (;;) {
+		unsigned long timeout_sec = READ_ONCE(cpuhp_ap_timeout);
+		enum cpuhp_state state;
+		u64 elapsed;
+
+		if (!timeout_sec) {
+			wait_for_completion(done);
+			return;
+		}
+
+		timeout_sec = min_t(unsigned long, timeout_sec,
+				    MAX_JIFFY_OFFSET / HZ);
+		if (wait_for_completion_timeout(done,
+						secs_to_jiffies(timeout_sec)))
+			return;
+
+		elapsed = ktime_divns(ktime_sub(ktime_get(), start),
+				      NSEC_PER_SEC);
+		state = cpuhp_ap_stall_state(READ_ONCE(st->single),
+					     READ_ONCE(st->active_state),
+					     READ_ONCE(st->cb_state),
+					     /* AP updates st->state with plain writes */
+					     data_race(READ_ONCE(st->state)));
+
+		pr_emerg("cpuhp: CPU%u stuck in state %d (%s) during %s%s for %llus\n",
+			 cpu, state, cpuhp_ap_stall_step_name(state),
+			 bringup ? "bringup" : "teardown",
+			 READ_ONCE(st->rollback) ? " (rollback)" : "", elapsed);
+		if (task_dump_count < 3) {
+			struct task_struct *task;
+
+			task_dump_count++;
+			if (ap_thread) {
+				task = READ_ONCE(st->thread);
+			} else {
+				task = idle_thread_get(cpu);
+				if (IS_ERR_OR_NULL(task))
+					task = READ_ONCE(st->thread);
+			}
+			if (task)
+				sched_show_task(task);
+		}
+		if (cpu_online(cpu) && bt_count < 3) {
+			bt_count++;
+			trigger_single_cpu_backtrace(cpu);
+		}
+		if (task_dump_count >= 3 && (!cpu_online(cpu) || bt_count >= 3)) {
+			wait_for_completion(done);
+			return;
+		}
+	}
 }
 
 static inline void complete_ap_thread(struct cpuhp_cpu_state *st, bool bringup)
@@ -763,7 +867,7 @@ cpuhp_reset_state(int cpu, struct cpuhp_cpu_state *st,
 }
 
 /* Regular hotplug invocation of the AP hotplug thread */
-static void __cpuhp_kick_ap(struct cpuhp_cpu_state *st)
+static void __cpuhp_kick_ap(unsigned int cpu, struct cpuhp_cpu_state *st)
 {
 	if (!st->single && st->state == st->target)
 		return;
@@ -776,7 +880,7 @@ static void __cpuhp_kick_ap(struct cpuhp_cpu_state *st)
 	smp_mb();
 	st->should_run = true;
 	wake_up_process(st->thread);
-	wait_for_ap_thread(st, st->bringup);
+	wait_for_ap_thread(cpu, st, st->bringup, true);
 }
 
 static int cpuhp_kick_ap(int cpu, struct cpuhp_cpu_state *st,
@@ -786,10 +890,10 @@ static int cpuhp_kick_ap(int cpu, struct cpuhp_cpu_state *st,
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
@@ -800,7 +904,7 @@ static int bringup_wait_for_ap_online(unsigned int cpu)
 	struct cpuhp_cpu_state *st = per_cpu_ptr(&cpuhp_state, cpu);
 
 	/* Wait for the CPU to reach CPUHP_AP_ONLINE_IDLE */
-	wait_for_ap_thread(st, true);
+	wait_for_ap_thread(cpu, st, true, false);
 	if (WARN_ON_ONCE((!cpu_online(cpu))))
 		return -ECANCELED;
 
@@ -1159,7 +1263,7 @@ cpuhp_invoke_ap_callback(int cpu, enum cpuhp_state state, bool bringup,
 	st->cb_state = state;
 	st->single = true;
 
-	__cpuhp_kick_ap(st);
+	__cpuhp_kick_ap(cpu, st);
 
 	/*
 	 * If we failed and did a partial, do a rollback.
@@ -1168,7 +1272,7 @@ cpuhp_invoke_ap_callback(int cpu, enum cpuhp_state state, bool bringup,
 		st->rollback = true;
 		st->bringup = !bringup;
 
-		__cpuhp_kick_ap(st);
+		__cpuhp_kick_ap(cpu, st);
 	}
 
 	/*
@@ -1330,7 +1434,7 @@ static int takedown_cpu(unsigned int cpu)
 	 *
 	 * Wait for the stop thread to go away.
 	 */
-	wait_for_ap_thread(st, false);
+	wait_for_ap_thread(cpu, st, false, false);
 	BUG_ON(st->state != CPUHP_AP_IDLE_DEAD);
 
 	/* Interrupts are moved away from the dying cpu, reenable alloc/free */
@@ -1457,7 +1561,7 @@ static int __ref _cpu_down(unsigned int cpu, int tasks_frozen,
 	if (ret && st->state < prev_state) {
 		if (st->state == CPUHP_TEARDOWN_CPU) {
 			cpuhp_reset_state(cpu, st, prev_state);
-			__cpuhp_kick_ap(st);
+			__cpuhp_kick_ap(cpu, st);
 		} else {
 			WARN(1, "DEAD callback error for CPU%d", cpu);
 		}
-- 
2.39.5 (Apple Git-154)


