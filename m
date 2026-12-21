Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5514606A680
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fWmGLmOY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=b0kWm0TJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zTy8/8V/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=; b=fWmGLmOYb+Zv3u
	XyW8icTLeEC8G5DsFstkeKxuI8N9r3mHZb8TyjARv8XkmuWTCuqZP0gg4QfpEjPqYWV/lw+5hq1mJ
	Ig6fJS4EukBLSamFAVS160C9XNddlp42g0uUvfvxG6cTTy4GtOh3yRsejvLOOADHUGkvzfERLec4I
	to/oIX1eIfAh0jm1T+NY5rXkkefnmXAEwjGEJVWwSmUKKOzoDoJXueMxW4aIqjfvE0UxXBeZRXCNQ
	y0QRWKxDRHYL2NHOpKQPlEi2zFXvLrrLup4nhFbAPU8dZf4bjP5OdB8FRRKIY7ZPRg3xKZxk7X7fN
	Okuc6XkmIsIm/DQzH0yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUu-00000007YoB-1zcf;
	Mon, 21 Dec 2026 09:16:00 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUn-00000007Yid-3LVO
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 21 Dec 2026 09:15:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=; b=b0kWm0TJSpTivV1pW/4hkAaETE
	0j/oiafap922VQaKAjjQ+LDF2KLK+n8zJenih/bWpxNOKxGmDFeCaNT8f/DA1YP71BXrZgNtSGUfd
	PsId/Qy2EyflsKYnl5TUm2AlTDRkKg31p4Bl2Xq4ly5esIm6NSabmL6zKwrGkpuUaA8ZYyJwvkJuC
	A+dmzQ3WbfYnNV2zCKhJ65Kln/vYLJE5g7dwmJynThaGraiHsEkNjqAJ/CtdJg7yeSc0xrTY7u4RO
	7WhohTDVDOdS5ERRuq6SlJta4PBGl8XSGrJzx2OgRdmBSLeCvHSSHeXVpbrrOoegBJeJY30CWmD2A
	34OSGjCQ==;
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUj-0000000AJjJ-3fhq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:52 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so34882205e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 01:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844547; x=1798449347; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=zTy8/8V/zY22bzWdBJPiVqRkcer9QX+jGMh/zZeKYGQKYM7STzf93iTjsTchBvN5uC
         +uH81b0X7rS778nssMfBoV+TrOc1twjF+bpa+WUY8QOj3orOxnADm+JZ/SnKj+PvBbeg
         u24RvgPkYRdMxUi7xI//IyOX0YVgqlrEiEgz9dCErL7Kwk9+/o+lE8P0O43I5fw3O4ad
         Efte5JBdJFvTpGD217MBdrP4blaSoCHI9iinNFNBJ1Vf1KmnSY/81oHNUch8FrLul6vk
         WoqaRJ4hYhSO2pFUKdWCQaQSlbvFvBAIxJrW8/sAC2ElqcHMlU+ItRdJpz2DlZQ1TKEX
         V4vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844547; x=1798449347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=eQHV74/bAYmvBFvNlyTjBRWa7c8hu/sbCbHzY8QvTgoaooF7USwbqepal3V6z8uUV8
         SO5Zu5YnxV/fs4FbQjsKaWxDBbIlanBZj9OC2gkMSc+77yY6ZWCXRN+VFkNMqm3jeuZZ
         2CKxxrAj6Vq92iX97oKG3kXao5vNxYavEEseSwC0dzxFYSGImEKPQ3WnJwwbCNeiyGhn
         z6afAfeCMxIlZJvv5rswFvFnoRwcOvM9evVV7qkVFqT+eQQUdUL4ZGCMZXLsdIAaNQEC
         IDH8glsI0PCD9cDQnDt6Z7YcapnwAn418D61ZSHTPqmt3Uuoqh/NiRmG2cY2MP91hOzu
         /lJw==
X-Forwarded-Encrypted: i=1; AL+hErF1W2mxV7r0XGjRyj/qm0XlgT3WwtnB7LtaczFyiegpJ9OQ8paYkJQvL5kiq+aK91pL2HO0NEZzXgtZsivuQtfV@lists.infradead.org
X-Gm-Message-State: AB4q+uGxAtcgA/+IWVclJbhWeInJGOz+PZQHcVoaV8XghXcprpARABQ2
	bG2p/TE5vcyqBqSDRMOVrdBuIIjTt4/3GVNUqoMPK2zFBnK10MAzpGlH
X-Gm-Gg: AZFdTZdPp9+Eq6uoPzzYunv+MpDgObm73k0KGQlds/zg/235wuXKIo69DAMajT5BAgG
	umDg5T6fQkrr1bPKnH++NFcitkdfhBvPtGzM6JOzFK9NN3tpZf4iJ44OwsmZER+8B9dpNQQZBqw
	anRavVVaX+tcFoCjTtbdHjDRLPZzWiW24FsKe+U1OR0JTT1zU76bOEQHxgKsXVnugEuLYeomPDI
	ONJ44+lsnUnwOVN68MzNwyUxq6ZxyfYZV3akNojJE83Dm/ujllezJ5zayqoPyHDtGrfyWq4Jfd9
	mpI0qHs5BsCWXfx0VssJZhNFFebnxS/Pzl8fKiVJFAnhshY84/TjYwBpEKNntP+A+29okZEGfa0
	HxhM3iNNIp3MUCPORUg3fnYgrMhbyK/zZbB9j+fmi9NmzYQyFmnM7BW9IY/UuafHd1DjP1Fz4gO
	WK6txZ22TI7HsDvnpiHnUd6nbmL/gf/rKaxu1l7QY+Gt4CK4jDK5ribvWS256Ml/+crKxtkNNBw
	kuquIIqmzPxYydbALhD1eGFHwPs2dxmiOPIbFy299HKo5/tv0hyE2Vx+RuaFHfkSOkANjvGU+80
	rWmweiRdkMtNtFiDcX3iCcPFS9lGgMFCz2rFwtDW/bW90p/cRHeII1F6/HKhzH83uCPwva7NuGW
	YCniQDdgLJFagGAOzkJyQ
X-Received: by 2002:a05:600d:818d:b0:4bd:c53b:cd06 with SMTP id 5b1f17b1804b1-4bdc53bd040mr24244215e9.29.1797844546717;
        Mon, 21 Dec 2026 01:15:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:45 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 09/09] iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB
Date: Mon, 21 Dec 2026 10:15:38 +0100
Message-Id: <20261221091538.17135-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_091550_791369_22C3541A 
X-CRM114-Status: GOOD (  17.78  )
X-Spam-Score: 0.1 (/)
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


