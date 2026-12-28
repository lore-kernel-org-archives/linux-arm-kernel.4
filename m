Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9CA606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BuSQeyFm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W+WOBTe/9DEOS5Y+lNV72vBXbkxJIEJdnSBBOsS7yag=; b=BuSQeyFmtpSZim
	y+TBlWKlJlGkhr/bx03BWcOcbq6VVo3RDHmLea1YwKs1GsmE7yHBZ/nNkZUFiQ0e6jfAkto2d1pfO
	v1Xrl+7+XiQWGiTEwmNYzjhnN3VWIi2WOW01ghn7FJ77zU+mLUe20IMmX+Elh9aaACt5Akcjl2YD2
	oQ8UHfKd3qopPsU9mdpwJnWoKXzsFS0LRRoSm7s0kqGzz5s1U3FJ5zsEzEMIm4Y5aCbNksl1z4dzN
	lxTUCL2Jbfq3w2v+zAhCtwdpr+qItQ6O65SsMRKTNgok54MZz5gti5dPPmjPcKE7vnBtiKb+XmogO
	hqpfb5UpkEllV8ynqdlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJdG-000000036me-3Yvy;
	Mon, 28 Dec 2026 22:55:58 +0000
Received: from mail-pl1-f174.google.com ([209.85.214.174])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJdD-000000036kj-1GSu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 22:55:56 +0000
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f71743cfafso33343275ad.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 14:55:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498555; x=1799103355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W+WOBTe/9DEOS5Y+lNV72vBXbkxJIEJdnSBBOsS7yag=;
        b=NI9gAv/yGgdRejFmX4xjb++QbL6VVH7D4TOiWIGppGirIe4zOFVwBT5zOHC8QFo64E
         B269hnpxeN3Ie36Vo3Xx1otZK1RMh5LQ6/LSlwc9tTCQK/vJOCPO1X9/uWej9lKCGHQ4
         MbxfeofyaU5quvKDRMWfbodqSdwY9Vt5Ehcz7hN8aNTe0hE4+usXUMPfdIhYbnuKk7SO
         lED764Ws5ES9nNrg1wmebRQP8nLRYfEqaYNAOLCDxLwGho8kbIVQWbkFjtfbB49WAULW
         zx0iF1/VipFswcgwRt/casa8yRKo2Xc4Hu2j7LZlT+WJ12S8xsWHEp7W+MRha15GdvEM
         rr5g==
X-Forwarded-Encrypted: i=1; AL+hErHYewhKj6Xo9YgS6L7iXRzHPSgXSNJOJe9lV067kD6EC16gmQ9yc2V9k9pZSZW/4jWEVE5AmX/gcX9cMxOeAwfh@lists.infradead.org
X-Gm-Message-State: AB4q+uFsmEcA49mUm6EceJ3ZloPpFdkqdaUmdGIpH8AiPwHgmU7aSfB5
	r+kboHmlHUl1hUShTQ+mX5M+8VRPX7yUb+PemyTvYKQD8HUCfEHJEcWV
X-Gm-Gg: AZFdTZcHr8m77q2BnR6qdWmQWllRTJNLrmursuw1B1hzjDYOSStUPQPDKOjQIUD71oH
	4jdTUziOPOf+tLGAvgbmLr6eP+UeaY4Kjt8yXaPKPahgk4R8ViRJWLmk+aYD6yT9aqUdFOFYpE9
	XtOf2k6qAyUeyEyQINeS5GLQkruKv9NNpBZsACOK9uBC0PjLOg92KaSxiRs2XMtjjpkJQ44v7Uh
	ak2HLV41sqECSHJCN/oGHRAnafd9+AFjz4CXzYTr8RWF7omB38GI4vMSPsMG0EEv75C9V9lVN3q
	uG2SVGM33/2rH3VDEImIBoNQO4yrJ2hmnJukc/OVD9Q8RZPPeoWyduSXO+yYuVzLtT+/CZ70c4Q
	nPistypk8lkB0deKURYM1GRaW1thbSsjO2sbmijhaM77q+8ZMxoL8KM0hN62z+e9a/CFaEA9cTD
	EteruMvjcm0uoKXHASk66hhaKiMkXTsZ7gAeAKpCxHy+u9gCIluzHVWiaOLT9wbsD7cCUeIarjK
	+wiXIhCXIfkI7/T+IH8lNJDr/ZCZEjacXecaMUQCqp9lWdAAhKT0kOrjfqAGjhx6Wb5TqA5HTtb
	o7vPe5hf6txPvpLavtKgWOIobBL2Dp491AljqwOKz+aKaQdXQ282YgTEPq4EMhF6Lu2fGYfLqh0
	6
X-Received: by 2002:a17:902:e5cd:b0:2f7:2d6d:be96 with SMTP id d9443c01a7336-2f77228ec6cmr188375385ad.11.1798498554343;
        Mon, 28 Dec 2026 14:55:54 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm178314165ad.53.2026.12.28.14.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:55:54 -0800 (PST)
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
Subject: [PATCH v3 3/7] watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt
Date: Tue, 29 Dec 2026 06:55:08 +0800
Message-Id: <20261228225512.92926-4-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
References: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_145555_354677_A4630CE9 
X-CRM114-Status: GOOD (  30.01  )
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
drivers. Expose sbsa_gwdt.stop_on_panic to opt into stopping SBSA GWDT
on panic, and document both parameters along with the
crash_kexec_post_notifiers requirement for kdump.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         | 20 +++++
 .../watchdog/watchdog-parameters.rst          | 11 +++
 drivers/watchdog/sbsa_gwdt.c                  | 12 ++-
 drivers/watchdog/watchdog_core.c              | 76 +++++++++++++++++++
 include/linux/watchdog.h                      | 30 ++++++++
 5 files changed, 148 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a8a29f046812..e2aa90614d71 100644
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
@@ -8607,6 +8616,17 @@ Kernel parameters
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
index 2948fe52e093..e9ead5922a44 100644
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
@@ -176,6 +183,51 @@ static int watchdog_reboot_notifier(struct notifier_block *nb,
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
+		int ret;
+
+		clear_bit(WDOG_HW_RUNNING, &wdd->status);
+		ret = wdd->ops->stop(wdd);
+		if (ret < 0)
+			set_bit(WDOG_HW_RUNNING, &wdd->status);
+		else
+			clear_bit(WDOG_ACTIVE, &wdd->status);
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
 static int watchdog_restart_notifier(struct notifier_block *nb,
 				     unsigned long action, void *data)
 {
@@ -352,6 +404,26 @@ static int ___watchdog_register_device(struct watchdog_device *wdd)
 				wdd->id, ret);
 	}
 
+	/* Module parameter to force watchdog policy on panic. */
+	watchdog_apply_stop_on_panic_policy(wdd, stop_on_panic);
+
+	if (test_bit(WDOG_STOP_ON_PANIC, &wdd->status)) {
+		if (!wdd->ops->stop) {
+			pr_warn("watchdog%d: stop_on_panic not supported\n", wdd->id);
+		} else {
+			wdd->panic_nb.notifier_call = watchdog_panic_notifier;
+			wdd->panic_nb.priority = INT_MAX;
+
+			ret = atomic_notifier_chain_register(&panic_notifier_list,
+							     &wdd->panic_nb);
+			if (ret) {
+				clear_bit(WDOG_STOP_ON_PANIC, &wdd->status);
+				pr_warn("watchdog%d: Cannot register panic notifier (%d)\n",
+					wdd->id, ret);
+			}
+		}
+	}
+
 	return 0;
 }
 
@@ -411,6 +483,10 @@ static void __watchdog_unregister_device(struct watchdog_device *wdd)
 	if (test_bit(WDOG_NO_PING_ON_SUSPEND, &wdd->status))
 		unregister_pm_notifier(&wdd->pm_nb);
 
+	if (test_bit(WDOG_STOP_ON_PANIC, &wdd->status) && wdd->ops->stop)
+		atomic_notifier_chain_unregister(&panic_notifier_list,
+						 &wdd->panic_nb);
+
 	watchdog_dev_unregister(wdd);
 	ida_free(&watchdog_ida, wdd->id);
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
2.32.0


