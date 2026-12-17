Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EED606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gjCgbHs2;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EG8UFuyZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0/TxWZgbqwnrVVDHjMdeXUuG1MiunzeOum2j2I8Y6DE=; b=gjCgbHs2fAfxbQ
	9Snc4On0Fz5NbNyFApi7wNlc0zfhUA8H1sLJgOFB1UpMxxshn4ErJLdnkyoFq4j5kvJInqiZwJ+2d
	Jt4BwW0LbvNuta+JCJT69vel9CfLPbWNW8EkD4ZjHyO/hxOHJ6MMsdGu16XcgTm1KCZZDTruoUn+8
	3theBrmOraHV4kM5k/932Er0YipIDc9K18bKCPq5sHOF7Sdt7C53DCO/LKyv+2uT6CEZSDy1FXAYt
	5pQnjR3q0caP3rF7VnIZ5eXWuoAg5+nBHwpC1VzaccjLdGAyPqTBKRTYIhSaBAtd39afqQVbfCXwT
	1zqsc/Adr6dk1zUpQgJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7cD-0000000GBVA-0EIv;
	Thu, 17 Dec 2026 09:17:33 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7c3-0000000GBRQ-3Nip
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:17:25 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so665259a12.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 01:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499042; x=1798103842; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/TxWZgbqwnrVVDHjMdeXUuG1MiunzeOum2j2I8Y6DE=;
        b=EG8UFuyZqCF8UnZaM4KfVkFh70ifKNVssJCWwanM+EiIds/bCVgaFbKYphbciUFk5y
         04JS6DJQVZFniD8lMPvazrfak+6rLMOfOmA9EgU87KmIxcENivRQAJBE3icZ4EWGWYCz
         ob54fdW65sOt5iRyGstSW6xRqlf61rWkTq3Q5u6IxvOp98ip2PaBrQkGUxgEY1owpVkH
         3g5Z2+faIUZVTiyFbyMBQYJeEY2MKa8/KsXePI1DQRhx8/bPU7W7bf1urmwkkISzRabP
         qowPe+vmmKx7k0+HbbIZpxDNHtkNujnzQUFZbBxBxrbKq6VN47/7FOn9/RZf3U8k2WuC
         5oNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499042; x=1798103842;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0/TxWZgbqwnrVVDHjMdeXUuG1MiunzeOum2j2I8Y6DE=;
        b=ml6OkpI0UfEY1BzoYtxnlvNHQEWRW2AbCLX95kHyvU7QEbPdlZQNklqx5p4jK5OHwc
         6fVEp4VPUsfhyX/1UbpSVkgFkFgEqFmvy+N9Ts4zxnpNtggLKU80f6qInbiKl+SRnjH2
         4ECmRps9QBV86DEaUF9hFc6lPFxa8pEBwwXKk1tgQ1y5kwvsa3Lqwxq9hFqJmqmEes/4
         B9ltNMeQt+aVshNSXNGuRvzF56Cgl5ljETlWdpyRilR5j7QSOC0hNvWhrSE6DpnpCZFP
         yEjt2HzRGkL0uKHwgGPN6taK1N8h83nhSMWyUkZ4sNog44Ac+8ywFt6e4zVGvprOHwZh
         mx8w==
X-Forwarded-Encrypted: i=1; AL+hErESy+34BTIbMUBmCvZDN7V+DXockzbfp/yqu0u8fchw2XMtVQQpZtIOOagwc/mgjCAJYw2gosEBe+zpbY/8Ybku@lists.infradead.org
X-Gm-Message-State: AB4q+uHPMCV8PC+vtkHPsgJ9mZUPzrDiPAjt+cjdcyXJUnzlyfIh1dt7
	X7G939nmO5TfWzYHtrCuIvtkJ/lNr329yIBAhzdDUYffkB6+x2WibczlzMflcr/O0Pk=
X-Gm-Gg: AZFdTZfyhJRU1EDxENXauYtI9KN1TZST+DcKuCznDsgMT69zkzpUM0pf+4ExY+1I6XA
	a1j0Jl3/OxqUYPOaujdtubGqXw1sRUkgbWnowBS2Bt5flHNN66IDolbymHE1G2fbHTrY8pFhOE+
	f/ZMqHOCvRL79hUY+XtxJm5kBWVFqzj+NYt7WRQTt3BPf6U9wS2/DF+FsCAjuF8x+qE2WZpLny9
	Cc0oYi/8i82dAaNLuhmwOPW69TYwWiX+5Fwr6CiEimHlB+ify09fhw9rXY3eSgJ8y0XK5wnEnIy
	J7C0Z9hH7BWg5VKVNrhV9Ac+cF36Q2CLYA3Jin0Cun5Onnuh/KwsoxfiOH4gmXuEsXihd1NG1ur
	xk1XYoIsiHwHRGpvjDRXAPBsNSVz0m+BxDUeECYNshKAkfMT1llnyauXc4r1qVoRUbuzP5BFUiQ
	np0may/WFhv1rfy+gN6rsHafz+ebjxPZjpeRDVzmrdA+2GeUva6W6qBq3i36oqFvpUbrRkINLv5
	xgpy+yo+lc6wZKbmxcnUapO8o/7Z9Jm9zzUqPLQpXnGiTEBK4uHOwvqycNFWr1rPCZQyIi+eiTo
	b09nUhWAFDVp1g2sglPe+c4FC8xG0PlNcUpFkaGEP0KqRBI+XifeLNDqaWIfuDSQ4+mp6MDXx+7
	d/bKt1Y8R
X-Received: by 2002:a05:6402:4598:b0:6c4:3497:40e0 with SMTP id 4fb4d7f45d1cf-6cb36342160mr605061a12.27.1797499041701;
        Thu, 17 Dec 2026 01:17:21 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm11072681f8f.48.2026.12.17.01.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:17:21 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Thu, 17 Dec 2026 10:16:24 +0100
Subject: [PATCH v2 3/3] clocksource/drivers/arm_arch_timer: Allow ARMv7
 timer without interrupt
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-arm-arch-timer-mmio-early-v2-3-2e3365a99012@linaro.org>
References: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
In-Reply-To: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
To: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Jack Matthews <jack@jackmatthe.ws>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_011723_900077_029E73C2 
X-CRM114-Status: GOOD (  23.23  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Qualcomm MDM9607 the architected timer is present in the ARM Cortex-A7
CPU core, but testing shows no corresponding timer interrupt at the GIC.
The vendor software uses the memory-mapped architected timer for
interrupts and does not describe the per-core timer.

The architected timer itself is functional (CNTV_CTL has ISTATUS asserted
when the timer condition triggers), but it cannot be used as clock-event
device without an IRQ at the GIC.

Nevertheless, allowing the timer to operate in "counter-only" mode without
interrupt has multiple advantages for Linux:

 1. Calibrating the delay loop during early boot requires a timer
    interrupt, but the memory-mapped architected timer on MDM9607 that
    provides the interrupt is probed too late. With the CP15 timer
    available as counter, the calibration is skipped and the counter is
    used as delay timer.

 2. Userspace programs can access the counter directly through the vDSO.

 3. Event stream generation can be enabled for periodically waking up CPUs
    from WFE loops.

Refactor the driver and add checks where necessary to allow operation
without interrupt. Register the clocksource, but skip per-CPU clock event
setup. Keep the CPU hotplug and power-management setup for counter access
and event stream support.

Link: https://lore.kernel.org/r/akKN8EKAOT7GTzdV@linaro.org/
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/clocksource/arm_arch_timer.c | 75 ++++++++++++++++++++++++------------
 1 file changed, 51 insertions(+), 24 deletions(-)

diff --git a/drivers/clocksource/arm_arch_timer.c b/drivers/clocksource/arm_arch_timer.c
index cc9a8b399004..f5e4d30ca6b4 100644
--- a/drivers/clocksource/arm_arch_timer.c
+++ b/drivers/clocksource/arm_arch_timer.c
@@ -52,6 +52,7 @@ static const char *arch_timer_ppi_names[ARCH_TIMER_MAX_TIMER_PPI] = {
 };
 
 static struct clock_event_device __percpu *arch_timer_evt;
+static bool arch_timer_probed __initdata;
 
 static enum arch_timer_ppi_nr arch_timer_uses_ppi __ro_after_init = ARCH_TIMER_VIRT_PPI;
 static bool arch_timer_c3stop __ro_after_init;
@@ -766,7 +767,7 @@ static int arch_timer_evtstrm_dying_cpu(unsigned int cpu)
 
 static int __init arch_timer_evtstrm_register(void)
 {
-	if (!arch_timer_evt || !evtstrm_enable)
+	if (!arch_timer_probed || !evtstrm_enable)
 		return 0;
 
 	return cpuhp_setup_state(CPUHP_AP_ARM_ARCH_TIMER_EVTSTRM_STARTING,
@@ -820,7 +821,7 @@ static u32 check_ppi_trigger(int irq)
 	return flags;
 }
 
-static int arch_timer_starting_cpu(unsigned int cpu)
+static void arch_timer_setup_irq(void)
 {
 	struct clock_event_device *clk = this_cpu_ptr(arch_timer_evt);
 	u32 flags;
@@ -835,6 +836,12 @@ static int arch_timer_starting_cpu(unsigned int cpu)
 		enable_percpu_irq(arch_timer_ppi[ARCH_TIMER_PHYS_NONSECURE_PPI],
 				  flags);
 	}
+}
+
+static int arch_timer_starting_cpu(unsigned int cpu)
+{
+	if (arch_timer_evt)
+		arch_timer_setup_irq();
 
 	arch_counter_set_user_access();
 
@@ -958,9 +965,8 @@ static void arch_timer_stop(struct clock_event_device *clk)
 
 static int arch_timer_dying_cpu(unsigned int cpu)
 {
-	struct clock_event_device *clk = this_cpu_ptr(arch_timer_evt);
-
-	arch_timer_stop(clk);
+	if (arch_timer_evt)
+		arch_timer_stop(this_cpu_ptr(arch_timer_evt));
 	return 0;
 }
 
@@ -1007,6 +1013,24 @@ static void __init arch_timer_cpu_pm_deinit(void)
 }
 #endif
 
+static int __init arch_timer_setup_pm(void)
+{
+	int err;
+
+	err = arch_timer_cpu_pm_init();
+	if (err)
+		return err;
+
+	/* Register and immediately configure the timer on the boot CPU */
+	err = cpuhp_setup_state(CPUHP_AP_ARM_ARCH_TIMER_STARTING,
+				"clockevents/arm/arch_timer:starting",
+				arch_timer_starting_cpu, arch_timer_dying_cpu);
+	if (err)
+		arch_timer_cpu_pm_deinit();
+
+	return err;
+}
+
 static int __init arch_timer_register(void)
 {
 	int err;
@@ -1051,21 +1075,12 @@ static int __init arch_timer_register(void)
 		goto out_free;
 	}
 
-	err = arch_timer_cpu_pm_init();
+	err = arch_timer_setup_pm();
 	if (err)
 		goto out_unreg_notify;
 
-	/* Register and immediately configure the timer on the boot CPU */
-	err = cpuhp_setup_state(CPUHP_AP_ARM_ARCH_TIMER_STARTING,
-				"clockevents/arm/arch_timer:starting",
-				arch_timer_starting_cpu, arch_timer_dying_cpu);
-	if (err)
-		goto out_unreg_cpupm;
 	return 0;
 
-out_unreg_cpupm:
-	arch_timer_cpu_pm_deinit();
-
 out_unreg_notify:
 	free_percpu_irq(arch_timer_ppi[arch_timer_uses_ppi], arch_timer_evt);
 	if (arch_timer_has_nonsecure_ppi())
@@ -1081,6 +1096,7 @@ static int __init arch_timer_register(void)
 
 static int __init arch_timer_common_init(void)
 {
+	arch_timer_probed = true;
 	arch_timer_banner();
 	arch_counter_register();
 	return arch_timer_arch_init();
@@ -1109,6 +1125,8 @@ static bool __init has_broken_el2_vtimer(void)
 
 /**
  * arch_timer_select_ppi() - Select suitable PPI for the current system.
+ * @counter_only: True if the result is only used to select which counter
+ *                register to access.
  *
  * On AArch32, if HYP mode is available, we know that the physical
  * timer has been configured to be accessible from PL1. Use it, so
@@ -1129,7 +1147,7 @@ static bool __init has_broken_el2_vtimer(void)
  *
  * Return: a suitable PPI type for the current system.
  */
-static enum arch_timer_ppi_nr __init arch_timer_select_ppi(void)
+static enum arch_timer_ppi_nr __init arch_timer_select_ppi(bool counter_only)
 {
 	if (is_kernel_in_hyp_mode()) {
 		if (arch_timer_ppi[ARCH_TIMER_HYP_VIRT_PPI] &&
@@ -1140,7 +1158,8 @@ static enum arch_timer_ppi_nr __init arch_timer_select_ppi(void)
 		return ARCH_TIMER_HYP_PPI;
 	}
 
-	if (!is_hyp_mode_available() && arch_timer_ppi[ARCH_TIMER_VIRT_PPI])
+	if (!is_hyp_mode_available() &&
+	    (arch_timer_ppi[ARCH_TIMER_VIRT_PPI] || counter_only))
 		return ARCH_TIMER_VIRT_PPI;
 
 	if (IS_ENABLED(CONFIG_ARM64))
@@ -1158,15 +1177,18 @@ static void __init arch_timer_populate_kvm_info(void)
 
 static int __init arch_timer_of_init(struct device_node *np)
 {
+	bool counter_only, has_names;
 	int i, irq, ret;
 	u32 rate;
-	bool has_names;
 
-	if (arch_timer_evt) {
+	if (arch_timer_probed) {
 		pr_warn("multiple nodes in dt, skipping\n");
 		return 0;
 	}
 
+	counter_only = IS_ENABLED(CONFIG_ARM) &&
+		       !of_property_present(np, "interrupts") &&
+		       !of_property_present(np, "interrupts-extended");
 	has_names = of_property_present(np, "interrupt-names");
 
 	for (i = ARCH_TIMER_PHYS_SECURE_PPI; i < ARCH_TIMER_MAX_TIMER_PPI; i++) {
@@ -1196,9 +1218,9 @@ static int __init arch_timer_of_init(struct device_node *np)
 	    of_property_read_bool(np, "arm,cpu-registers-not-fw-configured"))
 		arch_timer_uses_ppi = ARCH_TIMER_PHYS_SECURE_PPI;
 	else
-		arch_timer_uses_ppi = arch_timer_select_ppi();
+		arch_timer_uses_ppi = arch_timer_select_ppi(counter_only);
 
-	if (!arch_timer_ppi[arch_timer_uses_ppi]) {
+	if (!counter_only && !arch_timer_ppi[arch_timer_uses_ppi]) {
 		pr_err("No interrupt available, giving up\n");
 		return -EINVAL;
 	}
@@ -1207,7 +1229,12 @@ static int __init arch_timer_of_init(struct device_node *np)
 	arch_counter_suspend_stop = of_property_read_bool(np,
 							 "arm,no-tick-in-suspend");
 
-	ret = arch_timer_register();
+	if (!counter_only) {
+		ret = arch_timer_register();
+	} else {
+		pr_warn("No interrupt available, registering clocksource only\n");
+		ret = arch_timer_setup_pm();
+	}
 	if (ret)
 		return ret;
 
@@ -1221,7 +1248,7 @@ static int __init arch_timer_acpi_init(struct acpi_table_header *table)
 {
 	int ret;
 
-	if (arch_timer_evt) {
+	if (arch_timer_probed) {
 		pr_warn("already initialized, skipping\n");
 		return -EINVAL;
 	}
@@ -1247,7 +1274,7 @@ static int __init arch_timer_acpi_init(struct acpi_table_header *table)
 		return ret;
 	}
 
-	arch_timer_uses_ppi = arch_timer_select_ppi();
+	arch_timer_uses_ppi = arch_timer_select_ppi(false);
 	if (!arch_timer_ppi[arch_timer_uses_ppi]) {
 		pr_err("No interrupt available, giving up\n");
 		return -EINVAL;

-- 
2.54.0


