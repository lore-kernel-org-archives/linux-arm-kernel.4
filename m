Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BC6606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uusgGqzS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oj5Rg9eH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c4MVddnAUAOD2RcM98JX5zQGSOk/nkYDkKKAEQcCVRM=; b=uusgGqzSKKUXsN
	jiBo4ukkjNCx4lOi5txyzKjf6ReryeX4UR4yNeo5EMb/tit3kxOrqD2k+jhfppOPMFp3YbbiAyqzo
	yq4tjT7C8wLEisq9G2LFhbKGa6jM9OKdXVwVNNu4Tf8N3+pvFy1v3kgIfllNiwlxG9Q9aGFRMMoGB
	rdMdqA5uxYLapEc3w+IrirDgvS61hvug/1K0Nk4h3w+AfiKsOoJ0jMezfa4nr5CS2vRQKN8WAIpWC
	8eCsCcgj2JtGil/E/OdoVf4vKXx6aZv667zRkzW5L/gjO0X/dWtnbxj+r/m+GZ4ajlX5mPN9Z7Qnp
	NNLpMF14o9duDRLFuYVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7Z-0000000CuyD-2bFm;
	Wed, 16 Dec 2026 08:12:21 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7A-0000000CtxL-1h0p
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:59 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so11397965e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408715; x=1798013515; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4MVddnAUAOD2RcM98JX5zQGSOk/nkYDkKKAEQcCVRM=;
        b=Oj5Rg9eHucJ1PZsvFef7eqMuTWLUYfkUPfcSK1EgEpel4jR6HDZkYjgzh5E1y2jSar
         Fnou9PQNTA9wYkl1addNATb9i+p3lujjcg0BTQkiiHmB6VkV9cj49uvR7Hq3vcDL0Dxp
         9skavlebp57uyx8h7IJPAYVOkagBGqNsShzgSkXHWUTH87s99jbzMQPDRRHrQ/9HAH4O
         n1GcjHzW+42WEVrI6WYBkEBfauRQNgyO5y/fse4ML1CgC3LLL4KsAQkjlB1j1/j4aOyl
         J+K93DWHLuW7OT7rTsbEfAqzU6juzs3QqOZxAdb6niX6dwsBeij5WQgSzAnzxwbBnHrz
         3rYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408715; x=1798013515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c4MVddnAUAOD2RcM98JX5zQGSOk/nkYDkKKAEQcCVRM=;
        b=BzdQS2xB1J63cuDxucWaEVBLWuf008DeND6IlCz4WLjYVI0bG35NHTl2ObKWlqS/ru
         w13MvXO0pNIHZ+/SXtj9QNMSW/egVfnplVj4OC2ANgCRwzXSriLNfmtETUcVZaHkDLkQ
         qsLzS3uRtXSlL8lGV8MdAnVvpxs0XGMHrTtV6sXIWWQUeqSzRUjKCBrVX5AfzHZgFiX1
         pEVEV45t9fz74U5rvfoyVA7INRHP7WztnWjDlo+k21hw+0bx6WEuEMdN9S8G6XGbYVbm
         KXBA7rAg9ckSkwjlYaorVTNNvBLAJXBfunSTGNvdxC9kc6EiMJBM2sSiY6wRtMA/3m6c
         yOSA==
X-Forwarded-Encrypted: i=1; AL+hErGMKFx818TNkCIu/TUL+PoTDSMSdba+DQWHhMkKIomXCoNLDvEokhYavu4UGMKgDLIJdjE+h8U3YaSbzuttp94N@lists.infradead.org
X-Gm-Message-State: AB4q+uH9K6BIgwuvOZH75GyX0p8KH/O6M9d+6VEbqQbl87zMuDN8QMZl
	1KeyHgBGWiLeuaTMqFjHlYT4ya06VxgAmFIT5Pd8CRKOkQJ76Gj/xLUP
X-Gm-Gg: AZFdTZcXGHQcKV+Fu0UK0ZTaUJSxHjmPcJgd5Nlx+VLrgROqVafJgKVoiPfeAwXWPG6
	aTxt/M/cQkfWRkuP6ToMHg97GlfM/11uWSNP7xf++J21W0uz/a3Dj7BdkRdJp6eDoa/GLBIVQnw
	40JN16xpAoOFI0zCgP7dg1XQhLornobdUKXa6czCkwR9jPgB5YgAe7c489+2IvAXgpTyiEm4HTC
	5dkgz0DPcb4z3AoRqux/9aK3gPO0Aiw9OKUkPmzfuSiUUpmU9jWloiXhZs1OELrVgvFVkNonPBB
	/PGWc6ZQtr6yM3BH6CyS237gx7H5ID+NywtHSVbz+xuxPQG2VGYETTa9O6ZgSj5eG/lWyQcMJaW
	SX8+f+ZVJ7x6Op7GnbBB32xiX9qJrkHKITJTjKja6rYtC2hVvw1uMjNNDJgAz8LrnKMre6o83JW
	AK0rJrMLh3tIStgRvkPbTxW22JJWtsm0rUM/8D6WyBKESipe/rb8isLLtA+wAG6h8xDmFc5ToS7
	50tj7dmk0AqjGvW9tU+LQersq1HQJw1+MqZANcd4gEwP3gTo6LI6rzofKWjY3GbjLkZyAnmf8z+
	DCeGZCgSIVYMmHj28ju2mKHif3m3qlWEc7Dxog6Jbx53sgY8pn9Lnj+I2n7M8J+Lzi1Qls3Y1ty
	hTNZ2Aqtma/fbYsWPGRjI
X-Received: by 2002:a05:600c:524f:b0:4bd:95e5:da5b with SMTP id 5b1f17b1804b1-4bd95e5dcd4mr7885065e9.18.1797408714550;
        Wed, 16 Dec 2026 00:11:54 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:54 -0800 (PST)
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
Subject: [PATCH 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Wed, 16 Dec 2026 09:11:41 +0100
Message-Id: <20261216081143.2332759-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001156_469606_281D2C0F 
X-CRM114-Status: GOOD (  15.30  )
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

On RK3568 the NPU AXI master is 32-bit: physical addresses above 4 GiB
are truncated when the NPU fetches a buffer through the IOMMU, which
surfaces as DMA read errors and a wedged CNA on boards with more than
4 GiB of RAM. Constrain the shmem page allocation to GFP_DMA32 when
the SoC's dma_bits is 32.

Read dma_bits from the soc_data cached in the DRM device rather than
through the devm-allocated cores array: the latter is freed on unbind,
and create_bo can still run on an open fd at that point (the driver
uses drm_dev_unregister(), not drm_dev_unplug()), which would be a
use-after-free.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..5debe6755 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -6,7 +6,9 @@
 #include <drm/drm_timeout.h>
 #include <drm/rocket_accel.h>
 #include <linux/dma-mapping.h>
+#include <linux/fs.h>
 #include <linux/iommu.h>
+#include <linux/pagemap.h>
 
 #include "rocket_drv.h"
 #include "rocket_gem.h"
@@ -72,6 +74,27 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.  Use the
+	 * soc_data cached in the DRM device (refcounted, alive while any
+	 * fd is open) rather than the devm-allocated cores array, which is
+	 * freed on unbind.  Note that on kernels without ZONE_DMA32 the
+	 * GFP_DMA32 flag is dropped by the page allocator; arm64 always
+	 * provides ZONE_DMA32, so this is safe there.
+	 */
+	if (to_rocket_device(dev)->soc_data->dma_bits <= 32) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+
+		gfp_t mask = mapping_gfp_mask(mapping);
+
+		mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32;
+		mapping_set_gfp_mask(mapping, mask);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
-- 
2.39.5


