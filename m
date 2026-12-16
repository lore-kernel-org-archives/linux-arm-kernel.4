Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32EC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bSGJfh3G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKwT8WaK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qUuTTdbt6v7AoJO/OuRnTc9emB/FSUy0x2SrhixuOCg=; b=bSGJfh3GVP8WuSgreIyIHKKf6Y
	NN1/4Tmf/1vkAAomQEsRdZu6EiaqZKvwdGcm/ENbAvbTr3qBlur9m20chZEX8GGnwY+HCmyThv3zj
	wgRaBxli9RMjabWzp0tJL4mjzDx/DTlaTECdkVbLQy5hoVdDnYpocB55/ZS0cm6gHU8tS07O8kP8/
	WAddrtOH+YsQUg+fha3u4FuzE3d10fNJmEZjgUUuoQg1jBSZ89xbSVKpBy/ievpJiscckcNGqqvve
	2763J08UgKSv03NoA0QhH8jrLJp3ofgBVPaQXo72BuxW22dMVQ4ta7Eqi/dMq/NNGN76C2zbSnNJb
	A649OnYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlic-0000000DENU-20sI;
	Wed, 16 Dec 2026 09:54:42 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhm-0000000DDQ2-3ch3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:57 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso10982505e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414829; x=1798019629; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qUuTTdbt6v7AoJO/OuRnTc9emB/FSUy0x2SrhixuOCg=;
        b=bKwT8WaKoWpy762nBgN+bu1MFdhvuEZwLl+1DmsA1nv5CbbIX9Z6L/hkMRdCGsjJzF
         5jjDYWZbsiAAwizO13ZwFaEZqM5mkdaES+jiXO/GQ+3HbET4u1j6cb3PBsd+6llzLOJ4
         Q5AdDsAnLyoLMz3gCCll+22Y/m+3OY37jDcERKe8SEH/i7Gnm22+xrWqY8A1xWeBEQ7g
         dAFGNZ18uGoxzJLYSQ380TWN2rlEGVAKUhTDUvYb8wJ99uztmjVyWc/WmsIg9R9hjrRI
         aqurhovNrxGlvZ+ZrgV34pnnZ24f7B6gnj0P+IK9hU41tnoPrVPF+TXm7yzbwLBVHSkO
         oiIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414829; x=1798019629;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qUuTTdbt6v7AoJO/OuRnTc9emB/FSUy0x2SrhixuOCg=;
        b=ys5ZJ7v58dnWEnWPufPhlhTfi+dpj0yGUwXKX8oCRBK72mYYFRRNEHymSH5oWX+MmV
         /wrKP8A2uX3lwIrYj0O6KiS8AfLbUtG2/u11LMWAkcraf6bXEiEiGdYdoVZGvBwxhj/1
         KXPMkA4V5P35yGwU6vPD8F2C1miD5El0y3xT9MGMPIi1ycq6nYC+A3Ghl0OrrbVq8OdR
         jLBed7jJcCdaxB6RgtJcDQNmyOMtk/8pNSQMPeYyQVaSr1zAXufO0vVm4RY6mPdGnLe1
         RhtqNa7ocw/7vP3fi5n5MBw7I5YETmsNfNplhjoGOc2eH+xTsCWmm6Shbkw7i56Ud7OY
         7PJg==
X-Forwarded-Encrypted: i=1; AL+hErGr+i3U4iePTHVwV8Czji1oz/HbGswmB2s1sRGSn+IwxlCHKmxn9tq6bE/8oya9v+H/DGr9bQ8KSkb5uYydI9BX@lists.infradead.org
X-Gm-Message-State: AB4q+uELZ4HOfoDDTzDj5sej8oqNLV1A54AVBaeB9KOWjMifEbqkKeFP
	gwqb3RTH4gdCi9kOJzhr00jsPTbMWA2UmdcxZI/TzUxDcxqGSg4yhgzb
X-Gm-Gg: AZFdTZcbbLLHbDvTpgDuPI6dPGdXfRZyn0DG473MGbgj78aQMDEPco4WRRa1tKOKdDH
	L9pgRzZjHK0n3/BDk5GV557duv2Q+raI//D7SOooknirByFQ5gOg/71oEWW7/4CrY+xQMf1uBy1
	z/l5alVu1RvozeU/IJRHM3jrSURRXeDCugRD6i/Zrq0I9RBmythO7y8wADN356RSRVrIZUxBfYY
	YFkMscOIMjhkYnW25UPdty3nx3Xoi/i022adp4jjiSP1sqW81WbXc5v4jn5QjDVqVwAoKUWyD13
	FZUXtx8AL/JF93DPyz2Cb+8xPCAiuaIz+SXNsVS3sIsOpXelTQCZwulWVcj0gCeKoNEyHCO1PI1
	tg6Et3tBmkuBoKUk8+hQNsgOpTQOepWplIlQgsj0rpW7uviq2zZWQgtW8yFGWNzbzMIWPL73lV7
	DmWO+qM9uzuLjp9qbLhErULpIDpxODOzuqeOxSn9a+M2lUEG4A/XrLloi23lkhPCr1F6Z8x7NDl
	zWS5/zHALGvOrLg1ZllN4915Uiw4FWnvvGvsHCQpkc1xvrIcTyG7c5H1V8QHYsSjDObW//88Fcs
	0WKWsen5leT2ienEL6usKkikB5PDTjLh76vqEErctuAvec7hEoEXuUzLzZPT6me5kAGZl9s3WHE
	oaD5av7+bXPUkxLeyqg1I7qjJlrzEqIJ7ROdgW4ofZw==
X-Received: by 2002:a05:600c:4e14:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd92cfd228mr38891585e9.11.1797414829232;
        Wed, 16 Dec 2026 01:53:49 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:48 -0800 (PST)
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
Subject: [PATCH 08/13] accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Date: Wed, 16 Dec 2026 10:53:38 +0100
Message-Id: <20261216095343.2504526-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015351_003251_0BD75B4F 
X-CRM114-Status: GOOD (  19.23  )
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
clocks while the reset lines are asserted, and make
rocket_ioctl_create_bo() fail with -EAGAIN while a reset is pending on
any core, so a concurrent iommu_map_sgtable() cannot issue IOMMU MMIO
while the AHB/AXI reset is asserted.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 14 ++++++++++++++
 drivers/accel/rocket/rocket_job.c | 17 +++++++++++++----
 2 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..7ce991771 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -65,7 +65,9 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct rocket_gem_object *rkt_obj;
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
+	struct rocket_device *rdev = to_rocket_device(dev);
 	struct sg_table *sgt;
+	unsigned int i;
 	int ret;
 
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
@@ -94,6 +96,18 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
+	/*
+	 * Don't program the IOMMU while a reset is pending on any core:
+	 * rocket_core_reset() asserts the AHB/AXI lines and concurrent IOMMU
+	 * MMIO can be lost.  Fail with -EAGAIN so userspace retries.
+	 */
+	for (i = 0; i < rdev->num_cores; i++) {
+		if (atomic_read(&rdev->cores[i].reset.pending)) {
+			ret = -EAGAIN;
+			goto err_remove_node;
+		}
+	}
+
 	ret = iommu_map_sgtable(vm->domain,
 				rkt_obj->mm.start,
 				shmem_obj->sgt,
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


