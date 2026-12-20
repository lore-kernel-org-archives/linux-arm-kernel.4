Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A73E606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 23:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=43kQiXDN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKB8ZuRG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DuDdWxpju9hFK5r5NBkZjD18QYfrNuPwBhRF+Mm8a0w=; b=43kQiXDNtzJe6n
	Wp+dMacyYdvNamI380UE41++97AsLjQzOGvFoZyDgk6LjGsgMFFBDeqB0RIf9ax/bOeVpABkjpNzV
	fmq0wnVPYWY9Lzt5+xnmJdDUORhzhmQjitmvJx+IccHKaip6clQIb5JkKaeYsUZlFcqEV8M8768pT
	OXIEuSGWrO6t5ITOWiKO/B6p3xgSZZhzne0wIT1L/GT0uw1bDSujLi+x6gj72TtttNMQmYN/rlW7Y
	JU/i2W7F0oCyafsxiiJLV7Ku88W4AyjXrdyGzhOyRjjJ1hRrV1UcRCiwVzzRq6Zr/j48Ykcv+I2NK
	6yXCh272DjK/sv2wGkTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ7w-00000006tgH-1wAG;
	Sun, 20 Dec 2026 23:15:40 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5e-00000006sQm-2ZrS
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:20 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2367303f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 15:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808397; x=1798413197; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DuDdWxpju9hFK5r5NBkZjD18QYfrNuPwBhRF+Mm8a0w=;
        b=YKB8ZuRGDVojvWwo0s4Ulg+3A8vhhTUK/KJl9ASVguGEDwhAXgyVSzN2ZdUoR7I4+Y
         Nl4nEB4rSRIKRHeM+rp6PWpenomjegKiLM2A3xGqc/01DsTI18d7oA5LwEu//DxcLMTj
         Gb2vvQWf6sjgEFLWFQEQR8toke2y/1evr0h8u+J9GQBpXDrdtW8Gtt2Gdk9fY/U0/E1y
         l/+smtJ27tB4BTGEmHdJoIrszW9lxOv+AEHyOrEfFdOncU3YeqEn/9UniCKKB4/3ESmO
         X/QihtBSAFaHHwBee4/TGDhMNc4nmtz/Ynd1z6WCIYP8Smv5gzEWjuHJ7mbO94ew/bu0
         NvlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808397; x=1798413197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DuDdWxpju9hFK5r5NBkZjD18QYfrNuPwBhRF+Mm8a0w=;
        b=F2qI7o0om/NjmA9wImaceczirgB5JCr/Nz6VtDbTxuLQJZZ6pMbEuLqzlfvnCsQEt6
         X+7GAM7WH5IZZaESfUDDjQYqRRe2zZpn/1afEovUtOrsaO7wOP9ISxdsBf1Vk+T7tPCz
         ZZL3tyY0IdilTl9TJzpw0KHNR7QyG678SNeM23VH3qOxRPShdefUHTxSBa3o51HOnj5I
         w2oO/lIq+7vU3Vm1O/VwXHOgavr+2lSoygzsAM11q7NLJxA4freWdf9GfolUGE6wH6XJ
         ALTou6y7eZm31IacJF0hUiKTTReCCI69CZsefOWV0nyfP1359tLYcMjaavS2PtHXt3rb
         nP+g==
X-Forwarded-Encrypted: i=1; AL+hErHFVGPsUDHMwdKhTIvRrTi2hYG3RFuNJqmCq0rILi9bpLLCiraxTT5tOH7YIhjI96xs8HznsCfORbEBKW2ieMIK@lists.infradead.org
X-Gm-Message-State: AB4q+uFFe8qj+hMX3VeIMHcrf8TgONVzlwWEeCkA1ZbLmROOwjDDESc+
	xwkz/cBPwKWvIwMUYaRnT04yHkzFIuV0OFLo1mN6KZEPMrFVhE71w1vB
X-Gm-Gg: AZFdTZdoZlJgS3snHxvjnVuF8XSfh1d1N0A32MIAjXMUVnW4S3f0WLHdKvE1l4Xzdva
	WqLR78UuSQwXs920XLMIlAwy5A/Xv3tSXjFbqhsFSU4916FNPIhjjG3X9zdkPz5XxoQ7DCv/2qe
	5SF+SDt5M/xTBBj/0C83uM8HmA4NlilDSH8ReiCFQxj3ceo5AltofPEqA9TKKUUWKFq+A+NkBDS
	jXC7rYVPV16HgTvPVceUVMG87OWVRWpO7JY+5Y48Qd0aCLGENGVBmwRldVi8V2IUG8ySQkrBeMa
	ac0eIwUdXxhf32AQKNO6dzD3H2Jg6/GGi2oGPwSaLDU2Cxf0yNM3zBF/urJL0BJettdarmQyJNA
	dr/A5jJxpl+uV5qbnRydt8Vsyn1BIyY4qsrrv57NjyzHuI8/YsaHNNF3Xz2wNNFPHbwBrRG4XIP
	0MzjQcvRpqsQqqdbqq6eYT2+AkDzVeXQoLgNqcvE8H2msvLHXftxmvQgk8zqEeH7Hdz3XVOqZ73
	R+TjumAHdSA7HHvMaj0jB0YNn0k49246jkTH3For8ujl5H/uVgsDyxL5AQMWGt0cytCtL0etZC3
	iloAQ0mWMC+SQDOQVYBgYYsjSqzngzQ+H6UP0DqCE3kKG2Ophq5ThMW2roCsAD1bMQ8PLjTKIN8
	t4Zm4lsV/km4n3mlRHK3szcgo
X-Received: by 2002:a05:6000:186b:b0:4aa:8da8:4bbc with SMTP id ffacd0b85a97d-4eee1ccd8d8mr10104166f8f.36.1797808396585;
        Sun, 20 Dec 2026 15:13:16 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:16 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 08/13] accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Date: Mon, 21 Dec 2026 00:13:03 +0100
Message-Id: <20261220231308.40951-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151318_728958_6B39CBB6 
X-CRM114-Status: GOOD (  24.31  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a job timeout the NPU AXI master can be left wedged with
outstanding transactions. rocket_reset() detached the IOMMU group
before resetting the hardware, so iommu_detach_group() ->
__iommu_group_set_core_domain() asked the rk_iommu to stall and wait
for the in-flight transactions to drain. They never did, the stall
request timed out (-ETIMEDOUT) and the IOMMU core WARNed:

  WARNING: drivers/iommu/iommu.c:157 __iommu_group_set_core_domain
    iommu_detach_group
    rocket_reset
    rocket_job_timedout

Assert the core reset first: it quiesces the AXI master so the
following IOMMU detach completes cleanly. Move the detach after
rocket_core_reset() and out of the job_lock (it does not touch
in_flight_job).

While at it, close two races around the reset: hold a runtime PM
reference across rocket_core_reset() so autosuspend cannot gate the
clocks while the reset lines are asserted, and serialize the reset
and the detach against BO map/unmap with a new per-device reset_lock,
held by rocket_reset() around the reset+detach and by
rocket_ioctl_create_bo() / rocket_gem_bo_free_object() around the
pending check plus iommu_map_sgtable()/iommu_unmap(), so no IOMMU MMIO
can be issued while the AHB/AXI reset lines are asserted.  create_bo
fails with -EAGAIN while a reset is pending on any core (checked
before allocating the shmem pages, and again under the lock together
with the map), so userspace retries.  The pending check loops over
max_cores, not num_cores, so a partially unbound multi-core device
cannot skip live cores.

The device mutexes are initialized with drmm_mutex_init() so their
lifetime follows the DRM device (open fds/GEM BOs can outlive the
platform devres group of the last unbound core).

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_device.c | 11 +++++-
 drivers/accel/rocket/rocket_device.h |  1 +
 drivers/accel/rocket/rocket_gem.c    | 51 ++++++++++++++++++++++++----
 drivers/accel/rocket/rocket_job.c    | 21 +++++++++---
 4 files changed, 71 insertions(+), 13 deletions(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index 6753faca9..a678f77da 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -38,7 +38,16 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	if (err)
 		return ERR_PTR(err);
 
-	err = devm_mutex_init(dev, &rdev->sched_lock);
+	/*
+	 * Tie the mutex lifetimes to the DRM device, not the platform
+	 * device: the devres group is released when the last core unbinds,
+	 * while GEM BOs of still-open fds can outlive it.
+	 */
+	err = drmm_mutex_init(ddev, &rdev->sched_lock);
+	if (err)
+		return ERR_PTR(-ENOMEM);
+
+	err = drmm_mutex_init(ddev, &rdev->reset_lock);
 	if (err)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/rocket_device.h
index 922d667cb..5a60bfdfe 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -16,6 +16,7 @@ struct rocket_device {
 	struct drm_device ddev;
 
 	struct mutex sched_lock;
+	struct mutex reset_lock;
 
 	const struct rocket_soc_data *soc_data;
 	struct rocket_core *cores;
diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..995807250 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -14,12 +14,16 @@
 static void rocket_gem_bo_free(struct drm_gem_object *obj)
 {
 	struct rocket_gem_object *bo = to_rocket_bo(obj);
+	struct rocket_device *rdev = to_rocket_device(obj->dev);
 	struct rocket_vm *vm = bo->vm;
 	size_t unmapped;
 
 	drm_WARN_ON(obj->dev, refcount_read(&bo->base.pages_use_count) > 1);
 
-	unmapped = iommu_unmap(vm->domain, bo->mm.start, bo->size);
+	/* Don't unmap while a core reset is asserting the AHB/AXI lines. */
+	scoped_guard(mutex, &rdev->reset_lock) {
+		unmapped = iommu_unmap(vm->domain, bo->mm.start, bo->size);
+	}
 	drm_WARN_ON(obj->dev, unmapped != bo->size);
 
 	mutex_lock(&vm->lock);
@@ -65,9 +69,24 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct rocket_gem_object *rkt_obj;
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
+	struct rocket_device *rdev = to_rocket_device(dev);
 	struct sg_table *sgt;
+	unsigned int i;
 	int ret;
 
+	/*
+	 * Fail fast while a reset is pending on any core, before allocating
+	 * and faulting in the shmem pages (they would be discarded on the
+	 * -EAGAIN retry anyway).  The definitive check is below, under the
+	 * reset lock together with the map.
+	 */
+	scoped_guard(mutex, &rdev->reset_lock) {
+		for (i = 0; i < rdev->max_cores; i++) {
+			if (atomic_read(&rdev->cores[i].reset.pending))
+				return -EAGAIN;
+		}
+	}
+
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
@@ -94,10 +113,26 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
-	ret = iommu_map_sgtable(vm->domain,
-				rkt_obj->mm.start,
-				shmem_obj->sgt,
-				IOMMU_READ | IOMMU_WRITE);
+	/*
+	 * Don't program the IOMMU while a core reset is in progress:
+	 * rocket_core_reset() asserts the AHB/AXI lines and concurrent IOMMU
+	 * MMIO can be lost.  Hold the reset lock across the check and the map
+	 * so the reset cannot start in between; fail with -EAGAIN so
+	 * userspace retries.
+	 */
+	scoped_guard(mutex, &rdev->reset_lock) {
+		for (i = 0; i < rdev->max_cores; i++) {
+			if (atomic_read(&rdev->cores[i].reset.pending)) {
+				ret = -EAGAIN;
+				goto err_remove_node;
+			}
+		}
+
+		ret = iommu_map_sgtable(vm->domain,
+					rkt_obj->mm.start,
+					shmem_obj->sgt,
+					IOMMU_READ | IOMMU_WRITE);
+	}
 	if (ret < 0 || ret < args->size) {
 		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
 			ret, args->size);
@@ -119,8 +154,10 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	return 0;
 
 err_unmap:
-	iommu_unmap(vm->domain,
-		    rkt_obj->mm.start, rkt_obj->size);
+	scoped_guard(mutex, &rdev->reset_lock) {
+		iommu_unmap(vm->domain,
+			    rkt_obj->mm.start, rkt_obj->size);
+	}
 
 err_remove_node:
 	mutex_lock(&vm->lock);
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..21d0094d6 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -399,7 +399,7 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 static void
 rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 {
-	bool put_job_ref;
+	bool put_job_ref, pm_active;
 
 	if (!atomic_read(&core->reset.pending))
 		return;
@@ -424,13 +424,24 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
-	rocket_core_reset(core);
+	/*
+	 * Reset first: a wedged AXI master would make the IOMMU detach stall
+	 * time out.  Hold a runtime PM reference while asserting the reset
+	 * lines so autosuspend cannot gate the clocks mid-reset.  The reset
+	 * also wipes the page-table base, so the domain is detached below to
+	 * force re-attach.
+	 */
+	scoped_guard(mutex, &core->rdev->reset_lock) {
+		pm_active = pm_runtime_get_if_active(core->dev) > 0;
+		rocket_core_reset(core);
+		if (pm_active)
+			pm_runtime_put_autosuspend(core->dev);
+
+		iommu_detach_group(NULL, core->iommu_group);
+	}
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
-- 
2.39.5


