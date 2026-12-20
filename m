Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A93606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 23:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gr0Ac7OY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=imsJABp5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=; b=gr0Ac7OY6OLKtg
	XfZ6Um7FB5RfKSl7KjJzzDw6N1PPke9O3fEAqCWfr8x62oubmZ/VyY+Qs2B/HgS8QGrS9GQChCQzb
	9r/Zf9PK/jT0bCZHEyvheK+4GYn1Ofh1FlARpf13exix0OPhXXjFLdAATKsbUvZod0IcFSOm3hY24
	Wq9tNXHvnFIK3M20rdLK4lRwW0sEoxISM1bd7QKchZs2duGQeRCYqGtcOc4XuEreqT7Sgp12dWavw
	bpyJCQQ2M9i2nkhxwELAUY4/FendYY59yxCDUuCf++X+CnZJS+L3VyQylwdyZpfONwhKjlBOVv5uL
	QjatUUXfqlmxObsq5dxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ7x-00000006thM-10XX;
	Sun, 20 Dec 2026 23:15:41 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5j-00000006sWM-0fGS
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:24 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso295152f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 15:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808401; x=1798413201; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=imsJABp54EGYdOuLy+dADR3vlBQa/KPEPH1f7Wnus5wpv3GbPG76DaZZomsGNoyRVX
         w3MtC2DQGsbG/blYyw0b4dlY9pjakHOaGd9t+JYRVL5QnLkSxVAoZAqpIpBF/Kcg0Nm8
         z2on2w233RBzEh9H+zItQHuF0+VJd2pebYT8/pH3Q1TbepWs4BhcEVNU2YpLNe/0lwsP
         Ka5piSQkCHHynj4OKL65wPhUyhaEO8MUrLWIB5NAm8tnaZGLExWelMAZ3jUFXU6zEM9k
         xToGdkPpMvTjJu/bvzSwv4sGFLwRSxglPpoH1bffJxWodSPAINXbZdgEFY8sG7fwPC9i
         YjJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808401; x=1798413201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=Q+iNspo0CwAWEVphJpXo5r2kMdb2QXs8tGCaLak3AVZEwLP2xc846O3LFwtIK/w1Ek
         vGw9CnFIYdy2RqM3eYF+X2RkGvU0Ma562wHXvffJy3XBd/rX7sGnlL/YqQNWav3NDPNC
         S5J9TkFJ5f9sJFuwqI57Pdh2QF1qhd74jO7qNyYtrr9/T8Ej6nfyEKkwqF1IiKfBT2aT
         Wjlj859ewdKR402L0c5T7KkOWFM/cYLkmLYC7CknNWyzEBYPaGk9nebG1JH40rkoIRFS
         uzaWnNmcKeR4tDFyJee/uykZs3qaJpanhlXVPrl4SK800Khh+cIgK8t/CLXJIb79roZp
         rKZQ==
X-Forwarded-Encrypted: i=1; AL+hErGfoJsjmagp+LDKZ/3raH9zanBOnnKe2q0RHjB7hdaSMFcBZpq/IiU+5IlCm/ilEb3z5RM06bu0kM4hzRw4RvTN@lists.infradead.org
X-Gm-Message-State: AB4q+uG2PIJMFXz7mrEzXGzzTWpQr/2d8WN3KVZjZd9iwDf2tbUXCxhQ
	ROP26MyL7ENG7y/stAG7Ai681miQ0NwiA5uZ7ddTBUlpSatshth4QOpm
X-Gm-Gg: AZFdTZfx6Utl7/NVm+GC5or9VDtRMYMDJnpJkLsJctC6yGQpZK91/ePGzyB4JY0yWGc
	XUXNIA9T7vwb5iJBVN/bLJ9sQgpAPdG39Zd5PGEreQZscRLxN5f6ss1ElX0hnoghv+6hWCN/x9w
	RNMYC0adgL/FWLlmbWUJD8aUdspTBINQ0cu/2vzdAL+LIr1uP6sGGCYqHEjY8544du92SqrHDcK
	R/esaLbx0NR6pNkjONWGj0iDZN9DfFN8qikVaM5Pj483gsU5qjfhBO6pknmljVqO33etGAx8YGG
	sOaDDOF5/E6JvxxvrehlqrFx0DGRG+v+EIiCf52jvpM1SX1uLjuUfyjTASvPon2cZrKharnRHFX
	t7yYMMw+I664Z/huTYy3bCNBtD2UHfSmaaiuRy9e21rmxlHyKv0MOGUwbdkN70qux8vuCk2XHBY
	F4wPZDDMQ6c8bQLF2LHRAvflPUb8uL6l0Kg8FFIamUjZUaCg3GRpfHnLDKTpCxGfZ6HxZ5VLvic
	WdhHhRM5tISPt/5tGB/wSjnOH8MtyidxILP3+OM7cAsu8RzHDnz6ZK+zhUb1JNe+VfndCyJTt6f
	QEA4wAGfLq64NjUgMkZyrXMv94V+Nz+6ywfX5jsBu2nEd0TTWSdc3gnEqh3WGq3643er3uQ26YC
	Fi/MeCzcBHFMXcJBExuMZxUOMZbQ1Wh5P1UuB1fR08kkNGw==
X-Received: by 2002:a05:6000:491e:b0:4ef:d993:2441 with SMTP id ffacd0b85a97d-4efd99324b9mr1696094f8f.38.1797808401431;
        Sun, 20 Dec 2026 15:13:21 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:20 -0800 (PST)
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
Subject: [PATCH v9 13/13] iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB
Date: Mon, 21 Dec 2026 00:13:08 +0100
Message-Id: <20261220231308.40951-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151323_227592_E50F4A10 
X-CRM114-Status: GOOD (  17.03  )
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


