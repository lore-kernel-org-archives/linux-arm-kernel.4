Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582EA606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JBgX8531;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=kVsbw+FR;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=FrLqrh/e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s8Db0i/oRS8l8fjJOko+k0ONVQDbZ3IxXg5/LltCtu0=; b=JBgX8531bAlkVj
	drAXRRouTVI8g/xmjONFWAMsvtwp6ef5oWFnKt5Kk8xrJN0GVp+ChKSanol+H+RjPtg5ZIJu4hwm+
	bz1K1lgE9lAGn1TcAvIBozktCMqFPyzBUIUcPDOs56twKyETghgFdLWyPdGFxZWVAl3pcNYuLUxKh
	w2v/mUx67/4ZUvtw3w3H2LNwKY6tho86Phq9r7SqzT6ZgiwcsRAz2vZ18RZvEmokURGWZEkjjbr/A
	uudacgHKQKVFbOEzM2Tt9Hy8tApdcfaP14YtlRcmDe74FIvi+MPCkfwpKlc/HLfF1PqSNUHswNb+z
	QVyvjHtgoWjMg5rHFh1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesiQ-00000004i35-0yQb;
	Sat, 19 Dec 2026 11:35:06 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeshZ-00000004hiV-2blb
	for linux-arm-kernel@bombadil.infradead.org;
	Sat, 19 Dec 2026 11:34:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=s8Db0i/oRS8l8fjJOko+k0ONVQDbZ3IxXg5/LltCtu0=; b=kVsbw+FRWuy3LdsYjUtvjkSrDn
	JbdnCXGKt3c6JB6OZyrRGsPdsJwTk75h9J7N00W5LthdXuj/vj6CrHNo6j/Kjs8kb9oWPFUST+40f
	y5W6gepURrEJgQWU3KM2++kzovJIUO4nrJIgz3Cyj3jR2oMr4SgKSRz1lxBR7k1YyYbTrb0dqtBPX
	GCUk4mErOQum3yFsg7XRO5LGu02j9qrEK0zkOXJIVmAlfxj0kIaHLRlGbAePOGTVW4oZ9SZuBqheD
	CyyA0O4b5sqzwITtH44ELOAB2xohxT/PQZgRvaGlheXCwqrJym1ugdrO4z5nuQvmiGlVPVwcSU4Gl
	xQWZhRug==;
Received: from smtp.cixtech.com ([140.207.15.114])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeshS-00000009Pcf-19TX
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:34:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680155;
	bh=s8Db0i/oRS8l8fjJOko+k0ONVQDbZ3IxXg5/LltCtu0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FrLqrh/eZ+sk1CagkHjCZB7T+ABrvGnf3K7sHEMypBXaTzv+EjmklYrhPCG48QxTI
	 4+vu2OPZNRPZBBZ3XWGdp0DKg5FtQnTIQFm8VFW7GRGJg1Jw1M7jAZZOwf04GWfLyn
	 cVvFKqXJhCfKFHggcJsQmC6YxZ8DjraWH+LfJL5m+u8sxW21ZsbsuTkvytuHchHoF0
	 OvpIraQXE0H8xs1FCQb0Nm2pwTedtwCK39+jcLFygR4jhNm8OSlgr/SohfKewtIGGt
	 Ysvo+mgq0PkMwrJHxuIFO6OtmNeMGUiQ2ebVpKATPiNPj3MWDHntF9eo0i6hmsGfIp
	 Pik//YqvnG78w==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	tglx@kernel.org
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jelly.Jia@cixtech.com,
	linux-clk@vger.kernel.org,
	joakim.zhang@cixtech.com,
	radu@rendec.net
Subject: [PATCH v6 4/6] clk: cix: Register the Sky1 AUDSS IRQ auxiliary device
Date: Sat, 19 Dec 2026 19:33:17 +0800
Message-ID: <20261219113319.2901444-5-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
References: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_113411_002671_D0D2E8FB 
X-CRM114-Status: GOOD (  16.03  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register an auxiliary IRQ device for CRU nodes declaring an interrupt
controller, following the existing reset device pattern. Share a raw-lock
regmap with the IRQ driver so its hard IRQ callbacks can access the CRU.

Restore the parent before child IRQ delivery resumes using noirq
system-sleep ordering. Use the same PM callback macros as the IRQ driver.
Auxiliary child teardown must run before parent regmap/runtime-PM cleanup.
The existing reset-sky1-audss.c is unchanged.

Reviewed-by: Brian Masney <masneyb@kernel.org>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/clk/cix/clk-sky1-audss.c | 45 +++++++++++++++++++++++++++-----
 1 file changed, 39 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/cix/clk-sky1-audss.c b/drivers/clk/cix/clk-sky1-audss.c
index 1da86f6def4f71c828b2399117c9edeea95bff5a..34edd19bb95f1aa1d37557e325b34f8e9377089b 100644
--- a/drivers/clk/cix/clk-sky1-audss.c
+++ b/drivers/clk/cix/clk-sky1-audss.c
@@ -523,6 +523,7 @@ static const struct regmap_config sky1_audss_regmap_config = {
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 };
 
 struct sky1_audss_clks_priv {
@@ -932,6 +933,31 @@ static int sky1_audss_clks_enable(struct sky1_audss_clks_priv *priv)
 	return err;
 }
 
+#if IS_ENABLED(CONFIG_IRQ_SKY1_AUDSS)
+
+static int sky1_audss_irq_controller_register(struct device *dev)
+{
+	struct auxiliary_device *adev;
+
+	if (!of_property_present(dev->of_node, "interrupt-controller"))
+		return 0;
+
+	adev = devm_auxiliary_device_create(dev, "irq", NULL);
+	if (!adev)
+		return -ENODEV;
+
+	return 0;
+}
+
+#else
+
+static int sky1_audss_irq_controller_register(struct device *dev)
+{
+	return 0;
+}
+
+#endif /* CONFIG_IRQ_SKY1_AUDSS */
+
 static void sky1_audss_clks_disable(struct sky1_audss_clks_priv *priv)
 {
 	const struct sky1_audss_clks_devtype_data *devtype_data = priv->devtype_data;
@@ -1114,6 +1140,13 @@ static int sky1_audss_clk_probe(struct platform_device *pdev)
 		goto fail_pm;
 	}
 
+	/* Remove auxiliary children before the parent runtime-PM cleanup. */
+	ret = sky1_audss_irq_controller_register(dev);
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to set up AUDSS DMA IRQs\n");
+		goto fail_pm;
+	}
+
 	pm_runtime_put_sync(dev);
 
 	return 0;
@@ -1123,7 +1156,7 @@ static int sky1_audss_clk_probe(struct platform_device *pdev)
 	return ret;
 }
 
-static int __maybe_unused sky1_audss_clk_runtime_suspend(struct device *dev)
+static int sky1_audss_clk_runtime_suspend(struct device *dev)
 {
 	struct sky1_audss_clks_priv *priv = dev_get_drvdata(dev);
 	const struct sky1_audss_clks_devtype_data *devtype_data = priv->devtype_data;
@@ -1143,7 +1176,7 @@ static int __maybe_unused sky1_audss_clk_runtime_suspend(struct device *dev)
 	return 0;
 }
 
-static int __maybe_unused sky1_audss_clk_runtime_resume(struct device *dev)
+static int sky1_audss_clk_runtime_resume(struct device *dev)
 {
 	struct sky1_audss_clks_priv *priv = dev_get_drvdata(dev);
 	const struct sky1_audss_clks_devtype_data *devtype_data = priv->devtype_data;
@@ -1172,10 +1205,10 @@ static int __maybe_unused sky1_audss_clk_runtime_resume(struct device *dev)
 }
 
 static const struct dev_pm_ops sky1_audss_clk_pm_ops = {
-	SET_RUNTIME_PM_OPS(sky1_audss_clk_runtime_suspend,
-			   sky1_audss_clk_runtime_resume, NULL)
-	SET_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend,
-				pm_runtime_force_resume)
+	RUNTIME_PM_OPS(sky1_audss_clk_runtime_suspend,
+		       sky1_audss_clk_runtime_resume, NULL)
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend,
+				  pm_runtime_force_resume)
 };
 
 static const struct sky1_audss_clks_devtype_data sky1_devtype_data = {
-- 
2.54.0


