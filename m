Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B59606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RLgsKsg9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EbLHUQl7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=; b=RLgsKsg9Z4qMQO
	DiDlZUaJ5LxcfvwMZl0q9WiRSLbPUOASGtWjr9QvKLH5J6bhW+vIvjlr+iRiC7W+83oa7QJJtvYjB
	y6T80S0ibmzfxIOP0PWZI0MQOT/MbZ63+ymIdzND7QZ/gWcUPGa4AcV4ZFd/kemq/2ZT1hmZV01aw
	tHADfgZPif+AxqT8cjalXHLpvGv+v5HfHA5I0/b2eVvtxYCwU3xNLUVGfUEd1oGMsTpO7ni5AFILy
	juJJ93OVn/uZ7MHwUKyfMylc/4tVubrnHne1vIyQbMI6xHHlopQI8KIqHDd5nUQyRNiKLEjKuSkXo
	gCyu81hkp1N9j6mBVokw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4M-0000000Ado2-20wk;
	Tue, 22 Dec 2026 12:34:18 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz3x-0000000AdKs-3fiW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:33:55 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4ef23c94113so763891f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942832; x=1798547632; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=EbLHUQl7Gp30E7fxhaZFc5F/2zG9DWjZN24KJYqjSqi+Wpj2tbGC9PrhtBiqVXPjLa
         6Qyxh3lirfv8ncHXxgYuRq289wjJtvwFtjzZNJvH/uKLyZS7sMy+qRE/ncr5PoFkRiMG
         gUyzu9750njG/oJfT8IKbzMVJ/h2GNxebTchRn4crzjf+pZOLuRSL5dBgXv/tEjBYABH
         EMZIDU5FmHQmYw7Skt7CK4eA4YcW8tDOaQ2eSwHeKwEDiPB7JqNkeBctMPBCHsRR+KUu
         evkMo7h73uxyMW7olXh/LaUYc2Lzx9o928Thi2kYO3hHiBZPmI4YIRU5+hKKNhKspQA3
         snQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942832; x=1798547632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=PTZthyWJrR4Nc/egHqQzPeWpJjHa2Y4mjyHfh4lhcrlzU978cV+1nt4HbTfqtzEGkX
         h3/Fk6g2ebhfv6gtOIt9TsB3uyVB1kcc8/36awPpZhZ+Qh1xPbq8W1R2g8qU0RXj2rr+
         WvzIAcNVur7p0ufrDdck57od5zVLt6FIFVQzHAcFu4uUvO5NYdCUoW/PnCHZlBxFe16S
         JkvD5lknEc8xKxVItYmXDGMHk3UALEAlfRRPc13Pu+PzWGb1fVBOfWJg2AfvwUVhYr8O
         vx98Mw//d9WS9S0slUKP2LCgtuBbHqsfEVLwHrTkBS/CXn7ff8YhdbcItH73Ld308oZM
         R4Zw==
X-Forwarded-Encrypted: i=1; AL+hErGDUCnYnkoCrEdcGzxHuus4gWw+DuqH4fAFp4MGormH1JaIJ5DqwxbN8ybBn2svvOHhBNJdBz2oBeX44JgJqzyb@lists.infradead.org
X-Gm-Message-State: AB4q+uFq6mBDN0aWOYmlTR3AEDA+bUqmnh3hcjBs8b1jmmnVPaHYV42U
	AYAVrETKR1Jzq9MBACD+aREsxmnRY4bpOZggQ5yRwZxX5cgK7/Fx7f3y
X-Gm-Gg: AZFdTZd6ZPW+Lc87tfjyp9uSoorIO9gIjiryzuby97UsumKlMTtGSYaZ+4g2B6VpSfR
	RtEN5eTL1Bm5VektvjLIr2PsgA/KbLl+SHKN8i2egLStTWCaPicHC05BkmKPQcCOCMRi3kWf782
	MC446Sh2D35w5HfoTko9hv3VZZl5hJDt3oVKvAvzr45NAEptT4nCyXbsbPYmRhilsWy2CPPXrn5
	V747xPSYW3kPYhUNNOHJGd+510Z4NV9NIqvWm0bJHaG2pBbP+lng+fz3vZYcFQoYX/T6cdgedmA
	5YjBVEOnB4QekqEiXkrESz/ffmpgLz3r1zzWDoEUHpuaovBkSuzB5gDNhSGOVIqQK3LRKAKTAXZ
	/8YiT1HmI2/JYW4CY1X6IfrYLuJ96xrlKOInEpeMFm4P+6iPvjTEnrNO5tTDYZemeYUqtW++BxE
	CNvz9BgDeQxzc+QowmE8IvuoaXPQr6XPpbGSu6RrrAWUA4XbOqoSTWZa/1nBg22X6r7/2h70QI0
	9uRw1h25aaaUvVqncxNT2GVaTwJXTzQFG5SpjkMJF3YCMom2L0YMh89t1P2G7es+YEIBu3YwE2m
	UKdEPH0IZNmK0lbVVRTpBp47vk1p/mz/vQEgaB4mmOvg8jej0kCybVuNUT3OixlQICnRtKniX2F
	2MqW7cXYQFanenrV5M7hwZxkxrxqx/bNhOTowAr+RiA==
X-Received: by 2002:a05:6000:2311:b0:4f1:384d:e03c with SMTP id ffacd0b85a97d-4f1384de2a7mr1402947f8f.18.1797942831835;
        Tue, 22 Dec 2026 04:33:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:51 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 09/09] iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB
Date: Tue, 22 Dec 2026 13:33:41 +0100
Message-Id: <20261222123341.89205-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043353_958549_B56E6CD1 
X-CRM114-Status: GOOD (  17.64  )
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

On RK3568 only the NPU and ISP MMUs (an earlier v1.0 revision, DT
compatible rockchip,rk3568-npu-iommu) have page walkers that fetch the
DTE/PT through a 32-bit bus, so their page tables must live below
4 GiB; with the generic v2 ops (no GFP_DMA32) they are allocated above
4 GiB on boards with more than 4 GiB of RAM and the first translation
faults (BUS_ERROR).  The PTEs can still carry a 40-bit PA, so only the
table allocation and the DMA mask need constraining.

The v2 MMUs behind rockchip,rk3568-iommu (VOP, VPU, ...) support 40-bit
DTE/PT addresses and keep working above 4 GiB (verified with Fluster
video decode on an 8 GiB RK3568, per Jonas Karlman; confirmed by Chaoyi
Chen @ Rockchip), so rockchip,rk3568-iommu stays on the plain v2 ops.

Select the ops through the match table instead of overriding them in
probe: the RK3576/RK3588 DT nodes list "rockchip,rk3568-iommu" as a
fallback compatible, so an of_device_is_compatible() check in probe
would downgrade those SoCs too.  List "rockchip,rk3576-iommu",
"rockchip,rk3588-iommu" and "rockchip,rk3568-iommu" explicitly (plain
v2 ops) alongside the new "rockchip,rk3568-npu-iommu" (GFP_DMA32 and a
32-bit DMA mask): of_match_device() picks the highest-specificity
compatible, so each IOMMU revision gets the right ops.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..0f982923d 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1370,13 +1370,47 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 NPU/ISP MMU (v1.0 revision): the page walkers fetch the DTE/PT
+ * through a 32-bit bus, so the page tables must live below 4 GiB
+ * (GFP_DMA32) and the DMA mask is kept at 32 bits for the same reason.
+ * The PTEs themselves can still carry a 40-bit PA (see rk_mk_pte_v2).
+ * The v2 MMUs (rockchip,rk3568-iommu, e.g. VOP/VPU) support 40-bit
+ * DTE/PT and stay on the plain v2 ops.
+ */
+static const struct rk_iommu_ops iommu_data_ops_v2_rk3568_npu = {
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
+	/*
+	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
+	 * compatible.  of_match_device() picks the highest-specificity
+	 * match, so listing the SoC-specific compatibles explicitly keeps
+	 * them (and rockchip,rk3568-iommu itself, the v2 revision used by
+	 * VOP/VPU/...) on the plain v2 ops.  Only the NPU/ISP MMUs
+	 * (rockchip,rk3568-npu-iommu, v1.0 revision) have the 32-bit
+	 * DTE/PT fetch limit and get the constrained ops.
+	 */
+	{	.compatible = "rockchip,rk3576-iommu",
+		.data = &iommu_data_ops_v2,
+	},
+	{	.compatible = "rockchip,rk3588-iommu",
+		.data = &iommu_data_ops_v2,
+	},
 	{	.compatible = "rockchip,rk3568-iommu",
 		.data = &iommu_data_ops_v2,
 	},
+	{	.compatible = "rockchip,rk3568-npu-iommu",
+		.data = &iommu_data_ops_v2_rk3568_npu,
+	},
 	{ /* sentinel */ }
 };
 
-- 
2.39.5


