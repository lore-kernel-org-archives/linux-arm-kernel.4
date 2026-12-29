Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10EA606A6AA
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MrHlyPfD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9nvNHn2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H7Qqlq1nvG5GiTgbEiwAdS2HD1NKhBS0E5Mmlrx8NsU=; b=MrHlyPfDJqtZcI
	fLA7a53z7VNhq3tfdPMvAl/Kl5k4o7fX/6z6xhdqUfVtXq5ZE1XENitYfT1yqxWywKTBkmkT0MelP
	mYVAhofrb2N5By9M0nP5VSOxuTQStUPEma2cP3iXTj1JyjUCQ/u1z2FqWLjPfbISkHxSRa5m7gkHi
	SqhMav9aytWd850UOHo2NQ3noFGSZ36YmRs7WlWNj5Sg5qb/merI7gpeRJvRjf2q9+HW32BhPiyGw
	J8aXhYtDk/FnKM2PPzPezTbZRf6sQuBytkuTG7YFZSEd0KMmi4tNS7ql1x/7HkEew3g+8arveFBrs
	b4TBupGz9bDbxzsDJkIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidmN-00000004YXM-2KNN;
	Tue, 29 Dec 2026 20:26:43 +0000
Received: from mail-qv1-xf2e.google.com ([2607:f8b0:4864:20::f2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidmK-00000004YV0-0MD2
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:26:41 +0000
Received: by mail-qv1-xf2e.google.com with SMTP id 6a1803df08f44-92483006dbdso68711306d6.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575999; x=1799180799; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7Qqlq1nvG5GiTgbEiwAdS2HD1NKhBS0E5Mmlrx8NsU=;
        b=E9nvNHn2lnhdocCrR+7RpT+21bcsIZpXh/fqVbU2juiYs//qWGJlexpAW4UBGMvfuP
         4o+o9KXliGdP1wOxiJ9acHw5xhIBNIybUqcMxM52fDxS41+3yUk37/t471XT29pBuC8j
         W+WFz3bQWuNgWoxn/FQG3nMhDGpVZEQ87uwIKwklSEuZJkg0Pw7n3FeDQp2KbKJkPV48
         QjjhVTrNUmxGcOlT5Nd3zqzcxyPkqUen8CVXHuGqPgPC0fiSBvQJoBQG4xdUm7vcSlLy
         gC/p6GIGh1c5XlG2ZGb0SF+rx4Ln+du6l52zCbpwRFNrHH/203ig+eBrAv8XeyvcFuBz
         oUWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575999; x=1799180799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H7Qqlq1nvG5GiTgbEiwAdS2HD1NKhBS0E5Mmlrx8NsU=;
        b=V7PHz9CQIbA7NeJ5TAPwGpzwkbpNqwi3dJxAHaAwo9d+7FhqzGPQL2D6GvqlZFDy0e
         4KQIRJC+IUAd5ThqVc5a3yTpmCEhq5vkk8AaZOtwNBVVLlAZb/ILxIZjCb1svNc0xFGg
         zfapcgnlh7dut1BLES25sZoiVmaYB4ATyH9/Z5L2eQ+xCIB7zjzrE874RusNtohZs0tx
         yu/nl/YVKB0W/Lw3Ls2a3VgI1+aoVRlLMfbXDY/Sy8LFgutbRwPuZJ/FIq/1SeB4gV1M
         W1bvIIkoOGI0jv6a0yATgXuHayp6WSZ4QdIIV0TM2fg1tHIbYAL+DrlQPWtaO7CgLw/0
         xqfg==
X-Forwarded-Encrypted: i=1; AL+hErEZk2EbaHMZ55sYk3I9bKC4ppD+rstWcyZ03UoR5oyiFhfV0dnP1h1cvve3XffUqNbZreufig2b8wdKlOQSJbrL@lists.infradead.org
X-Gm-Message-State: AB4q+uEQ32VBcWJObPK+xuEJK7eKsKYhzSn+M/A+qG3I/CO79JymhcwY
	5ilIEzhoSAMIKpR99LUJ2dsbc5oFUWBXznTORLdYy2TiZwjCVErvirLB
X-Gm-Gg: AZFdTZdSjbI7KT782xMbWJI/gqlNpf4PX6rka4nDFbTAvFIesVimopw7IJAox5hgzLo
	6n8xT0PKqs4Y36vqKL4zollTR5yTEPjl6CyNCO6TqwNr6skePqy1ZRbHAZ4anRvpFTlSK/FC17+
	2e5mK1uK/q7yoXTQUxV/TVme9RkEoFvikZoV4RLnyA26sEfSQ0cmte+kMjemYzVzJxXyXUTJpwp
	KEyib6szkm4XousL77xGbxyahMBCjOni57z+OSDcIiOMpOXPcCjOm4Vv6QOAS01D+eY3OlWap4W
	7UqvpkGnXNe/Q/aAvZMtVFn1oNCZGeI1GkiKRjK+F5w3KkcGasgIwYk0fR4i2MCRTZO/fPcmQYC
	d3fPcGoO6xfHcd+UpM4d8uPqIGMOZ6FjmHn4n4lCgC/pqpXmhp0WuMDRoHE4sbd56UMQ4rUTpHc
	0oQsN+j7orovU8Yf8WQMnMA+TG9kUu98WWnHqdmDqdaSK4rviszZcKvHeXKZG49rN5fbtb0WstA
	S0N2tbG6O97Sg23qAoswIx/5uJ26b5pw6JGVSbPWarNfUsZKGDdwnNMM78ek4hEWy556/JPaj9o
	mbyqWWF/KorP4uneB4ijALC7zFLe5aWhgbW29+6X2T8Ji2htrSFaQ4Ka026eLbh85lpj4Vt4ENs
	7VrrgO3ZF3deVULtEulibACZIk9nyrOkCLVvRY8H6Xyb/ZwVAcfBTGB8gXp4m
X-Received: by 2002:a05:6214:8791:10b0:925:7315:d70d with SMTP id 6a1803df08f44-9257315d8a9mr279931906d6.58.1798575998724;
        Tue, 29 Dec 2026 12:26:38 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:38 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/6] pinctrl: samsung: Support system sleep in the system core callbacks
Date: Tue, 29 Dec 2026 15:26:26 -0500
Message-ID: <20261229202627.735341-6-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_122640_166423_4514FA74 
X-CRM114-Status: GOOD (  25.17  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Google Tensor G3 (GS301) and Google Tensor G4 (GS401), the firmware
resets the pins in suspend-to-RAM, among them the power and reset lines of
the modem. The driver restores the banks in the early phase of resume,
after the noirq phase in which PCI devices already use their pins. The
noirq phase is also too late: it starts after all CPUs are back online, and
the modem has stopped working by then.

Add an option to save and restore the banks in the system core callbacks,
as the vendor driver does. They do not run in suspend-to-idle, where the
pins keep their state and nothing has to be restored.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-samsung.c | 54 ++++++++++++++++++++++-
 drivers/pinctrl/samsung/pinctrl-samsung.h | 10 ++++-
 2 files changed, 61 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c b/drivers/pinctrl/samsung/pinctrl-samsung.c
index 05d7abd75af2..db90c17ffc02 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.c
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.c
@@ -27,6 +27,7 @@
 #include <linux/seq_file.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
+#include <linux/syscore_ops.h>
 
 #include "../core.h"
 #include "pinctrl-samsung.h"
@@ -1192,8 +1193,11 @@ samsung_pinctrl_get_soc_data(struct samsung_pinctrl_drv_data *d,
 	return ctrl;
 }
 
+static const struct syscore_ops samsung_pinctrl_syscore_ops;
+
 static int samsung_pinctrl_probe(struct platform_device *pdev)
 {
+	const struct samsung_pinctrl_of_match_data *of_data;
 	struct samsung_pinctrl_drv_data *drvdata;
 	const struct samsung_pin_ctrl *ctrl;
 	struct device *dev = &pdev->dev;
@@ -1210,6 +1214,7 @@ static int samsung_pinctrl_probe(struct platform_device *pdev)
 		return PTR_ERR(ctrl);
 	}
 	drvdata->dev = dev;
+	of_data = of_device_get_match_data(dev);
 
 	ret = platform_get_irq_optional(pdev, 0);
 	if (ret < 0 && ret != -ENXIO)
@@ -1256,6 +1261,14 @@ static int samsung_pinctrl_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, drvdata);
 
+	drvdata->syscore_pm = of_data->syscore_pm;
+
+	if (drvdata->syscore_pm) {
+		drvdata->syscore.ops = &samsung_pinctrl_syscore_ops;
+		drvdata->syscore.data = drvdata;
+		register_syscore(&drvdata->syscore);
+	}
+
 	return 0;
 
 err_unregister:
@@ -1374,6 +1387,43 @@ static int __maybe_unused samsung_pinctrl_resume(struct device *dev)
 	return 0;
 }
 
+/*
+ * For firmware that resets the banks in system sleep. This runs after the noirq
+ * callbacks of the consumers in suspend, and before them in resume.
+ */
+static int samsung_pinctrl_syscore_suspend(void *data)
+{
+	struct samsung_pinctrl_drv_data *drvdata = data;
+
+	return samsung_pinctrl_suspend(drvdata->dev);
+}
+
+static void samsung_pinctrl_syscore_resume(void *data)
+{
+	struct samsung_pinctrl_drv_data *drvdata = data;
+
+	samsung_pinctrl_resume(drvdata->dev);
+}
+
+static const struct syscore_ops samsung_pinctrl_syscore_ops = {
+	.suspend = samsung_pinctrl_syscore_suspend,
+	.resume = samsung_pinctrl_syscore_resume,
+};
+
+static int __maybe_unused samsung_pinctrl_suspend_late(struct device *dev)
+{
+	struct samsung_pinctrl_drv_data *drvdata = dev_get_drvdata(dev);
+
+	return drvdata->syscore_pm ? 0 : samsung_pinctrl_suspend(dev);
+}
+
+static int __maybe_unused samsung_pinctrl_resume_early(struct device *dev)
+{
+	struct samsung_pinctrl_drv_data *drvdata = dev_get_drvdata(dev);
+
+	return drvdata->syscore_pm ? 0 : samsung_pinctrl_resume(dev);
+}
+
 static const struct of_device_id samsung_pinctrl_dt_match[] = {
 #ifdef CONFIG_PINCTRL_EXYNOS_ARM
 	{ .compatible = "samsung,exynos3250-pinctrl",
@@ -1441,8 +1491,8 @@ static const struct of_device_id samsung_pinctrl_dt_match[] = {
 };
 
 static const struct dev_pm_ops samsung_pinctrl_pm_ops = {
-	SET_LATE_SYSTEM_SLEEP_PM_OPS(samsung_pinctrl_suspend,
-				     samsung_pinctrl_resume)
+	SET_LATE_SYSTEM_SLEEP_PM_OPS(samsung_pinctrl_suspend_late,
+				     samsung_pinctrl_resume_early)
 };
 
 static struct platform_driver samsung_pinctrl_driver = {
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.h b/drivers/pinctrl/samsung/pinctrl-samsung.h
index 0a8c51c3ff8f..58a546853c2c 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.h
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.h
@@ -20,6 +20,7 @@
 #include <linux/pinctrl/machine.h>
 
 #include <linux/gpio/driver.h>
+#include <linux/syscore_ops.h>
 
 /**
  * enum pincfg_type - possible pin configuration types supported.
@@ -314,7 +315,9 @@ struct samsung_pin_ctrl {
  * @suspend: platform specific suspend callback, executed during pin controller
  *	device suspend, see samsung_pinctrl_suspend()
  * @resume: platform specific resume callback, executed during pin controller
- *	device suspend, see samsung_pinctrl_resume()
+ *	device resume, see samsung_pinctrl_resume()
+ * @syscore: system core callbacks, only used with syscore_pm.
+ * @syscore_pm: save and restore the banks in the system core callbacks.
  */
 struct samsung_pinctrl_drv_data {
 	struct list_head		node;
@@ -339,16 +342,21 @@ struct samsung_pinctrl_drv_data {
 
 	void (*suspend)(struct samsung_pin_bank *bank);
 	void (*resume)(struct samsung_pin_bank *bank);
+
+	struct syscore			syscore;
+	bool				syscore_pm;
 };
 
 /**
  * struct samsung_pinctrl_of_match_data: OF match device specific configuration data.
  * @ctrl: array of pin controller data.
  * @num_ctrl: size of array @ctrl.
+ * @syscore_pm: save and restore the banks in the system core callbacks.
  */
 struct samsung_pinctrl_of_match_data {
 	const struct samsung_pin_ctrl	*ctrl;
 	unsigned int			num_ctrl;
+	bool				syscore_pm;
 };
 
 /**
-- 
2.98.0


