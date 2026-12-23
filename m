Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFAA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 08:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BjAu0xSo;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=MX+fA92f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fzrBzxGdLWr3+eD+X0SytUHKmGH9O1qX96rKOb9FzPU=; b=BjAu0xSowH5lzsf+Seh61Duq1I
	HZYlnx1d17sLfvmgeRtRfZgBCRPb0kWnCZpEnPIhJiVSUd9jDhV1+UoomAV/Mbd6JXeCcIbu3VD6F
	n83cYlA/HRNbt/uIKSDXOo1JOalB8sSLARsMCWoaTsTqBF9jFfoW+RvYq2gS4FN+FERrjYQNfmezr
	ABQi9a615Ue+7HMvjrc38MgHG2mzGE4gIU6Uv9pNMPPFfCzdlIXzNeBPz97dgUKEJNqkqyAYaEWOs
	HTMhLiflx53qczdzWPOSasvYMtD5HS5OfrwLtfQNf561EHvpJuQYZOdHWuAKJgiRDG1JFgAKXrJc+
	7Z2oPScQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHzA-0000000CpeS-318F;
	Wed, 23 Dec 2026 08:46:12 +0000
Received: from out30-131.freemail.mail.aliyun.com ([115.124.30.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHz7-0000000Cpe6-0cQm
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 08:46:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798015566; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=fzrBzxGdLWr3+eD+X0SytUHKmGH9O1qX96rKOb9FzPU=;
	b=MX+fA92fxcn5o7jfsnhvhAn48CbyQWujVerDZMmYeB7quW8ONnRUjkulHUeyFYCNDk8N5TPxQJk+Te0QlcFDPgffdoDDB8G17J5upkBCJ6oiHpsHEn7z/XlAgBH/O6Lp/2kWZ5SfCMFq44Xo/+mfRnhO4hVxjo3Z6+L7kpIRJ08=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=3;SR=0;TI=SMTPD_---0XIFEl.I_1798015554;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIFEl.I_1798015554 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 16:46:06 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: sudeep.holla@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH] firmware: arm_ffa: Register self handler for enumerated host
Date: Wed, 23 Dec 2026 16:45:52 +0800
Message-ID: <20261223084552.1385151-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_004609_734089_F63A725B 
X-CRM114-Status: GOOD (  15.63  )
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
X-Spam-Status: No, score=-27.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The host partition can legally appear in PARTITION_INFO_GET. In that
case ffa_setup_partitions() returns as soon as it finds the host XArray
entry, without calling ffa_setup_host_partition(). Since the self
schedule-receiver callback is registered only by the latter, an
enumerated host is left with a NULL callback and its notification
bitmap is not consumed.

Factor out self callback registration and use it for both an
enumerated host device and a synthesized host device. Preserve cleanup
on registration failure and keep notification-disabled setups
unchanged.

Fixes: be61da938576 ("firmware: arm_ffa: Allow multiple UUIDs per partition to register SRI callback")
Qoder, an AI coding assistant, helped identify and validate the issue.
Direct production tests cover enumerated and synthetic hosts as well
as notification-disabled setups. Real firmware was not tested.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/firmware/arm/ffa/driver.c | 43 ++++++++++++++++++++-----------
 1 file changed, 28 insertions(+), 15 deletions(-)

diff --git a/drivers/firmware/arm/ffa/driver.c b/drivers/firmware/arm/ffa/driver.c
index cae45ca2e800..56efc5798945 100644
--- a/drivers/firmware/arm/ffa/driver.c
+++ b/drivers/firmware/arm/ffa/driver.c
@@ -1741,6 +1741,21 @@ static int ffa_xa_add_partition_info(struct ffa_device *dev)
 	return ret;
 }
 
+static int ffa_setup_host_notif(struct ffa_device *ffa_dev)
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
@@ -1759,15 +1774,7 @@ static int ffa_setup_host_partition(int vm_id)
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
+	return ffa_setup_host_notif(ffa_dev);
 }
 
 static void ffa_partitions_cleanup(void)
@@ -1798,6 +1805,7 @@ static int ffa_setup_partitions(void)
 {
 	int count, idx, ret;
 	struct ffa_device *ffa_dev;
+	struct list_head *phead;
 	struct ffa_partition_info *pbuf, *tpbuf;
 
 	if (!FFA_PART_INFO_HAS_UUID_IN_RESP(drv_info->version)) {
@@ -1844,15 +1852,20 @@ static int ffa_setup_partitions(void)
 	kfree(pbuf);
 
 	/*
-	 * Check if the host is already added as part of partition info
+	 * Check if the host is already added as part of partition info.
 	 * No multiple UUID possible for the host, so just checking if
-	 * there is an entry will suffice
+	 * there is an entry will suffice.
 	 */
-	if (xa_load(&drv_info->partition_info, drv_info->vm_id))
-		return 0;
+	phead = xa_load(&drv_info->partition_info, drv_info->vm_id);
+	if (phead) {
+		struct ffa_dev_part_info *info;
 
-	/* Allocate for the host */
-	ret = ffa_setup_host_partition(drv_info->vm_id);
+		info = list_first_entry(phead, struct ffa_dev_part_info, node);
+		ret = ffa_setup_host_notif(info->dev);
+	} else {
+		/* Allocate for the host */
+		ret = ffa_setup_host_partition(drv_info->vm_id);
+	}
 	if (ret)
 		ffa_partitions_cleanup();
 

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.47.3


