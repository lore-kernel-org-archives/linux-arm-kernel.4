Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF690606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G4xGKZ4D;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ybh/rzu3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OHD3vQbzeDoRuv25P1sUA4S5Qa0HMFXXtLcClTfytJM=; b=G4xGKZ4DLiaIQS
	CsWxh/KejYzW8RtMdtyQywFfdur9t3ZovwE3u+RaoIftortucAtzm0EIGy89cMyZ1kuEe6AvFH5UA
	iglrEHOG7v3GiIkxzBJBAPvXYEeCYrIuBE8V/A1xDi9FeZveDJdMHoEoRWxu/bn+6ePn2D9kE7U6o
	oyk99FfrdOqMIP5FOPxOMXUu2Tw+zRnlE3t2So294ZIJlK8EegNuQecIEg1XqGC36hMbqOu9iL3AJ
	WcrDbMf4CmnVrSzsbktEt8P4vm9WL/Hv8KVs2eFmYoXfi4VnkPffi7v3zhA/TU5Mn5YLeM+CZb4Kl
	wgRz3Hi++patBem7LU2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk82-0000000CvYS-0kKk;
	Wed, 16 Dec 2026 08:12:50 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7B-0000000CtyO-22cq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:59 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso14763045e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408716; x=1798013516; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHD3vQbzeDoRuv25P1sUA4S5Qa0HMFXXtLcClTfytJM=;
        b=Ybh/rzu3qp3ZEywv0aD/YiKvFwKV3C5du1vIh4X0ZADxDYED96Tt+F3q07/BiLPIRu
         97cq7BaBWOdpqmDgM2LYiWztkVtLX+GrZBoEIEiFZoHgVOa4xn8mRL7MbYcR1zI/bfK5
         uP5USoUbsYbEPTM0Tq+1m6yJdetRc5p91OIxIFTIfp4spqMECpovGoYw2uObCfasmSBI
         RT4nYGJgB+gk7rxjY77g1qlknIXaSaHGoCALow7GuhTBtbQ+qAVxG9y/D7D2bMJP0vOw
         QqHZfRUsKGIBBaZetahQli/P05qjLywR6KYKZYhaD0TMAqn5chmWjJB12QNq1Qi2ktyH
         kN8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408716; x=1798013516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OHD3vQbzeDoRuv25P1sUA4S5Qa0HMFXXtLcClTfytJM=;
        b=RxZnXgX6zWshBN610YMTE/jt4/0q9jYTzRrLzMtrTmrO8oFBPcHAZXGZV9Lrd16ao6
         y/DzVI6dxU1deMSk0SFOJvnhS2MVaXq0v/Cj4P8I2xF22dM7QqzsjkHGbmgpJ4yfC36n
         +7JUp97hAtUUsc5femISCc/SxyytNDt0aaV5P2HyVReyuRFQ0DdDnZ+EZrlxkgH8ZqOc
         7nAlMnqLzNJ/hIh/jtVDotE6iIeX0jmB8JyndF3ahn4wWjgP/N3mBFMlSvG6gYQO/bY3
         Z2diEHSAZglBDo/ClD0UP/S0mGwJG9r2O8PPlwk1e8MNz0/8TmZDJQk6oZDP4jfdNpGG
         OWPw==
X-Forwarded-Encrypted: i=1; AL+hErH7qSuLrcifhNkdVXvix8PoDr9kQOjkfHGUh5IhHf3pY7wDv1TZenaJgQRS4J1xDMhDcA9/r8KboB8v//Ssm6nD@lists.infradead.org
X-Gm-Message-State: AB4q+uF1mQsp/yXWzxeSdeXUFWDDu6Equw9ZqDyG3LjlNKXp6RGjOFhq
	EByrWGL5A8r9SHL6yoUHG188/xbG3+EfZ7sqsjdDozsExyBL47Zp07WE
X-Gm-Gg: AZFdTZeiRrxY5teAIp/JTqFlfovfpFPBKmqYQZrFLyY8Sh59P8gRZx5EsdReHJ2mMu7
	b4/k1VqZRFNGWOcOfDTVjBbYys5YQ4rGnzwDxZy4Rn6D0NukXjmItMVENYUz9qzunvCl4fDfkds
	JBnlBthYF2L+iFyAsvJVyyVsaKQdaP5N678dO+sTm4JUPem3qZFxJ13sBR+kekfNK1mcR3bxvUe
	L1e+cNH9Vm8ydH81Ehp/G7BfMC9HQQdspf3PW/Y0JR7ndhr7tIDfflQGdIuCZh4OanD7GQNYWyc
	biHTpHd/mXox3ryq28VtzkWtcqx89jaKd4vv61U7MsEmxJY9MO56WVObH56pwXumKnqrumATmCh
	WEQ4TdPo0+htKV+wqXxUft91KI+3bSVTDwTtVtpQmg/8OcaS85kAkqnJOGcDsJBpA4jVjRQKq+r
	ApaUxRDU+4JRjRQdHlDs+AAYlHhFku7u8579QN1GYmXYhHUsigUM5JbHKbIw2lBID1aMjYqqjOV
	5g8aoftE71n4atT5WmQgfMVH4lOqptGr7UrKzdtodGBx/Lmu3DtU9xxHxAZQ5+xYomsnHQjQsI2
	gLbqWdIwAIH5Y6GA1sorbrXPeT2nWB9YPKEi9zrMvcY/R1hn24V1G8EJiTKnr6yxvEuZHdyL7GL
	nxVSU7XY3q86qWxvH4fog
X-Received: by 2002:a05:600c:8b08:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bd92d1b9b3mr34950115e9.18.1797408715845;
        Wed, 16 Dec 2026 00:11:55 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:55 -0800 (PST)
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
Subject: [PATCH 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Date: Wed, 16 Dec 2026 09:11:43 +0100
Message-Id: <20261216081143.2332759-15-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001157_570106_5CC83717 
X-CRM114-Status: GOOD (  16.88  )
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

On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
bus, so the page tables themselves must live below 4 GiB; with the
generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
The DTE address field is 32-bit but the PTEs can still carry a 40-bit
PA (per Simon Xue), so only the table allocation needs constraining:
keep the 40-bit DMA mask and add GFP_DMA32 to the table allocations
for IOMMUs whose DT node uses "rockchip,rk3568-iommu".  RK3576/RK3588
keep the plain v2 ops.

Matching on the IOMMU node's own compatible instead of the machine
compatible also covers RK3566 boards, which share the rk356x device
tree nodes.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..67a65dc5b 100644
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
@@ -1233,6 +1236,16 @@ static int rk_iommu_probe(struct platform_device *pdev)
 	iommu->num_mmu = 0;
 
 	iommu->rk_ops = of_device_get_match_data(dev);
+
+	/*
+	 * RK3568: keep the page tables below 4 GiB for the 32-bit walker.
+	 * Match on the IOMMU node's own compatible (not the machine) so
+	 * RK3566 boards, which share the rk356x DT nodes, are covered too.
+	 */
+	if (iommu->rk_ops == &iommu_data_ops_v2 &&
+	    of_device_is_compatible(dev->of_node, "rockchip,rk3568-iommu"))
+		iommu->rk_ops = &iommu_data_ops_v2_rk3568;
+
 	if (!iommu->rk_ops)
 		return -ENOENT;
 
@@ -1370,6 +1383,19 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
+ * bus, so the page tables must live below 4 GiB (GFP_DMA32).  The PTEs
+ * can still carry a 40-bit PA, so the DMA mask stays at 40 bits.
+ */
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
+	.pt_address = &rk_dte_pt_address_v2,
+	.mk_dtentries = &rk_mk_dte_v2,
+	.mk_ptentries = &rk_mk_pte_v2,
+	.dma_bit_mask = DMA_BIT_MASK(40),
+	.gfp_flags = GFP_DMA32,
+};
+
 static const struct of_device_id rk_iommu_dt_ids[] = {
 	{	.compatible = "rockchip,iommu",
 		.data = &iommu_data_ops_v1,
-- 
2.39.5


