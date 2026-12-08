Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E1D606A688
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sqEQ5A15;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=ecSKOWTP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C3olSTk4p7/iFn9gnCpeBck6LseRtNuK4P/2/Rg0bIE=; b=sqEQ5A15KoAuRP
	bd64tmeNsx7jOrR52L7MgzLboSEJwUnUKPdI9nSvBOjh1RGB63qFKXv9ISBUEX+02AYU9GVOFV9F7
	3qGShgyxMutc9oWDir4IbDR9S/5DJ9fgkhTwJqoi4ZYJf3N2O35cLHwsPdiKnbAivk9Kg+rdr2mio
	LixDX5f+RiVXDT1WqZRFp0lwPWBauA1OYieK90d6esa6N6udO5XOxWfsPgS3Oq1S3LRnzOONP9HsY
	XO7sgISPSpA4G+2Z6cx1EphSLEl5kxBOY6z8VPVpNx5nkK5VWlP7Jpcfgb8Y28rlGZKj3l+zMKCDS
	NdQweXiCWaDaJNdLOimw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaryq-00000008hGH-3YiQ;
	Tue, 08 Dec 2026 09:59:28 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaryj-00000008hDF-2DCH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:59:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1796724059;
	bh=C3olSTk4p7/iFn9gnCpeBck6LseRtNuK4P/2/Rg0bIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ecSKOWTPOG9JRbl6xj8PaoLfd0VYUg7e2HV4sfcaA08sP5bV86Qs5RffzBEa+z57O
	 xwLjYR6pkxoYUAw7ohZYprPXE1R57Ah+dul9W380y6bxuA9ieUHaRzXvuIc81QMaAa
	 msDp/LiFaJbmTr/DSOcGsTwKsSbaEATjjOxFNZK5dg2mYNjiNgMJbV/t6EGA1o23wY
	 vPIKlrO5NzvwZ7QFBrGG0M36S83VRS3chJp35oY4fwQVF9/ARydjXNaBIvLRkYeJWI
	 gsX0CkTm7svQapYWvf8TmqjX/ixGHLrZy+VarUicE8AR2J5UMOxGPpx8MRq9SxgEX2
	 c3bVHV/PciEuQ==
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: boris.brezillon@collabora.com,
	steven.price@arm.com,
	liviu.dudau@arm.com,
	will@kernel.org,
	robin.murphy@arm.com,
	joro@8bytes.org,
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
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	robin.wang@cixtech.com,
	cunyuan.liu@cixtech.com
Subject: [PATCH v4 3/6] drm/panthor: Support disabling system cache for imported BOs
Date: Tue,  8 Dec 2026 17:58:55 +0800
Message-ID: <20261208095858.1370000-1-cunyuan.liu@cixtech.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
References: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_015922_237804_589CDDF0 
X-CRM114-Status: GOOD (  19.66  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On some SoCs, the display controller or other devices cannot access the
system-level cache (SLC). When the GPU maps dma-buf buffers imported
from these devices, GPU accesses must not allocate into the SLC, while
still using the GPU L2 cache.

Add an imported_bo_no_sysc flag to struct panthor_soc_data.
SYSC_PBHA_OVERRIDE is available from GPU architecture 11.0.3 onwards;
since this implementation configures SYSC_PBHA_OVERRIDE3 before L2
power-on in panthor_gpu_l2_power_on(), it currently supports
architecture 11.0.3 to 13.x. Configure PBHA value 15 to use the
NEVER_ALLOC policy for both reads and writes. PBHA is a 4-bit field
where 0 is the default value, so using 15 keeps normal mappings at 0
and leaves lower values unused.

Enable IO_PGTABLE_QUIRK_ARM_PBHA for user VMs (excluding the firmware
MCU VM) and set PBHA=15 in the PTEs of imported GEM buffers
(drm_gem_is_imported()). Normal GPU buffers keep PBHA=0 and continue to
use the SLC. This only applies to dma-buf buffers imported into
Panthor, not buffers allocated by Panthor and exported to other
devices.

Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
---
 drivers/gpu/drm/panthor/panthor_device.h   |  6 ++++
 drivers/gpu/drm/panthor/panthor_gpu.c      | 17 +++++++++++
 drivers/gpu/drm/panthor/panthor_gpu_regs.h | 14 +++++++++
 drivers/gpu/drm/panthor/panthor_hw.h       | 33 ++++++++++++++++++++++
 drivers/gpu/drm/panthor/panthor_mmu.c      |  7 +++++
 5 files changed, 77 insertions(+)

diff --git a/drivers/gpu/drm/panthor/panthor_device.h b/drivers/gpu/drm/panthor/panthor_device.h
index 562606be9093..9070adc75346 100644
--- a/drivers/gpu/drm/panthor/panthor_device.h
+++ b/drivers/gpu/drm/panthor/panthor_device.h
@@ -50,6 +50,12 @@ struct panthor_soc_data {
 
 	/** @devfreq_disabled: True if devfreq is handled external to Panthor */
 	bool devfreq_disabled;
+
+	/**
+	 * @imported_bo_no_sysc: True if imported dma-bufs must bypass the
+	 * system-level cache via PBHA override while keeping GPU L2 caching.
+	 */
+	bool imported_bo_no_sysc;
 };
 
 /**
diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/panthor/panthor_gpu.c
index 2e1b00e86cde..b7300b1dcb8f 100644
--- a/drivers/gpu/drm/panthor/panthor_gpu.c
+++ b/drivers/gpu/drm/panthor/panthor_gpu.c
@@ -64,6 +64,22 @@ static void panthor_gpu_coherency_set(struct panthor_device *ptdev)
 		  ptdev->gpu_info.selected_coherency);
 }
 
+static void panthor_gpu_sysc_pbha_override_set(struct panthor_device *ptdev)
+{
+	u32 reg = GPU_SYSC_PBHA_OVERRIDE(PANTHOR_PBHA_NO_SYSC / 4);
+	u32 val;
+
+	if (!panthor_hw_imported_bo_no_sysc(ptdev))
+		return;
+
+	val = gpu_read(ptdev->gpu->iomem, reg);
+	val &= ~GPU_SYSC_PBHA_OVERRIDE_MASK(PANTHOR_PBHA_NO_SYSC);
+	val |= GPU_SYSC_PBHA_OVERRIDE_POLICY(PANTHOR_PBHA_NO_SYSC,
+					     GPU_SYSC_ALLOC_NEVER_ALLOC,
+					     GPU_SYSC_ALLOC_NEVER_ALLOC);
+	gpu_write(ptdev->gpu->iomem, reg, val);
+}
+
 static void panthor_gpu_l2_config_set(struct panthor_device *ptdev)
 {
 	struct panthor_gpu *gpu = ptdev->gpu;
@@ -320,6 +336,7 @@ int panthor_gpu_l2_power_on(struct panthor_device *ptdev)
 	/* Set the desired coherency mode and L2 config before the power up of L2 */
 	panthor_gpu_coherency_set(ptdev);
 	panthor_gpu_l2_config_set(ptdev);
+	panthor_gpu_sysc_pbha_override_set(ptdev);
 
 	return panthor_gpu_power_on(ptdev, L2, 1, 20000);
 }
diff --git a/drivers/gpu/drm/panthor/panthor_gpu_regs.h b/drivers/gpu/drm/panthor/panthor_gpu_regs.h
index 60819c4ace42..463d10642b93 100644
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
@@ -115,4 +118,15 @@
 #define   GPU_COHERENCY_ACE				1
 #define   GPU_COHERENCY_NONE				31
 
+#define GPU_SYSC_PBHA_OVERRIDE(n)			(0x320 + ((n) * 4))
+#define   GPU_SYSC_PBHA_OVERRIDE_READ_POLICY		GENMASK(3, 0)
+#define   GPU_SYSC_PBHA_OVERRIDE_WRITE_POLICY		GENMASK(7, 4)
+#define   GPU_SYSC_PBHA_OVERRIDE_MASK(id) \
+	(GENMASK(7, 0) << (((id) % 4) * BITS_PER_BYTE))
+#define   GPU_SYSC_PBHA_OVERRIDE_POLICY(id, read, write) \
+	((FIELD_PREP(GPU_SYSC_PBHA_OVERRIDE_READ_POLICY, (read)) | \
+	  FIELD_PREP(GPU_SYSC_PBHA_OVERRIDE_WRITE_POLICY, (write))) << \
+	 (((id) % 4) * BITS_PER_BYTE))
+#define   GPU_SYSC_ALLOC_NEVER_ALLOC			2
+
 #endif /* __PANTHOR_GPU_REGS_H__ */
diff --git a/drivers/gpu/drm/panthor/panthor_hw.h b/drivers/gpu/drm/panthor/panthor_hw.h
index 8d61a1099aa5..6b3227ea8e06 100644
--- a/drivers/gpu/drm/panthor/panthor_hw.h
+++ b/drivers/gpu/drm/panthor/panthor_hw.h
@@ -4,9 +4,13 @@
 #ifndef __PANTHOR_HW_H__
 #define __PANTHOR_HW_H__
 
+#include <drm/drm_print.h>
+
 #include "panthor_device.h"
 #include "panthor_gpu_regs.h"
 
+#define PANTHOR_PBHA_NO_SYSC				15
+
 /**
  * struct panthor_hw_ops - HW operations that are specific to a GPU
  */
@@ -105,6 +109,35 @@ static inline bool panthor_hw_is_devfreq_disabled(struct panthor_device *ptdev)
 	return data->devfreq_disabled;
 }
 
+static inline bool panthor_hw_has_sysc_pbha(struct panthor_device *ptdev)
+{
+	const struct panthor_gpu_id *gpu_id = &ptdev->gpu_id;
+
+	/*
+	 * SYSC_PBHA_OVERRIDE is available from arch 11.0.3 onwards, and is
+	 * currently only programmed by panthor_gpu_l2_power_on() (arch < 14).
+	 */
+	return (gpu_id->arch_major >= 12 && gpu_id->arch_major < 14) ||
+	       (gpu_id->arch_major == 11 &&
+		(gpu_id->arch_minor > 0 || gpu_id->arch_rev >= 3));
+}
+
+static inline bool panthor_hw_imported_bo_no_sysc(struct panthor_device *ptdev)
+{
+	const struct panthor_soc_data *data = ptdev->soc_data;
+
+	if (!data || !data->imported_bo_no_sysc)
+		return false;
+
+	if (!panthor_hw_has_sysc_pbha(ptdev)) {
+		drm_err_once(&ptdev->base,
+			     "imported_bo_no_sysc is only supported on GPU architecture 11.0.3 to 13.x\n");
+		return false;
+	}
+
+	return true;
+}
+
 static inline bool panthor_hw_has_gpu_discover(struct panthor_device *ptdev)
 {
 	return ptdev->gpu_id.arch_major >= 15;
diff --git a/drivers/gpu/drm/panthor/panthor_mmu.c b/drivers/gpu/drm/panthor/panthor_mmu.c
index 718160c0779a..f1aafda024d9 100644
--- a/drivers/gpu/drm/panthor/panthor_mmu.c
+++ b/drivers/gpu/drm/panthor/panthor_mmu.c
@@ -2256,6 +2256,10 @@ panthor_vm_exec_map_op(struct panthor_vm *vm, u32 flags,
 	struct panthor_gem_object *bo = to_panthor_bo(op->gem.obj);
 	int prot = flags_to_prot(flags);
 
+	if (!vm->for_mcu && panthor_hw_imported_bo_no_sysc(vm->ptdev) &&
+	    drm_gem_is_imported(&bo->base))
+		prot |= IO_PGTABLE_ARM_PBHA(PANTHOR_PBHA_NO_SYSC);
+
 	if (flags & DRM_PANTHOR_VM_BIND_OP_MAP_SPARSE)
 		return panthor_vm_map_sparse(vm, op->va.addr, prot,
 					     bo->dmap.sgt, op->va.range);
@@ -2919,6 +2923,9 @@ panthor_vm_create(struct panthor_device *ptdev, bool for_mcu,
 		.free		= free_pt,
 	};
 
+	if (!for_mcu && panthor_hw_imported_bo_no_sysc(ptdev))
+		pgtbl_cfg.quirks |= IO_PGTABLE_QUIRK_ARM_PBHA;
+
 	vm->pgtbl_ops = alloc_io_pgtable_ops(ARM_64_LPAE_S1, &pgtbl_cfg, vm);
 	if (!vm->pgtbl_ops) {
 		ret = -EINVAL;
-- 
2.53.0


