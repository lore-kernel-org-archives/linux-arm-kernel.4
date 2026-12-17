Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D56606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oM+EGF5L;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vGYi/3hE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ghqc8vE+TOk/rUrDqT8gjOmapee7IwfZ2cy5fqw9zPw=; b=oM+EGF5Lqm/9/ZXdwVomZ6uZFT
	xNzQGzC7MSvrSYt7a1Y0+oennNs8gxwuwfstZy5Y+/Zn6yW0Xg3X+ysL9cdsfjx5bBt1dsCzHv0Ca
	/Jtqog8a81dM98ENPEDaQtda+UVqLSdrH4zgNtpWczKFkwnMX//ZxjW5sjV0hDyfa0vJUZ9ODLbA7
	TMLTdgp7EmZcTs5VsKfkdf92bI19NMLsk+4pOFoeHpkekovnY05yYN1yzGa60yWSM+kaNEE1SMYhW
	d0AmtHi4ceutMVwsPXZg3gKuAOdRAv88+Of81RVB0E8x6MbEUcleHXfWuAQ4+3LgodQooGd/BPu/c
	Lgx5jfhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCTF-0000000H45M-1I7e;
	Thu, 17 Dec 2026 14:28:37 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCTC-0000000H44F-1s58
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:28:35 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8D1F6143D;
	Thu, 17 Dec 2026 06:28:28 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 032073F628;
	Thu, 17 Dec 2026 06:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797517711; bh=X6YapNmfbyzRoaO/inPcgkTEzLk8rOnPUsRl6LAKVLM=;
	h=From:Date:Subject:To:Cc:From;
	b=vGYi/3hEJ7mR4kS3Ou8Tm+oKKHauyAs2uA2TSUvLQ1P1vJp0ULQtVX4kkDrnDCOFj
	 +62fD6e147qaTBzydBlTAbaa1YLtw6M78DE7hMQHcIbloWoS7iXNBBDBj99Urmvxqb
	 MIDQFLmxnOXK+QU6ehn/DjXr5WpnnB8snV2br58g=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 14:28:22 +0000
Subject: [PATCH] coresight: trbe: Enable runtime PM before registering
 sinks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-coresight_fix_pm_runtime_regression-v1-1-f5a6347b5bf6@arm.com>
X-B4-Tracking: v=1; b=H4sIAIbxI2sC/x2NSwqEMBBEryK9nkAS0flcZRhCiJ3YC6N0dBCCd
 7d1+ah6VRUKMmGBT1OB8U+F5ixgHg2E0eeEigZhsNr2xpqnCjNjoTSuLtLulsnxllea0DEmSS5
 fdW1vfOvfWscXyNLCKOX75fs7jhN7LOVGdQAAAA==
X-Change-ID: 20261217-coresight_fix_pm_runtime_regression-5361a3a900f8
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Ulf Hansson <ulfh@kernel.org>, 
 Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797517709; l=1738;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=X6YapNmfbyzRoaO/inPcgkTEzLk8rOnPUsRl6LAKVLM=;
 b=B6ByW/6D3ZtVixk6PKSMIQNR7FCXq5o8pXUCHxAX8d3zrr6y+5HBacurhqYbT4UIaeE5FWgJU
 UVGIPcvR4xrBKvFlwtdmIGxYj+EApe2c0S8GyZ5TFh6sG9hzL3tTElb
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_062834_530391_189AD47E 
X-CRM114-Status: UNSURE (   9.60  )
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
registering the sinks so acquire its runtime PM reference.

The devm helper automatically disables runtime PM and marks the device
suspended on probe failure or driver removal.

Fixes: 8e3ac058be1b ("coresight: handle runtime PM resume failures")
Signed-off-by: Leo Yan <leo.yan@arm.com>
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


