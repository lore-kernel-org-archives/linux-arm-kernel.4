Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB22C606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KWKzwR6k;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=XO2IMgXS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6JnVr75QsLjD2SGV/m6oWbiZpthiIq+UjPgr5MEhGSs=; b=KWKzwR6kWjqhw4zwMVYcY33SeF
	DnsU0bktA9Av02w/PJ+wle6ga33RDBPKj86CMW2gXv2pjw0DYQi6myuxaTpyv26CAhPE9kLFxsod+
	21/MZmw6ODBGGcXUV0tfFigHdQI6gbAhefIv4CZ9r7EMPQkrI/xEFmGyoQXDnpfkYcSxOk5kSNwn6
	WmDxjyfenOTxj7uDsJaIxhywdayE0VXoySZL54sBCr2jdXDQjghm4vz6LCm5sgo+T4MKPY0Kr4qOi
	aO+yY+PcdrJlJEjyQOOoODq3K42EEqQkBAIf4bx5UCiPYrdhSrxFQOIvlmVx3H/cnQGb/78snUv9g
	q6th+esA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6Wk-0000000EgNG-0xWv;
	Thu, 03 Dec 2026 13:07:10 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6Wh-0000000EgK1-0KJg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:07:09 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56fd5068b;
	Thu, 3 Dec 2026 21:06:56 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: viresh.kumar@linaro.org,
	rafael@kernel.org
Cc: krzk@kernel.org,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	zhongqiu.han@oss.qualcomm.com,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH] cpufreq: s5pv210: Release clock references on policy exit
Date: Thu,  3 Dec 2026 21:06:50 +0800
Message-Id: <20261203130650.836555-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa23c03e01503a2kunmfa28975b72c8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZH0pIVkoaHk5JT0oeQhhLTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	1LSlVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=XO2IMgXSJ2x40cCW1fwO0yYVr13c5cCpbNEPHQLtc5JpxqIWzAWMef5LW+cTtUoh9Fqy/bgFmH7H+5PZBiwOnEVtD2MPQHnYIxlCxT1o4PirTLJaab4hcFGuS78xk+HciyEmkVk7V4IRF1ThuFyhtleejf4ZDAQUaK2qN7wu7FE=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=6JnVr75QsLjD2SGV/m6oWbiZpthiIq+UjPgr5MEhGSs=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_050708_085841_302D6CFC 
X-CRM114-Status: UNSURE (   9.50  )
X-CRM114-Notice: Please train this message.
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

s5pv210_cpu_init() acquires references to armclk, sclk_dmc0 and
hclk_msys, and releases them if initialization fails. If initialization
succeeds but cpufreq_add_dev_interface() then fails, the core tears down
the policy. The driver has no .exit callback, so the clock references
are left behind.

Add a policy exit callback to release the three clock references in
reverse order when the core tears down the initialized policy.

Fixes: 83efc7432f88 ("ARM: S5PV210: Add support CPUFREQ")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
This standalone patch keeps the policy clock cleanup discussed in the
earlier S5PV210/SPEAr series:
https://lore.kernel.org/r/20261130082751.2183908-1-202300460064@mail.sdu.edu.cn

A coding assistant helped extract the clock cleanup from the earlier
patch and draft the commit message.

Cross-compiled the S5PV210 cpufreq object with s5pv210_defconfig,
Clang 21.1.8 and W=1.

 drivers/cpufreq/s5pv210-cpufreq.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/cpufreq/s5pv210-cpufreq.c b/drivers/cpufreq/s5pv210-cpufreq.c
index 29b1c5d..9d00c36 100644
--- a/drivers/cpufreq/s5pv210-cpufreq.c
+++ b/drivers/cpufreq/s5pv210-cpufreq.c
@@ -553,6 +553,13 @@ out_dmc0:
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

base-commit: ad6e0770a9243e916ade0207931108e5a2d7f487

