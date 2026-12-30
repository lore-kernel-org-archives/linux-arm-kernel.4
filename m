Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1061D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 06:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y+MHp5fz;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=MspgdD/L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rsdFSnNjwmSUT8FBCTRXfGilVWCN+iJQbL8LSu5I5wQ=; b=Y+MHp5fzQupT2RFKnqkfe9PNn5
	NENjvsRSOMgKxhYVuCGLaKij0aojGvxiNOajKTbYxM/WkKoagVhzc0yEM7qdWGex8MjnNr0iLdQN8
	62VIDdXu6MRgAx+xvJh4Q6Am84AccWPvX02ehvqdFA+DuYsf4vThXFbdj7kUkQAbyl1CIlmLQuhay
	htbE5iQY2d1VRlauvgaV6HCyj+ySk9fuoe64HN4vee/uvhEPZ8u6N8MJMezEMT3K/YE6WhOd+WF9s
	kyJtl2CDUtI++/R0wTCnSIcpPSpY6VRluByWFpVFBReE0oYH5kaXbBsw759HnGw847hB0x4xOMgmr
	9sC5dRrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xinKa-000000057DS-3zwH;
	Wed, 30 Dec 2026 06:38:40 +0000
Received: from out30-132.freemail.mail.aliyun.com ([115.124.30.132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xinKX-000000057Cf-2uvj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 06:38:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798612713; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=rsdFSnNjwmSUT8FBCTRXfGilVWCN+iJQbL8LSu5I5wQ=;
	b=MspgdD/LlJzDP4gvwg/EhLnnqG6ER9rJ7EL/5tqyOm+NqGNFVtWsqFGy4HFmSBBxMVGrFWMYGSaLuhEIEH4ZrcUowbucsLqQyfyQu4xcRlERzzarfKBLw76R413uohWSo2Sh7SSteRGtntdnhbPbk91a4YvkTvp5XnHvO65JfwA=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XJ4WaR6_1798612703;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ4WaR6_1798612703 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 14:38:32 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: sudeep.holla@kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Subject: [PATCH 1/2] firmware: arm_ffa: Track requested per-CPU IRQ actions
Date: Wed, 30 Dec 2026 14:38:21 +0800
Message-ID: <20261230063822.1166374-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_223838_040030_2BC15735 
X-CRM114-Status: GOOD (  10.71  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-27.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ffa_init_pcpu_irq() uses a nonzero IRQ mapping as proof that
request_percpu_irq() succeeded. If SRI registration fails, an NPI mapping
can remain without ever being requested. ffa_uninit_pcpu_irq() then calls
free_percpu_irq() for that unrequested action and the IRQ core warns
"Trying to free already-free IRQ".

Track SRI and NPI request success independently of their mappings and
enable, disable and free only successfully requested actions. Keep mapped
IRQ numbers intact on request failure so ffa_notifications_cleanup() can
still dispose of the mappings.

Fixes: 897e9e60c016 ("firmware: arm_ffa: Initial support for scheduler receiver interrupt")
Fixes: 08530a2aa921 ("firmware: arm_ffa: Add support for handling notification pending interrupt(NPI)")
Qoder, an AI coding assistant, helped analyze the cleanup bug and prepare
and validate the fix.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/firmware/arm/ffa/driver.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/firmware/arm/ffa/driver.c b/drivers/firmware/arm/ffa/driver.c
index cae45ca2e800..d9057938e368 100644
--- a/drivers/firmware/arm/ffa/driver.c
+++ b/drivers/firmware/arm/ffa/driver.c
@@ -103,6 +103,8 @@ struct ffa_drv_info {
 	bool bitmap_created;
 	bool bus_notifier_registered;
 	bool notif_enabled;
+	bool sched_recv_irq_requested;
+	bool notif_pend_irq_requested;
 	unsigned int sched_recv_irq;
 	unsigned int notif_pend_irq;
 	unsigned int cpuhp_state;
@@ -1948,18 +1950,18 @@ static void ffa_irq_unmap(unsigned int irq)
 
 static int ffa_cpuhp_pcpu_irq_enable(unsigned int cpu)
 {
-	if (drv_info->sched_recv_irq)
+	if (drv_info->sched_recv_irq_requested)
 		enable_percpu_irq(drv_info->sched_recv_irq, IRQ_TYPE_NONE);
-	if (drv_info->notif_pend_irq)
+	if (drv_info->notif_pend_irq_requested)
 		enable_percpu_irq(drv_info->notif_pend_irq, IRQ_TYPE_NONE);
 	return 0;
 }
 
 static int ffa_cpuhp_pcpu_irq_disable(unsigned int cpu)
 {
-	if (drv_info->sched_recv_irq)
+	if (drv_info->sched_recv_irq_requested)
 		disable_percpu_irq(drv_info->sched_recv_irq);
-	if (drv_info->notif_pend_irq)
+	if (drv_info->notif_pend_irq_requested)
 		disable_percpu_irq(drv_info->notif_pend_irq);
 	return 0;
 }
@@ -1976,11 +1978,15 @@ static void ffa_uninit_pcpu_irq(void)
 		drv_info->notif_pcpu_wq = NULL;
 	}
 
-	if (drv_info->sched_recv_irq)
+	if (drv_info->sched_recv_irq_requested) {
 		free_percpu_irq(drv_info->sched_recv_irq, drv_info->irq_pcpu);
+		drv_info->sched_recv_irq_requested = false;
+	}
 
-	if (drv_info->notif_pend_irq)
+	if (drv_info->notif_pend_irq_requested) {
 		free_percpu_irq(drv_info->notif_pend_irq, drv_info->irq_pcpu);
+		drv_info->notif_pend_irq_requested = false;
+	}
 
 	if (drv_info->irq_pcpu) {
 		free_percpu(drv_info->irq_pcpu);
@@ -2012,9 +2018,9 @@ static int ffa_init_pcpu_irq(void)
 		if (ret) {
 			pr_err("Error registering percpu SRI nIRQ %d : %d\n",
 			       drv_info->sched_recv_irq, ret);
-			drv_info->sched_recv_irq = 0;
 			return ret;
 		}
+		drv_info->sched_recv_irq_requested = true;
 	}
 
 	if (drv_info->notif_pend_irq) {
@@ -2024,9 +2030,9 @@ static int ffa_init_pcpu_irq(void)
 		if (ret) {
 			pr_err("Error registering percpu NPI nIRQ %d : %d\n",
 			       drv_info->notif_pend_irq, ret);
-			drv_info->notif_pend_irq = 0;
 			return ret;
 		}
+		drv_info->notif_pend_irq_requested = true;
 	}
 
 	INIT_WORK(&drv_info->sched_recv_irq_work, ffa_sched_recv_irq_work_fn);
-- 
2.47.3


