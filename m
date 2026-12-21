Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26610606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vjB1Da5w;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gF2FJNvC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=; b=vjB1Da5wkvZlW3
	IY5TnjHhl27KB8Y5ZiJRXvPiBBAYMYzZr3S8+mYop8qaxXU/cX+5xV+JFLYmdw4TvPF2wqV412BOA
	5oXT8T6GJdL2JffyGxdBDBRcWeVVOXxzl3RrsJX4n7ugHcfTAKO39hX1e026s2LgUJ6R9FJIijFTI
	bD9llkspd5YXZwjQbe+ans0fwKdamn+tUEiMYQT03tnUua8SN0NTHiEjKiaBWWzKXltJ/JQnc9SBc
	YSnr4erFuXWIAz3eTPwEDTXVslknctUaG068T7STItYiuLFFrncwlVv3Pyg7womUIFozDhRnQG5Eh
	U7xnO+Vl6H9XDnx4YIiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc1w-00000007u65-03tp;
	Mon, 21 Dec 2026 11:58:16 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0v-00000007syV-3mK7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:15 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so4472575e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854232; x=1798459032; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=gF2FJNvCi9Dlz7anlydDazSy0ad+41g+++q1ZJLQYS5GRIFuxYq4VNBK+g9L/AXnV4
         wp6RfMEUGnI2xqzR7+oAVlMABTK4d1vAyBcQuufr2ROdxGAXNqSi/O8VLJT/fDOLi4VB
         Hx4JBK0qf2ERahO3gl/Yee+tusS/CKwLD1h5tQ7fdduXHWJvpO5VKaBkMZtj9fSF8025
         HpBAqitLNKDZ/tW6TD9tl9dUCwAkeEMURxEq3IGYfcrtkv/pDK0P8IZJBToC5jDLKRQU
         pAmKR1m+emLvbxN6ekKgmPK9P4siFObRTyBq4/x9r9nUDB3YEIyndMQJq3brorGkCt6C
         cBiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854232; x=1798459032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=VL8ka3p2MvyE1qO8wfuzyd6h6ubHHSP7IsQ/R9Ai3MRBXrgoCgYIOR+DN8Wg9jF7S/
         FXTmzZIN5I1viidFwlAeV6W0hgG6GpPwRyp/mmzZsATGZ2NxvTqnzumyNYMnFpqGkqGK
         057rB8jhB/8y0b7XejHmr2ldPrKlscw3ym+RB9kO+5vg6W3RnhxIoJ7wvlGYSJN5+t65
         f8O5jDpKrL8VZm73999UszXFwoRV393p8SeoDOW5QEuLvKdLQJufPCinRxsPFwtLpAK4
         cZbpQDDS1IXaMMG1m7FhkOmuLgjgZUGmvgdL3iFU8Z9Lahq8m4R/N6igPsE9uE7x4JTj
         pKYQ==
X-Forwarded-Encrypted: i=1; AL+hErGJAWj5oRjx9yFClVevOuKXP1J8ej1q24Kg3GpYoo8w1i5wrdRUYkjRCz9ZXDiLjBN6uWLnPuB/EhdeK/P4Xc6M@lists.infradead.org
X-Gm-Message-State: AB4q+uEGh4B4uDvWJxys2VLmP/5MCg6chT1gR1CblygYcQny/sFDSJ8z
	cj4x7+dpqq8UKvoWK1OALxcHnaf7ABUwkMDGVtFjBu39SsvTI4KMZIY7
X-Gm-Gg: AZFdTZfyhCE+nTwzzg30QZNwxELy1bPurF5Qm97K/A/S88cCcHotT6oQqnwt3ml0n5z
	sFx651xoxmCWfUt2YtBKJDGyq+cooy7YzBl8NDCeBmp+MoamXjaA3eqLc8/gaaT4U20WXDPpKFk
	tjjsFtMD0r/7FJ9qlc47XD0aHOBz+yq8IUSqycNTcq3MF7hGF+wrhVv4IXlRzamQsKrwmEASjgA
	W+mhxLS5RZUDNCATBPqtWO54fD8E1fxq99ciktrCleEQivr61ClJX8kxzAnJOg7vl4QTphbext0
	gCz+fFEAtzdPHoL2VpHdB6gZ3/5OPwhxGbAtfQdUDciuo9iplSSYRPa1zNzKaRFe9Hj9iPf9iJs
	qk+tqpxR+ij5KdlRa4FxIHXGiVRiYb5oHRj/B8FNKaQfvxpnUSBlAVAxkLYqHtH4fYsvJXfjBZV
	4UAPRRloWUmxvL9khH1OGlOWCt6cC2TL1dU4Q9Lgrt/4kYZSKqMK8Z80PjwM86SA924BSis7x0Q
	Lpg2W099PyzLzblBbIy2mXpdJR3HBPHmeaA/zzXILPFLnE1sOEQ3jiGOYIU4TkWX7Kw2KKzUqwx
	z8J0eXu+uf3m1lRrcZxJpnu9q+CmorZY+tGB9rVyiSDyECT8hioVpAo/n+0TmpUO2tK7l6nFNY9
	bEMWHRwetJEukhF19kcLK
X-Received: by 2002:a05:600c:3ba8:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bdb253d6c3mr106783895e9.5.1797854231919;
        Mon, 21 Dec 2026 03:57:11 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:11 -0800 (PST)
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
Subject: [PATCH v11 09/09] iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB
Date: Mon, 21 Dec 2026 12:57:02 +0100
Message-Id: <20261221115702.99742-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035714_310413_54FF6481 
X-CRM114-Status: GOOD (  17.08  )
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


