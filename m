Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4642B606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 06:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XJpg0Geg;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=CnIzEfXv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gMOm6CHzMJudD9cEFX0kFfvHNyoPBGwt2sidH5gNuFo=; b=XJpg0GeguZlKZm
	phgd2F3qL9f4bRWZqAv1Cz8Sh7aUl8MkgtCb6KEpe8Vw0/wGc0L9OmhZ8hrRSB4O1e2a6m86CaX7a
	dArQ9qJGGGoZLrvZDKnonFDNBseqFuYIPX7uJUpkkwc9Yzgc4W1eUVPaJq4I0nAO02j7pbOlDwyhZ
	YAkKEwBe3XhvSd8MfSXzlhSTQPpXpMKFSllhQ0/oeHQZsbbbLqQcs4um+yj/NngdVvb1NjQS+qula
	yr+d2+CObSlaueIkErylVHyCT/QXyuCFYwjVnS4ZeF+a0xYMaOwIT/DftyZKB6XMQkAJepmtpU0Wr
	3TbQlwUVvEh758pP2lkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xinKb-000000057DW-0Ccx;
	Wed, 30 Dec 2026 06:38:41 +0000
Received: from out30-97.freemail.mail.aliyun.com ([115.124.30.97])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xinKX-000000057Cg-1Zk1
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 06:38:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798612713; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=gMOm6CHzMJudD9cEFX0kFfvHNyoPBGwt2sidH5gNuFo=;
	b=CnIzEfXvc/dUbzw95CNu7lVowUBcB8e5dvGgKLaq4fxyRxW4ooK/4cSs+NrHXCGYNLc6/ibkoZNX30ejlhJBzD0braONauqp7qlFYJo4jtLBgLCcToRSMWA+YvOZl6ZwRsUDZcZpWU3OPSYadm4bPgg7NTZhnv78oemx2J0pJy8=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R661e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XJ4WaU5_1798612712;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ4WaU5_1798612712 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 14:38:32 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: sudeep.holla@kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Subject: [PATCH 2/2] firmware: arm_ffa: Complete notification setup before enabling IRQs
Date: Wed, 30 Dec 2026 14:38:22 +0800
Message-ID: <20261230063822.1166374-2-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230063822.1166374-1-jiangtianfeng@linux.alibaba.com>
References: <20261230063822.1166374-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_223837_968619_08D6E853 
X-CRM114-Status: GOOD (  19.27  )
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

ffa_init_pcpu_irq() registers cpuhp callbacks before the notifier hash and
lock are initialized and before partition setup. Since cpuhp_setup_state()
invokes the startup callback for online CPUs, an SRI or NPI can queue work
that accesses this state before it is ready.

Keep request and workqueue initialization in ffa_init_pcpu_irq(), but move
cpuhp registration to ffa_pcpu_irq_start() after partition and host setup.
Ensure both an enumerated host and a synthetic host have the internal
scheduling callback registered before enabling the IRQs.

If cpuhp registration fails, unregister the partitions so clients can
relinquish their callbacks, disable and clean up notifications, then
rebuild the partitions with notifications disabled. Clear notif_enabled
before core notification cleanup to block new callback registrations. This
preserves the remaining FF-A functionality without leaving clients waiting
for IRQs that cannot be delivered.

Fixes: 1b6bf41b7a65 ("firmware: arm_ffa: Add notification handling mechanism")
Fixes: 6f47023f7a52 ("firmware: arm_ffa: Setup the partitions after the notification initialisation")
Fixes: be61da938576 ("firmware: arm_ffa: Allow multiple UUIDs per partition to register SRI callback")
Qoder, an AI coding assistant, helped analyze the initialization race and
prepare and validate the fix.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/firmware/arm/ffa/driver.c | 73 +++++++++++++++++++++----------
 1 file changed, 50 insertions(+), 23 deletions(-)

diff --git a/drivers/firmware/arm/ffa/driver.c b/drivers/firmware/arm/ffa/driver.c
index d9057938e368..5ae1e943fba0 100644
--- a/drivers/firmware/arm/ffa/driver.c
+++ b/drivers/firmware/arm/ffa/driver.c
@@ -1743,6 +1743,21 @@ static int ffa_xa_add_partition_info(struct ffa_device *dev)
 	return ret;
 }
 
+static int ffa_setup_host_notification(struct ffa_device *ffa_dev)
+{
+	int ret;
+
+	if (ffa_notifications_disabled())
+		return 0;
+
+	ret = ffa_sched_recv_cb_update(ffa_dev, ffa_self_notif_handle,
+				       drv_info, true);
+	if (ret)
+		pr_info("Failed to register driver sched callback %d\n", ret);
+
+	return ret;
+}
+
 static int ffa_setup_host_partition(int vm_id)
 {
 	struct ffa_partition_info buf = { 0 };
@@ -1761,15 +1776,7 @@ static int ffa_setup_host_partition(int vm_id)
 	if (ret)
 		return ret;
 
-	if (ffa_notifications_disabled())
-		return 0;
-
-	ret = ffa_sched_recv_cb_update(ffa_dev, ffa_self_notif_handle,
-				       drv_info, true);
-	if (ret)
-		pr_info("Failed to register driver sched callback %d\n", ret);
-
-	return ret;
+	return ffa_setup_host_notification(ffa_dev);
 }
 
 static void ffa_partitions_cleanup(void)
@@ -1798,6 +1805,8 @@ static void ffa_partitions_cleanup(void)
 
 static int ffa_setup_partitions(void)
 {
+	struct ffa_dev_part_info *host_info;
+	struct list_head *host_phead;
 	int count, idx, ret;
 	struct ffa_device *ffa_dev;
 	struct ffa_partition_info *pbuf, *tpbuf;
@@ -1845,16 +1854,15 @@ static int ffa_setup_partitions(void)
 
 	kfree(pbuf);
 
-	/*
-	 * Check if the host is already added as part of partition info
-	 * No multiple UUID possible for the host, so just checking if
-	 * there is an entry will suffice
-	 */
-	if (xa_load(&drv_info->partition_info, drv_info->vm_id))
-		return 0;
-
-	/* Allocate for the host */
-	ret = ffa_setup_host_partition(drv_info->vm_id);
+	/* No multiple UUID is possible for the host. */
+	host_phead = xa_load(&drv_info->partition_info, drv_info->vm_id);
+	if (host_phead) {
+		host_info = list_first_entry(host_phead,
+					     struct ffa_dev_part_info, node);
+		ret = ffa_setup_host_notification(host_info->dev);
+	} else {
+		ret = ffa_setup_host_partition(drv_info->vm_id);
+	}
 	if (ret)
 		ffa_partitions_cleanup();
 
@@ -2040,10 +2048,16 @@ static int ffa_init_pcpu_irq(void)
 	if (!drv_info->notif_pcpu_wq)
 		return -EINVAL;
 
+	return 0;
+}
+
+static int ffa_pcpu_irq_start(void)
+{
+	int ret;
+
 	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "ffa/pcpu-irq:starting",
 				ffa_cpuhp_pcpu_irq_enable,
 				ffa_cpuhp_pcpu_irq_disable);
-
 	if (ret < 0)
 		return ret;
 
@@ -2053,6 +2067,7 @@ static int ffa_init_pcpu_irq(void)
 
 static void ffa_notifications_cleanup(void)
 {
+	drv_info->notif_enabled = false;
 	ffa_uninit_pcpu_irq();
 	ffa_irq_unmap(drv_info->sched_recv_irq);
 	drv_info->sched_recv_irq = 0;
@@ -2063,7 +2078,6 @@ static void ffa_notifications_cleanup(void)
 		ffa_notification_bitmap_destroy();
 		drv_info->bitmap_created = false;
 	}
-	drv_info->notif_enabled = false;
 }
 
 static void ffa_notifications_setup(void)
@@ -2188,9 +2202,22 @@ static int ffa_probe(struct platform_device *pdev)
 	ffa_notifications_setup();
 
 	ret = ffa_setup_partitions();
-	if (!ret)
-		return ret;
+	if (!ret) {
+		if (!ffa_notifications_disabled()) {
+			ret = ffa_pcpu_irq_start();
+			if (ret) {
+				pr_info("Notification startup failed %d, not enabled\n", ret);
+				ffa_partitions_cleanup();
+				ffa_notifications_cleanup();
+				ret = ffa_setup_partitions();
+				if (ret)
+					goto failed_partitions;
+			}
+		}
+		return 0;
+	}
 
+failed_partitions:
 	pr_err("failed to setup partitions\n");
 	ffa_notifications_cleanup();
 	ffa_rxtx_unmap();
-- 
2.47.3


