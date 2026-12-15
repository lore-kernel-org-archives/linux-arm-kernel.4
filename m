Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3148A606A697
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bRUb8rEy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPDXU2lh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eOS1Sue4DxESdUxz/5j+ogCQMIWCM2nu8hRyJJxw9FE=; b=bRUb8rEyrCHqqY
	D7HtqABhqpyZLEyEkI4SkwYK1djmNrLK9Q79YIZ81bMKwsgAZBrdv9f0ychDBI5k/uKOCa6F9q3Pu
	BEqY27sejtaEoQ5crYrOP3e84a2yRDh4KszWJEF35kMRs4UYx1v5j3ai35GuT3OXim0DkMWdh3f1a
	5cO2y5pLdJBWpC/B5l1gdaQSgoJSYb4F12tkhGQgY2nMB67gJtKYuymW6RokRVCx35EpfTUJtTSgb
	jVwLDZYIOAJiTRJ/YxATJbLVLWq6kNA56e18uM0rl1HhnPR7tyvnemPDzRsCOTivhzc6UxF2sYFy3
	Et72I8QEkevRfAWS7rOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0g-0000000ACl8-1jrs;
	Tue, 15 Dec 2026 10:43:54 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0R-0000000ACSE-0eUf
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:44 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso299045f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331417; x=1797936217; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eOS1Sue4DxESdUxz/5j+ogCQMIWCM2nu8hRyJJxw9FE=;
        b=CPDXU2lhUAYoRqBX0xpip8UuMHkV0GZmwjVjyZQBd7psd2ieZuAjIzw1G1sWgP5FLL
         rVdP5FevO7MhXKygLE5LL/Lz/3FznawGnkr1GrgUX4RkvovecWzj78dFxDBDSTEWotxd
         MTsNKFCRyqN/OTtPuRuBJOfPLVMzRbt364zhJr7xsxeioBo3nskIazp/IsigNgnk0c+J
         oHjGpVhhIWZNJy00GSUFtfTbCe5Hpr5gF4Ud0bmPaKZp8jjcaX9RUZzP/1NkHLBkMilq
         KRAKRpI990NXLd0hKD6GPEKDGvB7vI2+HhT0WAhM7rhQdzjp0wZLfcQGdQPfSwQCbz7X
         QSZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331417; x=1797936217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eOS1Sue4DxESdUxz/5j+ogCQMIWCM2nu8hRyJJxw9FE=;
        b=GSg3koCBGgc+0c42QFTLY/Bkc9hqBnqEegi4TV8JiTLvjpqw463K+EBtW8n+lLylj4
         Ehmq0CvnVt7kf1g/bgVWjspaTgNRFubEu21hhs+Ka9wT6iU0FKpFnVjYMB8O1r97DUGs
         pHBVrBVeh4ro3xdHgPymH0OpexnQ7qOTkWR0kQFCl+lyxnkSWcl1XqAcC38/VVpgX8jB
         bIrDjz4zJaT4ALMm+pjUfDwdY9zJtXn5spsi3I7zDkYe87jic+3F26ASNz7dw0L0FTz+
         4vm67BGDywuypZq4MFVSmEHKJZqkBc3SDalVuGIo58KS9zvWZWq2YJQb+0GOA3ZJxijU
         e4lQ==
X-Forwarded-Encrypted: i=1; AL+hErGGb6UyIRVOFfOi0v3jqUSzKe/B7jCXjo+Ic/Od66ghynbdXa0IHIEHp1gmeYACwPAmHEwtmFIlA8C8Y2cnmNl/@lists.infradead.org
X-Gm-Message-State: AB4q+uHscpoBnkZk+8mhrPFwJG5sKcSf3T0Rt0XgzLLsaSfPOdsQyEry
	tkQvaR8eTF+5dDOfPH/U7w4bIIOMpW+I+cabewOi/AADEBKOwxFXRB/i
X-Gm-Gg: AZFdTZdc4JNdK9tgnzbDUIRpPUesbysXxwswahXQkBk2BE3OjVLdcVgjk9b59u0Jo0o
	YieA4qJE4yKjMHshBb4J4f3l180gws9QqL73YQGgY4ItvXWLzUAEBYQkgIVILwaNqdWOIWajuPc
	Ev3Zlu5YHXjfQP07o8i/hq2a1QWMEsHZJbutxxCmqm4uR+Nlginaof6uwshe7jZjHaw5VNoDPa0
	p086K74vLZN5UbSALgJFypsGx0ih2v+vrAReOCN7XJ3eQSSjgLhjz832+7viM3b/WabWIXoQ4yi
	EuCJsqq8SGulFwW5dpcQ0xOWRSnu266/xaQcBxyNCJtwSvzRJRgC2n84+U+qrbY0XdytjsHtS5U
	xSIBfjxHPvmZwwJvCKfkRMSQrljSjf0KM+MkWXYnbmpcyNmTRyJdwecLvLQEj8gyA74dkPUAlOL
	U5kBiNF3BQa4qfMeh4MTiTDeJE5HX5UP2/zEAFgq+Cmcdsy67lDEfGxSji6NX7I2Jjxv8hNWr4Z
	32EPn5QMJjxzHfVQaCNJw6WaUVuHVNqlR61qgsX+Wx5ppQFGoUzP2gzcB/yiNJonux0xGqEXDbo
	2ckHW7K6BPMvLCYNnZfBwOJbOu7Dmc8zdWhuj9HxUK86euajmpr6LP+63kx5y4FNltjdJeY5hwA
	=
X-Received: by 2002:a05:6000:27c5:10b0:4e2:a600:c3f9 with SMTP id ffacd0b85a97d-4e92530baa1mr2271308f8f.27.1797331417120;
        Tue, 15 Dec 2026 02:43:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:36 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 05/15] accel: rocket: Keep the IOMMU domain attached across jobs
Date: Tue, 15 Dec 2026 11:43:22 +0100
Message-Id: <20261215104332.1959585-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024340_874907_7AC91DC7 
X-CRM114-Status: GOOD (  18.15  )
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

Attach the job's IOMMU domain only when it differs from the one already
attached. Re-attaching per job toggles the rk_iommu stall/reset
handshake on an idle NPU MMU, which is slow and noisy; keep the domain
attached across jobs instead. On reset, drop the attached domain to
force the next job to re-attach and reprogram the page-table base.

Adapted to v7.4-rc4's job->vm->domain (struct iommu_domain *) instead
of v4's rocket_iommu_domain wrapper.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 13 ++++++++++++-
 drivers/accel/rocket/rocket_core.h |  1 +
 drivers/accel/rocket/rocket_job.c  | 30 +++++++++++++++++++++++++-----
 3 files changed, 38 insertions(+), 6 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index 336354524..c8cbb96e0 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -13,6 +13,7 @@
 #include <linux/reset.h>
 
 #include "rocket_core.h"
+#include "rocket_drv.h"
 #include "rocket_job.h"
 
 int rocket_core_init(struct rocket_core *core)
@@ -116,9 +117,19 @@ void rocket_core_fini(struct rocket_core *core)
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
+	if (core->attached_domain) {
+		iommu_detach_group(NULL, core->iommu_group);
+		core->attached_domain = NULL;
+	}
 	iommu_group_put(core->iommu_group);
 	core->iommu_group = NULL;
-	rocket_job_fini(core);
 }
 
 void rocket_core_reset(struct rocket_core *core)
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index db5f9a8a0..5a600bec2 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -68,6 +68,7 @@ struct rocket_core {
 	struct reset_control_bulk_data resets[2];
 
 	struct iommu_group *iommu_group;
+	struct iommu_domain *attached_domain;
 
 	struct mutex job_lock;
 	struct rocket_job *in_flight_job;
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 10ed89725..ccd46ad59 100644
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
+	 * Attach the job's IOMMU domain only when it differs from the one
+	 * already attached. Re-attaching per job toggles the rk_iommu
+	 * stall/reset handshake on an idle NPU MMU, which is slow and
+	 * noisy; keep the domain attached across jobs instead.
+	 */
+	if (core->attached_domain != job->vm->domain) {
+		if (core->attached_domain)
+			iommu_detach_group(NULL, core->iommu_group);
+
+		ret = iommu_attach_group(job->vm->domain, core->iommu_group);
+		if (ret < 0)
+			goto err_put_pm;
+
+		core->attached_domain = job->vm->domain;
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
@@ -436,7 +449,14 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	 */
 	rocket_core_reset(core);
 
-	iommu_detach_group(NULL, core->iommu_group);
+	/*
+	 * The reset wipes the IOMMU page-table base, so drop the attached
+	 * domain to force the next job to re-attach and reprogram it.
+	 */
+	if (core->attached_domain) {
+		iommu_detach_group(NULL, core->iommu_group);
+		core->attached_domain = NULL;
+	}
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
-- 
2.39.5


