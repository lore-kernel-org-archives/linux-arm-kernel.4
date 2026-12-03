Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C55606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 01:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xwVylt9L;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OQJiQv0b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J8sNWp0lQ+1noVr5hk23jxx2fz6z9sMMU7EexkVOHJA=; b=xwVylt9LP2rDxmIMODeDb8+RsU
	MwibUDwc+UkxRUk6xC2qU4WtgA+XTuBZ01p/Hk+M4PX8cITsoTIwd5K6C+x7Nc5Z3cuNYNO8oJAHU
	D324Im87uxKbxJvFTH6TT93EphH+ajJZXGopeC/hVmoofORAivdE/uLVliBb5FaX74aqgQNqVk3NR
	I1LSUPdkKEVxyV3UHBXjsnZGV3hxRwXXHlOVeVQtffMvoPm8pK+15+kiqH+3qDbEDo1mJKaa9Ebi6
	w25nKduYuIqZSKXJ6e9FMQ04Mu0YAs6WA57QI17sP+Xl0bizLGFHONiBOM3Jddf6XZidTHtVpO5o4
	+ZYkaD4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvmW-0000000D8xM-0igM;
	Thu, 03 Dec 2026 01:38:44 +0000
Received: from out30-119.freemail.mail.aliyun.com ([115.124.30.119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvmS-0000000D8uP-2HJW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 01:38:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796261917; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=J8sNWp0lQ+1noVr5hk23jxx2fz6z9sMMU7EexkVOHJA=;
	b=OQJiQv0bin6I5jbo28EBtucWsVpNQgubX5oJ2EFOXijcuFzYMpwmckAuDYvQBckI/G3dVSD2PCeTWgmUk7PcbxDBlWqTTcQrARFHftRIshBu/b837lQarrM862NmoHWwHj/bpnWyVkA0Ekkpar7XoDNrurknGAglxe2iizpZX3E=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R451e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045133197;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XGCLwFL_1796261915;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGCLwFL_1796261915 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 09:38:36 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: andre.przywara@arm.com
Subject: [PATCH 4/4] firmware: smccc: lfa: Close DT IRQ mapping lifetime
Date: Thu,  3 Dec 2026 09:38:17 +0800
Message-ID: <20261203013817.1215179-5-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
References: <20261102165421.3651202-1-andre.przywara@arm.com>
 <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_173840_872261_5089BCCC 
X-CRM114-Status: GOOD (  12.36  )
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
Cc: mark.rutland@arm.com, salman.nabi@arm.com, lpieralisi@kernel.org, linux-kernel@vger.kernel.org, Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, sudeep.holla@kernel.org, nirmoyd@nvidia.com, linux-arm-kernel@lists.infradead.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A failed devm_request_threaded_irq() has no devres entry, so calling
devm_free_irq() during rollback can trigger WARN_ON.

Dispose the OF mapping on request failure instead, and use a common
helper for real teardown that frees a successfully requested IRQ,
disposes its mapping and clears lfa_irq. This also fixes the pre-existing
mapping leak on remove. Independent review finding.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/firmware/smccc/lfa_fw.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa_fw.c
index 0a3bbf76e5f7..0ddfe7b98f5d 100644
--- a/drivers/firmware/smccc/lfa_fw.c
+++ b/drivers/firmware/smccc/lfa_fw.c
@@ -923,6 +923,7 @@ static irqreturn_t lfa_irq_handler_thread(int irq, void *dev_id)
 static int lfa_register_dt(struct device *dev)
 {
 	struct device_node *np;
+	int ret;
 
 	np = of_find_compatible_node(NULL, NULL, "arm,lfa");
 	if (!np)
@@ -933,9 +934,25 @@ static int lfa_register_dt(struct device *dev)
 	if (!lfa_irq)
 		return -ENODEV;
 
-	return devm_request_threaded_irq(dev, lfa_irq, NULL,
-					 lfa_irq_handler_thread, IRQF_COND_ONESHOT,
-					 NULL, NULL);
+	ret = devm_request_threaded_irq(dev, lfa_irq, NULL,
+					lfa_irq_handler_thread, IRQF_COND_ONESHOT,
+					NULL, NULL);
+	if (ret) {
+		irq_dispose_mapping(lfa_irq);
+		lfa_irq = 0;
+	}
+
+	return ret;
+}
+
+static void lfa_remove_dt(struct device *dev)
+{
+	if (!lfa_irq)
+		return;
+
+	devm_free_irq(dev, lfa_irq, NULL);
+	irq_dispose_mapping(lfa_irq);
+	lfa_irq = 0;
 }
 
 static bool lfa_smccc_has_all_functions(void)
@@ -1021,7 +1038,7 @@ static int lfa_smccc_probe(struct arm_smccc_device *sdev)
 		if (!acpi_disabled)
 			lfa_remove_acpi(&sdev->dev);
 		if (lfa_irq)
-			devm_free_irq(&sdev->dev, lfa_irq, NULL);
+			lfa_remove_dt(&sdev->dev);
 		flush_workqueue(fw_comps_update_wq);
 		clean_fw_components_tree();
 		kset_unregister(lfa_kset);
@@ -1036,7 +1053,7 @@ static void lfa_smccc_remove(struct arm_smccc_device *sdev)
 {
 	if (!acpi_disabled)
 		lfa_remove_acpi(&sdev->dev);
-	devm_free_irq(&sdev->dev, lfa_irq, NULL);
+	lfa_remove_dt(&sdev->dev);
 	clean_fw_components_tree();
 	flush_workqueue(fw_comps_update_wq);
 	destroy_workqueue(fw_comps_update_wq);
-- 
2.47.3


