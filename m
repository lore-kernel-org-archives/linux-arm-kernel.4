Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7661606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 01:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tS2yyzMY;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xbCIAgpt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bwp55KRs/GhhDKSqgoz75I0kuefzrfM9lBRBGiLz48A=; b=tS2yyzMY06t/c6Lc5CcJ4WaT1C
	710a11sJ8ddPLZ5mKo5ctG0walfCNcGwIlgDJ1wRWo31Hng76yOuz31rnilETHWRt8szyswZMi+Hu
	3/mlSlHzfmLOClu69FxtQKW/Wqt6Mtb6/kH+xxK+Z40aPgwUWcFqvLLNVHSGTyBwmcaOFY46kCkCR
	5b3wdKglrkKyIzgNtbZzj9V8uDivMhNXoDPu4bGa2vAfFeQYALEg2hVeAm05S8HGLHbyKlMWybK6b
	+GTn32PQ5bcqZrwRQFkwJjnVt1p5Z7s0H8FLC2n3inl5H+r4CN8hL1A6lJNEnNaz+EbZ+jS6q2H5d
	msAiRu6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvmV-0000000D8wV-0HDZ;
	Thu, 03 Dec 2026 01:38:43 +0000
Received: from out30-124.freemail.mail.aliyun.com ([115.124.30.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvmP-0000000D8tl-2MPQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 01:38:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796261916; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=bwp55KRs/GhhDKSqgoz75I0kuefzrfM9lBRBGiLz48A=;
	b=xbCIAgpthpZke5gsiRNsE5jS5Wj2ZOn9PzukhQ6mPx+pdx4mDXIEo8QvT6dXcTyrIOELbHAkkFoDCg/FNZhkepbXGqXW0NwsWb8ATbucO3IP42Ls4n3n0lWBq+Wh4ZFnRMuwOBtVEXIbX4kBWabD2M7jLhqtph4qeyR91CcHVmU=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R301e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045133197;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XGCLwEV_1796261913;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGCLwEV_1796261913 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 09:38:34 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: andre.przywara@arm.com
Subject: [PATCH 3/4] firmware: smccc: lfa: Fix probe and notification rollback
Date: Thu,  3 Dec 2026 09:38:16 +0800
Message-ID: <20261203013817.1215179-4-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
References: <20261102165421.3651202-1-andre.przywara@arm.com>
 <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_173837_897550_B3B54AF1 
X-CRM114-Status: UNSURE (   9.80  )
X-CRM114-Notice: Please train this message.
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

A successful ACPI or DT notification registration returns zero, so the
existing err != -ENODEV condition tears down the kset and workqueue
before returning success. Only enter teardown for real errors.

Also clean partially created child kobjects on inventory failure and
unregister notification resources before rolling back workqueue state.

Link: https://lore.kernel.org/all/c9f66683-7902-4b5c-9f76-c55b1894ce9c@nvidia.com/
Link: https://lore.kernel.org/all/705b63c3-297a-4bf8-9eb2-b826e280e7da@nvidia.com/
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/firmware/smccc/lfa_fw.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa_fw.c
index 1864176f3410..0a3bbf76e5f7 100644
--- a/drivers/firmware/smccc/lfa_fw.c
+++ b/drivers/firmware/smccc/lfa_fw.c
@@ -996,6 +996,8 @@ static int lfa_smccc_probe(struct arm_smccc_device *sdev)
 
 	err = update_fw_components_tree();
 	if (err != 0) {
+		flush_workqueue(fw_comps_update_wq);
+		clean_fw_components_tree();
 		kset_unregister(lfa_kset);
 		destroy_workqueue(fw_comps_update_wq);
 		return err;
@@ -1015,7 +1017,13 @@ static int lfa_smccc_probe(struct arm_smccc_device *sdev)
 	 * An ACPI notification or an interrupt are optional, but we must
 	 * handle errors that occurred during their setup.
 	 */
-	if (err != -ENODEV) {
+	if (err && err != -ENODEV) {
+		if (!acpi_disabled)
+			lfa_remove_acpi(&sdev->dev);
+		if (lfa_irq)
+			devm_free_irq(&sdev->dev, lfa_irq, NULL);
+		flush_workqueue(fw_comps_update_wq);
+		clean_fw_components_tree();
 		kset_unregister(lfa_kset);
 		destroy_workqueue(fw_comps_update_wq);
 		return err;
-- 
2.47.3


