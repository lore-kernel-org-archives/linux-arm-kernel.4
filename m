Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC9E606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SbEiIBJ5;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GmCBmNT0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xnEHM4vFNtThZVzFtSRKFGwDVg41Ro6q2uJ0bhRF7uY=; b=SbEiIBJ5Uns6tyezOlr+eMc49z
	EWU0xwSGLmx79xL+vuimmF/OYxt6nmoyIYokD42O6EEKuy1E4/So8C6W25Wbh1WN6Q0uggs6p4J1t
	uTiCc65PoXBt+108O6uriisqKElcqgd6+g2B5hq9sMwy8yaAEFLgtm54bgUlXqMCN9imZeap/ppY4
	H/sZjkJRMsk0tqVKLb188Nuu16SApOiRvXZgPln85EoRIkIoYCbiw2xVsPvqiLmxqIbpqAq7tV95c
	ptSk4AVl0pMofpfRT7CuiLKyKxF7tqkxGK/jNaVrSnronfnYiV8Rpox9ec1q1g+4HLusZfY2YwJRG
	xurvJM4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc63X-00000001la7-0Jpv;
	Fri, 11 Dec 2026 19:13:23 +0000
Received: from mail-pg1-x547.google.com ([2607:f8b0:4864:20::547])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc63R-00000001lW5-21J4
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:13:18 +0000
Received: by mail-pg1-x547.google.com with SMTP id 41be03b00d2f7-ce138b2a7c7so971993a12.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016396; x=1797621196; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xnEHM4vFNtThZVzFtSRKFGwDVg41Ro6q2uJ0bhRF7uY=;
        b=GmCBmNT0NycddWyVUJRS9yFNzv91QA1JpInZm5Smf6D0WxOYYv/Mj/R2x2HqKpDm3n
         YBOMtZYYQiN2gt4FFqnjqDdwc9Scqhwe4IUDjP7k8GGhMiwfBO9dcQU2tx4Yq4uUifCr
         HyWV03gzdI38WNKNl2o90QccHCnKneUFsx4+F+NCjjCXmNe8t8YiOp1giIJc+Mo8ZFR7
         l+XCZCTnRywdH8eDaO/h7AJ3PmyWxtzWid4gX7xUF2mNJrEhMC5LyOOXLJxrNENhRWdl
         i0V6xMFRW9WThtGgXYol9Jix2Q/+JZviI/VZk5pTupzUL5jHBfhgypaUbOCtivCEFBDp
         kAAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016396; x=1797621196;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xnEHM4vFNtThZVzFtSRKFGwDVg41Ro6q2uJ0bhRF7uY=;
        b=XZpjQxPY0U1TuZgPkud84xvRZ6LPluAGUw7kljg9I9EbbOOhmyuV5O7PsIBmrSS5UP
         syVxEiaKSYF4alHJpb8tDaU1YQiA4J6aKqCciSRZSeN0A5HW/FHPJZS3q4HPAH2ncDFs
         B0/expImyVg9L9n43YxKYBGX+ZRoZDJoW0/UNK/dabb/xxVUFQhG5OLl8/uQgwVBKh9Y
         XAr4Ok2yGZSdiiivPosNSEObAeVk2RTLf6+QwaB3JIz2of+rMx/zJ/00MUe6eu731SVb
         46VUKo4+5sGd+WlTAIZ9MK5DW5Kyg7qf9QLaJ7QimO59PVxuOxeWf9HNjcRJO63UV5Tj
         ZkDA==
X-Forwarded-Encrypted: i=1; AL+hErHvdPYjTFoEW+ZZ8PFail1VDABPSczBjE/worDEhhBkGI059kM9EAb+DyJQAS9GayDN2MD7K3bMLraAT5vBiJzP@lists.infradead.org
X-Gm-Message-State: APuU4Z8qhvehZdgrJmrY2bvsVk2/x5Jc7cc44JqVNVv+aKtwpBwoW6E4
	0K8zQTok9Jddf0l4HZfAy+ixBbxqhyT+wWNsCOHJcLYhWa2QaIRK1APS543FF9JLlk5CDVnavRa
	zXAhmtgr4pnznUfLdSE/NIw==
X-Received: from pgia9.prod.google.com ([2002:a63:e409:0:b0:ce1:7176:7623])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:328c:b0:3f6:11f0:9508 with SMTP id adf61e73a8af0-41f32488bcbmr4046899637.22.1797016395988;
 Fri, 11 Dec 2026 11:13:15 -0800 (PST)
Date: Fri, 11 Dec 2026 19:13:11 +0000
In-Reply-To: <20261211191311.1121886-1-ericchancf@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211191311.1121886-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211191311.1121886-3-ericchancf@google.com>
Subject: [PATCH 2/2] coresight: tmc: Expose LBUFLEVEL in mgmt sysfs
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
	Leo Yan <leo.yan@arm.com>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_111317_523283_0EFECBBD 
X-CRM114-Status: GOOD (  14.10  )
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose the TMC Latched Buffer Fill Level register (LBUFLEVEL, 0x02C)
under mgmt/ to report the peak trace buffer fill level in 32-bit words
(useful for diagnosing ETF bottlenecks alongside stop_on_flush).

Because reading LBUFLEVEL alters internal TMC state, the TMC TRM
requires the device to be unlocked on read (reads while locked return 0
on SoC-400). Use a dedicated lbuflevel_show() helper with CS_UNLOCK/
CS_LOCK under drvdata->spinlock instead of coresight_simple_reg32(),
and document the ABI entry.

Signed-off-by: Eric Chan <ericchancf@google.com>
---
 .../testing/sysfs-bus-coresight-devices-tmc   | 13 ++++++++
 .../hwtracing/coresight/coresight-tmc-core.c  | 30 +++++++++++++++++++
 2 files changed, 43 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc b/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
index 55e298b9c4a4..27d031fccb67 100644
--- a/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
+++ b/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
@@ -84,6 +84,19 @@ Contact:	Mathieu Poirier <mathieu.poirier@linaro.org>
 Description:	(Read) Indicates the capabilities of the Coresight TMC.
 		The value is read directly from the DEVID register, 0xFC8,
 
+What:		/sys/bus/coresight/devices/<memory_map>.tmc/mgmt/lbuflevel
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	Eric Chan <ericchancf@google.com>
+Description:	(Read) Shows the value held by the TMC Latched Buffer Fill Level
+		register, which reports the maximum fill level of the trace
+		buffer (in 32-bit words) since the previous read. Reading this
+		register while active updates the latched value to the current
+		fill level; in the Disabled state the last value is retained
+		until the TMC is re-enabled. Returns 0 for ETR in scatter-gather
+		mode. The value is read directly from HW register LBUFLEVEL,
+		0x02C.
+
 What:		/sys/bus/coresight/devices/<memory_map>.tmc/buffer_size
 Date:		December 2018
 KernelVersion:	4.19
diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 2e67e4a6d963..96ffe25ddcec 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -452,6 +452,35 @@ static enum tmc_mem_intf_width tmc_get_memwidth(u32 devid)
 	return memwidth;
 }
 
+/*
+ * Reading LBUFLEVEL alters internal TMC state (updating the latched level
+ * to the current fill level), so the TMC TRM requires the device to be
+ * unlocked on read; reads while locked return 0. Use a dedicated show
+ * helper instead of coresight_simple_reg32().
+ */
+static ssize_t lbuflevel_show(struct device *dev,
+			      struct device_attribute *attr, char *buf)
+{
+	struct tmc_drvdata *drvdata = dev_get_drvdata(dev->parent);
+	unsigned long flags;
+	u32 val;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(dev->parent);
+	if (ret < 0)
+		return ret;
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	CS_UNLOCK(drvdata->base);
+	val = readl_relaxed(drvdata->base + TMC_LBUFLEVEL);
+	CS_LOCK(drvdata->base);
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+	pm_runtime_put_sync(dev->parent);
+
+	return sysfs_emit(buf, "0x%x\n", val);
+}
+static DEVICE_ATTR_RO(lbuflevel);
+
 static struct attribute *coresight_tmc_mgmt_attrs[] = {
 	coresight_simple_reg32(rsz, TMC_RSZ),
 	coresight_simple_reg32(sts, TMC_STS),
@@ -467,6 +496,7 @@ static struct attribute *coresight_tmc_mgmt_attrs[] = {
 	coresight_simple_reg64(dba, TMC_DBALO, TMC_DBAHI),
 	coresight_simple_reg32(axictl, TMC_AXICTL),
 	coresight_simple_reg32(authstatus, TMC_AUTHSTATUS),
+	&dev_attr_lbuflevel.attr,
 	NULL,
 };
 
-- 
2.56.1.987.g2ec0ab4260-goog


