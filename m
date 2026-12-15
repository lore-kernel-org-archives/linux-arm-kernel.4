Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203FD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FRL1x0tt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iho7SIDI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VQDd4jdSzkblMcyuHYMzhd00S2byRVn1+ktUjOx9XFE=; b=FRL1x0ttElKE38
	Dhd86G9e08+pPBVWRY8Y9ZlDPtpSTe/89+apHu6yQalK1+d+ilD0JHiQccqtMrV/VkAtdvlxhQk/I
	0uFGdyCWr+PgJqruOEXrLXAvJYwl+9/KuJUElQRtmRC2ruAm6OphPo5dr7qPzBPI0juHHddi/JoKV
	3rcdf4QFSAuOi9OMLAtVmcs1hvIeC0NVg9QHgMmi9xhs7rYExgf7s/3uVV6+iRGjtFL8B4wv6d1jG
	10pxnuHszvXYqwdYv+gWYNLmnaUIMCXQR863a/bWZ4XppN7RLiq9dL2ECOknJ2BJCsNJoA+rujIt1
	uh4H1zCgg8pF7ahFFFhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0v-0000000ADKX-2LYk;
	Tue, 15 Dec 2026 10:44:09 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0Y-0000000ACaH-2GJM
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:52 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so383909f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331424; x=1797936224; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VQDd4jdSzkblMcyuHYMzhd00S2byRVn1+ktUjOx9XFE=;
        b=Iho7SIDI3vQhqTKxywU2VDYb/NNYSVkUPgYZ+RuveWZEhUVgJM/psD6tLvjXXqe9Y5
         9fYfwllOZGNgevJmjUgAwgqAwywgx+gijZQV/4tFoYahtXmAAl3ZFK0FiMeHI0u41ka+
         PlOLqmsj9ZARlKKVEZIMTMW7d08bxgLalhqeod2b103VGPbXIvQdQvHdcQLLDKOkgE4m
         0h2vbkqq+x7HzMoYvuRbYghgSrBnm5jOJGsPgwlRDUI+Qygs5rqyvkzQZuNnj0URDL1d
         pK3BKcMx4ubqcucY7nHFOIDMX6cUZFFQ4ClKku5ASkUXN3xlW/1wf5JvKDSglrkpr2Ya
         uZTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331424; x=1797936224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VQDd4jdSzkblMcyuHYMzhd00S2byRVn1+ktUjOx9XFE=;
        b=i2n4QBiO+2sEDYID1uJttmT3xuDLkdVpWLt0omu3u96GxVgDPomHc29IFgirIIPHgG
         r1v+8FOjFkLsvpJV2ECao7nHc2Wsm/TOCXtq1VHv0VpsWqrN00DiwOdaaouhLmpbKiAA
         2CC8Ys5cxzxlTdKBVW3nl4+N47QFyUYigX+WcNFCTTisH2jszUSY3CHwHSV3GmsIe8C6
         XUh7jsd1g1kDLVQ6Tu2OPweB33AkZLl/cts/r7thOOI0Y4gFOFdaUcgE2hKU9BopDOkb
         dBRQu52lcXSCBMGzK939/TMnkP0GtjkiRFmAexH7YULrUI1tDopb2BUgzTBBazXKS1MM
         8zrA==
X-Forwarded-Encrypted: i=1; AL+hErG78XSg+/X8uOOrukJM2hizB76eGSgKbI4tZChPpeKv4a6eF7AOgwOOvYb1v4Ur28d51HGwLCu6B/ClpNW2ClAK@lists.infradead.org
X-Gm-Message-State: AB4q+uGUZWWF7JC9N6tMJ175HgfeVM0ySybJEYsVoE3CwKEwcEMQlLmY
	jxL3vEJkmHCf7sAb1P/f57LdRzCDA5Cmgp6GRtbO0H/A/9v9KuI2cApj
X-Gm-Gg: AZFdTZfoO2YAmpkB/W9iGOivRMM+7AGfK1PCUSLUMnKCq/wHZiBY+Zh99ySuV/f9lum
	FMQdvzwdQaUJBqEyzbHNno1vldv+lRBkndoK069ouKFa40lOmQ9RsmAuz7fkWkkQidCn6b9au+6
	24lOm2ZHKcw0b4M1S+wjbO/l5RtvsLRYeaLv7X/arhV/nelq2kXemL1zU8qChtHwuw7GPwnXpuV
	yjIxlezpmunAgEGAcfygnyqJDM6OIGmbOThr6JFhslQC+63gvE2zsWMq/ZcHJnTw61h/iOSgpCm
	VstxTmPgyAn20R6YqYLdhmXisdXA+ZDCe1Y4aCkQ3WHdHVtmBD9Uf44AuSREMhb82zaKOmRD+VI
	kY6scrRKE2TRportzr/c1JeqSGiO8mPqt0qV/2Ivz8NKgeI8EE18aSd5OwNhCPkEsYHOzF5hxCP
	Rys7/FZGo+nB1c7TB4/FQbYiJHRYF2cLWubkDuixcG3/zHHodrZ93El7pfhQC27zZIw87oPPeI4
	CwPfUYBasHAtzobsvdh12BHyIc0Yw5EOa184yI/aKlLV9IF03e8lQVWi2+Ewey/LG1WPmi0k+Ot
	AGWAf/xSF6UhFs2WmgnuS4amGYinVXk/egJvcedrwv0BKgNY4dX8SsBYDR0I2s4AABZkffTmgEo
	=
X-Received: by 2002:a05:6000:490d:b0:48e:870:7791 with SMTP id ffacd0b85a97d-4e55a212aadmr17942163f8f.26.1797331424413;
        Tue, 15 Dec 2026 02:43:44 -0800 (PST)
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
Subject: [PATCH 14/15] iommu: rockchip: Use a 32-bit DMA mask for RK3568 v2 IOMMUs
Date: Tue, 15 Dec 2026 11:43:31 +0100
Message-Id: <20261215104332.1959585-15-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024346_619865_B4C4775F 
X-CRM114-Status: GOOD (  15.33  )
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

The RK3568 MMU page walkers are 32-bit AXI masters. With the generic
v2 ops (40-bit DMA mask, no GFP_DMA32) the page table is allocated
above 4 GiB on boards with more than 4 GiB of RAM and the walker cannot
fetch the DTE, so the first translation faults (BUS_ERROR). Select
32-bit ops on RK3568 machines; RK3576/RK3588 keep the 40-bit v2 ops.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..c967d4b64 100644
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
@@ -1233,6 +1236,13 @@ static int rk_iommu_probe(struct platform_device *pdev)
 	iommu->num_mmu = 0;
 
 	iommu->rk_ops = of_device_get_match_data(dev);
+
+	/* The RK3568's MMU page walkers are 32-bit; keep their page tables
+	 * below 4 GiB so the walker can fetch the DTE on >4 GiB boards. */
+	if (iommu->rk_ops == &iommu_data_ops_v2 &&
+	    of_machine_is_compatible("rockchip,rk3568"))
+		iommu->rk_ops = &iommu_data_ops_v2_rk3568;
+
 	if (!iommu->rk_ops)
 		return -ENOENT;
 
@@ -1370,6 +1380,21 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 variant: the MMU page walkers are 32-bit AXI masters, so the
+ * page table itself must live below 4 GiB.  On boards with more than
+ * 4 GiB of RAM the generic v2 ops allocate the DTE above 4 GiB and the
+ * walker cannot fetch it, so the first translation faults (BUS_ERROR at
+ * the faulting IOVA).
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
-- 
2.39.5


