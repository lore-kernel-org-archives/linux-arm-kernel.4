Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6C6606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OH+HghsL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrvJR9D6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DuDdWxpju9hFK5r5NBkZjD18QYfrNuPwBhRF+Mm8a0w=; b=OH+HghsLoxDkhr
	HlgP/ebfIwfJvUG+SYV5KTyI/rj7EYkR2T7wQs3W1hkJdY6TmaefDnzS0mCW/VO5vOeG9/vWch4H6
	qpecIpLjDLBxH8e/9zZFVGRf21Rt5At5RjTwE7o1lte+blLCenTHADKC1Nom2jsq1HiAeHtSn2NT1
	tPq809GOezUQATFTUFo9Y2wDYU/cSSfZZ005ZQAAdl74h9HwTJdjoOGJk/P1H336d75KIHGhEA9qg
	0e4i+G9A4B4vA/JpuUWIwpEekX3P7mtDXu6Y70xPYKaopYkT4ui9FkN7o0CvU9dxHU414Lj7qo/6j
	bZ4q3F/TLnyvvQUEmiuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc1v-00000007u5o-3gpR;
	Mon, 21 Dec 2026 11:58:15 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0q-00000007sou-2qeT
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:10 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so36003415e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854227; x=1798459027; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DuDdWxpju9hFK5r5NBkZjD18QYfrNuPwBhRF+Mm8a0w=;
        b=IrvJR9D6wujBBqM/p0MgylLzLPhzjtFN8eGXdxqc/ZFl6zqjNJbgiBbNt4LgpRcAhY
         EuQDi0bdiA1LFqpMn4rKW/maoxSg5KCy8wNhkM7b5gGNgWcLQXAX1ZzCiQvb4fYAT4l8
         XX8vYEKmXe4nHZN0fXdZY1KMR+sUT1tVXzaAzr8ApgtXxJVwBEtTNkhAc/kujb9Lk6pP
         JGR/Il8rxZ2bl1Snc9w0vBtSQtByQZwlKqsB/0W73601m3toQbzK/XgmdTnPPYeG+STS
         a4NTox2k4rFEBzkTdd9Lzg4lRsll5O/zo8P1WUdRF/zarnZ8xgXFO39XPURk9sjl12L0
         A8CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854227; x=1798459027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DuDdWxpju9hFK5r5NBkZjD18QYfrNuPwBhRF+Mm8a0w=;
        b=NjJdDh3Vq+/9S7dTdh5X7ZoaajZynhmQPcLjB09WFP6y6WlDfdkEtpjDvJJYH37J3s
         6AVzamIYvRVggijTCLCdW9VCDdx3I+9BSP+paKJS4rpoKZE7xdSxTm8whRIGhLZlFKLJ
         D5BGeNfj6lyZ/v7sP0b8rvAzzImdv5VugDWthV59BO4d2sx0A3owvdnvA2sHC+rf9R+a
         BMBgdrCPGUIjKUMmrza6zQ7EIIlpnJ7eBBCfkwpeX0s2Kxho9AmGKQgl3+eilgVfgT7Y
         NpjaQC9vdThejykp6ybrvKQBLdAIqC0Ix+k8OMy4FakD/eEhzumnAt1mq01MHnLjF0OI
         pbmA==
X-Forwarded-Encrypted: i=1; AL+hErE3uQ8oOAd8ssz04uHXKrj+tQWzPgoxx6mfAYtrQY63CopKN8SvlY5bN2f2lACdf0kS6w38dycB1MSHq5u1For8@lists.infradead.org
X-Gm-Message-State: AB4q+uEBehFlq2kGFYPK/WWJkNUiHe272/ceDmxAM67i5ucBiLQ0c94/
	r/iG/GbxErHnOOKIQ4IDxfMq5IW+ImPFjd6Kh4rJXta8zys3UDZNDK9L
X-Gm-Gg: AZFdTZc98WrF+IA8ifZNcXBXcqarpHTzZ3fLbzvRAsUSAi4KlhbJMj59mwyXMRbwFdP
	EtGgWbiRge3jVhBbOadoDlzBOgQeRsyc+dyZz8Xsz1vvMJK5FfeEN7hwnEDoFmpSCVzAyjf23yG
	l9Lv8ymo7UVuKn/b1vDXnYOuYLJ/1xsXbCTF/gKjq4Pmt0bcT9S0wMzG73kZHawtX7Es4LSVzRz
	0FMq49OrOWFhajkv1+r20joJQ0BFfasCRHzCz75srhxKvuKG6YjikspKi67Q6pXCO68U6hCfhnJ
	8lwQLzpSOXR8vg5KFHzWnnYTZnRstE2BYaG+8lbXcW5wSqx1qk9AcP06h7ZB1VbXzC/5HIAWq3E
	Y3yPFyWerAye9c0y4jXw3zVkoh9D3lwIlks5QnyiZ+gbeW/8Q7AD3aeF/1MuaeMrp2iJJ0pjJEh
	q7GmYdphPe3yRK+zr9qpWe1kh8oCDI2yRqKudoEMY84uhKizNkzfHiFY631thvJrcatucvU4woq
	jQ11BKXe57jyCQoxA3pDb70LuGDZLjKggRgI7sJMwRHT9E3N/MIIcuGqLSCj3Pz40hXWd9Y2Idh
	nLOKyiJJJxpibFMvUvUS4euQSPXbMTqAi6qlodKS1RTyHRCOGexR1ARDq7arz7t3wuGHlJRNrlE
	++D5xKFL8qEmioVbTSfb+ZEeEh5qcrXEmsPvhIuKajA==
X-Received: by 2002:a05:600c:4410:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdca5573e5mr12008095e9.25.1797854226638;
        Mon, 21 Dec 2026 03:57:06 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:06 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 04/09] accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Date: Mon, 21 Dec 2026 12:56:57 +0100
Message-Id: <20261221115702.99742-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035708_820433_6078097E 
X-CRM114-Status: GOOD (  24.46  )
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


