Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE995606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J7icPGTB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlYHMUo4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZNek5US7rjk7po14wR0r7OmmNnVw3/wz6rksGAfq+5g=; b=J7icPGTB8h2szb
	Moe5THb12Ryn3uefgszXdi0kMfxH4Iu/3WZtJidM3dwshtQERqJscq3nb0AdAZZHGYtF+QZk4Rl85
	GqWUdRjiO2R7JyMMjG/e/CvX7hUselb7Lp7+hUC5rrQL1NAQ2Nt0zMYnny/D9gH90D1zULrbJs3BT
	b4bDlxijhiB+gRZ9fZqYKN2qfUZua4o2DIUQczDMAt8nDwNEmQYRIA7m+UFY+iC/qJAGOEjLVpHyb
	fhsCdcWBBWiXFgal2yMAZsqLqdEJF6MGHpyFD6V02GWaWyszyztH2/v4qV10N48zZhBC138sAgnuK
	uWQrXmyu6n03nzEkEeqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxBL-00000003rZ2-2BO8;
	Mon, 30 Nov 2026 08:56:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxAp-00000003rNG-1y79
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:55:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DB66437A1;
	Mon, 30 Nov 2026 08:55:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8560B1F0089C;
	Mon, 30 Nov 2026 08:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028947;
	bh=ZNek5US7rjk7po14wR0r7OmmNnVw3/wz6rksGAfq+5g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JlYHMUo4LDiONrFLxHotEvYTHWiW7eO5oeZHSp+e3K8q7hymefwauJ8xhwcaFodm+
	 aaIWa21swwT0gKbbLoPuWY88Qcp8ddJ8ycowuV019S/vMeX1pJ0/p9KrdSyjVwLVzj
	 xjOFIntsQj8tv4DEkjr/IB2eF9OXOYO3eapqVOVhbvxhHdwS1VBdJm+qKdXiayKsLE
	 DyrplC8RSS8WZIzK5pZztiJo/tivrW3/lTX3k0hNSDVjuX81kDCxn190/1GRodruhB
	 h4O7ihZccxrl5az0o3kDKW+wd6kApXn/DdJxMmN6Sou82FFbTqQLksNCK2XQdPtETA
	 JUVe6IOb2Ga5Q==
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
Date: Mon, 30 Nov 2026 09:54:40 +0100
Subject: [PATCH RFC v2 8/9] iommu/arm-smmu-v3: Add IRQ mapping
 -EPROBE_DEFER handling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-acpi-static-table-irq-probe-defer-v2-8-7e854fe7aecd@kernel.org>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
In-Reply-To: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Hanjun Guo <guohanjun@huawei.com>, 
 Sudeep Holla <sudeep.holla@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Leo Yan <leo.yan@arm.com>
Cc: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the advent of GICv5, IRQs mapping can fail if the interrupt
controller the wired SMMU interrupts are routed to has not probed
yet when the SMMU driver probes.

Handle -EPROBE_DEFER gracefully for IRQ mappings failures.

Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
---
Cc: Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>
---
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c | 43 +++++++++++++++++++----------
 1 file changed, 28 insertions(+), 15 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
index 6d4520c47308..602a31ea3bd1 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
@@ -5779,13 +5779,26 @@ static struct arm_smmu_device *arm_smmu_impl_probe(struct arm_smmu_device *smmu)
 	return ERR_PTR(ret);
 }
 
+static int arm_smmu_get_irq(struct platform_device *pdev, const char *name,
+			    int *irq_out)
+{
+	int irq = platform_get_irq_byname_optional(pdev, name);
+
+	if (irq == -EPROBE_DEFER)
+		return dev_err_probe(&pdev->dev, irq, "failed to get %s IRQ\n", name);
+	if (irq > 0)
+		*irq_out = irq;
+
+	return 0;
+}
+
 static int arm_smmu_device_probe(struct platform_device *pdev)
 {
-	int irq, ret;
 	struct resource *res;
 	resource_size_t ioaddr;
 	struct arm_smmu_device *smmu;
 	struct device *dev = &pdev->dev;
+	int ret;
 
 	smmu = devm_kzalloc(dev, sizeof(*smmu), GFP_KERNEL);
 	if (!smmu)
@@ -5833,22 +5846,22 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
 
 	/* Interrupt lines */
 
-	irq = platform_get_irq_byname_optional(pdev, "combined");
-	if (irq > 0)
-		smmu->combined_irq = irq;
-	else {
-		irq = platform_get_irq_byname_optional(pdev, "eventq");
-		if (irq > 0)
-			smmu->evtq.q.irq = irq;
+	ret = arm_smmu_get_irq(pdev, "combined", &smmu->combined_irq);
+	if (ret)
+		return ret;
 
-		irq = platform_get_irq_byname_optional(pdev, "priq");
-		if (irq > 0)
-			smmu->priq.q.irq = irq;
-
-		irq = platform_get_irq_byname_optional(pdev, "gerror");
-		if (irq > 0)
-			smmu->gerr_irq = irq;
+	if (!smmu->combined_irq) {
+		ret = arm_smmu_get_irq(pdev, "eventq", &smmu->evtq.q.irq);
+		if (ret)
+			return ret;
+		ret = arm_smmu_get_irq(pdev, "priq", &smmu->priq.q.irq);
+		if (ret)
+			return ret;
+		ret = arm_smmu_get_irq(pdev, "gerror", &smmu->gerr_irq);
+		if (ret)
+			return ret;
 	}
+
 	/* Probe the h/w */
 	ret = arm_smmu_device_hw_probe(smmu);
 	if (ret)

-- 
2.53.0


