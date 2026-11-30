Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83E4606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cINl0ELf;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=EWbq2vFb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a4MDu9bfIB5l9GInYvkPlxe+IzClHFQblo9Ac5Xpbfo=; b=cINl0ELfDqgdFE
	G90bSBZZctWzR+ZN2crupYaJCFXlfuFNYOegcuAUyR5MRUWGNCVSkq6pvNnqi2T/w7eWDLJGMwvuD
	WKv4WdDBz84Ojbc1qF7RG+hOFA2fbLYimGBTjYyS6v+7/u8k369NHXBVWSPxSvR3RXM8AEvkEc5iU
	HaF+PsvT4lvKM9AL5iXB5SKdin2Q7uMX5tYYqhfEf7pKxIYy2uW6upLk98+vVt8MxLwIl03OaXXdF
	akS2ty591lDur+YB0czbgUgN9wH1eHganhq4CGPOCnZjfQRn1n1EkNAzicTxWlYmLrnrS68eDOJCx
	9WLCwEIWeCTll/qQvH6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwk2-00000003knL-2uKM;
	Mon, 30 Nov 2026 08:28:06 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwjx-00000003kfz-2Q2x
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:28:03 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 567bfb2cb;
	Mon, 30 Nov 2026 16:27:52 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	krzk@kernel.org,
	peter.griffin@linaro.org,
	t.figa@samsung.com,
	kgene.kim@samsung.com
Cc: alim.akhtar@samsung.com,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	zhongqiu.han@oss.qualcomm.com
Subject: [PATCH v2 1/2] cpufreq: s5pv210: Release resources on platform removal
Date: Mon, 30 Nov 2026 16:27:50 +0800
Message-Id: <20261130082751.2183908-2-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130082751.2183908-1-202300460064@mail.sdu.edu.cn>
References: <20261130082751.2183908-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa22b914e6703a2kunm582e8b60438212
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSBkfVk0YSUpPTk0eQxhKH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=EWbq2vFbHE7ZGzCn9GcE82AKWYmk7Y6rToLOAvVLgtSfJQ9l0MER6r20bWWcVOuEG/KKIbn70MiXnIH7hrVlRbd4InFz1DmFNubLnOzLRWTUh7jrb+h/G3AH+FbKjfeOZLrMuld9N6fl+tCWhvb+3tj+itJ+D1Me5TYCzn91byA=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=a4MDu9bfIB5l9GInYvkPlxe+IzClHFQblo9Ac5Xpbfo=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_002802_457368_82ECA2A5 
X-CRM114-Status: GOOD (  14.80  )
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Unbinding the S5PV210 platform driver leaves its reboot notifier and
cpufreq driver registered. It also retains references to the policy
clocks, the two regulators and the clock and DMC register mappings.

Unregister the reboot notifier first because its callback can use the
cpufreq policy. Then unregister the cpufreq driver and release the
register mappings and regulators. Add a policy exit callback to drop
the clock references acquired by s5pv210_cpu_init().

This issue was found by our static analysis tool under development.

Fixes: 6d4ed0f46af6 ("cpufreq: s5pv210: Make the driver multiplatform aware")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/cpufreq/s5pv210-cpufreq.c | 39 +++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 7 deletions(-)

diff --git a/drivers/cpufreq/s5pv210-cpufreq.c b/drivers/cpufreq/s5pv210-cpufreq.c
index 29b1c5d71a8b..a5b4f1342d5a 100644
--- a/drivers/cpufreq/s5pv210-cpufreq.c
+++ b/drivers/cpufreq/s5pv210-cpufreq.c
@@ -553,6 +553,13 @@ static int s5pv210_cpu_init(struct cpufreq_policy *policy)
 	return ret;
 }
 
+static void s5pv210_cpu_exit(struct cpufreq_policy *policy)
+{
+	clk_put(dmc1_clk);
+	clk_put(dmc0_clk);
+	clk_put(policy->clk);
+}
+
 static int s5pv210_cpufreq_reboot_notifier_event(struct notifier_block *this,
 						 unsigned long event, void *ptr)
 {
@@ -579,6 +586,7 @@ static struct cpufreq_driver s5pv210_driver = {
 	.target_index	= s5pv210_target,
 	.get		= cpufreq_generic_get,
 	.init		= s5pv210_cpu_init,
+	.exit		= s5pv210_cpu_exit,
 	.name		= "s5pv210",
 	.suspend	= cpufreq_generic_suspend,
 	.resume		= cpufreq_generic_suspend, /* We need to set SLEEP FREQ again */
@@ -588,6 +596,19 @@ static struct notifier_block s5pv210_cpufreq_reboot_notifier = {
 	.notifier_call = s5pv210_cpufreq_reboot_notifier_event,
 };
 
+static void s5pv210_unmap_registers(void)
+{
+	unsigned int id;
+
+	for (id = 0; id < ARRAY_SIZE(dmc_base); ++id)
+		if (dmc_base[id]) {
+			iounmap(dmc_base[id]);
+			dmc_base[id] = NULL;
+		}
+
+	iounmap(clk_base);
+}
+
 static int s5pv210_cpufreq_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -665,13 +686,7 @@ static int s5pv210_cpufreq_probe(struct platform_device *pdev)
 	unregister_reboot_notifier(&s5pv210_cpufreq_reboot_notifier);
 
 err_dmc:
-	for (id = 0; id < ARRAY_SIZE(dmc_base); ++id)
-		if (dmc_base[id]) {
-			iounmap(dmc_base[id]);
-			dmc_base[id] = NULL;
-		}
-
-	iounmap(clk_base);
+	s5pv210_unmap_registers();
 
 err_clock:
 	regulator_put(int_regulator);
@@ -682,10 +697,20 @@ static int s5pv210_cpufreq_probe(struct platform_device *pdev)
 	return result;
 }
 
+static void s5pv210_cpufreq_remove(struct platform_device *pdev)
+{
+	unregister_reboot_notifier(&s5pv210_cpufreq_reboot_notifier);
+	cpufreq_unregister_driver(&s5pv210_driver);
+	s5pv210_unmap_registers();
+	regulator_put(int_regulator);
+	regulator_put(arm_regulator);
+}
+
 static struct platform_driver s5pv210_cpufreq_platdrv = {
 	.driver = {
 		.name	= "s5pv210-cpufreq",
 	},
 	.probe = s5pv210_cpufreq_probe,
+	.remove = s5pv210_cpufreq_remove,
 };
 builtin_platform_driver(s5pv210_cpufreq_platdrv);

