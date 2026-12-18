Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6584B606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y9AuQ1RF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=duAn2U9U;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=lrmbRYhS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+6cMhUeFD5153mBhdrzF0plMRL0FL4b3WbFka7s/EtE=; b=y9AuQ1RFg/mFOm
	cyKTXtHUKdpzY7D63F1+NLRv3UGnxl4wXwo0W1i09d6JZIdAhkF1oyZ2A4cUDJYLArXn1JdGR/V0g
	sEDG2uBMZx3TKTLUlQex/QE95C+iqA7+7hVOrauj7sDDQMa5kw0XBPT9uyNkgAr/z+w/aDp2PhEbg
	H0hSS56JzB6nFigrS0AyTJE2u7ttq/veAhSgTsGg4Jh1kGPC9V6AMQqHa4z3fOwbCTxJF7X8hunii
	+2SvbSoSx8LIgLokMhdj21lRmpkZzX3yoOQduN+XotWD17ijFHLe2kP/ydHDF44ZwhsmJ4dTKoObN
	YZNAQRPltVDAfdllP1PQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWDJ-00000002B7Q-3mUe;
	Fri, 18 Dec 2026 11:33:29 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWD6-00000002B1T-1RHK
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 18 Dec 2026 11:33:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=+6cMhUeFD5153mBhdrzF0plMRL0FL4b3WbFka7s/EtE=; b=duAn2U9U2yVPZrHgymNXfGOJur
	ky5RvoYPX4lbTF7gcnvQ+efczD86afT9ks4KL4F4aKvSqUwNiIApkJz5z70fsl2BXbGKdjJiWVIRw
	tNr8IPFs9jXsBOqBnaCVq0mWCOV3kzN2ShB+L9QzNktwecqX3SryicNEnDv1ipeZjXHJPabOtTW8f
	ImBOmWpSF5qPSjIhxculOcNxaJlsRnGiGQAtmo/AJ1qJeoQS6mfvVNaL7UozkcNP29pSS28S/nhXL
	J/csMjGl7pr2c09KK/wv9jc0BrOrwnX0mPd2JLH+vFSm3ZhzQ/aUwvIAGjD7b78Eb8bkGAEh/0grQ
	24rTk5HA==;
Received: from smtp.cixtech.com ([140.207.15.114])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWD3-00000008UsS-16ND
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:33:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797593698;
	bh=+6cMhUeFD5153mBhdrzF0plMRL0FL4b3WbFka7s/EtE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=lrmbRYhSuG6QSazN3daCoY5IX/eWdRv8HfWtR/4rAUPCuP838apJJbRXr14TryTym
	 zalKTE4xdODBw5nNbcOvT4RSZHlZztE3vqXBhdlrT/2jq+eEbbfc3Y97jPyFRlmcP9
	 qAgX5QKA1vtYOu4CgpuhMrZhVkw7eVnfdwCiR8Ubx2A5TOzR9e1wMKlrHHv8Vajvhe
	 aSVsidrKrxQmNsFkmKfqe9xJ9AecFsyy3d/z4IqIxFvPsCyjOJMqUkbrAZdg4wlN4A
	 yeE1ccLje00hure4XHUYlV1ZmMF+MRgQLSdyxEwYQU0JpuGuYPzS1L5EaTSIOTyUjb
	 IkIFjstjKmitg==
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: boris.brezillon@collabora.com,
	steven.price@arm.com,
	liviu.dudau@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	gary.yang@cixtech.com,
	fugang.duan@cixtech.com,
	daniel.almeida@collabora.com,
	aliceryhl@google.com,
	p.zabel@pengutronix.de,
	daniel@fooishbar.org
Cc: akash.goel@arm.com,
	karunika.choo@arm.com,
	lukas.zapolskas@arm.com,
	chris.diamand@arm.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	robin.wang@cixtech.com,
	cunyuan.liu@cixtech.com
Subject: [PATCH v6 2/5] drm/panthor: Support disabling system cache allocation
Date: Fri, 18 Dec 2026 19:32:42 +0800
Message-ID: <20261218113245.3008548-3-cunyuan.liu@cixtech.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
References: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_113313_643881_11461D6B 
X-CRM114-Status: GOOD (  19.15  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On some SoCs, the display controller or other devices cannot access the
system-level cache (SLC). When the GPU renders into buffers shared with
these devices, GPU accesses must not allocate into the SLC, while still
using the GPU L2 cache.

Add a sysc_never_alloc flag to struct panthor_soc_data. SYSC_ALLOC
registers are available from GPU architecture 11.0.3 onwards; since this
implementation configures them before L2 power-on in
panthor_gpu_l2_power_on(), it currently supports architecture 11.0.3 to
13.x. When sysc_never_alloc is set, program all SYSC_ALLOC registers
to NEVER_ALLOC for both reads and writes.

Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
---
 drivers/gpu/drm/panthor/panthor_device.h   |  6 ++++++
 drivers/gpu/drm/panthor/panthor_gpu.c      | 15 ++++++++++++++
 drivers/gpu/drm/panthor/panthor_gpu_regs.h | 12 +++++++++++
 drivers/gpu/drm/panthor/panthor_hw.h       | 23 ++++++++++++++++++++++
 4 files changed, 56 insertions(+)

diff --git a/drivers/gpu/drm/panthor/panthor_device.h b/drivers/gpu/drm/panthor/panthor_device.h
index 562606be9093..9640b54b8eb8 100644
--- a/drivers/gpu/drm/panthor/panthor_device.h
+++ b/drivers/gpu/drm/panthor/panthor_device.h
@@ -50,6 +50,12 @@ struct panthor_soc_data {
 
 	/** @devfreq_disabled: True if devfreq is handled external to Panthor */
 	bool devfreq_disabled;
+
+	/**
+	 * @sysc_never_alloc: True if GPU accesses must not allocate into the
+	 * system-level cache.
+	 */
+	bool sysc_never_alloc;
 };
 
 /**
diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/panthor/panthor_gpu.c
index 2e1b00e86cde..f3eb51bae750 100644
--- a/drivers/gpu/drm/panthor/panthor_gpu.c
+++ b/drivers/gpu/drm/panthor/panthor_gpu.c
@@ -13,6 +13,7 @@
 #include <linux/iopoll.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/wordpart.h>
 
 #include <drm/drm_drv.h>
 #include <drm/drm_managed.h>
@@ -64,6 +65,19 @@ static void panthor_gpu_coherency_set(struct panthor_device *ptdev)
 		  ptdev->gpu_info.selected_coherency);
 }
 
+static void panthor_gpu_sysc_alloc_set(struct panthor_device *ptdev)
+{
+	u32 val = REPEAT_BYTE_U32(GPU_SYSC_ALLOC_POLICY(GPU_SYSC_ALLOC_NEVER_ALLOC,
+							GPU_SYSC_ALLOC_NEVER_ALLOC));
+	unsigned int i;
+
+	if (!panthor_hw_sysc_never_alloc(ptdev))
+		return;
+
+	for (i = 0; i < GPU_SYSC_ALLOC_COUNT; i++)
+		gpu_write(ptdev->gpu->iomem, GPU_SYSC_ALLOC(i), val);
+}
+
 static void panthor_gpu_l2_config_set(struct panthor_device *ptdev)
 {
 	struct panthor_gpu *gpu = ptdev->gpu;
@@ -320,6 +334,7 @@ int panthor_gpu_l2_power_on(struct panthor_device *ptdev)
 	/* Set the desired coherency mode and L2 config before the power up of L2 */
 	panthor_gpu_coherency_set(ptdev);
 	panthor_gpu_l2_config_set(ptdev);
+	panthor_gpu_sysc_alloc_set(ptdev);
 
 	return panthor_gpu_power_on(ptdev, L2, 1, 20000);
 }
diff --git a/drivers/gpu/drm/panthor/panthor_gpu_regs.h b/drivers/gpu/drm/panthor/panthor_gpu_regs.h
index 60819c4ace42..0ce94120baaf 100644
--- a/drivers/gpu/drm/panthor/panthor_gpu_regs.h
+++ b/drivers/gpu/drm/panthor/panthor_gpu_regs.h
@@ -4,6 +4,9 @@
 #ifndef __PANTHOR_GPU_REGS_H__
 #define __PANTHOR_GPU_REGS_H__
 
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+
 #define GPU_ID						0x0
 #define   GPU_ARCH_MAJOR(x)				((x) >> 28)
 #define   GPU_ARCH_MINOR(x)				(((x) & GENMASK(27, 24)) >> 24)
@@ -115,4 +118,13 @@
 #define   GPU_COHERENCY_ACE				1
 #define   GPU_COHERENCY_NONE				31
 
+#define GPU_SYSC_ALLOC_COUNT				8
+#define GPU_SYSC_ALLOC(n)				(0x340 + ((n) * 4))
+#define   GPU_SYSC_ALLOC_READ_POLICY			GENMASK(3, 0)
+#define   GPU_SYSC_ALLOC_WRITE_POLICY			GENMASK(7, 4)
+#define   GPU_SYSC_ALLOC_POLICY(read, write) \
+	(FIELD_PREP(GPU_SYSC_ALLOC_READ_POLICY, (read)) | \
+	 FIELD_PREP(GPU_SYSC_ALLOC_WRITE_POLICY, (write)))
+#define   GPU_SYSC_ALLOC_NEVER_ALLOC			2
+
 #endif /* __PANTHOR_GPU_REGS_H__ */
diff --git a/drivers/gpu/drm/panthor/panthor_hw.h b/drivers/gpu/drm/panthor/panthor_hw.h
index 8d61a1099aa5..fb1de2d9d624 100644
--- a/drivers/gpu/drm/panthor/panthor_hw.h
+++ b/drivers/gpu/drm/panthor/panthor_hw.h
@@ -105,6 +105,29 @@ static inline bool panthor_hw_is_devfreq_disabled(struct panthor_device *ptdev)
 	return data->devfreq_disabled;
 }
 
+static inline bool panthor_hw_has_sysc_alloc(struct panthor_device *ptdev)
+{
+	const struct panthor_gpu_id *gpu_id = &ptdev->gpu_id;
+
+	/*
+	 * SYSC_ALLOC is available from arch 11.0.3 onwards, and is currently
+	 * only programmed by panthor_gpu_l2_power_on() (arch < 14).
+	 */
+	return (gpu_id->arch_major >= 12 && gpu_id->arch_major < 14) ||
+	       (gpu_id->arch_major == 11 &&
+		(gpu_id->arch_minor > 0 || gpu_id->arch_rev >= 3));
+}
+
+static inline bool panthor_hw_sysc_never_alloc(struct panthor_device *ptdev)
+{
+	const struct panthor_soc_data *data = ptdev->soc_data;
+
+	if (!data || !data->sysc_never_alloc)
+		return false;
+
+	return panthor_hw_has_sysc_alloc(ptdev);
+}
+
 static inline bool panthor_hw_has_gpu_discover(struct panthor_device *ptdev)
 {
 	return ptdev->gpu_id.arch_major >= 15;
-- 
2.53.0


