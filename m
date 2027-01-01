Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D45606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 07:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UN4Xwhbm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBW2htTF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8NZvHgKetZzry6wYA2SfEV4QlR365mWswui+WH9xcOE=; b=UN4XwhbmBiQgSR
	U0W2gKM1VpuSGz6dK26iqJa6YbrXnUSHs9M9RtlY0P5SV6miP0Cj4VtSv2i4G+a82+uo6QuGAP8Y6
	QGTyRGXBfmTnDMxfKanJkgZ05OSVV5Wy7l1wrPkFedJT0/87vUH8X7ybLVNdcDcq3VNVQTxewSWBQ
	4+EM+ni0yrY2ivFUCo7wT9IaKtjr0uNPuTkEFN6/BqXgWi/1xXtaoCR0kNPaQJbJXSim+5U3YKq58
	yJ1bdRZVR7VHb19QsG6d5Kf9PjTPiYgwVfPJnn2NRFIH/zxt+WetmKkunh9VX6n+2YFfmR9r+RLHE
	GSa90UdpIRfWhIAq2NsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjXUR-00000000yMb-2RI1;
	Fri, 01 Jan 2027 07:55:55 +0000
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjXUP-00000000yLP-3c0Q
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 07:55:55 +0000
Received: by mail-lj1-x22b.google.com with SMTP id 38308e7fff4ca-3c4c09c0cf6so43288341fa.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 23:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790152; x=1799394952; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NZvHgKetZzry6wYA2SfEV4QlR365mWswui+WH9xcOE=;
        b=CBW2htTFRt7l/myx/DtLeWRQQ4uZVlzivzsUBfr9UlK3MjejhR6J8Rr4FhURty77Wv
         c8xbtJDpM1rKHy4te8xyVcOZ5m/8iAq8f+axg+C5yxl7c3eMseHLsMq0PZm329IASyTK
         G4a2992/UcvtGg7FgloFOJtTyynn7odksFZKMBF8zdh97fjA9y/WcLBA+Vz3K/zcM4qG
         orbrEl0kIiVEVEa4VFw7bZBHpOVimUTfiroqZBChrSF5Fk2fCkDLFxvx7wRSTh/mcnO3
         coS28FaMwToYe8bnavOjaj2zwsXg5o8+b0GgkMHgufklqWU/xLh0XlyZhCnB3N7/+w7h
         Jrlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790152; x=1799394952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NZvHgKetZzry6wYA2SfEV4QlR365mWswui+WH9xcOE=;
        b=sJ+qqkEvTgIdxtlWbyudzJMb4YviiL7O4r9ry/gk6Dnp69QzMMMz5Mm21AlFlhW49Q
         plUKdnanJR+mjRRUK8vCWsX+25sbbFLzOEr/pJd22gtY2bd5rzEDAVqVp9DsjxGNDrNH
         ODNSuv1hcFk6BYhzIcB9fBOBF4fkQ/zdR5FsQmYBC4Rjpl7dK008mijlIQt5SHoQY/1q
         eAn4HL0ZQC7UvIJrxfsr81fNC8Ck8RSlT44DPq9n8hnS1r9seHAUU7uh2AFWhxH+WUkE
         QRFoRhbu70oiObspy3tkOz2kU4yLaV0bwXYInmYLd7TJp+cPeaORfP9DPXX/iwjPxa/E
         eoSw==
X-Forwarded-Encrypted: i=1; AL+hErEmUyMq34H8Iv99U4jQbpfVQNCDkFW1eJfeSRPlEItPCvbmSFS33h4x3iTq2q29azuzDpd+9AmGiw2ghnWfVWnv@lists.infradead.org
X-Gm-Message-State: AB4q+uGL3yRQny96vrYcRp6xznY5UYtVlnYo0qyCyoXdaKYy1PcOAXHA
	ntDkA3UX5Tvsbg+LB4w+crh+nWu4XSp5OvDBx4lbNSlAHgLxrhxThHi9
X-Gm-Gg: AZFdTZfrPkPLnUNbW+I0sonwcY/mm2FN8tzH4Ur66vE351MUiXmI3rFCifS+C1BSwg5
	7eqATRdI+n7bRiEiry6DNLMB95CBbIAvbH9LkBz7ZeYeqgDC7ehQva5s+/asU1OXlk4g4wlaBEW
	VxhTa0fYdP+wihHvArxLPNZnlhDBL3m13bx7KH/8kR4tc0M9qqLkrjdYuKK8Swa9uygs4DQ29H7
	ZtXt2jS/LtRhgcGMd2f/L8IGSx+ZbgaWEpKlVqwP7Cjf3velvp/FXKZZbLqicq/pdpAU3/3ng/E
	/TNCKEMEpVh/qtn4uApOeygbjtUNe2O5S49HmzxviGH3LRL/qjhugDR7aFX76kS/P7+z4uSFU8w
	47vSxEnQNGDoiTOuZ+qAKJqk0diOBPXpo5jICNbyFNoGziTwuV6uT+fWZ0UzAHb4/gkhHOsUF7y
	Dk/4RjtZfSWE9c/s/z90qkPq9K6FdzcbGLa5TiSLz/HDWCXx7uvNvtronLmkbPyig0wMQnzNFPO
	T9GoCskCeBt5U50/l3qMPgIXVHWSU97YT3yOGFOZ0wIvTsrAjJrtzxC+YvRzE5s1FXPHW8A2+Cx
	nzPNkGA3BKB863haDgeF9rL6tXYEnwyXVkX9BNNq45U1batmcGA=
X-Received: by 2002:a2e:be05:0:b0:3b0:2d2f:19bf with SMTP id 38308e7fff4ca-3c254333274mr67765421fa.21.1798790151499;
        Thu, 31 Dec 2026 23:55:51 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:55:50 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Haibo Chen <haibo.chen@nxp.com>,
	Cai Huoqing <cai.huoqing@linux.dev>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	linux-iio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 2/2] iio: adc: imx8qxp: handle runtime resume errors
Date: Fri,  1 Jan 2027 11:45:55 +0400
Message-Id: <20270101074555.110-3-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074555.110-1-liu1298662399@gmail.com>
References: <20270101074555.110-1-liu1298662399@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_235553_929252_77387EC6 
X-CRM114-Status: GOOD (  14.32  )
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

An SCU clock error can make i.MX8QXP ADC runtime resume fail.
Raw and debugfs reads still access registers, while remove accesses
them and tears down resources after the failed resume.

Return resume errors before register access, and avoid a second
powered-resource teardown in remove. Enable runtime PM before IIO
registration; clear the active-child state if registration fails
after shutdown.

AI helped review and draft the changes. QEMU exercised read, debugfs,
probe and remove faults without an ADC.

Fixes: 1e23dcaa1a9f ("iio: imx8qxp-adc: Add driver support for NXP IMX8QXP ADC")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/iio/adc/imx8qxp-adc.c b/drivers/iio/adc/imx8qxp-adc.c
index d7cc9774359e..ef4920abff46 100644
--- a/drivers/iio/adc/imx8qxp-adc.c
+++ b/drivers/iio/adc/imx8qxp-adc.c
@@ -209,7 +209,9 @@ static int imx8qxp_adc_read_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
-		pm_runtime_get_sync(dev);
+		ret = pm_runtime_resume_and_get(dev);
+		if (ret < 0)
+			return ret;
 
 		mutex_lock(&adc->lock);
 		reinit_completion(&adc->completion);
@@ -285,11 +287,14 @@ static int imx8qxp_adc_reg_access(struct iio_dev *indio_dev, unsigned int reg,
 {
 	struct imx8qxp_adc *adc = iio_priv(indio_dev);
 	struct device *dev = adc->dev;
+	int ret;
 
 	if (!readval || reg % 4 || reg > IMX8QXP_ADR_ADC_TST)
 		return -EINVAL;
 
-	pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		return ret;
 
 	*readval = readl(adc->regs + reg);
 
@@ -308,6 +313,7 @@ static int imx8qxp_adc_probe(struct platform_device *pdev)
 	struct imx8qxp_adc *adc;
 	struct iio_dev *indio_dev;
 	struct device *dev = &pdev->dev;
+	bool pm_enabled = false;
 	int irq;
 	int ret;
 
@@ -375,26 +381,34 @@ static int imx8qxp_adc_probe(struct platform_device *pdev)
 
 	imx8qxp_adc_reset(adc);
 
+	ret = pm_runtime_set_active(dev);
+	if (ret)
+		goto error_adc_disable;
+	pm_runtime_set_autosuspend_delay(dev, 50);
+	pm_runtime_use_autosuspend(dev);
+	pm_runtime_enable(dev);
+	pm_enabled = true;
+
 	ret = iio_device_register(indio_dev);
 	if (ret) {
-		imx8qxp_adc_disable(adc);
 		dev_err(dev, "Couldn't register the device.\n");
-		goto error_ipg_clk_disable;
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
+error_adc_disable:
+	imx8qxp_adc_disable(adc);
 error_ipg_clk_disable:
 	clk_disable_unprepare(adc->ipg_clk);
 error_adc_clk_disable:
 	clk_disable_unprepare(adc->clk);
 error_regulator_disable:
 	regulator_disable(adc->vref);
+	if (pm_enabled)
+		pm_runtime_set_suspended(dev);
 
 	return ret;
 }
@@ -404,19 +418,25 @@ static void imx8qxp_adc_remove(struct platform_device *pdev)
 	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
 	struct imx8qxp_adc *adc = iio_priv(indio_dev);
 	struct device *dev = adc->dev;
+	int ret;
 
-	pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		dev_warn(dev, "Failed to resume ADC for removal: %d\n", ret);
 
 	iio_device_unregister(indio_dev);
 
-	imx8qxp_adc_disable(adc);
+	if (ret >= 0) {
+		imx8qxp_adc_disable(adc);
 
-	clk_disable_unprepare(adc->clk);
-	clk_disable_unprepare(adc->ipg_clk);
-	regulator_disable(adc->vref);
+		clk_disable_unprepare(adc->clk);
+		clk_disable_unprepare(adc->ipg_clk);
+		regulator_disable(adc->vref);
+	}
 
 	pm_runtime_disable(dev);
-	pm_runtime_put_noidle(dev);
+	if (ret >= 0)
+		pm_runtime_put_noidle(dev);
 }
 
 static int imx8qxp_adc_runtime_suspend(struct device *dev)


