Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99893606A698
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4sYj+TxQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X79g8MIl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MR1yFAvI/mBKF+rmAlbvbfqzccZZfoPN7xTGC8q60NE=; b=4sYj+TxQ+rSfcm
	+Wq8FiDdnhmZ//Ipwtib9zco6yTBj9M+8FvLvm9ODXmiCV3kUZLjptjFio8k3GqaL+obGJFlTZXOP
	UtDeWQEkwwVCy6RE2u3zL/yy2SCKVfns/x9rZeMrme+QkSG6N+bVwLg1dzd2jkdW17pa0bWtSaZYn
	qHANaxHmJlCynBznn3CgE6x1a0FYBuo4dJPAvZCSEuNVgLQQiyfcyxswp1gS25Q3/IbhM5+9KI59N
	Ava/IKUKajZeTyhrDDtfj7qGdMPW5bE42Gs93MAa+AeLEvcpLBa7ucwatmciWeWA05wKfkn8yQkiQ
	AFdcnaCcEutTeeTG7H2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7n-0000000CvHx-35M2;
	Wed, 16 Dec 2026 08:12:35 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7K-0000000CuGJ-13M9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:12:08 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c4d28f75d62so244981466b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408724; x=1798013524; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MR1yFAvI/mBKF+rmAlbvbfqzccZZfoPN7xTGC8q60NE=;
        b=X79g8MIl42OpQD5Yy78NVwLUB0C6jA2cNZHzSvZLhTPhvtIhZf/CoQuL8i7mQKUgEv
         mCJ5BRU3vn9K6Tul2BBr3q/qbwcySWGYslw84MNasoOMkkmvsA5cqyUJauXpzRwdlKBV
         L5KUdC6UcPqpeIGt6U6pw5MZUpWetLZZqcEX9dFCYGax7sjWZlptqqlbJY67KDYjd9ue
         OWZLHMtvW0khLHCSShosh5klw4K/tTw1WRSLPHaSBcpETutXvXsSn4zlch7Aygzm4cYT
         qO6P3CWNtHN7BvqlZsdQNCM+0kYuhyA58ShbeBQaNWMzolHjZsn0m22X2m78tLs+ukV4
         0EjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408724; x=1798013524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MR1yFAvI/mBKF+rmAlbvbfqzccZZfoPN7xTGC8q60NE=;
        b=YqfNkoutuSrGcM+s78bavxNaI2/JU7hIGLcs3Finmp5nSqjcO/HDdQRM6TTKl5OVNk
         fJOqR3rjm0hOgKWE5etvBUuumaOMiRs7O0Ns1e5fk6x1Pnaoe7oO3j8eP5tQ/B/QDVqz
         H57beNqvgpMbyQ46VJyt+QFtc/nJCSozQ1HI97rbgtZRk9nTiT+vZiachWhOppc30fmQ
         5X8Vd1LebyI2fKDnAe0fWhBlIypQ4Gvrp4on94WRBYfiSo9+VwRTEv0IqzzuglkHTIxd
         68Ufplb74ebayAzNEVOOs2wuclFMISodCrMSZcZm3AMgPKnxuw5kU7E3cnSX6eshfiZs
         CYuA==
X-Forwarded-Encrypted: i=1; AL+hErE0JrzXESxiNFTezSGP5CQhOLjIqVKTKwaeSOPAxGnkOINhwyqV5QkeRELoKcQlpVEIfCr/bajDGjIAXtCDKAZg@lists.infradead.org
X-Gm-Message-State: AB4q+uFxjPtjShh9+ENW4szJRAfkLIb/C08KaL+fgsG9cHAOsr3brGYP
	gjeYWFh/UhdhCZhBIKflr8sIJ36H85qOihcKlyiblSSWPQXBldkLvEJi9Xm9/aIS
X-Gm-Gg: AZFdTZfQ24a7nr3CY5qmyKB4j7ViTg6vWvQXopXcgMtPS8dpWx9uI3QJz4j8fACRyjz
	xWftCg2eqQU0e9KUNZ5LPeB1n/wK1+VlU8DxfMrglWn+VgUSX1+SP1RJee8AATKk6qi8AU5v2Cc
	3M/GehON504uag3nvZHwmf/G+2n4VI6zntQLOR9eXU5m8v9vfbs/2NqFHdGXYrKzE7GC0VrD5Nv
	790kg9lo2dP8DTCUYM1cGH9sLv/gK84CUtQoab9PKDvWkHBDPLcBw7k1ne2OizWGJvjiHxcnAd1
	RRyjXX9wVfbWhZAA4uN656MKCCHvYvKyvGcrlle/Lun1btlOCcf8P6CpGmL8t0xL8JdNASa0yIj
	4FZ8p8PUFWLP5+b01SF+zoohFYL/6lVuauJLWp+LCz3mtzhE+NbM4KhP+SqyxLeZaN0DcWDlFUq
	6X2hq0yLfW60XDServ2C2HMDkBoYGRLph3RTI9ISNfN/JxRe4JUiyQL5jXzNxHnwyX+sjCfdtQ8
	w1KZdg85rv+XBI2dUdd9Pr+OuHUh+0Y9qY9LNEJy9eWQw5DByuZZmAGO57LhV9ecb6E5Ovdziib
	1T4Vy4dWlkhu2Q4neQXToVd7zgqEMxNgf0DUxyqKVsur2+Z64qY8lrRljaP/HV2mflALV6N64Ry
	5+rB26w3vPlkuzjqbRDZ9
X-Received: by 2002:a05:6000:2403:b0:4ce:f18a:4888 with SMTP id ffacd0b85a97d-4ea7f760effmr2375206f8f.40.1797408712469;
        Wed, 16 Dec 2026 00:11:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:52 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 09/13] accel: rocket: Keep the IOMMU domain attached across jobs
Date: Wed, 16 Dec 2026 09:11:39 +0100
Message-Id: <20261216081143.2332759-11-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001206_413036_5DDC126E 
X-CRM114-Status: GOOD (  22.28  )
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

From: Midgy BALON <midgy971@gmail.com>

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
after every iommu_detach_group() (domain switch, job timeout reset,
and core teardown), clearing the cached pointer at the same time
so a failed re-attach cannot leave a stale entry.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 14 +++++++++++-
 drivers/accel/rocket/rocket_core.h |  8 +++++++
 drivers/accel/rocket/rocket_drv.h  |  6 +++++
 drivers/accel/rocket/rocket_job.c  | 35 +++++++++++++++++++++++++-----
 4 files changed, 57 insertions(+), 6 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index 1d96db868..229f13d29 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -12,6 +12,7 @@
 #include <linux/reset.h>
 
 #include "rocket_core.h"
+#include "rocket_drv.h"
 #include "rocket_job.h"
 
 int rocket_core_init(struct rocket_core *core)
@@ -102,9 +103,20 @@ void rocket_core_fini(struct rocket_core *core)
 {
 	pm_runtime_dont_use_autosuspend(core->dev);
 	pm_runtime_disable(core->dev);
+
+	/*
+	 * Stop the scheduler before tearing down the IOMMU so an in-flight
+	 * job can no longer touch the (about to be detached) domain.
+	 */
+	rocket_job_fini(core);
+
+	if (core->attached_vm) {
+		iommu_detach_group(NULL, core->iommu_group);
+		rocket_vm_put(core->attached_vm);
+		core->attached_vm = NULL;
+	}
 	iommu_group_put(core->iommu_group);
 	core->iommu_group = NULL;
-	rocket_job_fini(core);
 }
 
 void rocket_core_reset(struct rocket_core *core)
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 2fd114adb..f950af2e6 100644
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
index 9bc66dbdc..41c4065c4 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -11,6 +11,7 @@
 #include <linux/interrupt.h>
 #include <linux/overflow.h>
 #include <linux/iommu.h>
+#include <linux/kref.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -349,9 +350,26 @@ static struct dma_fence *rocket_job_run(struct drm_sched_job *sched_job)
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
+		if (core->attached_vm) {
+			iommu_detach_group(NULL, core->iommu_group);
+			rocket_vm_put(core->attached_vm);
+			core->attached_vm = NULL;
+		}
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
@@ -388,7 +406,6 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 				return;
 			}
 
-			iommu_detach_group(NULL, core->iommu_group);
 			dma_fence_signal(core->in_flight_job->done_fence);
 			pm_runtime_put_autosuspend(core->dev);
 			core->in_flight_job = NULL;
@@ -434,7 +451,15 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	 */
 	rocket_core_reset(core);
 
-	iommu_detach_group(NULL, core->iommu_group);
+	/*
+	 * The reset wipes the IOMMU page-table base, so drop the attached
+	 * domain to force the next job to re-attach and reprogram it.
+	 */
+	if (core->attached_vm) {
+		iommu_detach_group(NULL, core->iommu_group);
+		rocket_vm_put(core->attached_vm);
+		core->attached_vm = NULL;
+	}
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
-- 
2.39.5


