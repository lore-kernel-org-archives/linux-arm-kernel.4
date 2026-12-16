Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1521606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ubKvWAQK;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o3YEUfUu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=p1HGrSIXVAuEe2ohmfzBczmbq6lXcn/neNnPKBjPm7g=; b=ubKvWAQKcsGEhE/gUkiM/Cnyh5
	7vm/G3A64HbjjDFJxr7+eFbA6gbwx7mXr3uhtvt2BYTfHVDQ4/heOh5MHgJoTzX5VpS4heVJRRU6f
	9Dn0E5o3STU61MkpFLRz3xb19C6/eb75+dJ+ZXKYP/QZkNx/G4V2+940tJMPCn72rFRZ/MQcf/Ppn
	W9tYHeQJIBXsj7YN2diUrz3di+7jyLoK0D+oT0wboRo9gAlv6dt5ORy0zsQQkDTbDyr6kF1xqiV+s
	PEeIguSQcrEmMhHzWMBL0fOfJ5M73Bo0n0wNAdLXc9teREVGTt8xf5Kx8RNT9p7LYeiD4Xw8qPxMP
	yVTwoLTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtyG-0000000Emyc-2Np8;
	Wed, 16 Dec 2026 18:43:24 +0000
Received: from mail-pj1-x1046.google.com ([2607:f8b0:4864:20::1046])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtyE-0000000Emy0-1UdH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:43:23 +0000
Received: by mail-pj1-x1046.google.com with SMTP id 98e67ed59e1d1-3b958aea9f9so360932a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 10:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797446600; x=1798051400; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p1HGrSIXVAuEe2ohmfzBczmbq6lXcn/neNnPKBjPm7g=;
        b=o3YEUfUuTfxv8R7Ifeg4XUAoY6XVHZFx3h9SpG6xpWw55r6XEmhswKfzZM6N2c6YSa
         37vOIZI392FinMl4Zp6atMljbhfRfviYB25TWpoUdExoE9CgYiLD1j66G7jJEB9/CrAH
         Cg9+Ab5198JP25PEHZq2dcJDHtYgtK7Oos848PkCAO3clb2k7RW2RWPNnGJcQm0nPo80
         lWc89EpxYTtdLRUN/gK6f+GgaUiHj3pjmS/GlwM16mkU5iun7xvjUT0/JSkpCeV7heCL
         LVcyA8cnqyQEAAew6u9Lr1Ra5QJyj9e7sxb1EXkQ7KWmbdB8SxREDzeHP5LH2Kk876dt
         tN+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446600; x=1798051400;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p1HGrSIXVAuEe2ohmfzBczmbq6lXcn/neNnPKBjPm7g=;
        b=ikpjQ+YCCQTWhh9h/DeEZMFO0o82goDODLPMDYn4OOt11D21MmLwn2huV28E3qN1Vt
         0dIiTNEipBCdjVRupLUaIpklJgvuFotpG/MCbWZVO9ZByVSF7WQJRmhdU9roCtFpOLGB
         QyVh1M6u8fIxlO2EwKsKlut7FAAa3FXcPDLMsael4I3K1UpHZgwWy2fDRzFKNlbx6n0Q
         R/+N81b4FLm9KbKMZpNDSOla38qNoP64jsod1Uef6eupn6/6KJBuEeHQur4pjXVx4TiB
         Vd1Qxzl7iD0J3A5HiTmo0C1MGhZrDM3gwV0aqjbjFEb9m7fywdIWXL5Ohbbpwe/zTarh
         a4mg==
X-Forwarded-Encrypted: i=1; AL+hErEEYA9XaVFWE+Kj7CLYTU98/ncy8d8JEp8Iq1CVNdPvXlHfbRwq0jag7s/tED56bsQq9hPHxH0tGUCnljm8X/3L@lists.infradead.org
X-Gm-Message-State: AB4q+uFRTyGNuaxg9nwoJB1ehUADzzGpXf23G2YwY5nCmVJ2TFWB0JxE
	i+/4ekw7tIc5Igt6Ijtr2/WXjVeZJkA5+JQxBKV4ZVVZBxSxrWWoJBdbiu4P+NjFlyl2Hp4sDLp
	ak2bI7qAIfonXDKYWqw9JvQ==
X-Received: from pfbkx28.prod.google.com ([2002:a05:6a00:6f1c:b0:8db:11e4:b73])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3809:b0:3a7:d9bc:d204 with SMTP id 98e67ed59e1d1-3b95e47f000mr629239a91.17.1797446600051;
 Wed, 16 Dec 2026 10:43:20 -0800 (PST)
Date: Wed, 16 Dec 2026 18:43:18 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216184318.704174-1-ericchancf@google.com>
Subject: [PATCH] coresight: catu: Avoid calling tmc_etr_get_buffer() under raw_spinlock
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yabin Cui <yabinc@google.com>, 
	coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_104322_397278_90836148 
X-CRM114-Status: GOOD (  14.21  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-28.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit a03a0a08c6fe ("coresight: catu: Introduce refcount and spinlock
for enabling/disabling") wrapped catu_enable_hw() in
guard(raw_spinlock_irqsave)(&catu_drvdata->spinlock). However, since
commit 6148652807ba ("coresight: Enable and disable helper devices
adjacent to the path"), catu_enable_hw() calls tmc_etr_get_buffer().

In CS_MODE_SYSFS, tmc_etr_get_sysfs_buffer() allocates and frees ETR
buffers with GFP_KERNEL (which may sleep, e.g. via cma_alloc() in flat
mode) and takes the ETR spinlock. Calling it under
catu_drvdata->spinlock triggers "BUG: scheduling while atomic" and nests
the two spinlocks.

Move coresight_find_input_type() and tmc_etr_get_buffer() into
catu_enable() before acquiring catu_drvdata->spinlock and pass etr_buf
to catu_enable_hw(), matching how tmc_enable_etr_sink_sysfs() prepares
its buffer before entering the spinlock critical section. In
CS_MODE_PERF, tmc_etr_get_buffer() only does an atomic pointer lookup on
the pre-allocated perf buffer. This also avoids leaking the claim tag
when tmc_etr_get_buffer() fails, as the error path now returns before
coresight_claim_device_unlocked().

Fixes: a03a0a08c6fe ("coresight: catu: Introduce refcount and spinlock for enabling/disabling")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Chan <ericchancf@google.com>
---
 drivers/hwtracing/coresight/coresight-catu.c | 31 ++++++++++----------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-catu.c b/drivers/hwtracing/coresight/coresight-catu.c
index d1f9c89dfeee..15934913a64d 100644
--- a/drivers/hwtracing/coresight/coresight-catu.c
+++ b/drivers/hwtracing/coresight/coresight-catu.c
@@ -394,18 +394,12 @@ static int catu_wait_for_ready(struct catu_drvdata *drvdata)
 	return coresight_timeout(csa, CATU_STATUS, CATU_STATUS_READY, 1);
 }
 
-static int catu_enable_hw(struct catu_drvdata *drvdata, enum cs_mode cs_mode,
-			  struct coresight_path *path)
+static int catu_enable_hw(struct catu_drvdata *drvdata, struct etr_buf *etr_buf)
 {
 	int rc;
 	u32 control, mode;
-	struct etr_buf *etr_buf = NULL;
 	struct device *dev = &drvdata->csdev->dev;
 	struct coresight_device *csdev = drvdata->csdev;
-	struct coresight_device *etrdev;
-	union coresight_dev_subtype etr_subtype = {
-		.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_SYSMEM
-	};
 
 	if (catu_wait_for_ready(drvdata))
 		dev_warn(dev, "Timeout while waiting for READY\n");
@@ -420,13 +414,6 @@ static int catu_enable_hw(struct catu_drvdata *drvdata, enum cs_mode cs_mode,
 	if (rc)
 		return rc;
 
-	etrdev = coresight_find_input_type(
-		csdev->pdata, CORESIGHT_DEV_TYPE_SINK, etr_subtype);
-	if (etrdev) {
-		etr_buf = tmc_etr_get_buffer(etrdev, cs_mode, path);
-		if (IS_ERR(etr_buf))
-			return PTR_ERR(etr_buf);
-	}
 	control |= BIT(CATU_CONTROL_ENABLE);
 
 	if (etr_buf && etr_buf->mode == ETR_MODE_CATU) {
@@ -456,12 +443,26 @@ static int catu_enable(struct coresight_device *csdev, enum cs_mode mode,
 		       struct coresight_path *path)
 {
 	int rc = 0;
+	struct etr_buf *etr_buf = NULL;
+	struct coresight_device *etrdev;
 	struct catu_drvdata *catu_drvdata = csdev_to_catu_drvdata(csdev);
+	union coresight_dev_subtype etr_subtype = {
+		.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_SYSMEM
+	};
+
+	etrdev = coresight_find_input_type(csdev->pdata,
+					   CORESIGHT_DEV_TYPE_SINK,
+					   etr_subtype);
+	if (etrdev) {
+		etr_buf = tmc_etr_get_buffer(etrdev, mode, path);
+		if (IS_ERR(etr_buf))
+			return PTR_ERR(etr_buf);
+	}
 
 	guard(raw_spinlock_irqsave)(&catu_drvdata->spinlock);
 	if (csdev->refcnt == 0) {
 		CS_UNLOCK(catu_drvdata->base);
-		rc = catu_enable_hw(catu_drvdata, mode, path);
+		rc = catu_enable_hw(catu_drvdata, etr_buf);
 		CS_LOCK(catu_drvdata->base);
 	}
 	if (!rc)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


