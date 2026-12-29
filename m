Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA02606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f9bVB4A9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gWOGUKom
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Vo4BngLNR9wLPXLz7U0btENzJjpR/JuEGFTNPgOmDSw=; b=f9bVB4A9hbpaEk
	DqG948xN/p+PuL6oKqHZGsG4MUDvhz+5Ta4kdXufZ8Ii6qI59x6IWfp6U72n/CXyGw4ElbcbWr/6K
	yl9HWZZcaGZaVwSIF/ZHx6W8Sko73o/5wGK1L023I/rByELZADZHJRR4DYqnyM0Kbi2vcMivJqGeT
	LijBGm+lZwr1B+2k7GkeyjPEPLRQNzCWSTSuP7Yjn2/3yX966NUs3Z+UJrl9d3H8r4xMNe7qalrX3
	2Ckigyg/+G1a6ul/Gxvrc0Ic1QvXnpEzQSwwANu7BhUfW99UXIvqDY1se9joHw5O721P6VmNiHC/E
	/+cu0gJpMlsIufT00eGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidjy-00000004XYS-0Rba;
	Tue, 29 Dec 2026 20:24:14 +0000
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidjZ-00000004XJW-46Gw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:23:51 +0000
Received: by mail-qt1-x831.google.com with SMTP id d75a77b69052e-55eafee7931so93610811cf.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575829; x=1799180629; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vo4BngLNR9wLPXLz7U0btENzJjpR/JuEGFTNPgOmDSw=;
        b=gWOGUKomc6B5mU7iwmoNSw3tMRT+BDuFzvePi6z7oE1IKNwDC09FMR8xLiQMeDoFxS
         QqzW8uZfnADABmNCChcIdf4qbjG/lz8TDGSfGwEwEHKKB6RGxr71flrg3f9cxmcha9iI
         RCOE7EJFhqUVYfGUGY8eKJanojAXA1m/YeiVK8LtzNn5BXhr+nUZ0wX4f+1ZE+5/BxsL
         5h/y6Vn1j+POq86vSb1PDtsbvnlvInfjEWaCvAoU5I9VhifHM+kIX/ZYvLhLgscHnJ4I
         kQRBRz1JbvKKTDaSkJaIqAx0dr+0+dh+624koBWZgn+8+LGOMGT8Yvp/DSUN/cdGolzC
         r7jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575829; x=1799180629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vo4BngLNR9wLPXLz7U0btENzJjpR/JuEGFTNPgOmDSw=;
        b=eEU0t8kH5wiv4evpfIdstjy2iwXh0i3vNp5W828F8Zo5mantLoClcCE8fzb9dJRXNL
         hhxxX69dnW+FgzDB5srr6PnjXmPAMlRTBsaoG79kJaT0EgyaB8+gDvKN14kC/W80/COa
         6lVKfUUVCeGt9u8n7WylCsQ49nVwqGikJAlJXuHUpyR+/Tibnc6RfcHyBBqurS3/Hp1U
         AyW/MXkZ+D3tcST5kGA8Ik+t4KKmL7IKzjE8yML3vIKX1aEppJRsvRm1vUh/Zr/d2kNJ
         60rd0T3shaPupMynsfXQw6nru3sth2w5bYqeq2K5s/P8TfSY/Or0TuolyrBuElnU8P6Q
         4Q2Q==
X-Forwarded-Encrypted: i=1; AL+hErGKF6vGRNCnnkcJ5GpLd6CenTgeZnu6GX/UlzQxf4+Uz+U2fQ1081lVDYbZ9G59wwxg6XkAshmXfS5gEOYoW/Nw@lists.infradead.org
X-Gm-Message-State: AB4q+uELMinnH88kzkPls8WqZ/iPR6fOOJeXpogE/GhTCiaIJVXR0vdh
	PCc4sL7FlUSA3OhsEo+FHw8UYiT3k+6lwWfFoLPvmBrTsCqA0TMKzYO+
X-Gm-Gg: AZFdTZcC+bMlb3tJRQeGOiBJX1JgoSujU7rVEq3W3fvQtG7pHeEcUf7u1E9hcKZopkS
	QjyVsQgeegTcBILDrghc9QA1UWJBDXCKxXVeTvu0tEqzxkxQGYkDyca8CVzdz6UKTUjL/9jEpR+
	6hIDgprevazC5bFzE9FyVAUW7zHwMZQb6cAsFIWwC+IAbBevBLMwJMkJzaZJV6JYdoIs8OuHJQX
	UxuI0cmONl1aZ3r9qtKn8vcEqAx72rLT2eAzl+6oNYv4JykpaIVzv6DtTns3v3Qfn6WWWUOM9Pb
	opGEm95JY6Mph9IV2UYhKPJYpyW9k9/O7TybvD2au8LaeBJdJBq5/kL6hJw/5qTmQp4L7feZl+z
	JMVsX2mhdj/x1/mRrJdc5VMxN6hu5SZY6itNSXuBd5OfPIqKPeQSKUh+DrbkMUhwkBkdoBfI2xV
	PwY7X7tRxf5esD/mmBx+Tn5iYQVEQzph+Md0fck+v1Kfw2tcXQwb6D3lmMd53YS0mWVxa0sDU1P
	6cU2abPNoY01lAc+RzXKVQlPKgBWFsE4SPH9u5GV9iTSH5SyHS33H3hjdRpApnaZjnyHBKOCmtw
	UZzA08SmAAApimicZQ+StARlqMfUJPVkkIdyWK01tuHHRVFnPVIciS4Z6PiRsysUaTrBEHPiDcI
	L8Db/ko4W+9oCa7lRklpnrsUuqGQftq2hu9bzmitsoop6AYTJpfPssgIlOPYtsnJlPa4n7nL1md
	e/tL+0ow==
X-Received: by 2002:ac8:5984:0:b0:560:34b3:37b with SMTP id d75a77b69052e-5608f4c3d01mr362107061cf.14.1798575828701;
        Tue, 29 Dec 2026 12:23:48 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:48 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 09/12] soc: samsung: exynos-pmu: Add support for gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:52 -0500
Message-ID: <20261229201955.731569-10-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_122350_036102_724658B0 
X-CRM114-Status: GOOD (  20.70  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PMU registers of Google Tensor G3 (GS301) and Google Tensor G4 (GS401)
can only be written by the firmware, with the same call as on gs101. A
direct write results in an SError. The firmware has its own list of the
registers that it allows, and returns an error for the others. The
watchdogs, the reboot modes and the pin controllers need this driver before
they can probe.

The clock output driver does not know these PMUs, so its probe would fail.
It also writes to the registers directly on resume. Do not create its
device for them.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/soc/samsung/exynos-pmu.c | 15 +++++++++++++--
 drivers/soc/samsung/exynos-pmu.h |  3 +++
 drivers/soc/samsung/gs101-pmu.c  |  5 +++++
 3 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/samsung/exynos-pmu.c b/drivers/soc/samsung/exynos-pmu.c
index 702f7d21eda7..91ef9582da0f 100644
--- a/drivers/soc/samsung/exynos-pmu.c
+++ b/drivers/soc/samsung/exynos-pmu.c
@@ -128,6 +128,9 @@ static const struct of_device_id exynos_pmu_of_device_ids[] = {
 	{
 		.compatible = "google,gs101-pmu",
 		.data = &gs101_pmu_data,
+	}, {
+		.compatible = "google,gs301-pmu",
+		.data = &gs301_pmu_data,
 	}, {
 		.compatible = "samsung,exynos3250-pmu",
 		.data = exynos_pmu_data_arm_ptr(exynos3250_pmu_data),
@@ -514,6 +517,15 @@ static void destroy_cpuhp_and_cpuidle(void)
 		cpuhp_remove_state(pmu_context->cpuhp_online_state);
 }
 
+static int exynos_pmu_add_clkout(struct device *dev)
+{
+	if (pmu_context->pmu_data && pmu_context->pmu_data->no_clkout)
+		return 0;
+
+	return devm_mfd_add_devices(dev, PLATFORM_DEVID_NONE, exynos_pmu_devs,
+				    ARRAY_SIZE(exynos_pmu_devs), NULL, 0, NULL);
+}
+
 static int exynos_pmu_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -591,8 +603,7 @@ static int exynos_pmu_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, pmu_context);
 
-	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_NONE, exynos_pmu_devs,
-				   ARRAY_SIZE(exynos_pmu_devs), NULL, 0, NULL);
+	ret = exynos_pmu_add_clkout(dev);
 	if (ret) {
 		if (pmu_context->pmu_data && pmu_context->pmu_data->pmu_cpuhp)
 			destroy_cpuhp_and_cpuidle();
diff --git a/drivers/soc/samsung/exynos-pmu.h b/drivers/soc/samsung/exynos-pmu.h
index fbe381e2a2e1..a985f1616711 100644
--- a/drivers/soc/samsung/exynos-pmu.h
+++ b/drivers/soc/samsung/exynos-pmu.h
@@ -32,6 +32,7 @@ struct exynos_pmu_conf {
  * @pmu_cpuhp: Whether or not extra handling is required for CPU hotplug and
  *             CPUidle outside of standard PSCI calls, due to non-compliant
  *             firmware.
+ * @no_clkout: Do not create the device for the clock output.
  * @pmu_init: Optional init function.
  * @powerdown_conf: Optional callback before entering target system states:
  *                  SYS_AFTR, SYS_LPA, SYS_SLEEP. This will be invoked before
@@ -50,6 +51,7 @@ struct exynos_pmu_data {
 	const struct exynos_pmu_conf *pmu_config_extra;
 	bool pmu_secure;
 	bool pmu_cpuhp;
+	bool no_clkout;
 
 	void (*pmu_init)(void);
 	void (*powerdown_conf)(enum sys_powerdown);
@@ -71,6 +73,7 @@ extern const struct exynos_pmu_data exynos5250_pmu_data;
 extern const struct exynos_pmu_data exynos5420_pmu_data;
 #endif
 extern const struct exynos_pmu_data gs101_pmu_data;
+extern const struct exynos_pmu_data gs301_pmu_data;
 
 extern void pmu_raw_writel(u32 val, u32 offset);
 extern u32 pmu_raw_readl(u32 offset);
diff --git a/drivers/soc/samsung/gs101-pmu.c b/drivers/soc/samsung/gs101-pmu.c
index 17dadc1b9c6e..a49db8ec0e72 100644
--- a/drivers/soc/samsung/gs101-pmu.c
+++ b/drivers/soc/samsung/gs101-pmu.c
@@ -329,6 +329,11 @@ const struct exynos_pmu_data gs101_pmu_data = {
 	.wr_table = &gs101_pmu_wr_table,
 };
 
+const struct exynos_pmu_data gs301_pmu_data = {
+	.pmu_secure = true,
+	.no_clkout = true,
+};
+
 /*
  * Tensor SoCs are configured so that PMU_ALIVE registers can only be written
  * from EL3, but are still read accessible. As Linux needs to write some of
-- 
2.98.0


