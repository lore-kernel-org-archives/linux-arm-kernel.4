Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B55606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lI9JK7OZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqfGd0UM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0DR6u+MByDIWOuev9dLMgN4yAJ1nqrqSO1vSkbzN5kA=; b=lI9JK7OZkwHFhLxZy3d/83V9SN
	a1Ishd7WCFSBBHkqaKgVFfCb9flTmfBpPbZFVIFfXOq8kCVXPmRcNnbSBhpFrpqRslc+XoX5+kmi8
	FxWg7rHG8Vfz3FWDC55tzGACV+TE8aDb9Uw4EIQmoPvIwPGLCqO6iBqLPUj0mX3Kn8hG4o94mXqYA
	EO0PM3gfUKAjN4eipMTqP9r+TK7vG17dtDwxgCgU4bfXzdiP79s1Hq+GaIylQGsZVwFmdxdrnPcAF
	Sbu9B1quBd9x9RIwUgwo6n0yj/piKuFKsrpC5lZwjd5vjGr593sqmgdFzD5NvWWh5YFCK4XddcBwY
	njj3qInA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdljI-0000000DFCB-4820;
	Wed, 16 Dec 2026 09:55:24 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhq-0000000DDUx-1OmC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:59 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so15679265e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414833; x=1798019633; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0DR6u+MByDIWOuev9dLMgN4yAJ1nqrqSO1vSkbzN5kA=;
        b=gqfGd0UMQfjPxjDLRqxfxQFh35IIGmMB+9hj+c9nReG9RYHaXMJEN01+jiFUH/WlNj
         Uyda65xP6ik8XEdkF1i1jcu7zjxiUWrD9cbTg5EZAzqAmGMSSUpSjUGS6feDKLJxmLrU
         uRqrtrt9zGbirR6emQfyal8BPrf31VHGnsCIIL59nCAtsNF2ytKCzm4Twngoua9z4wLo
         XWlg45lDcPmerkcuBzZ17xZn7tkKS5vp6+JlNK8QrZtTpeGk2xnasoXtt3Pd2YjP5BHd
         WGHEybNJA0lMvBfrj7pEmSZDwjsrSu7bbXIJlHOeaPEnj8BaB0zktS+MgMcQO1cbKDwp
         PwrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414833; x=1798019633;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0DR6u+MByDIWOuev9dLMgN4yAJ1nqrqSO1vSkbzN5kA=;
        b=gzgecLIgHNAOQOVU9x7Icq1YAiDZOx9hYB+ds8fAyZr2TMSB5o/NLpFFrgIZ0i38nm
         T6TuEzMxCpxFQOdegne5wuiFk9QsPDQ6Z2UcSvYNoW5iwcqoHJtbIFQqnw3MxljHNrun
         UZGAaM083cCTLJhhDJQn2ih9hZBPpDXX7DiM2jK0X7I1bzSAMEscDu0z9frAtqZAMJeo
         LodpyStIM1FkkUcoo73N/LywFAhXej+Czhc3cv6QezxFxatbhhSEKNUpInt8i9GZRQyO
         g79ezczyv0w6wxmhOdtdh1kx8POBHoT7kkSjms+91RvD+Aq0ZlJuPM5RzUnZepyTSa29
         UmaQ==
X-Forwarded-Encrypted: i=1; AL+hErGzOjHlbR4f1SqXw3JmHkI5xdDmm1YqAmWD2r2RTXkejYqQQAXwjG54g18HIYit1phkN028QyGvmjlvB8nuELXZ@lists.infradead.org
X-Gm-Message-State: AB4q+uHu187wOEtXuMjA6nuL10kvQFvpJk1C+4gscGi116A8LMM+1ok/
	8nJyL7PDa2Jfx85oi9WRcA8witLbA2V8cRTGJss/N6js9o+jtvYHkzgo
X-Gm-Gg: AZFdTZf9Hra9V1qZFqi/ZeNHODjG4X1NBXJpdeSok6h6fJnCU7XkCnAB58GqQtFoVZH
	1vb7KC1JxLdwGrNC85mGmH9TcFmUyNTqyW2TZkz3qAJHhMXlxZo+XmgTYN1C28uxCr5RHrA4L30
	1lltdRp5C33TFGKykMXOognbWI5SrxSd8U6Fjc4c8MIChXlINRPcWEiuGM4vvmFb6kKcl7PKOwY
	bgbSY3YL7GNAwiqOPO0zcDx3h0h7viJt6FfbqgDAUMbsAhv/R0c1QbOwxXctMCByuRDS8ODH8KE
	tMHYI3JVFR4y8I60a45KdWntq8/aZODEbx1d4gH3HVwUw2myhLrJjqp3+zaoUiJEh0GdjUZ17Ze
	8JnuSbp4jU5fhj/PsbjmOa5lFfZ73RodDAFcVhGkqUe67bCt96vnWsxVkgcaCbjLoKvUpMEMdDp
	l0D+SS/9ceH4mBVj+O/WybzWHNO09s+NyFlUqKLtxs1qJQ/BE/vkobhqycSvjwBDCbt1pDravan
	fdFW+ogMrgNyajU27XRMGXz4lkxShRaOf4cuOIU7YxVH51A5vZ26gGJdT5t8KJ1F9OFVo/orPZ1
	+l5FaCNxUNWLdE5z5StOMSe0oZlFiB9t7+3vHSK38yml/ieizHCsZ02wTd/CtO6uHaNl79bNiNQ
	Y2myLO6TTHbciPoVp3MIW
X-Received: by 2002:a05:600d:8402:b0:4bd:9417:dc50 with SMTP id 5b1f17b1804b1-4bd9417dd9amr19977255e9.15.1797414832655;
        Wed, 16 Dec 2026 01:53:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:52 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Date: Wed, 16 Dec 2026 10:53:43 +0100
Message-Id: <20261216095343.2504526-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015356_341895_49BC308B 
X-CRM114-Status: GOOD (  19.79  )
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

On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
bus, so the page tables themselves must live below 4 GiB; with the
generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
The PTEs can still carry a 40-bit PA (per Simon Xue), so only the table
allocation and the DMA mask need constraining.

Select the ops through the match table instead of overriding them in
probe: the RK3576 and RK3588 DT nodes list "rockchip,rk3568-iommu" as a
fallback compatible, so an of_device_is_compatible() check in probe
would downgrade those SoCs to the RK3568 ops as well. List
"rockchip,rk3576-iommu" and "rockchip,rk3588-iommu" explicitly (plain
v2 ops) ahead of "rockchip,rk3568-iommu" (RK3568 variant: GFP_DMA32 and
a 32-bit DMA mask); of_match_device() picks the first table entry
matching any compatible, so each SoC gets the right ops. Matching on
the IOMMU node's own compatible also covers RK3566 boards, which share
the rk356x device tree nodes.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..020efe642 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1214,6 +1214,9 @@ static const struct iommu_ops rk_iommu_ops = {
 	}
 };
 
+static struct rk_iommu_ops iommu_data_ops_v2;
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568;
+
 static int rk_iommu_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -1233,6 +1236,7 @@ static int rk_iommu_probe(struct platform_device *pdev)
 	iommu->num_mmu = 0;
 
 	iommu->rk_ops = of_device_get_match_data(dev);
+
 	if (!iommu->rk_ops)
 		return -ENOENT;
 
@@ -1370,13 +1374,39 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
+ * bus, so the page tables must live below 4 GiB (GFP_DMA32) and the DMA
+ * mask is kept at 32 bits for the same reason.  The PTEs themselves can
+ * still carry a 40-bit PA (see rk_mk_pte_v2).
+ */
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
+	.pt_address = &rk_dte_pt_address_v2,
+	.mk_dtentries = &rk_mk_dte_v2,
+	.mk_ptentries = &rk_mk_pte_v2,
+	.dma_bit_mask = DMA_BIT_MASK(32),
+	.gfp_flags = GFP_DMA32,
+};
+
 static const struct of_device_id rk_iommu_dt_ids[] = {
 	{	.compatible = "rockchip,iommu",
 		.data = &iommu_data_ops_v1,
 	},
-	{	.compatible = "rockchip,rk3568-iommu",
+	/*
+	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
+	 * compatible, and of_match_device() picks the first table entry
+	 * matching any compatible, so list them explicitly to keep them on
+	 * the plain v2 ops.
+	 */
+	{	.compatible = "rockchip,rk3576-iommu",
 		.data = &iommu_data_ops_v2,
 	},
+	{	.compatible = "rockchip,rk3588-iommu",
+		.data = &iommu_data_ops_v2,
+	},
+	{	.compatible = "rockchip,rk3568-iommu",
+		.data = &iommu_data_ops_v2_rk3568,
+	},
 	{ /* sentinel */ }
 };
 
-- 
2.39.5


