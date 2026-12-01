Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 895C2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 23:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SqWgLqnR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJ7dgAkK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kHtytQmwEhz0jYs1RSRpF34PdCJbc+B7sfFPOCrSJNg=; b=SqWgLqnRa8GnQV5UfSUDK+Rvnx
	ci8RZFvIcevHFYkx4y0AYUJqXrvVh2Dog2yfOKkHheQcnw5d0orhWJga8a9uzgd2ygr8idAH8Hz1C
	9PVPaXecBlYDCLFYExMflbjXODWWeY42WDnvkiFry4UmjNC7FYAX70KWCVHaAeNO44GR4Nk2a1IDO
	3bhlB3XAUNPzVisJ9yGcN5umwmJAp1aXWM0wS/sbA026isTOAqyWzV7M8Lp5o+PRtdM1/e9F2BenU
	X5wnUFT0DfpiAwpEov3yy//JTpeelN59MIkvGQwRKfXGE1KwxnR65CsVHbyAYkM9drYZr7ue1XhhI
	Lpk4qzvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXFP-00000009eEx-1ogb;
	Tue, 01 Dec 2026 23:26:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXFO-00000009eEq-0pE9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 23:26:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9741F43C6B;
	Tue,  1 Dec 2026 23:26:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796167613;
	b=USsdpDTyNskrmpJKb3IGlxp75jSgFSgqBNvFkGgbBTlDmVHnyXN5N2CoITMRSbtDpVyv
	 5XsBmlE9OlPE3MEtrgeoK5uXHQcW/5DNAThzQ8qPMUDLRgbiMKZPz4JScQHD0qOex6bYm
	 7f+dDsYN8ahcpD6ugu0tALxYPuJGZlW70roem+/lPo8pBpynu3VXtb+bGj4TZvaOMogaQ
	 QfC1/1GqQ2VnrQRTCDVJlS9moBpU2Jngay3n/hjqPrYZNdDoP6Enqxy9wlIzcPyCggUjY
	 5r58PQh3U2M2V6Miyrfx/xLDdLhfPg6qp4P9ESjSdckTUah87L5an1cZPLbzw6Q53ow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796167613;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kHtytQmwEhz0jYs1RSRpF34PdCJbc+B7sfFPOCrSJNg=;
	b=IA0b3IQBvTPKEmKkdXulJ74vAEW9yJDPA9fOMbritZdoGLi70dDdfhXqhJuZJNu6n2UE
	 edn3WBvPvVunOl/ew+Wo+riXWKQx66tzQzxV/WjX6bAsM/6XmRkSJ2hikh3jshmYMEGAL
	 s8vQIYs6I+/p8JYdFIjU97luNTK34jR9p5Y9kj2pe7C05y/k7siFYRuWKpdn3mA+0JfFb
	 COZJJe6LpHujfPF4VoIRTAB/QRuSxRINg78+JZamT55W5fbP3rnI0g/haOtJrwSRjMeqF
	 0z5rN2o9zDd8T2LkbNFLeOAMbnvOtUKe7/rlbVoS/ip5QincsYrznPopkjlNkKlq7fw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CBBAB1F00893;
	Tue,  1 Dec 2026 23:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167613;
	bh=kHtytQmwEhz0jYs1RSRpF34PdCJbc+B7sfFPOCrSJNg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=JJ7dgAkKixLogopygUUC0zGRtmH+rTfhrdSW/aWZY9ilN6p6NKawLJs0IGRJHnrc7
	 l2O0q8ZsmKAhDumOxM6o1OGM1x4LNeV4BaPbZhd85cjZL6YdcirviaOJhqF3XDflLn
	 vSo9O+9crNyrfXjfiQUsNDJx3/8+Knb83Pfmfyb6cUYA9EFzTFaTh1Dcnw7MCiu8/S
	 PRjIUNPUvXUrryHeNNEGYq0jvOQBGa0Uyz8A2N+GLFaGPlNWGT8y7C55UM85a+DgGL
	 WkBctXtmztlxj0nNTklcRbKS2C1iFnnG+nnLYew4txIG8nMeTRkSxBIk00BoeB+fsT
	 iibY63/gVPHsA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D24F4F153;
	Tue,  1 Dec 2026 23:26:52 +0000 (UTC)
From: Patrick Fischer via B4 Relay <devnull+admin.tsv-stahl-riesa.de@kernel.org>
Date: Wed, 02 Dec 2026 00:26:38 +0100
Subject: [PATCH] cpuidle: tegra: Keep RCU watching for the cluster PM
 notifiers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-upstream-cpuidle-tegra-rcu-v1-1-288789c98ba6@tsv-stahl-riesa.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBAF0KuUWTvQxFLEq4iLNPnWEa1hJhGh9
 O5GXb7NW8mgAqNjt5LiJSbPpcHtOorXsMxgSc3kez86t++5ZiuK8OCYq6Q7uGDWwBorTxEHP2I
 YknPUgqy4yPuXn85/W51uiOU70rZ9AOu46Px+AAAA
X-Change-ID: 20261130-upstream-cpuidle-tegra-rcu-bce826e44d11
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 Russell King <linux@armlinux.org.uk>, Peter Zijlstra <peterz@infradead.org>, 
 Frederic Weisbecker <frederic@kernel.org>, Ingo Molnar <mingo@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, Svyatoslav Ryhel <clamor95@gmail.com>, 
 linux-pm@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Patrick Fischer <admin@tsv-stahl-riesa.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796167611; l=5780;
 i=admin@tsv-stahl-riesa.de; s=20261020; h=from:subject:message-id;
 bh=BmnIONeLkdFG2tgznOQi7T066SJ68AJdbzpAYxAJBno=;
 b=1uB3BzObfA5fPwWflX7F5MAVuMtIKG0k4T87Q4XvMBxViqdXim1feV9Nla2Jq70X5dzRyKaGS
 V8rAiG+d/emCnnzIa1kO9mVqPmSDZFw5Ytmh9pjHjV8uzK39n9jJZff
X-Developer-Key: i=admin@tsv-stahl-riesa.de; a=ed25519;
 pk=D+v6EloYcEY9PIUHFyTM5sqcGIU/fIXzLUdkR8vjAtk=
X-Endpoint-Received: by B4 Relay for admin@tsv-stahl-riesa.de/20261020 with
 auth_id=1251
X-Original-From: Patrick Fischer <admin@tsv-stahl-riesa.de>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: admin@tsv-stahl-riesa.de
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Patrick Fischer <admin@tsv-stahl-riesa.de>

On Tegra20 and Tegra30 the coupled CC6 state runs the CPU cluster PM
notifiers after RCU has stopped watching. With PROVE_LOCKING on a
Nexus 7 2012 (Tegra30), entering CC6 warns "RCU not watching for
tracepoint" in lock_acquire(), notifier_call_chain() and
lock_release(), and reports "suspicious RCU usage" for rcu_read_lock()
and rcu_read_unlock() in cpu_pm_notify(). I have seen no other effect.

Since commit 5fca0d9f5d76 ("cpuidle, tegra: Push RCU-idle into
driver"), tegra_cpuidle_state_enter() calls ct_cpuidle_enter() before
it enters C7 or CC6. For CC6, CPU0 then calls tegra_pm_enter_lp2(),
which runs cpu_cluster_pm_enter() and cpu_cluster_pm_exit().
Commit 924aed1646bf ("cpuidle, cpu_pm: Remove RCU fiddling from
cpu_pm_{enter,exit}()") from the same series removed the RCU handling
from these two, so they need RCU to be watching: the first takes a
raw spinlock and walks the notifier chain, which hits the lock and
notifier tracepoints; the second walks the chain under
rcu_read_lock().

Call ct_cpuidle_enter() and ct_cpuidle_exit() only around
cpu_suspend() instead, as commit b3f46658ce40 ("cpuidle, ARM/imx6:
Push RCU-idle into driver") did for cpuidle-imx6sx: in the C7 path,
for the secondary CPUs that park for CC6, and in tegra_pm_enter_lp2(),
whose only caller is the CC6 path of this driver. Mark these three
functions __cpuidle.

The cause was traced from these warnings with the help of Claude Code
(an LLM coding assistant).

Fixes: 5fca0d9f5d76 ("cpuidle, tegra: Push RCU-idle into driver")
Signed-off-by: Patrick Fischer <admin@tsv-stahl-riesa.de>
---
Tested on a Nexus 7 2012 (Tegra30) on top of v7.4-rc5 with
PROVE_LOCKING, 90 s idle after boot. Without this patch: 645 CC6
entries and the five warnings above. With it: 663 CC6 entries, 2607 to
3660 C7 entries per secondary CPU, no warning. Without the patch but
with CC6 disabled there is no warning either, so the C7 path alone
does not trigger it.

Each of these boots also hits an unrelated lockdep report (EMC,
reported separately) after 8.4 to 9.3 s. It turns lockdep off and with
it the two "suspicious RCU usage" checks; without the patch they fire
before that, at 6.6 s. The tracepoint checks stay armed and cover both
notifier calls.

Not tested on Tegra20 (CC6 takes the same path; C7 is disabled there)
or on Tegra114/Tegra124 (CC6 is disabled; only the place of
ct_cpuidle_enter() in the C7 path changes).

Based on linux-pm linux-next. The patch also touches
arch/arm/mach-tegra/pm.c, so it needs an ack from the Tegra side, or
it can go through the Tegra tree if you prefer.

Tool use: Claude Code also drafted this patch and its description; I
reviewed both.
---
 arch/arm/mach-tegra/pm.c        |  9 ++++++++-
 drivers/cpuidle/cpuidle-tegra.c | 16 +++++++++-------
 2 files changed, 17 insertions(+), 8 deletions(-)

diff --git a/arch/arm/mach-tegra/pm.c b/arch/arm/mach-tegra/pm.c
index b21f51b8e19e..673559889719 100644
--- a/arch/arm/mach-tegra/pm.c
+++ b/arch/arm/mach-tegra/pm.c
@@ -8,6 +8,7 @@
 #include <linux/clk/tegra.h>
 #include <linux/cpumask.h>
 #include <linux/cpu_pm.h>
+#include <linux/cpuidle.h>
 #include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/io.h>
@@ -194,7 +195,7 @@ static void tegra_pm_set(enum tegra_suspend_mode mode)
 	tegra_pmc_enter_suspend_mode(mode);
 }
 
-int tegra_pm_enter_lp2(void)
+int __cpuidle tegra_pm_enter_lp2(void)
 {
 	int err;
 
@@ -203,7 +204,13 @@ int tegra_pm_enter_lp2(void)
 	cpu_cluster_pm_enter();
 	suspend_cpu_complex();
 
+	/*
+	 * The cluster PM notifiers called before and after this need RCU
+	 * to be watching, so stop it only around the actual power-down.
+	 */
+	ct_cpuidle_enter();
 	err = cpu_suspend(PHYS_OFFSET - PAGE_OFFSET, &tegra_sleep_cpu);
+	ct_cpuidle_exit();
 
 	/*
 	 * Resume L2 cache if it wasn't re-enabled early during resume,
diff --git a/drivers/cpuidle/cpuidle-tegra.c b/drivers/cpuidle/cpuidle-tegra.c
index d2fc216c38fc..131cbcb31517 100644
--- a/drivers/cpuidle/cpuidle-tegra.c
+++ b/drivers/cpuidle/cpuidle-tegra.c
@@ -109,12 +109,14 @@ static void tegra_cpuidle_unpark_secondary_cpus(void)
 	}
 }
 
-static int tegra_cpuidle_cc6_enter(unsigned int cpu)
+static __cpuidle int tegra_cpuidle_cc6_enter(unsigned int cpu)
 {
 	int ret;
 
 	if (cpu > 0) {
+		ct_cpuidle_enter();
 		ret = cpu_suspend(cpu, tegra_pm_park_secondary_cpu);
+		ct_cpuidle_exit();
 	} else {
 		ret = tegra_cpuidle_wait_for_secondary_cpus_parking();
 		if (!ret)
@@ -126,7 +128,7 @@ static int tegra_cpuidle_cc6_enter(unsigned int cpu)
 	return ret;
 }
 
-static int tegra_cpuidle_c7_enter(void)
+static __cpuidle int tegra_cpuidle_c7_enter(void)
 {
 	int err;
 
@@ -134,7 +136,11 @@ static int tegra_cpuidle_c7_enter(void)
 	if (err && err != -ENOSYS)
 		return err;
 
-	return cpu_suspend(0, tegra30_pm_secondary_cpu_suspend);
+	ct_cpuidle_enter();
+	err = cpu_suspend(0, tegra30_pm_secondary_cpu_suspend);
+	ct_cpuidle_exit();
+
+	return err;
 }
 
 static int tegra_cpuidle_coupled_barrier(struct cpuidle_device *dev)
@@ -183,8 +189,6 @@ static __cpuidle int tegra_cpuidle_state_enter(struct cpuidle_device *dev,
 	tegra_pm_set_cpu_in_lp2();
 	cpu_pm_enter();
 
-	ct_cpuidle_enter();
-
 	switch (index) {
 	case TEGRA_C7:
 		err = tegra_cpuidle_c7_enter();
@@ -199,8 +203,6 @@ static __cpuidle int tegra_cpuidle_state_enter(struct cpuidle_device *dev,
 		break;
 	}
 
-	ct_cpuidle_exit();
-
 	cpu_pm_exit();
 	tegra_pm_clear_cpu_in_lp2();
 	local_fiq_enable();

---
base-commit: 185f43f084029d63fbb39dc93ad98912059a9d73
change-id: 20261130-upstream-cpuidle-tegra-rcu-bce826e44d11

Best regards,
--  
Patrick Fischer <admin@tsv-stahl-riesa.de>



