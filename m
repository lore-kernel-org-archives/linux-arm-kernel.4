Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED036606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KqRRek8K;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kl/Ls1gT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mnIL3rAsK1zXneQ3GynQKn4KlatwHptczhWkw4aAYHk=; b=KqRRek8KQ2zIBPXz4kMw0LiWfr
	NwTjQQA2oNt1KGexjSEvaFFd9uuUfT0kdXrmPBJPjOFbEwjJcq71KLABkmR5+Ujx0aQHfEGu1TZV1
	Shj1LqVxm8NEOxqcpJ8wzj8v7Eyy12PBE+WLzHKY/dCjh+7fr2IXzcMTCbO9EYVcdZ3KTAJXLspO6
	GvRMcEoCMb5qQygS7ruHohrWDXpyG3R0yVbOlKaBHMMWIE3zca7dUpo/7d1bjK97wcpoHIV67slRg
	AX70AHmpVhOTmdEocwYeZjEZvpy/mg2xrZyoyU3qQN+8uwT6mxQ7/AQCIrDZcQizP/3xvUU4nPcci
	igTbL+/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlic-0000000DENi-2dnJ;
	Wed, 16 Dec 2026 09:54:42 +0000
Received: from mail-wm1-f46.google.com ([209.85.128.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlho-0000000DDSZ-2aAK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:58 +0000
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc28257948so16847985e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414830; x=1798019630; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mnIL3rAsK1zXneQ3GynQKn4KlatwHptczhWkw4aAYHk=;
        b=kl/Ls1gTz8698Q5R5shFu152H6LPbbeGtTnK+IK+X9Y53dxlPgh7M9g1OEIjp2K0ln
         I57WWTccIAN3UKBhMGfvFzTaO/Eb27836CaImcuejZ31O0zsU7UcObZv+LmGJULfHb8e
         6tbnqun6F4ciMZuA0HwknjTtvhX/Zt5zZF3ZMf9YjjNRAJpBgwkgHDpvCGDfZGBpmhAP
         A5/DUDTFgOxVzrKp0bcUqT2oUv0fF8bmAzt0FgCmzwbYguAdw0RNZMg5o40Yyu0QQA2I
         kD/hBZ1s6mv42Eg75Q6RzCGsnCI8R5yuJQE2tfe2xLOF/QdXFUX+USLeZcMrngI+4f0I
         xEQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414830; x=1798019630;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnIL3rAsK1zXneQ3GynQKn4KlatwHptczhWkw4aAYHk=;
        b=bVb9ioxbN/R4E3VUc+m8qFL3OpAqdUEKXw+0Qfjf811TlkdzcgVwwaoQTCG4MLj8XV
         tqzsax/Rn8uBQCVUfY57YmPYhtYoaQ28uVM/j05cQbUeoAD7ieiA92EQX+OMR7cNbqzX
         Al4xX7J8uiPVEzSI6UciVtjGoRDfqbU8/vi+mwNinWfVB+ycehAIcPlw+m6GUWCMuC22
         nQ7EAmuqk6p1iMGPBSdQNDqFh0DBEV2pNVqc0V+YX2xOv+hWeIRs/iJhdPCVdKcLflWp
         eR0uBaOouctCcFJVaW5mNNyu2Bqg1I/PbiOUzXl9GRLKQcFmqrMfbuqwJ9uhIj+iR4YZ
         PnxA==
X-Forwarded-Encrypted: i=1; AL+hErHqJiNCFGYTRNCW2juxiFYoe+PbbzCtKfhhkTP0PUTg2Ya9tQabbuqiRc6hQrnuL8GLEvcyFEpJSAgj/99x7+De@lists.infradead.org
X-Gm-Message-State: AB4q+uFZ+9VYvg7hxy5u7gujMWpvVsmTs31vABVr5yLtLPItXwh/G1hq
	tIaPUoGI1s6Se5acE0QH1bzgzmDmiODu3wQJCVdNUxbTaJC+Ec899iL+
X-Gm-Gg: AZFdTZfAESSc1mbVTFOWNyBpY4zzB+Q8VJOjRVyjYCgtMbVFK3BwzqekaAQhfbc6yx/
	95isqp9fCNp+/SHEghFFVHFYNtRx8yK/gS+hm3UvElrfY1Bk3aybt+EqFCKI5cCnfQ1jSSiM0GC
	ePUPivAOWyXdx5/gM6rnonNg0aJEpFWJhHZ3fX93TagYvt8l+kiiRy95R9kJNuB0tICwVUlcQLi
	ktqZgmt5J8WS+XAE05wFozEA0gLIKjy2WWTeSg+9/C7484R7PMhjmIGwH6fMC6GG9z2mgsEMbv7
	vJPObacIAyuYcMsQm9oaCSMfsCU1mQxO1h3/Orl0IpkEc/FBnDFmAKv2PozFW7rRWBjU7gI2Fus
	/JFQibh7oP4UxMutsHUyKfi54kNvtPvuk/3GT+iLwVODOQA/3Wuz4I98LGGHlbGfMS48V/D5Ocf
	e31bdD4bnCrtd3qIdZrEySV9HpPwRtBUW/R2FwiCU/GqgvBI9ukHGT0L4eYJSeq/5GAwfUUL5ri
	C4EHLpSW6YtgZ0B+KV6yTXV40dEblOYkDcvRt2eERLQfMJ+bo3JscfOfJFSgxWDSJAKUpb0UX+m
	yL4kehtJHttUMmXGK6b9pVbKjfvo2MwLUM0sF5nPAMEY2Ut4Pjs80XjsJIvohI26isYn1DGNHPh
	VOmhdbyxWskeU7U6rY/U4
X-Received: by 2002:a05:600d:3:b0:4bc:29f5:f2d3 with SMTP id 5b1f17b1804b1-4bd92d2f1c3mr28944075e9.11.1797414830147;
        Wed, 16 Dec 2026 01:53:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:49 -0800 (PST)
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
Subject: [PATCH 09/13] accel: rocket: Keep the IOMMU domain attached across jobs
Date: Wed, 16 Dec 2026 10:53:39 +0100
Message-Id: <20261216095343.2504526-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015352_736857_39292D5D 
X-CRM114-Status: GOOD (  27.24  )
X-Spam-Score: -1.8 (-)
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

Re-attaching the IOMMU domain on every job toggles the rk_iommu
stall/reset handshake on an idle NPU MMU, which is slow and noisy, so
attach the job's domain only when it differs from the one already
attached, and keep it attached across jobs.

Caching the raw struct iommu_domain pointer is not safe, though: the
domain is freed by rocket_vm_destroy() when the last reference on the
VM goes away (typically when the client closes its DRM fd), which can
happen while the core still has the domain attached, leaving a
dangling pointer in the core and in the rk_iommu (use-after-free on
the next attach/detach, plus the WARN_ON in rk_iommu_domain_free()).

So cache the struct rocket_vm pointer instead and hold a kref
reference on it for as long as its domain is attached: take the
reference after a successful iommu_attach_group() and drop it right
after every detach via rocket_core_detach_vm() (domain switch, job
timeout reset, and core teardown), clearing the cached pointer at
the same time so a failed re-attach cannot leave a stale entry.

Tear down in the opposite order in rocket_core_fini(): stop the
scheduler first, then, while a domain is still attached, take a runtime
PM reference (which also resumes the IOMMU through the device link),
mask and synchronize the IRQ and quiesce the AXI master with a core
reset before detaching, so no DMA or IRQ can race the detach.
Likewise rocket_postclose() detaches the closing fd's VM from any core
still holding it, so its page tables are not pinned until the next job
on that core.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 36 +++++++++++++++++++++++++++++-
 drivers/accel/rocket/rocket_core.h |  9 ++++++++
 drivers/accel/rocket/rocket_drv.c  | 12 ++++++++++
 drivers/accel/rocket/rocket_drv.h  |  6 +++++
 drivers/accel/rocket/rocket_job.c  | 27 +++++++++++++++++-----
 5 files changed, 84 insertions(+), 6 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index 1d96db868..e90698a23 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -6,12 +6,14 @@
 #include <linux/dev_printk.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
+#include <linux/interrupt.h>
 #include <linux/iommu.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
 
 #include "rocket_core.h"
+#include "rocket_drv.h"
 #include "rocket_job.h"
 
 int rocket_core_init(struct rocket_core *core)
@@ -98,13 +100,45 @@ int rocket_core_init(struct rocket_core *core)
 	return 0;
 }
 
+void rocket_core_detach_vm(struct rocket_core *core)
+{
+	if (!core->attached_vm)
+		return;
+
+	iommu_detach_group(NULL, core->iommu_group);
+	rocket_vm_put(core->attached_vm);
+	core->attached_vm = NULL;
+}
+
 void rocket_core_fini(struct rocket_core *core)
 {
+	/*
+	 * Stop the scheduler before tearing down the IOMMU so an in-flight
+	 * job can no longer touch the (about to be detached) domain.
+	 */
+	rocket_job_fini(core);
+
+	if (core->attached_vm) {
+		/*
+		 * Detach only once no DMA or IRQ can be in flight: take a
+		 * runtime PM reference (which also resumes the IOMMU through
+		 * the device link), mask and synchronize the IRQ, and quiesce
+		 * the AXI master with a core reset.
+		 */
+		if (pm_runtime_enabled(core->dev))
+			pm_runtime_resume_and_get(core->dev);
+		disable_irq(core->irq);
+		synchronize_irq(core->irq);
+		rocket_core_reset(core);
+		rocket_core_detach_vm(core);
+		if (pm_runtime_enabled(core->dev))
+			pm_runtime_put(core->dev);
+	}
+
 	pm_runtime_dont_use_autosuspend(core->dev);
 	pm_runtime_disable(core->dev);
 	iommu_group_put(core->iommu_group);
 	core->iommu_group = NULL;
-	rocket_job_fini(core);
 }
 
 void rocket_core_reset(struct rocket_core *core)
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 2fd114adb..3754cb30c 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,6 +12,8 @@
 
 #include "rocket_registers.h"
 
+struct rocket_vm;
+
 /**
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
@@ -63,6 +65,12 @@ struct rocket_core {
 	struct reset_control_bulk_data resets[2];
 
 	struct iommu_group *iommu_group;
+	/*
+	 * VM whose IOMMU domain is currently attached to this core.  A
+	 * reference on the VM is held for as long as its domain is attached,
+	 * so the domain cannot be freed under us when a client closes its fd.
+	 */
+	struct rocket_vm *attached_vm;
 
 	struct mutex job_lock;
 	struct rocket_job *in_flight_job;
@@ -83,5 +91,6 @@ struct rocket_core {
 int rocket_core_init(struct rocket_core *core);
 void rocket_core_fini(struct rocket_core *core);
 void rocket_core_reset(struct rocket_core *core);
+void rocket_core_detach_vm(struct rocket_core *core);
 
 #endif
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index ac38dcde7..76d7c7d75 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -121,8 +121,20 @@ static void
 rocket_postclose(struct drm_device *dev, struct drm_file *file)
 {
 	struct rocket_file_priv *rocket_priv = file->driver_priv;
+	struct rocket_device *rdev = to_rocket_device(dev);
+	unsigned int i;
 
 	rocket_job_close(rocket_priv);
+
+	/*
+	 * Detach the closing fd's VM from any core still holding it, so the
+	 * domain's page tables are not pinned until the next job on that
+	 * core.
+	 */
+	for (i = 0; i < rdev->num_cores; i++)
+		if (rdev->cores[i].attached_vm == rocket_priv->vm)
+			rocket_core_detach_vm(&rdev->cores[i]);
+
 	rocket_vm_put(rocket_priv->vm);
 	kfree(rocket_priv);
 	module_put(THIS_MODULE);
diff --git a/drivers/accel/rocket/rocket_drv.h b/drivers/accel/rocket/rocket_drv.h
index 7069ececf..9dc11227b 100644
--- a/drivers/accel/rocket/rocket_drv.h
+++ b/drivers/accel/rocket/rocket_drv.h
@@ -6,6 +6,7 @@
 
 #include <drm/drm_mm.h>
 #include <drm/gpu_scheduler.h>
+#include <linux/kref.h>
 
 #include "rocket_device.h"
 
@@ -31,4 +32,9 @@ struct rocket_file_priv {
 struct rocket_vm *rocket_vm_get(struct rocket_file_priv *rocket_priv);
 void rocket_vm_put(struct rocket_vm *vm);
 
+static inline void rocket_vm_hold(struct rocket_vm *vm)
+{
+	kref_get(&vm->kref);
+}
+
 #endif
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 288bd6452..79570bdac 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -11,6 +11,7 @@
 #include <linux/interrupt.h>
 #include <linux/overflow.h>
 #include <linux/iommu.h>
+#include <linux/kref.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -349,9 +350,22 @@ static struct dma_fence *rocket_job_run(struct drm_sched_job *sched_job)
 	if (ret < 0)
 		goto err_put_fences;
 
-	ret = iommu_attach_group(job->vm->domain, core->iommu_group);
-	if (ret < 0)
-		goto err_put_pm;
+	/*
+	 * Keep the domain attached across jobs; re-attach only on change,
+	 * to avoid the rk_iommu stall handshake on every job.  Hold a VM
+	 * reference while attached so fd close cannot free the domain
+	 * underneath us.
+	 */
+	if (core->attached_vm != job->vm) {
+		rocket_core_detach_vm(core);
+
+		ret = iommu_attach_group(job->vm->domain, core->iommu_group);
+		if (ret < 0)
+			goto err_put_pm;
+
+		rocket_vm_hold(job->vm);
+		core->attached_vm = job->vm;
+	}
 
 	scoped_guard(mutex, &core->job_lock) {
 		core->in_flight_job = job;
@@ -388,7 +402,6 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 				return;
 			}
 
-			iommu_detach_group(NULL, core->iommu_group);
 			dma_fence_signal(core->in_flight_job->done_fence);
 			pm_runtime_put_autosuspend(core->dev);
 			core->in_flight_job = NULL;
@@ -439,7 +452,11 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	if (pm_active)
 		pm_runtime_put_autosuspend(core->dev);
 
-	iommu_detach_group(NULL, core->iommu_group);
+	/*
+	 * The reset wipes the IOMMU page-table base, so drop the attached
+	 * domain to force the next job to re-attach and reprogram it.
+	 */
+	rocket_core_detach_vm(core);
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
-- 
2.39.5


