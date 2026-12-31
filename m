Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 706CD606A684
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 07:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MQlIN/Al
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KUNqOKkGIHuGycWKIuNfYL4aO89LzgEgjQoP2hpvM/c=; b=MQlIN/Al2v8Mdb
	9MVxRs+DjTJBQABr5zDXtK6lbzM2hEzKDGbcLFfcBn5/uVf7YKXI9GVj9ZH7krvjCD0uvTdr0IW8m
	9fQyYlDFT3mZf29cuPUeGHM+oRtSN2w1vr8dsRZ1oeAmNryOMPXv3e3d0INHCVVffpqmhc80FzbQt
	eleMHU8DRRoFNvU0G7bxFGazD7mlU87RDTNoOyDbJpa+LMJ+4fI9lTUg5GRTG5qsr62Oby6/LcbCn
	ZtkFG4530GKT9GlN0eQ/p933sfQ3ItAaTtRNJazIhByf8n7jOqpPjFMoxDpBUaei0aJqI7RE1fq47
	1FqZsYSu4SfY2LU5GrHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAdj-00000007048-0qY3;
	Thu, 31 Dec 2026 07:31:59 +0000
Received: from mail-pj1-f41.google.com ([209.85.216.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAdd-00000007009-05YW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 07:31:54 +0000
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so3256139a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 23:31:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702312; x=1799307112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KUNqOKkGIHuGycWKIuNfYL4aO89LzgEgjQoP2hpvM/c=;
        b=FyH/01VBM19DcR74+5vZ/JJ9vIp9BSuKyY61GRopTp1lJvOg7VSHN3pJDS0BkmKqMu
         r1ImSvOmJJAWw7dwnAR50s0LRYQLzLcg/QAUYcWN1UqcLudbrdGFlkkep0bU86w3v60K
         Fnq6j3uHBtPDNwjdOTNyoNZsfyHROgI6TwRoR4g6kaq/tsK8ant4lo/l8Z3D5hM28erM
         4I8Xg+zt/SJSNROgVg/hS9Wn5iXiYd6JLqSnomdHP6eYXULtdphIvwHIKJFPsKkDOkJP
         uk2G7ob554tdo5/oxYODQceEfMrAdegMcv89MRVKX4au6cOHB1/PIT+F37WINM/BtImf
         YJdQ==
X-Forwarded-Encrypted: i=1; AL+hErFnfSO8kdXtmAU7mMCCQs48gXUZ0B85M37WS3pbvYYgmQklL/Qkun+GKYydqR2aXc9Ig0Ap555t7cTpMqe1jCLY@lists.infradead.org
X-Gm-Message-State: AB4q+uED4lAO80TmQjbglSreFsTIos7d/AUystjkYt26iiVh2xPNnXjH
	Z9o8yIG5+lmgc0zgoTO2yXVSNSqfs1luPJdXgBXjtUaeVkTv+e33Nwle
X-Gm-Gg: AZFdTZcLfWwQdM6099bdXjuBz/7c0Jy//VicUlJxjY8eCcXDt1fLLetRjb9T2+VWoyz
	ubqqx3YAQRn8I1BhPFY4EGQelMjlf52CtvxcoEocy6hFJK0pwY/Gdzl/H0B61dBQpqaIqV7j2Q1
	PJvMOahFT0InFQkukekAIewh9aFUYG842Jrczq7+mN/7z4ZENnH9VWct5zFhxv0+qDNQzkNo/7A
	WeGIaXRts6gsQ1SSVMtOvn6xc0fujpK5zEttZwCPkON56kyJtwHyYVc+WwcuxhxlSuGZfOSW1Z2
	zsIgjCNOYtOCHO51YwwedkI2uj2hp5yond5j32617qRG8yZB2xx3ol8JeSQI9iSmt70uBmmR0+S
	ymSBnujGuE1m50SJPLGtIjerxV8RSznjJ3UmmqWB6fsbclFKa09jm+Vyp0Sfzc5jhhd9RKlCOvp
	PxCpt/fO/5FqILsy+lsypLjTDJQGvJiJciFIH+LJQ8WTmsPyGp1EHrvQd6pmH1VOVs9Buisi0jo
	DDa/Fc1NnJM+dbUA/Z9T9pGi2BaluCXBpXGsFkrEL2xZcBzmsThC0eXCTAZjmDm0T11uxf9qEwv
	UPsiFz8H+gUrLiyNnUUF71JvaUhHhfGWGQfk0JxFFalgb5BbvmluUKKy7x+xawu1rKIaS1TN/7+
	C
X-Received: by 2002:a17:90b:1847:b0:3bd:1acf:9851 with SMTP id 98e67ed59e1d1-3bd1acf9a2amr348868a91.13.1798702311489;
        Wed, 30 Dec 2026 23:31:51 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm45676663a91.11.2026.12.30.23.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:31:51 -0800 (PST)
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
Subject: [PATCH v5 3/7] watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt
Date: Thu, 31 Dec 2026 15:31:07 +0800
Message-Id: <20261231073111.22366-4-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
References: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_233153_087975_7BB2DBC9 
X-CRM114-Status: GOOD (  25.91  )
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

During a kernel panic on arm64 servers, an active short-timeout
hardware watchdog such as ARM SBSA GWDT can assert a WS1 reset before
pstore/ramoops flushes, panic console output, panic_timeout delay, or
crash_kexec_post_notifiers kdump transitions complete.

Introduce WDOG_ATOMIC_PANIC_STOP (marking lockless, atomic-safe
ops->stop() callbacks), WDOG_STOP_ON_PANIC, watchdog_stop_on_panic(),
and a high-priority (INT_MAX) atomic panic_notifier_list hook (plus
the global watchdog.stop_on_panic override parameter) in watchdog_core
so opted-in or atomic-safe hardware watchdogs are stopped early on
panic without risking deadlocks or sleeping calls from non-atomic
drivers. Publish WDOG_HW_RUNNING before invoking ops->start() (clearing
it on error) so a panic racing with cold watchdog start is still caught.
Expose sbsa_gwdt.stop_on_panic to opt into stopping SBSA GWDT on panic,
and document both parameters along with the crash_kexec_post_notifiers
requirement for kdump.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         |  20 ++++
 .../watchdog/watchdog-parameters.rst          |  11 ++
 drivers/watchdog/sbsa_gwdt.c                  |  12 +-
 drivers/watchdog/watchdog_core.c              | 106 +++++++++++++++++-
 drivers/watchdog/watchdog_dev.c               |  14 ++-
 include/linux/watchdog.h                      |  30 +++++
 6 files changed, 189 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 65f504f46bfc..662097fa8b1f 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6882,6 +6882,15 @@ Kernel parameters
 			cost of significant additional memory use for tables.
 
 
+	sbsa_gwdt.stop_on_panic=
+			[HW,WDT,ARM64]
+			Format: <bool>
+			Opt in to WDOG_STOP_ON_PANIC so ARM SBSA Generic
+			Watchdog is stopped atomically on kernel panic
+			(default: N). When using kdump, also specify
+			crash_kexec_post_notifiers so panic_notifier_list
+			runs before __crash_kexec().
+
 	sched_proxy_exec= [KNL]
 			Enables or disables "proxy execution" style
 			solution to mutex-based priority inversion.
@@ -8617,6 +8626,17 @@ Kernel parameters
 			or other driver-specific files in the
 			Documentation/watchdog/ directory.
 
+	watchdog.stop_on_panic=
+			[HW,WDT]
+			Format: <-1|0|1>
+			Override WDOG_STOP_ON_PANIC policy across registered
+			watchdog devices (-1 = honour per-driver opt-in
+			[default], 0 = never stop on panic, 1 = force stop
+			on panic for drivers marked atomic-safe via
+			WDOG_ATOMIC_PANIC_STOP). Non-atomic drivers are
+			skipped to avoid deadlocks in atomic panic context.
+			Combine with crash_kexec_post_notifiers for kdump.
+
 	watchdog_thresh=
 			[KNL]
 			Set the hard lockup detector stall duration
diff --git a/Documentation/watchdog/watchdog-parameters.rst b/Documentation/watchdog/watchdog-parameters.rst
index f648be2b77e2..8fd5a4368521 100644
--- a/Documentation/watchdog/watchdog-parameters.rst
+++ b/Documentation/watchdog/watchdog-parameters.rst
@@ -31,6 +31,14 @@ watchdog core:
     stop_on_reboot:
 	Stops watchdogs on reboot (0 = keep watching, 1 = stop).
 
+    stop_on_panic:
+	Controls stopping running watchdogs via panic_notifier_list
+	(-1 = follow driver WDOG_STOP_ON_PANIC opt-in [default],
+	0 = keep watching, 1 = force stop on panic for drivers marked
+	atomic-safe via WDOG_ATOMIC_PANIC_STOP). Non-atomic drivers are
+	left untouched; pass crash_kexec_post_notifiers if kdump should
+	run after panic notifiers.
+
 -------------------------------------------------
 
 aaeon_mcu_wdt:
@@ -518,6 +526,9 @@ sbsa_gwdt:
 	(default=kernel config parameter)
     early_enable:
 	Watchdog is started on module insertion (default=0)
+    stop_on_panic:
+	Stop SBSA GWDT on kernel panic via WDOG_STOP_ON_PANIC to
+	preserve crash logs or post-notifier kdump (default=0)
 
 -------------------------------------------------
 
diff --git a/drivers/watchdog/sbsa_gwdt.c b/drivers/watchdog/sbsa_gwdt.c
index b91f4c372783..b1b4aab9c4fb 100644
--- a/drivers/watchdog/sbsa_gwdt.c
+++ b/drivers/watchdog/sbsa_gwdt.c
@@ -132,6 +132,11 @@ module_param(early_enable, bool, 0);
 MODULE_PARM_DESC(early_enable,
 		 "Watchdog is started on module insertion (default=0)");
 
+static bool stop_on_panic;
+module_param(stop_on_panic, bool, 0444);
+MODULE_PARM_DESC(stop_on_panic,
+		 "Stop watchdog on kernel panic to preserve kdump/crash logs");
+
 /*
  * Arm Base System Architecture 1.0 introduces watchdog v1 which
  * increases the length watchdog offset register to 48 bits.
@@ -408,6 +413,9 @@ static int sbsa_gwdt_probe(struct platform_device *pdev)
 	}
 
 	watchdog_stop_on_reboot(wdd);
+	watchdog_set_atomic_panic_stop(wdd);
+	if (stop_on_panic)
+		watchdog_stop_on_panic(wdd);
 	ret = devm_watchdog_register_device(dev, wdd);
 	if (ret) {
 		if (early_action)
@@ -415,8 +423,10 @@ static int sbsa_gwdt_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	dev_info(dev, "Initialized with %ds timeout @ %u Hz, action=%d.%s\n",
+	dev_info(dev, "Initialized with %ds timeout @ %u Hz, action=%d%s.%s\n",
 		 wdd->timeout, gwdt->clk, action,
+		 test_bit(WDOG_STOP_ON_PANIC, &wdd->status) ?
+		 ", stop_on_panic=1" : "",
 		 watchdog_hw_running(wdd) ? " [enabled]" : "");
 
 	return 0;
diff --git a/drivers/watchdog/watchdog_core.c b/drivers/watchdog/watchdog_core.c
index 2948fe52e093..873d6a6569d7 100644
--- a/drivers/watchdog/watchdog_core.c
+++ b/drivers/watchdog/watchdog_core.c
@@ -35,6 +35,8 @@
 #include <linux/err.h>		/* For IS_ERR macros */
 #include <linux/of.h>		/* For of_alias_get_id */
 #include <linux/property.h>	/* For device_property_read_u32 */
+#include <kunit/visibility.h>
+#include <linux/panic_notifier.h>
 #include <linux/suspend.h>
 
 #include "watchdog_core.h"	/* For watchdog_dev_register/... */
@@ -48,6 +50,11 @@ static int stop_on_reboot = -1;
 module_param(stop_on_reboot, int, 0444);
 MODULE_PARM_DESC(stop_on_reboot, "Stop watchdogs on reboot (0=keep watching, 1=stop)");
 
+static int stop_on_panic = -1;
+module_param(stop_on_panic, int, 0444);
+MODULE_PARM_DESC(stop_on_panic,
+		 "Stop watchdogs on panic (-1=driver default, 0=keep watching, 1=stop atomic-safe watchdogs)");
+
 /*
  * Deferred Registration infrastructure.
  *
@@ -176,6 +183,87 @@ static int watchdog_reboot_notifier(struct notifier_block *nb,
 	return NOTIFY_DONE;
 }
 
+VISIBLE_IF_KUNIT void
+watchdog_apply_stop_on_panic_policy(struct watchdog_device *wdd,
+				    int param_override)
+{
+	if (param_override == 0) {
+		clear_bit(WDOG_STOP_ON_PANIC, &wdd->status);
+	} else if (param_override == 1) {
+		if (test_bit(WDOG_ATOMIC_PANIC_STOP, &wdd->status))
+			set_bit(WDOG_STOP_ON_PANIC, &wdd->status);
+	} else if (param_override != -1) {
+		pr_warn_once("ignoring invalid stop_on_panic=%d\n",
+			     param_override);
+	}
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_apply_stop_on_panic_policy);
+
+VISIBLE_IF_KUNIT int watchdog_handle_panic_device(struct watchdog_device *wdd)
+{
+	if ((watchdog_hw_running(wdd) || watchdog_active(wdd)) &&
+	    wdd->ops && wdd->ops->stop) {
+		bool was_running;
+		int ret;
+
+		was_running = test_and_clear_bit(WDOG_HW_RUNNING, &wdd->status);
+		ret = wdd->ops->stop(wdd);
+		if (ret < 0) {
+			if (was_running)
+				set_bit(WDOG_HW_RUNNING, &wdd->status);
+		} else {
+			clear_bit(WDOG_ACTIVE, &wdd->status);
+		}
+		return ret;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_handle_panic_device);
+
+static int watchdog_panic_notifier(struct notifier_block *nb,
+				   unsigned long code, void *data)
+{
+	struct watchdog_device *wdd;
+
+	wdd = container_of(nb, struct watchdog_device, panic_nb);
+	watchdog_handle_panic_device(wdd);
+	return NOTIFY_DONE;
+}
+
+static void watchdog_register_panic_notifier(struct watchdog_device *wdd)
+{
+	int ret;
+
+	watchdog_apply_stop_on_panic_policy(wdd, stop_on_panic);
+	if (!test_bit(WDOG_STOP_ON_PANIC, &wdd->status))
+		return;
+
+	if (!wdd->ops->stop) {
+		clear_bit(WDOG_STOP_ON_PANIC, &wdd->status);
+		pr_warn("watchdog%d: stop_on_panic not supported\n", wdd->id);
+		return;
+	}
+
+	wdd->panic_nb.notifier_call = watchdog_panic_notifier;
+	wdd->panic_nb.priority = INT_MAX;
+
+	ret = atomic_notifier_chain_register(&panic_notifier_list,
+					     &wdd->panic_nb);
+	if (ret) {
+		clear_bit(WDOG_STOP_ON_PANIC, &wdd->status);
+		pr_warn("watchdog%d: Cannot register panic notifier (%d)\n",
+			wdd->id, ret);
+	}
+}
+
+static void watchdog_unregister_panic_notifier(struct watchdog_device *wdd)
+{
+	if (test_bit(WDOG_STOP_ON_PANIC, &wdd->status) && wdd->ops->stop)
+		atomic_notifier_chain_unregister(&panic_notifier_list,
+						 &wdd->panic_nb);
+}
+
 static int watchdog_restart_notifier(struct notifier_block *nb,
 				     unsigned long action, void *data)
 {
@@ -292,21 +380,33 @@ static int ___watchdog_register_device(struct watchdog_device *wdd)
 		return id;
 	wdd->id = id;
 
+	/*
+	 * Apply stop_on_panic policy and register panic_nb before exposing
+	 * /dev/watchdog* so cold-start open() observes final WDOG_STOP_ON_PANIC
+	 * and has an active panic notifier throughout cdev lifetime.
+	 */
+	watchdog_register_panic_notifier(wdd);
+
 	ret = watchdog_dev_register(wdd);
 	if (ret) {
 		ida_free(&watchdog_ida, id);
-		if (!(id == 0 && ret == -EBUSY))
+		if (!(id == 0 && ret == -EBUSY)) {
+			watchdog_unregister_panic_notifier(wdd);
 			return ret;
+		}
 
 		/* Retry in case a legacy watchdog module exists */
 		id = ida_alloc_range(&watchdog_ida, 1, MAX_DOGS - 1,
 				     GFP_KERNEL);
-		if (id < 0)
+		if (id < 0) {
+			watchdog_unregister_panic_notifier(wdd);
 			return id;
+		}
 		wdd->id = id;
 
 		ret = watchdog_dev_register(wdd);
 		if (ret) {
+			watchdog_unregister_panic_notifier(wdd);
 			ida_free(&watchdog_ida, id);
 			return ret;
 		}
@@ -328,6 +428,7 @@ static int ___watchdog_register_device(struct watchdog_device *wdd)
 				pr_err("watchdog%d: Cannot register reboot notifier (%d)\n",
 					wdd->id, ret);
 				watchdog_dev_unregister(wdd);
+				watchdog_unregister_panic_notifier(wdd);
 				ida_free(&watchdog_ida, id);
 				return ret;
 			}
@@ -412,6 +513,7 @@ static void __watchdog_unregister_device(struct watchdog_device *wdd)
 		unregister_pm_notifier(&wdd->pm_nb);
 
 	watchdog_dev_unregister(wdd);
+	watchdog_unregister_panic_notifier(wdd);
 	ida_free(&watchdog_ida, wdd->id);
 }
 
diff --git a/drivers/watchdog/watchdog_dev.c b/drivers/watchdog/watchdog_dev.c
index 9b175730fa98..80dadd28b961 100644
--- a/drivers/watchdog/watchdog_dev.c
+++ b/drivers/watchdog/watchdog_dev.c
@@ -274,15 +274,27 @@ static int watchdog_start(struct watchdog_device *wdd)
 			watchdog_update_worker(wdd);
 		}
 	} else {
+		bool pre_set = test_bit(WDOG_STOP_ON_PANIC, &wdd->status);
+		bool hw_running = pre_set &&
+				  test_and_set_bit(WDOG_HW_RUNNING, &wdd->status);
+
+		/*
+		 * Only pre-publish WDOG_HW_RUNNING for devices opted into
+		 * atomic panic stop so non-atomic drivers cannot race with
+		 * lockless watchdog_reboot_notifier() before ops->start().
+		 */
 		err = wdd->ops->start(wdd);
 		trace_watchdog_start(wdd, err);
 		if (err == 0) {
 			set_bit(WDOG_ACTIVE, &wdd->status);
-			set_bit(WDOG_HW_RUNNING, &wdd->status);
+			if (!pre_set)
+				set_bit(WDOG_HW_RUNNING, &wdd->status);
 			wd_data->last_keepalive = started_at;
 			wd_data->last_hw_keepalive = started_at;
 			watchdog_update_worker(wdd);
 			watchdog_hrtimer_pretimeout_start(wdd);
+		} else if (pre_set && !hw_running) {
+			clear_bit(WDOG_HW_RUNNING, &wdd->status);
 		}
 	}
 
diff --git a/include/linux/watchdog.h b/include/linux/watchdog.h
index 5a3c35968cc8..d8692993b12b 100644
--- a/include/linux/watchdog.h
+++ b/include/linux/watchdog.h
@@ -87,6 +87,7 @@ struct watchdog_ops {
  * @restart_nb:	The notifier block to register a restart function.
  * @pm_nb:	The notifier block to stop watchdog on suspend and restart it
  *		on resume.
+ * @panic_nb:	The notifier block to stop watchdog on panic.
  * @driver_data:Pointer to the drivers private data.
  * @wd_data:	Pointer to watchdog core internal data.
  * @status:	Field that contains the devices internal status bits.
@@ -116,6 +117,7 @@ struct watchdog_device {
 	struct notifier_block reboot_nb;
 	struct notifier_block restart_nb;
 	struct notifier_block pm_nb;
+	struct notifier_block panic_nb;
 	void *driver_data;
 	struct watchdog_core_data *wd_data;
 	unsigned long status;
@@ -126,6 +128,8 @@ struct watchdog_device {
 #define WDOG_HW_RUNNING		3	/* True if HW watchdog running */
 #define WDOG_STOP_ON_UNREGISTER	4	/* Should be stopped on unregister */
 #define WDOG_NO_PING_ON_SUSPEND	5	/* Ping worker should be stopped on suspend */
+#define WDOG_STOP_ON_PANIC	6	/* Should be stopped on panic */
+#define WDOG_ATOMIC_PANIC_STOP	7	/* ops->stop is lockless & atomic-safe */
 	struct list_head deferred;
 };
 
@@ -172,6 +176,26 @@ static inline void watchdog_stop_ping_on_suspend(struct watchdog_device *wdd)
 	set_bit(WDOG_NO_PING_ON_SUSPEND, &wdd->status);
 }
 
+/*
+ * Mark ops->stop() as lockless and safe to invoke in atomic panic context
+ * (IRQs disabled, other CPUs halted, without holding wd_data->lock).
+ */
+static inline void watchdog_set_atomic_panic_stop(struct watchdog_device *wdd)
+{
+	set_bit(WDOG_ATOMIC_PANIC_STOP, &wdd->status);
+}
+
+/*
+ * Opt in to stopping the watchdog on kernel panic. Drivers calling this
+ * helper must provide a lockless, non-sleeping ops->stop() implementation
+ * safe in atomic panic context without wd_data->lock.
+ */
+static inline void watchdog_stop_on_panic(struct watchdog_device *wdd)
+{
+	set_bit(WDOG_ATOMIC_PANIC_STOP, &wdd->status);
+	set_bit(WDOG_STOP_ON_PANIC, &wdd->status);
+}
+
 /* Use the following function to check if a timeout value is invalid */
 static inline bool watchdog_timeout_invalid(const struct watchdog_device *wdd,
 					    unsigned int t)
@@ -235,4 +259,10 @@ int watchdog_set_last_hw_keepalive(struct watchdog_device *, unsigned int);
 /* devres register variant */
 int devm_watchdog_register_device(struct device *dev, struct watchdog_device *);
 
+#if IS_ENABLED(CONFIG_KUNIT)
+void watchdog_apply_stop_on_panic_policy(struct watchdog_device *wdd,
+					 int param_override);
+int watchdog_handle_panic_device(struct watchdog_device *wdd);
+#endif
+
 #endif  /* ifndef _LINUX_WATCHDOG_H */
-- 
2.39.5 (Apple Git-154)


