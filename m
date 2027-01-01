Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0253606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 07:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nOMEdc1r;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LcSZmjUn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y+xj+G07J20IR943qi5pVNFpM2iBIaBq2toXj3FzkmM=; b=nOMEdc1rOkrHew
	K1PFcVguoOeugxu+9CnT8LHnl9NJ+VLnrfxCrgW7CF3DZxwEBCPRtbrHt1QTxyUM4wHgei3o2GCbm
	Y+0GVwBQsYDWd1/rjtBmdZ318CfkD17taZ2+63Gn57vIAXZgttJ7slaKAIJHC6QwJLlhF2YiUbwWc
	UYln0lQkWWUvpgwQHrskj5VYfTOjLptCPsLK0S9fXqlpK3TBarHPxxADJsbY9RmnSXf9P8rz6PWk4
	rYgUfZUHbXH6dL4tsE0enw5VZDPFoUkWZ2c/B8+/6irZLRkqIQaoifAXUO58hCqlu2vKLmlAzFA7w
	opg7olc5FJZB2JX5b30Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjXUE-00000000yHs-1z6A;
	Fri, 01 Jan 2027 07:55:42 +0000
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjXUB-00000000yGa-3uNh
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 07:55:41 +0000
Received: by mail-lj1-x233.google.com with SMTP id 38308e7fff4ca-3c3a4fd24eeso63316061fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 23:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790138; x=1799394938; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+xj+G07J20IR943qi5pVNFpM2iBIaBq2toXj3FzkmM=;
        b=LcSZmjUntFfolHJQ9Ji3EsMpsGEd6CA7c42VIXSE84V5kvhQat5jksdrrixqoGHG0u
         kW13dF+yhfjBfDBI3PiC31e0Iuyc1FxYg5oXPeRSWLTMY1h3UiedN6X5FyofCGflNKNw
         KFIwLqeTwoUF7LHiF9nssZ1u1N+n/zLHl86vzX7pLQ1NrzVsbLiPaJkDyecoeWPWvwLF
         Hlf8SR1p9scbCzJV01VPs717OLRIljseZUgKMwmzSCGBNIi82D3IQCOVQvX+75LBda3a
         R86XqDzsFrBaZT7J4CI9APws5esf4l+7fJOLod05SMFSVK6d/omE6njd49r+iv5BRj2O
         7gew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790138; x=1799394938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+xj+G07J20IR943qi5pVNFpM2iBIaBq2toXj3FzkmM=;
        b=2SHFm2pkuZxHGagKxUhXXdGZ8RC8AGA+VQid6yHnkMy4zeUeuBl2St0G6imOmaIrQ8
         Ne0WPFVMJkU8UpG9DRn3T5F3Kf6bLVpmyrQF/kFDojudhEWwHIofH3EAzrOBgaLLz44/
         q6+dY8yih5IHFftEzOAQ8ksdPw9UAL6Gd308JIJyzJdKtQQap0FesvXJhFOe46vBtsCe
         KcHV16dmvCDtdVEdZSp5g4EQOOZ4ROMNg+iYNWij5I/ie+VLZKl7VSeyAg8WwW6A4lk4
         javCsSXYfsIHlGTbCkHOpo1aQCHohvPcofwQlV0S2+/UHkVuT7eU8HbQlrVscaewitQu
         ZWzg==
X-Forwarded-Encrypted: i=1; AL+hErHS2Jt2fbaP61hqeMgSVXb2ZCOP1FU+RZf+OXirMxFOYS1otxVmRg1qoDSTvWcc7JyQc4EHJUSoRBEb/q6OogWu@lists.infradead.org
X-Gm-Message-State: AB4q+uFXtekrIPZwJDVoT2QCkcD2+CjGWOMiG45D/b7Hbm9zENYJpGyO
	i0tQY0hvYqnOAjFe+LD4wU5qE+O/8bzTqb/CXIjSUeYryvLpQsm/Dd/s
X-Gm-Gg: AZFdTZcOuPHxtHHNxnz9qHi2I24DNunbeaF3xoSU2yWogceMjt5PbbGygHgTdwSv+n0
	h07g4+JMh49yIeGK1c7wB81cArjJxXIcsPV/1CCqOYN45Fys9OORc/nmMEc3ELfndnJqfS30e7Q
	z2qH92pWrQE1k8lxIwjfkfxPUXYFWE4NhJ7zJrMAdYrXd0RGU0iZJo5VOf+jwzBlR0Vs126jlc+
	DKv5DXgkWebahsjq3w24tWf6eRiq+PxtyUa7USzHhW3Rp3ZkPKS183Qv+Nh3TTOp3UHVzadxogf
	bsKnpUEegoSeVZzuVKHPb7OTqKuZx00SGuQYG/1XZ6lRgX6OxP0zYf/1WtW9pK3RSp1WrLFtbmP
	0J11iMkb7f2wE6nS8zQEXO4Y0E89oxvQ8ib6W+98sk2TVr2MG7vUVG+SGCJ8cVAT30C9PctKUBt
	D1kB9DihtkSNrq+N5Jw0Lmns6oxh2DCZYNCFEwJCvdS9kG6CAlDFjkjPSVB4DZidqixN49tNp2X
	fa5dkh/oFBhJ965i/RsfSkepw4uQ7mdpdV1FAAPEBGp3U7kkn1zyI8vW7es1s0vYxuaqN3az7yr
	1X2vXTXdRp4cymNcxv9On57zGtnuHyq3jtLcRHUuUifUmpDNH9A=
X-Received: by 2002:a2e:a815:0:b0:3ce:e052:98d6 with SMTP id 38308e7fff4ca-3cee061db8emr14093681fa.11.1798790137659;
        Thu, 31 Dec 2026 23:55:37 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:55:37 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Haibo Chen <haibo.chen@nxp.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	linux-iio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 1/2] iio: adc: imx93: handle runtime resume errors
Date: Fri,  1 Jan 2027 11:45:54 +0400
Message-Id: <20270101074555.110-2-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074555.110-1-liu1298662399@gmail.com>
References: <20270101074555.110-1-liu1298662399@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_235539_990631_4F6C5575 
X-CRM114-Status: GOOD (  13.90  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An SCMI IPG clock error can make the i.MX95 ADC runtime resume
fail. A raw read still starts a conversion, and remove still accesses
registers and releases resources that the failed resume may have
released already.

Enable runtime PM before IIO registration. Stop raw reads on resume
failure, and avoid a second powered-resource teardown in remove. On
registration failure, clear the PM active-child state after shutdown.

AI helped review and draft the changes. QEMU injected resume failure
into read and remove; no ADC was tested.

Fixes: 7d02296ac8b8 ("iio: adc: add imx93 adc support")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/iio/adc/imx93_adc.c b/drivers/iio/adc/imx93_adc.c
index 1ced0c59609c..e231da42129e 100644
--- a/drivers/iio/adc/imx93_adc.c
+++ b/drivers/iio/adc/imx93_adc.c
@@ -255,7 +255,10 @@ static int imx93_adc_read_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
-		pm_runtime_get_sync(dev);
+		ret = pm_runtime_resume_and_get(dev);
+		if (ret < 0)
+			return ret;
+
 		mutex_lock(&adc->lock);
 		ret = imx93_adc_read_channel_conversion(adc, chan->channel, val);
 		mutex_unlock(&adc->lock);
@@ -314,6 +317,7 @@ static int imx93_adc_probe(struct platform_device *pdev)
 	struct imx93_adc *adc;
 	struct iio_dev *indio_dev;
 	struct device *dev = &pdev->dev;
+	bool pm_active = false;
 	int ret;
 
 	indio_dev = devm_iio_device_alloc(dev, sizeof(*adc));
@@ -379,20 +383,25 @@ static int imx93_adc_probe(struct platform_device *pdev)
 
 	imx93_adc_config_ad_clk(adc);
 
+	ret = pm_runtime_set_active(dev);
+	if (ret)
+		goto error_adc_power_down;
+	pm_active = true;
+	pm_runtime_set_autosuspend_delay(dev, 50);
+	pm_runtime_use_autosuspend(dev);
+	pm_runtime_enable(dev);
+
 	ret = iio_device_register(indio_dev);
 	if (ret) {
 		dev_err_probe(dev, ret,
 			      "Failed to register this iio device.\n");
-		goto error_adc_power_down;
+		goto error_pm_disable;
 	}
 
-	pm_runtime_set_active(dev);
-	pm_runtime_set_autosuspend_delay(dev, 50);
-	pm_runtime_use_autosuspend(dev);
-	pm_runtime_enable(dev);
-
 	return 0;
 
+error_pm_disable:
+	pm_runtime_disable(dev);
 error_adc_power_down:
 	imx93_adc_power_down(adc);
 error_free_adc_irq:
@@ -401,6 +410,8 @@ static int imx93_adc_probe(struct platform_device *pdev)
 	clk_disable_unprepare(adc->ipg_clk);
 error_regulator_disable:
 	regulator_disable(adc->vref);
+	if (pm_active)
+		pm_runtime_set_suspended(dev);
 
 	return ret;
 }
@@ -410,18 +421,25 @@ static void imx93_adc_remove(struct platform_device *pdev)
 	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
 	struct imx93_adc *adc = iio_priv(indio_dev);
 	struct device *dev = adc->dev;
+	int ret;
 
 	/* adc power down need clock on */
-	pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		dev_warn(dev, "Failed to resume ADC for removal: %d\n", ret);
 
 	pm_runtime_disable(dev);
-	pm_runtime_put_noidle(dev);
+	if (ret >= 0)
+		pm_runtime_put_noidle(dev);
 
 	iio_device_unregister(indio_dev);
-	imx93_adc_power_down(adc);
+	if (ret >= 0)
+		imx93_adc_power_down(adc);
 	free_irq(adc->irq, adc);
-	clk_disable_unprepare(adc->ipg_clk);
-	regulator_disable(adc->vref);
+	if (ret >= 0) {
+		clk_disable_unprepare(adc->ipg_clk);
+		regulator_disable(adc->vref);
+	}
 }
 
 static int imx93_adc_runtime_suspend(struct device *dev)


