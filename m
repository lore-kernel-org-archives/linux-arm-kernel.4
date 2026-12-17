Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818BE606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 17:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kx7nyMqv;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IEVQD4X9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dDZCqcc8xgJiUGsuT/PhU8y4jp6OTGPezxJ+GC4JgIg=; b=kx7nyMqvWV9z45UCVmBPSUdliS
	bIxf+tT78M6RKgS/Lj0TlYw1dQ3MYDRoYKEQqs7U7BHlldQmK9S3AKgWQKiamPtA8XKB1N3e32W6E
	4ilOAdE5fRqSfN07f1nJI9TnfxoQC+Tws75OuSBLlALbQZOKLMKvylzakUzFhCOmHcQ16vc278X0k
	DaGo1WT45g1Q0ufHuh/4VjgDcnll0Ku7ONm+bgW6nkNn80QvqfkM1kPw4SnOeMd9T9kXydls9Sauq
	YpYyDf1G6FO0RErfI3aNrK48UMbgtzFiJKKUF3PPk29lokklhi3imwvD64UhqAsQHR07DOxeQjJ7e
	IWQsQAGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFcC-0000000Haeh-23zr;
	Thu, 17 Dec 2026 17:50:04 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFcA-0000000Hae3-1H6Y
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 17:50:03 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C3248143D;
	Thu, 17 Dec 2026 09:49:58 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0B37A3F628;
	Thu, 17 Dec 2026 09:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797529801; bh=kmTiZMNs38WVfqwaO80pZ4WABMPlWDx8F0tQsXKIdqU=;
	h=From:Date:Subject:To:Cc:From;
	b=IEVQD4X9TiHnEZ4qtREVmNHL7/4oi1P4MwQBhwMaQhB52/Gn9l74FV7a1sp0QzTMD
	 9oVi+AkfhfOhffGEZfkTwFRSiFlLf1X3WovSkkfVDZip2Acxi94SxLDVH4zElC7hlj
	 rXgwg2RGz4yqmj1M0bozpg5lvvHD+oBzcFN0tqyA=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 17:49:53 +0000
Subject: [PATCH v2] coresight: trbe: Enable runtime PM before registering
 sinks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-coresight_fix_pm_runtime_regression-v2-1-6369dab60f2d@arm.com>
X-B4-Tracking: v=1; b=H4sIAMAgJGsC/5WNSw6CMBCGr0JmbQ0tUtSV9zCkKTiFWZSSKRIN6
 d0t3MDl9z83iMiEEe7FBowrRQpTBnUqoB/tNKCgV2ZQpdJSyUb0gTHSMC7G0cfM3vB7WsijYRy
 ys/dFXWlpK3srS3eFvDQz5vDx8mwzjxSXwN/jdJW7+t/+KoUUrra6ujRd3Tn9sOzPffDQppR+0
 ROYA9QAAAA=
X-Change-ID: 20261217-coresight_fix_pm_runtime_regression-5361a3a900f8
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Ulf Hansson <ulfh@kernel.org>, 
 Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797529799; l=1959;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=kmTiZMNs38WVfqwaO80pZ4WABMPlWDx8F0tQsXKIdqU=;
 b=JVmylX4Dsm1pkriKoy/Gi2tzUJWILyqtVfMWSfwEl91/pJfQCTxnvuj/pFv+ebesELiCQo0Mx
 bnxRmGCbMz/DzLE2fT4/N/iorVvXft4f7/hV1+v5GjuHkNAPvyEJfy5
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_095002_457897_E49B736A 
X-CRM114-Status: UNSURE (   9.79  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The TRBE driver registers with runtime PM disabled. When builds a trace
path, coresight_get_ref() calls pm_runtime_resume_and_get() on that
device. The call can return error, causing path setup to fail.

Mark the TRBE platform device active and enable runtime PM before
registering the sinks to acquire its runtime PM reference.

The devm helper automatically disables runtime PM and marks the device
suspended on probe failure or driver removal.

Fixes: 8e3ac058be1b ("coresight: handle runtime PM resume failures")
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
Changes in v2:
- s/so acquire/to acquire/ (James).
- Link to v1: https://lore.kernel.org/r/20261217-coresight_fix_pm_runtime_regression-v1-1-f5a6347b5bf6@arm.com
---
 drivers/hwtracing/coresight/coresight-trbe.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index eca8e13a97447b46a4b383049aacb3fa7ad3c329..46ff526181c9f96e02c73b6771988029aaa9f9e1 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -18,6 +18,7 @@
 #include <asm/barrier.h>
 #include <asm/cpufeature.h>
 #include <linux/kvm_host.h>
+#include <linux/pm_runtime.h>
 #include <linux/vmalloc.h>
 
 #include "coresight-self-hosted-trace.h"
@@ -1593,6 +1594,12 @@ static int arm_trbe_device_probe(struct platform_device *pdev)
 
 	dev_set_drvdata(dev, drvdata);
 	drvdata->pdev = pdev;
+
+	/* Enable runtime PM as required by coresight_get_ref() */
+	ret = devm_pm_runtime_set_active_enabled(dev);
+	if (ret)
+		return ret;
+
 	ret = arm_trbe_probe_irq(pdev, drvdata);
 	if (ret)
 		return ret;

---
base-commit: c6ce787f576b493595a65dfd80e74955fbb0d118
change-id: 20261217-coresight_fix_pm_runtime_regression-5361a3a900f8

Best regards,
-- 
Leo Yan <leo.yan@arm.com>


