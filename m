Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD3E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 02:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nspjVhq4;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=RRB9EQam
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dcV8AawklPbMSu3TtC7lOfp6YNYNechBO6iKzaulDIs=; b=nspjVhq4k+sIZQfs33aEp07Tim
	GXImmbYDGYJDAU6F99581cjzF6RRODpU7ZOTAQpR9olMRJlc7JNz8//1bQtwXExskolXfTNHP/7H8
	SUUPv2WftHc/OFuFcQjaqRvGNH+7HsdZV60tMkiVmrZYm5YLf/2bvs27sSmRTw2o4i5hdEJjcGlPB
	LeRY2/MWtWfmWurCxuA5sOXzH2XGhULCLqEM/YZE97odNNlzHJWEiUs5fd8wcuaMrvgRf+UHmXs9a
	AF3cMo7jP8eIETRXxcSWEo7l26mqsj3Eh3by/maNclBvZEcn4xY911zlKk9yRdElEq+nCa5RN0ln1
	JLc3geMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijnK-00000004yLI-17v0;
	Wed, 30 Dec 2026 02:52:06 +0000
Received: from out30-98.freemail.mail.aliyun.com ([115.124.30.98])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijnG-00000004yKp-3w9G
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 02:52:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798599116; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=dcV8AawklPbMSu3TtC7lOfp6YNYNechBO6iKzaulDIs=;
	b=RRB9EQamnO39ud8ZWbY3aE3sfIjF2tQWiUI6h5X1E+14R4SPExJ0viRgn4e02p9JGVOyqDz8ioazGAZ5uS5U6pTFOkrntyx9k2JhIM8iro3CGszNkcfHyzku8Vnrr7zzU3nKATz2mXby3urEsaibzUXY0dt+LxQIrIcVoxo7/8M=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R321e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XJ43LGl_1798599104;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ43LGl_1798599104 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 10:51:56 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: sudeep.holla@kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Subject: [PATCH] firmware: arm_ffa: Set 32bit mode before device registration
Date: Wed, 30 Dec 2026 10:51:44 +0800
Message-ID: <20261230025144.140042-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_185203_636664_FE45FC72 
X-CRM114-Status: GOOD (  11.98  )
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

ffa_setup_partitions() registers a device before initializing its
mode_32bit flag. device_register() may synchronously probe a matching
client, which can then issue a 64-bit direct request for an AArch32
partition.

Pass the execution mode to ffa_device_register() and initialize the flag
before publishing the device. Compute it from the FF-A version and
partition execution-state property, pass false for the synthesized host,
and remove the post-registration assignment. The v1.0 client-requested
mode setter is unchanged.

Fixes: 106b11b1ccd5 ("firmware: arm_ffa: Set up 32bit execution mode flag using partiion property")
Qoder, an AI coding assistant, helped analyze the registration race and
prepare and validate the fix.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/firmware/arm/ffa/bus.c    |  4 +++-
 drivers/firmware/arm/ffa/driver.c | 11 +++++------
 include/linux/arm_ffa.h           |  6 ++++--
 3 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/firmware/arm/ffa/bus.c b/drivers/firmware/arm/ffa/bus.c
index 4df5c3b3fe43..5ade984d0e7e 100644
--- a/drivers/firmware/arm/ffa/bus.c
+++ b/drivers/firmware/arm/ffa/bus.c
@@ -192,7 +192,8 @@ bool ffa_device_is_valid(struct ffa_device *ffa_dev)
 
 struct ffa_device *
 ffa_device_register(const struct ffa_partition_info *part_info,
-		    const struct ffa_ops *ops, struct device *parent)
+		    const struct ffa_ops *ops, struct device *parent,
+		    bool mode_32bit)
 {
 	int id, ret;
 	struct device *dev;
@@ -222,6 +223,7 @@ ffa_device_register(const struct ffa_partition_info *part_info,
 	ffa_dev->vm_id = part_info->id;
 	ffa_dev->properties = part_info->properties;
 	ffa_dev->ops = ops;
+	ffa_dev->mode_32bit = mode_32bit;
 	uuid_copy(&ffa_dev->uuid, &part_info->uuid);
 
 	ret = device_register(&ffa_dev->dev);
diff --git a/drivers/firmware/arm/ffa/driver.c b/drivers/firmware/arm/ffa/driver.c
index cae45ca2e800..5aa7d7171bdf 100644
--- a/drivers/firmware/arm/ffa/driver.c
+++ b/drivers/firmware/arm/ffa/driver.c
@@ -1748,7 +1748,7 @@ static int ffa_setup_host_partition(int vm_id)
 	int ret;
 
 	buf.id = vm_id;
-	ffa_dev = ffa_device_register(&buf, &ffa_drv_ops, &ffa_pdev->dev);
+	ffa_dev = ffa_device_register(&buf, &ffa_drv_ops, &ffa_pdev->dev, false);
 	if (!ffa_dev) {
 		pr_err("%s: failed to register host partition ID 0x%x\n",
 		       __func__, vm_id);
@@ -1799,6 +1799,7 @@ static int ffa_setup_partitions(void)
 	int count, idx, ret;
 	struct ffa_device *ffa_dev;
 	struct ffa_partition_info *pbuf, *tpbuf;
+	bool mode_32bit;
 
 	if (!FFA_PART_INFO_HAS_UUID_IN_RESP(drv_info->version)) {
 		ret = bus_register_notifier(&ffa_bus_type, &ffa_bus_nb);
@@ -1823,18 +1824,16 @@ static int ffa_setup_partitions(void)
 		 * provides UUID here for each partition as part of the
 		 * discovery API and the same is passed.
 		 */
+		mode_32bit = FFA_PART_INFO_HAS_EXEC_STATE_IN_RESP(drv_info->version) &&
+			     !(tpbuf->properties & FFA_PARTITION_AARCH64_EXEC);
 		ffa_dev = ffa_device_register(tpbuf, &ffa_drv_ops,
-					      &ffa_pdev->dev);
+					      &ffa_pdev->dev, mode_32bit);
 		if (!ffa_dev) {
 			pr_err("%s: failed to register partition ID 0x%x\n",
 			       __func__, tpbuf->id);
 			continue;
 		}
 
-		if (FFA_PART_INFO_HAS_EXEC_STATE_IN_RESP(drv_info->version) &&
-		    !(tpbuf->properties & FFA_PARTITION_AARCH64_EXEC))
-			ffa_mode_32bit_set(ffa_dev);
-
 		if (ffa_xa_add_partition_info(ffa_dev)) {
 			ffa_device_unregister(ffa_dev);
 			continue;
diff --git a/include/linux/arm_ffa.h b/include/linux/arm_ffa.h
index 3831fbe244c1..ca2ce6715f41 100644
--- a/include/linux/arm_ffa.h
+++ b/include/linux/arm_ffa.h
@@ -182,7 +182,8 @@ struct ffa_partition_info;
 #if IS_REACHABLE(CONFIG_ARM_FFA_TRANSPORT)
 struct ffa_device *
 ffa_device_register(const struct ffa_partition_info *part_info,
-		    const struct ffa_ops *ops, struct device *parent);
+		    const struct ffa_ops *ops, struct device *parent,
+		    bool mode_32bit);
 void ffa_device_unregister(struct ffa_device *ffa_dev);
 int ffa_driver_register(struct ffa_driver *driver, struct module *owner,
 			const char *mod_name);
@@ -193,7 +194,8 @@ bool ffa_device_is_valid(struct ffa_device *ffa_dev);
 #else
 static inline struct ffa_device *
 ffa_device_register(const struct ffa_partition_info *part_info,
-		    const struct ffa_ops *ops, struct device *parent)
+		    const struct ffa_ops *ops, struct device *parent,
+		    bool mode_32bit)
 {
 	return NULL;
 }
-- 
2.47.3


