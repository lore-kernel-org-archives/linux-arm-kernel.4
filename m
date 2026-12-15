Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527DB606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2zJW79zr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vi2mAp8K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=urnfSyTQS6d3NPq6z9MAgRlfvpHqh2qxGmwa8edS3xo=; b=2zJW79zrWZkvQg
	v/8PpiRPnNXL5yJY3/G/Yc1OwYdanC1efbox8Vk/nauq0ZcqARXeBf8SJcG9Dwa4RGS1otYEbgemd
	xebn5tktgkpVZoGdEYlnWPeWRM0vKcfgQyZPeRDvUVxYfNoDZ+bOW7iFVBKEmivWcLBmyUqgV7nTS
	5UpJppVyZvPdt1eoZReeDDepRcrm3fIg9OM7V+Cj08/HzKWhFZl5D4MKMIT6dEpty6qGA0Pig/AOP
	ZYwRrsgofhIG7S1mu7fVoxl8lCtPEAApV8yq/jDI45znSlDiqcKk21a0MUad6sJ3+hjLbFXus5Djg
	av0TQ/Li6s8DZrortaHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0s-0000000ADCd-0jF0;
	Tue, 15 Dec 2026 10:44:06 +0000
Received: from mail-wr1-f50.google.com ([209.85.221.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0X-0000000ACa2-3JlX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:49 +0000
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso369483f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331423; x=1797936223; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=urnfSyTQS6d3NPq6z9MAgRlfvpHqh2qxGmwa8edS3xo=;
        b=Vi2mAp8KZ6F2joXul6tz2SJ+o7PTacLoHXdFImXAR92f7DMkP6nkjEV3FphrXzWycR
         giV1k2uY35xzMlXNFYYLKgbf/092AU282d44OExTgefQPw6LTV+0Mka7+PJvgRrAgs5q
         ZzhjNBJ/b4YaVDynZ2Dt/pQFK5vtNLZN/z4Ag396ACevrZPMmJXTzjZf0sF82/lQEC1k
         7+zhRKiG0Qt7tj6hR0c1xhJmuLCiSGmYCccqaSNvZ8XBjjPBoA5z+TZCWGPzamLnR6WB
         OewA/LQr1uS3cpmfW9TMakfVpqA/yDG3Te+CPkrDzNPqY6ympfigj8ocBkvvdZQHIhK5
         B01w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331423; x=1797936223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=urnfSyTQS6d3NPq6z9MAgRlfvpHqh2qxGmwa8edS3xo=;
        b=BbHhRV+sQieAAqcrH81YjY15gDWfLJ7FVgU4vfMEjXgJqc2sFK9yd2kYUuA75vjR8R
         ojh5MKmBuAuHdNztftO5K9AUxsBd+InX8frWujAYL1wP1wkL/63Ke71bI3mMAhv2w6rt
         vROiHEHcB+CJMJ6f1OGpHpTIwCTQMFDVDP0xb1LjMtjfmlC6ZffvbLfuIUUKomnQrvw0
         H4Lhlji9YAguuJbEyLVyOOj8R8Gjuy8pYAJKFaq4EjS+qjlIx/RmGVM9UI5XHN+UCK/3
         RS2L5SGvnJ5qKYBu7C+Ta5cwzrWxuZUY0Nj0aMZZ5usOkLJXGXW88WV91yOGlIqdOmdL
         A1PA==
X-Forwarded-Encrypted: i=1; AL+hErEi9ncaAiTWSACCztQK+PgQnLJ70inI7kE5bHly7U4z00aW+MRGS6PTKSbif8n4OQMGyz54X1kBS8VGkQFTaA3v@lists.infradead.org
X-Gm-Message-State: AB4q+uGqSSaEa2FtAuokQSrKCUoXO3jEGc6TyfLRp76c2H7p8xx7KNqC
	1CdO8AN8Nr/116GQvMpgAOlm0WNPG5Ux0Ltuloe0wXdE0KeZVxRV+1sN
X-Gm-Gg: AZFdTZc4zqK7KxUoTxqtaZmdK6/JM5YR3uZWIPTd8WS0PndubtemIY0mBXQPVgQmfO7
	8FOE82fSOTGFPAi0skr0a5/T4Zu0KGw3lVj01OP8LAX8kUG2V6k8jcsmSGEOQ7x4lXdXdj4y5ob
	v+pLUPBJsRCmAzBG/aBZtgrwgqJnuIJaf+8dnWw4QolIzWuvPJscwirCfZPbTOtst/sRp/8GopY
	JPk+MwtiYVdQP0IAFWX+u6knDyXZyU2gQPYZKYB/4OUecTagF5RMkMFqcVvQiMGAoMYnm7uu3lZ
	NPR0fkmkgWlg8CgK7nNMwnNgVUnF2glMgWDayKNdaXt6d/mkaLRbij1k0sKqYSXI6N0JyBB4olQ
	kYlwXozAGz+A1HwCDcPfNcsj82v/ry9ZV3IwhETkgNM24wWij7oDnLUMFz7RE8/awe17Vh492dK
	+6cArKh8Sw9xjlGsro+a0MFYQ3EKP0M7q3/TmXAzOlFeI/BSA1UoAfsI4zLPryK5Yc66M5R86jM
	ZEKyZ8VEZDRaiW3GsqEpHHwUH9IW9TNmSJfp7jGF1WvwihuokvOj1faWd6UMIgRmBwHJQzC+eJK
	O8OhUpS0ErHg0RMCiVprKdyg+thmknI0ZTjuCawbsGL7JJup4uI+/eW/9WYF1Z5o4XWWgCDyXGo
	=
X-Received: by 2002:a05:6000:2c13:b0:4b7:7db4:2cd8 with SMTP id ffacd0b85a97d-4e5587fc6cbmr16360826f8f.35.1797331423520;
        Tue, 15 Dec 2026 02:43:43 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:43 -0800 (PST)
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
Subject: [PATCH 13/15] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Tue, 15 Dec 2026 11:43:30 +0100
Message-Id: <20261215104332.1959585-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024346_373621_29216D1A 
X-CRM114-Status: GOOD (  13.25  )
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

From: Midgy BALON <midgy971@gmail.com>

On RK3568 the NPU AXI master is 32-bit: physical addresses above 4 GiB
are truncated when the NPU fetches a buffer through the IOMMU, which
surfaces as DMA read errors and a wedged CNA on boards with more than
4 GiB of RAM. Constrain the shmem page allocation to GFP_DMA32 when
the SoC's dma_bits is 32.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..3a81ebf09 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -6,6 +6,8 @@
 #include <drm/drm_timeout.h>
 #include <drm/rocket_accel.h>
 #include <linux/dma-mapping.h>
+#include <linux/fs.h>
+#include <linux/pagemap.h>
 #include <linux/iommu.h>
 
 #include "rocket_drv.h"
@@ -72,6 +74,21 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.
+	 */
+	if (to_rocket_device(dev)->cores[0].soc_data->dma_bits <= 32) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+
+		mapping_set_gfp_mask(mapping,
+			(mapping_gfp_mask(mapping) &
+			 ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
-- 
2.39.5


