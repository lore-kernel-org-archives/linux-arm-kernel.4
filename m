Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D4D606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X5hPotJg;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ElAF8nt/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E7ZIOe+8rxVHD44M+SEMCcVaNI3ozmmagFilLpl+Td0=; b=X5hPotJgrj7ypnI5vHkWlkBFYF
	jUEqWv93p8gZOUYtuKuYgnGvzB/nEExu29fjSZO/x/vaiwiHgvlPhwDCzAkfVB2/bv7fzbadWlyt3
	hIe5MxOIcx1BNsuRxekaU/JYwTMS3imXy/vbMJ/coRs5Yz4IheVOm2SBYUxJquQx76Kk6r9Q5DC7C
	T586hbh+AFWSM5cNfYT7WJyaoNV2BXFJXOw6PVu3TuqVH0aepCuUpFZiH64GE2Dj2GHlya+gr3X9y
	18HpyLV9ktnHL05SNbnPiMeGF1hZliHFzUs+2NQ5AlDehSYrOu83bdAMvHw/AQZkW2u31kiTiSuo0
	A+Pd2i8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiJp-0000000GB2M-3vnf;
	Thu, 10 Dec 2026 17:52:37 +0000
Received: from mail-wm1-x346.google.com ([2a00:1450:4864:20::346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiJi-0000000GAvX-1q5d
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:52:31 +0000
Received: by mail-wm1-x346.google.com with SMTP id 5b1f17b1804b1-4bbe929886dso549995e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925148; x=1797529948; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7ZIOe+8rxVHD44M+SEMCcVaNI3ozmmagFilLpl+Td0=;
        b=ElAF8nt/v2FoqBCdMbbFZhAkgmIjaYNthUlITvx89XmXP7Pr1t2bnIgmpdRdYHZaHd
         ff0hrULOmuQdEesRJGRY7kU9ehreUjLkZXdxvTttrJa8/COqqgz7gs1oO+5Ilu5EIixu
         tb6tfbDzkzxAvG3bi0Ziy5bAu0Ecm15Ab8vFUpQv11s/nPCMU1HrMNOk7F82Dubz4zLS
         NIBeW3HEyQtlUPR4AMoDYa7zxeCATZ2fJ/e0XuhsX5zP2McLu4OMPk+mH1VHH4HbJDvy
         rs9aEhImU1TbNgB6WlBcN5XKbAWCQDCUNH+6PnB4N7ak+pH3GeW9J83DZtwgwqc/pe3X
         OtLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925148; x=1797529948;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E7ZIOe+8rxVHD44M+SEMCcVaNI3ozmmagFilLpl+Td0=;
        b=hJIFNogEBmCQ0x36J5TxU979Aj/BpK1rmnJMUl2NAN81DRPhNZfX894nNaV2gSPqAm
         Ry2u0yg2GxpF7IpxjS3Pj5t4EO2BJLW6cHoqhN577Ii1k7DsPyjTb5AH4yG9VhmspLV8
         ZBLZOhhS17HdAW9a7aSO1vUFxMHNLCa6Ah5d66cYXTX7XX1rP/7q+PEKhiXp0hEDlEg1
         y0+QjdfQhA7cw5qLKb7st7W7RKpC1PvyI0tQSaTI8uRoyifhHUnlv+ZnBkWa+5aEGp7k
         SUSvQfG/q651h9klT+h+BMAM504pwY0KEwm5yNae8/YAC7jx+h/WC2WHuEKQEjgiMVr5
         jweA==
X-Forwarded-Encrypted: i=1; AL+hErEp2s7phpl+qeeanHvCiCgEV4dYx2ezjdw27cpUwz5DzaHTPt/48blKbpIHPmog/T1v1cFf5TK1kDHRDn+FA0XA@lists.infradead.org
X-Gm-Message-State: APuU4Z9muHBhmDFakT093sPcAbQBPpnEhGK/nMDd1UbTpe/BfoVMOT+Z
	SlcF3Gduk2ABlqw3cS05Wt94z6Xp94o8V8tzBYdKSDYqIjyh9TXcBAY9weyafBiaGlyoH5zIh9Z
	5O4h/Hx5vO/nXA7N5Wqhkmw==
X-Received: from wmtf12.prod.google.com ([2002:a05:600c:8b4c:b0:4bc:1a56:a102])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:15:b0:4bc:245f:67ac with SMTP id 5b1f17b1804b1-4bc27a3df80mr1452485e9.30.1796925148095;
 Thu, 10 Dec 2026 09:52:28 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:05 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-6-vdonnefort@google.com>
Subject: [PATCH v4 5/9] dma-mapping: Introduce lendable-dma-pool
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_095230_508386_8E2E4B09 
X-CRM114-Status: GOOD (  17.14  )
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
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64, when memory is lent to secure world (e.g. via Arm FF-A), fatal
CPU speculative reads can still occur while it retains a cacheable
direct mapping. Introduce the "lendable-dma-pool" reserved-memory CMA
pool to force PTE-level mappings with MEMBLOCK_PTEMAP in a specific
region instead of having to split the entire direct map to PTE-level.

Devices may use the pool via "memory-region" or "linux,cma-default":

  reserved-memory {
      #address-cells = <0x2>;
      #size-cells = <0x2>;
      ranges;

      linux,cma {
          compatible = "lendable-dma-pool";
          reusable;
          linux,cma-default;
          size = <0x0 0x4000000>;
      };
  };

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/dma/Kconfig    |  4 +++
 kernel/dma/Makefile   |  1 +
 kernel/dma/lendable.c | 78 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 83 insertions(+)
 create mode 100644 kernel/dma/lendable.c

diff --git a/kernel/dma/Kconfig b/kernel/dma/Kconfig
index 3830a63ae032..4139d9755571 100644
--- a/kernel/dma/Kconfig
+++ b/kernel/dma/Kconfig
@@ -192,6 +192,10 @@ config DMA_CMA
 
 if  DMA_CMA
 
+config DMA_LENDABLE
+	def_bool y
+	depends on OF_RESERVED_MEM
+
 config DMA_NUMA_CMA
 	bool "Enable separate DMA Contiguous Memory Area for NUMA Node"
 	depends on NUMA
diff --git a/kernel/dma/Makefile b/kernel/dma/Makefile
index 6977033444a3..6b257d82bd9b 100644
--- a/kernel/dma/Makefile
+++ b/kernel/dma/Makefile
@@ -4,6 +4,7 @@ obj-$(CONFIG_HAS_DMA)			+= mapping.o direct.o
 obj-$(CONFIG_DMA_OPS_HELPERS)		+= ops_helpers.o
 obj-$(CONFIG_ARCH_HAS_DMA_OPS)		+= dummy.o
 obj-$(CONFIG_DMA_CMA)			+= contiguous.o
+obj-$(CONFIG_DMA_LENDABLE)		+= lendable.o
 obj-$(CONFIG_DMA_DECLARE_COHERENT)	+= coherent.o
 obj-$(CONFIG_DMA_API_DEBUG)		+= debug.o
 obj-$(CONFIG_SWIOTLB)			+= swiotlb.o
diff --git a/kernel/dma/lendable.c b/kernel/dma/lendable.c
new file mode 100644
index 000000000000..2e93a0b673c1
--- /dev/null
+++ b/kernel/dma/lendable.c
@@ -0,0 +1,78 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Lendable DMA Contiguous Memory Pool
+ *
+ * Reserved-memory CMA pool compatible with "lendable-dma-pool" backed by
+ * MEMBLOCK_PTEMAP so its pages can be unmapped from the kernel direct map.
+ *
+ * Copyright (C) 2026 Google LLC
+ * Author: Vincent Donnefort <vdonnefort@google.com>
+ */
+
+#include <linux/cma.h>
+#include <linux/init.h>
+#include <linux/memblock.h>
+#include <linux/mm.h>
+#include <linux/of_reserved_mem.h>
+
+#include "contiguous.h"
+
+/*
+ * rmem_cma_ops returns -ENODEV on invalid DT properties so "shared-dma-pool"
+ * can fall back to rmem_dma_ops. "lendable-dma-pool" has no fallback, and
+ * of_reserved_mem treats -ENODEV as non-fatal (leaving the region reserved),
+ * so translate it to -EINVAL.
+ */
+static int __init rmem_lendable_err(int ret)
+{
+	return ret == -ENODEV ? -EINVAL : ret;
+}
+
+static int __init rmem_lendable_validate(unsigned long node, phys_addr_t *align)
+{
+	return rmem_lendable_err(rmem_cma_ops.node_validate(node, align));
+}
+
+static int __init rmem_lendable_fixup(unsigned long node, phys_addr_t base, phys_addr_t size)
+{
+	int ret;
+
+	if (!IS_ALIGNED(base | size, CMA_MIN_ALIGNMENT_BYTES))
+		return -EINVAL;
+
+	ret = rmem_lendable_err(rmem_cma_ops.node_fixup(node, base, size));
+	if (ret)
+		return ret;
+
+	return memblock_mark_ptemap(base, size);
+}
+
+static int __init rmem_lendable_setup(unsigned long node, struct reserved_mem *rmem)
+{
+	int ret = rmem_lendable_err(rmem_cma_ops.node_init(node, rmem));
+
+	if (ret)
+		memblock_clear_ptemap(rmem->base, rmem->size);
+
+	return ret;
+}
+
+static int rmem_lendable_device_init(struct reserved_mem *rmem, struct device *dev)
+{
+	return rmem_cma_ops.device_init(rmem, dev);
+}
+
+static void rmem_lendable_device_release(struct reserved_mem *rmem, struct device *dev)
+{
+	rmem_cma_ops.device_release(rmem, dev);
+}
+
+static const struct reserved_mem_ops rmem_lendable_ops = {
+	.node_validate	= rmem_lendable_validate,
+	.node_fixup	= rmem_lendable_fixup,
+	.node_init	= rmem_lendable_setup,
+	.device_init	= rmem_lendable_device_init,
+	.device_release	= rmem_lendable_device_release,
+};
+
+RESERVEDMEM_OF_DECLARE(cma_lendable, "lendable-dma-pool", &rmem_lendable_ops);
-- 
2.56.1.987.g2ec0ab4260-goog


