Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3AD606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bMphaqva;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=q3xA03f9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nn89DAjt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kI4kLR4dkW0HmgvWEFUCQW6K3SXcZ7JSHpChgh8Lvb0=; b=bMphaqvaBUE5dz
	4/c75XiAtMqZpmY1eG2ExBrD8SjPpInE1ZJ6RAvoRKbSqgRlUQ5Wne45sekvLhq5eZkUgFspzKlBl
	za7cckWZ6724WyJhDdCbo/XQzMG2Ad+qL3uPiDUI1Yixpjvz1+8ly647Cxt8ycweP+IvCdnio85Pq
	IijPYhXXA8AFwosnnwosm8/TyqX4adHJ86nX1t7OgTJZpqYGnwQuEOiTR54x9ELli/DbDDAPbXaNh
	+XQcnXaikN9rBAjY8m/yG59EmMuIPSf/MCIWWuIQDVCGyn/VTSfzOLvJn4cqGtuLKM2DHbYW39008
	A1BW/dR9wtPgVUpaa/tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzCa-0000000FOEV-1cMF;
	Thu, 17 Dec 2026 00:18:32 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBu-0000000FNVW-1orP
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 17 Dec 2026 00:17:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=kI4kLR4dkW0HmgvWEFUCQW6K3SXcZ7JSHpChgh8Lvb0=; b=q3xA03f9hm+3SuSO3biD9gEqQ3
	bY3TrFFqB3MPJ7RO2LnWsYCtifvmk7h+njVpyFhGEI0lu4CkZsG7iR+9lwl/ktF6oa0we948EugNn
	UVHBHJf+9sdtY/CV+tvFtv994ka0pEgPOME2COUQg30lIKxwdoSQFdoFvRrYXBPmBAS0c36qZHYZZ
	9UT7wOF5k4tW7jojGqy8kmRp1K2uoZ5tmGNLRleeBJwlfn5lqiK4Le9ZEgNVTk7bL+lORAbOAjX7i
	c2K/PODiDe6OF1BlN4mXDeAQkpS/MmP3yeG2XMi0G9L/ZSrnjcErM2ygjz0jn2l6LsotQLZu2EymS
	ED03sWIA==;
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBr-000000078Ml-1MX5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:48 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so693f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 16:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466665; x=1798071465; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kI4kLR4dkW0HmgvWEFUCQW6K3SXcZ7JSHpChgh8Lvb0=;
        b=Nn89DAjtSsgQlC6v1WKK39igOTGn326ZUMgf3vpMmvYdZhPZM/JmiaB0H0di3PlFJb
         NMGLUcLAdgwjpaQ9AFQv5Wwdw79iGYH5XcrxWlguR7q5pJfvV8oupQqhAJyG/M5apaYV
         7x/9x21TeJX2y8j253ItCXTQxcQ2cBNB1XCHF6QWTuBMmS+LMj26NNJEz8P43yEYVSgS
         qT14BWRDinrKqlJA1j8oYkFUKmEgS7wofgn4xV+/eBolRbBMG37+29YEN8aqrHduPFof
         XOeFmDugw3F2amfZ6E0gA4D8YrcTVjp0Iw+h8NNF0MA4olBr4WtYHa9W5xQziTCWu76A
         y7Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466665; x=1798071465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kI4kLR4dkW0HmgvWEFUCQW6K3SXcZ7JSHpChgh8Lvb0=;
        b=RSNnCecW9ybA3YfvG9viDBlqVuP4UnysMQ5yaSvBZU0CwM+DPSKcQfK5y/amL+u3c+
         5+yAjAf80XH/vvmFuHD1dOgTiLAotq8TwiMR2Ibo9U2NyNpngdoMb5kE0EUOzZe+8CDw
         v+n0uEAmK5RE7m31QVy9aYMfIbuit4cJH0fRk8vMgV5LScO6YXIo7grFKGjOOkZQG/wl
         P3cNrq1s5eSIxUHAFQjz3JGyuBGepQ7Igq0w5xRIRWFWN3XdAwUSomn1UOJiOwNiVvX1
         XMWh6E53sjbO2RwkVrsLiQ/WFIURRxFxHZkcMyi8fBFPO48AacY0tshZo2Z/fJP5OZfM
         /ciQ==
X-Forwarded-Encrypted: i=1; AL+hErFKilNAd2xFL2Kqs3zHm4JSzHg09/307EVwQrUrX+ZaDJoCw4Gtn601WNsmHVS7JTgxbzyStqqzqJoPT1zCOP8g@lists.infradead.org
X-Gm-Message-State: AB4q+uH2xf4V8gyh9IWS9dfeRb1VePre8vmvSS12GpD9h5QhZFtHUBYk
	/ejapt2kFGEndaZe8a8cv5K9XUVu7mO4OJ4m7kPaRgLOG0E49ZpilJWv
X-Gm-Gg: AZFdTZdKbQKvJn5mCyVoaRf+77vkDjaANOKEacbxYuWCHj/L/7FuxqlGsypz0WFYaiR
	nwM7LbPwgsje4wP7FPhl9JeOyZASAOyMs+o6Ot53GjBsCq9sBpOCKqonTML32o2cHUMTBr+4Uh0
	+z5PhVTebr7Cx+kuiMWZ4eV1tIfJXR9rf6eTIoW4vnA3ryJYiKRow8imHz4aGFr3GJo8MXBb0rq
	TxvFEi1qVExfkdWRgIcSdH0EF4LZVgPhSOhpIFbLbSm7Eoug2ojaElhtsPjkAWbeMHr25Zwxfom
	zKUZKunP7Ul5149y1Qtoa5w982kd54BRa7nH4hgoQtdPrazez6fIZ8vGNuW1d3kUpnd+084ZGk5
	yjAXz6E8ht3WHRxosnmUhmBnhqUJxrSwSi/tSbPoI7UnZ71bparqGKtKwyHofStP+BqlPGLZTx4
	aW08+Qqa1xwaZjFgtxUicxOPJKP98E6suSzVte67Ku09k3pK4AeowlFb7U86Dtep21oFDA6WR7r
	jd40obtTD7C67V53OAMrcq6fdEYznuQsFhKSZRHJWogdvvCIFOecMhwh4+Q7/Hu2HqCQa/+cq6q
	af0DgeRAE2hyN8uC/zWG/E2erOIXnw1Yqvu0Sw5RJ+9emfqOnm8WVsY9mp+31xT2sl9FOoMXRKN
	YbvGiqkQQuIMpaWKUL1BOjKfb
X-Received: by 2002:a05:6000:240f:b0:4a6:4862:28f5 with SMTP id ffacd0b85a97d-4ec1b21a25amr244499f8f.3.1797466665375;
        Wed, 16 Dec 2026 16:17:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:44 -0800 (PST)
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
Subject: [PATCH v8 08/13] accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Date: Thu, 17 Dec 2026 01:17:30 +0100
Message-Id: <20261217001735.3242899-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_001747_338286_B1EE4261 
X-CRM114-Status: GOOD (  23.32  )
X-Spam-Score: 0.1 (/)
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
against BO map/unmap with a new per-device reset_lock, held by
rocket_reset() around the reset and by rocket_ioctl_create_bo() /
rocket_gem_free_object() around the pending check plus
iommu_map_sgtable()/iommu_unmap(), so no IOMMU MMIO can be issued while
the AHB/AXI reset lines are asserted.  create_bo fails with -EAGAIN
while a reset is pending on any core, so userspace retries.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_device.c |  4 ++++
 drivers/accel/rocket/rocket_device.h |  1 +
 drivers/accel/rocket/rocket_gem.c    | 32 +++++++++++++++++++++++-----
 drivers/accel/rocket/rocket_job.c    | 17 +++++++++++----
 4 files changed, 45 insertions(+), 9 deletions(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index 6753faca9..82e796ea3 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -42,6 +42,10 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	if (err)
 		return ERR_PTR(-ENOMEM);
 
+	err = devm_mutex_init(dev, &rdev->reset_lock);
+	if (err)
+		return ERR_PTR(-ENOMEM);
+
 	err = drm_dev_register(ddev, 0);
 	if (err)
 		return ERR_PTR(err);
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
index 8f802df3e..5443e4c16 100644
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
@@ -65,7 +69,9 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct rocket_gem_object *rkt_obj;
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
+	struct rocket_device *rdev = to_rocket_device(dev);
 	struct sg_table *sgt;
+	unsigned int i;
 	int ret;
 
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
@@ -94,10 +100,26 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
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
+		for (i = 0; i < rdev->num_cores; i++) {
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
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..288bd6452 100644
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
@@ -424,13 +424,22 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
+	/*
+	 * Reset first: a wedged AXI master would make the IOMMU detach stall
+	 * time out.  Hold a runtime PM reference while asserting the reset
+	 * lines so autosuspend cannot gate the clocks mid-reset.  The reset
+	 * also wipes the page-table base, so the domain is detached below to
+	 * force re-attach.
+	 */
+	pm_active = pm_runtime_get_if_active(core->dev) > 0;
 	rocket_core_reset(core);
+	if (pm_active)
+		pm_runtime_put_autosuspend(core->dev);
+
+	iommu_detach_group(NULL, core->iommu_group);
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
-- 
2.39.5


