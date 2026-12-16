Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BAB606A332
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cGwVmfUz;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VfVGfFRi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=STawnH6pvzcwOaUR9SFKUiVgOV25ef/xCrSPzL45pDs=; b=cGwVmfUzourzAdZ9sZsN184unc
	tHowkC5CWMgFQT/4HSyUUf9Z3nBBk0fqzasZM5352B56bG6gchbJMagwcE2qKcl923R0oxdi2KK0K
	cODtKswOwI4/hAiwakOPyBQ4zr0YZK4g0u6r4kdLUBeMQ8pzYlZhwthMaiHfCHTdv0PAw6wDfjcYC
	46FybQfeqjrcHaNg8mgB0Lo1WfWK+gMBIij7hAMCB9WIRjAh2/HY1aqPYeLeCzp/ZZ8mHSm4cvQIf
	XTLeCvju32gPTS/KrrnggoHpXMUAYMEKhmG866mH1CktbJpao40PabNEEBQzpj1tewfcmVQp71Kpv
	Z4hsTMGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtfK-0000000EjhI-0BbU;
	Wed, 16 Dec 2026 18:23:50 +0000
Received: from mail-oa1-x47.google.com ([2001:4860:4864:20::47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtfG-0000000EjeS-0YTh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:23:47 +0000
Received: by mail-oa1-x47.google.com with SMTP id 586e51a60fabf-4ba0e4ca606so1631931fac.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 10:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445424; x=1798050224; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=STawnH6pvzcwOaUR9SFKUiVgOV25ef/xCrSPzL45pDs=;
        b=VfVGfFRi503PqRd4dS3jOzUsYi1ozKJf3uqAOMj9ysRts5UUus2lHnQcW/KXNdjdxf
         0Qsn3ZJYu5stzM8QRDEqHCNZQjhH4II6o+Hf68WtynpFjxVeEbe0jLpHOe36Spaz3Kgy
         y9p648mBv7z2cEtH0qae+1Yx//A6/dttWZDIyt7+2Wmhku5x63/5THPMhxdar4iMdBx4
         S+RX5j8WTXRl9Y9k86JKvVo6dERcbbkwKPufQhjMMUMny4ei7lTyi4vpl1NSqldIYtmX
         50pILblRP7k5Hyk+q7iYNTRaip24YarlMP6AV0J1EMW2WHmrQxlLR7wIt/waBb1ao6Od
         GfuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445424; x=1798050224;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=STawnH6pvzcwOaUR9SFKUiVgOV25ef/xCrSPzL45pDs=;
        b=RLgTUt5sJ0+8EbTDrMLhyKlKgMnRWPXZnIQ4UQ52wDwZr4zwqmFz43WuGoz5UIte2c
         fPWoxxSwvfe5/9e3Ly4Mw+2dd2s3OZS7O4JOG+91hssOvQGY4XRIlWt39Zg8+RVjk5cs
         9UKkC5aD0ogvmnfGpiqLGfQv1udBjSN4sVvAwpQiMrNg/DFooyLlSJxqDecdCta3P2V5
         K2MyiuEmO6tNwhnu4LaPZMMl+oNow5sPYMnuqs1qljhVyf+sVtlPTefOFylglvalaG7t
         AB6kwXdoKNrzW6shfWhaibCcEIYYT4R9ZoBnwV2oOAC5vLuEBDHQPBhKL/jPejI0sSVQ
         W0yw==
X-Gm-Message-State: AB4q+uE1NMP8kVx/j27t1JQftFNXGQiNN8VMWa1l0ZYtCn++J2oFRxW+
	aI6kCidWltPdcauDCain3CQWClm5lrVtSgNq0IdZLAy5QRxfE5xHu7ikuA62JOMNZIqARqGkx56
	xd+utUD23Sw==
X-Received: from oapb43.prod.google.com ([2002:a05:6870:392b:b0:50a:bd22:c752])
 (user=mrungta job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:be95:b0:4b3:fa1d:d8ec
 with SMTP id 586e51a60fabf-50926b493edmr2927905fac.24.1797445424146; Wed, 16
 Dec 2026 10:23:44 -0800 (PST)
Date: Wed, 16 Dec 2026 18:23:37 +0000
In-Reply-To: <20261216182337.2106581-1-mrungta@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216182337.2106581-1-mrungta@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182337.2106581-6-mrungta@google.com>
Subject: [PATCH v5 5/5] watchdog: qcom: Register pretimeout interrupt as NMI
From: Mayank Rungta <mrungta@google.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>, 
	Mayank Rungta <mrungta@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_102346_183778_88369295 
X-CRM114-Status: GOOD (  24.18  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-28.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a system is completely unresponsive due to an interrupt storm or
deadlocked CPU cores with standard interrupts disabled, a standard
watchdog pretimeout bark interrupt will fail to execute, preventing the
pretimeout governor from capturing CPU backtraces before the hardware
reset bite.

Attempt to request and enable the Qualcomm watchdog pretimeout bark
interrupt as an NMI (or pseudo-NMI). If NMI registration is not
supported on the platform (e.g. pseudo-NMIs are disabled), gracefully
fall back to a standard interrupt.

There is currently no safe way to synchronously disable an NMI, so
there is no safe way to remove the watchdog device or unload the loaded
module once the NMI is enabled. Make the driver non-removable (via
builtin_platform_driver() and suppress_bind_attrs) while keeping it
buildable as a loadable module. Although this also makes the driver
non-removable when falling back to a standard IRQ, this is acceptable
in practice because qcom-wdt drives a fixed (non-hotpluggable) SoC
watchdog expected to remain bound for the lifetime of the system, with
no production use case for unloading it.

Register the interrupt at the end of probe after
devm_watchdog_register_device() so there is no failure path after
request_nmi(), and use plain request_irq() in the fallback path for
symmetry. Set watchdog_stop_on_unregister() and stop the hardware
counter if it was already running at boot so a probe failure in the
fallback request_irq() does not leave an unmonitored watchdog running.

Signed-off-by: Mayank Rungta <mrungta@google.com>
---
 drivers/watchdog/qcom-wdt.c | 36 +++++++++++++++++++++++++++++-------
 1 file changed, 29 insertions(+), 7 deletions(-)

diff --git a/drivers/watchdog/qcom-wdt.c b/drivers/watchdog/qcom-wdt.c
index 41a22046b02..32a6a743444 100644
--- a/drivers/watchdog/qcom-wdt.c
+++ b/drivers/watchdog/qcom-wdt.c
@@ -259,7 +259,7 @@ static int qcom_wdt_probe(struct platform_device *pdev)
 	struct device_node *np = dev->of_node;
 	const struct qcom_wdt_match_data *data;
 	u32 percpu_offset;
-	int irq, ret;
+	int irq = 0, ret;
 	struct clk *clk;
 
 	data = of_device_get_match_data(dev);
@@ -316,11 +316,6 @@ static int qcom_wdt_probe(struct platform_device *pdev)
 		if (irq < 0 && irq != -ENXIO)
 			return irq;
 		if (irq > 0) {
-			ret = devm_request_irq(dev, irq, qcom_wdt_isr, 0,
-					       "wdt_bark", &wdt->wdd);
-			if (ret)
-				return ret;
-
 			wdt->wdd.info = &qcom_wdt_pt_info;
 			wdt->wdd.pretimeout = 1;
 		}
@@ -355,11 +350,37 @@ static int qcom_wdt_probe(struct platform_device *pdev)
 		set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
 	}
 
+	watchdog_stop_on_unregister(&wdt->wdd);
+
 	ret = devm_watchdog_register_device(dev, &wdt->wdd);
 	if (ret)
 		return ret;
 
 	platform_set_drvdata(pdev, wdt);
+
+	/*
+	 * Register the bark interrupt at the end of probe after the last
+	 * failable step: request_nmi() has no devm variant or safe synchronous
+	 * teardown once enabled. Use plain request_irq() in the fallback path
+	 * for symmetry since the driver is non-removable.
+	 */
+	if (irq > 0) {
+		ret = request_nmi(irq, qcom_wdt_isr, IRQF_NO_AUTOEN,
+				  "wdt_bark", &wdt->wdd);
+		if (ret) {
+			/* Fallback to normal interrupt if NMI not supported */
+			ret = request_irq(irq, qcom_wdt_isr, 0,
+					  "wdt_bark", &wdt->wdd);
+			if (ret) {
+				if (watchdog_hw_running(&wdt->wdd))
+					qcom_wdt_stop(&wdt->wdd);
+				return ret;
+			}
+		} else {
+			enable_nmi(irq);
+		}
+	}
+
 	return 0;
 }
 
@@ -404,9 +425,10 @@ static struct platform_driver qcom_watchdog_driver = {
 		.name		= KBUILD_MODNAME,
 		.of_match_table	= qcom_wdt_of_table,
 		.pm		= &qcom_wdt_pm_ops,
+		.suppress_bind_attrs = true,
 	},
 };
-module_platform_driver(qcom_watchdog_driver);
+builtin_platform_driver(qcom_watchdog_driver);
 
 MODULE_DESCRIPTION("QCOM KPSS Watchdog Driver");
 MODULE_LICENSE("GPL v2");
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


