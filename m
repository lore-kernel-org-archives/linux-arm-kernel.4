Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90949606A337
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B8zOC1nF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOCEtpwM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=; b=B8zOC1nFGXHs5m
	F4ot40hPX2UjdYQuJ/i5/CeIlJYwjF3RbjNq6E9WvtLKAZnDCRP1G7TpYcQoS3pTfr0kAVZhvyJFk
	SgxTxP0HUJWVcZvPw1o4AQdZsnG27s1IUX4l59dNXeodaygaShrpDQt4Qyu1VXTKLdFqKLgxUiQzq
	qXxd+khDv/p4Pr43Lz6FV2Sz2/zBhhKMG/4kOlq6KKKmaKUSXnvpB8OsVkFGW9AjFtIstwDvzjrkL
	vrgc5uRXy/oM9rsZ3JIQeL81LCx8q2kzNpq8SumIOAMYwlEQbk8SeAn5Q8fj4O19CUeoYqLYAv0Mi
	UyAV6sLf0TSDHTt5j5pQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Av-0000000An5A-2ckf;
	Tue, 22 Dec 2026 13:45:09 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0AV-0000000Amao-3CVx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:46 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso7602625e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 05:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947082; x=1798551882; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=YOCEtpwMYLYdvQjshcVLgEiNp/unYG1EF0n0DfiWDTQG2Gw4hPK0hkGotRS0+Bbji8
         RhrlkIB3qF6yp9/mmPMWVPtfCfC/kUMz/FR8RI4VlP/UVDauGuVDaAkowUjuNbNOQhwv
         sgJfV1dkqqWGtXCwgoXTyREEiU0v4/nnF4Nt0kxH6vVwffiOcRaaXl3hZpsaUScveZI0
         dj9SCaEsjbAS++yi1JCivFxy9WPAnAA40Hser35s4lv4MfRBtnoTRuKlicmpOaiZr8zA
         3W8i+Kfhmw1EFwnfTTI8hIPrcIc7P1BhrNGrZWgrD3jB4PHBG6wLHWMc1jmHwbP1I8Sd
         wu1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947082; x=1798551882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
        b=PzN1z1aGmwyfXMTkSlyrU0EfSAD4s3OzEVZs/zSLEyjEUS4jdMjNsQbI3hw0M6dR9J
         gnXfUoQxFflGoBrv4Hchrbv1cuRj5OihIjjg09LUjFj3K0NBso6FA7HfIF6Gir2Ij5nK
         MUwDAxfMZkj38eF4+5daW6BhsoO2vGr69bn8cQhHMY/i99CaHhwshL8MsrP6kkFy9rAF
         WxGQ30Sv3orIqgUa3m3wf8dEbQwDNy87tyjNdvFp4CtpzXW7/m/yRiDx3ZRNdsx3N6no
         dxk64/5xFvfMG47xdAnNMR13nbZgbTy8r4YaJfttdrj4jOMcaQbZ/pMNwXTMAjl0PdLU
         cBqg==
X-Forwarded-Encrypted: i=1; AL+hErEuDmJ66CFqmjDReKrn1SDH4qId01Zpixu4tZxW37jZvmDyIeIxj1nLlu+OMN97QwmEVA3mNuDeF7YpOfG7o43C@lists.infradead.org
X-Gm-Message-State: AB4q+uH2gH1yG4NtmGZnRFtKucn9qelkh+F2HJMYs8TUOSmz931eLXsr
	QpD/LJ6Pos+E/POviiyylw+yfNyMgcV+1uvepG9BJbXvBF5ekRCc2TkF
X-Gm-Gg: AZFdTZdXznnUlgsJ0hDfqZkoLysMzwjKv+CPIcWIMUx+NFe6AbLbBXSBqKHRbzMVhqy
	uiKEOcWMZYuEsbPSi9bjzFpj2ugsyqBxBY/RlhN1DEiKgYdXs3E0m3it15W6Pil6tGXrNBx7V/T
	RMsENq7s9MW4pFirUKfHVDxkA3EdINaI+tG2/ux2S+kVqMDi6CHralL5F6bOUkHVYtPfvITtE6E
	1cYlrg18ufN6ZcRu35tt0kyc0RwXe2aZq3iSvC0Fx6YtrllDyAa4j7fWa60QjPra93zM8JjBy6i
	5DM8kcEQ+Oom2MQWzcM8GNhbukn789DMqO8tQHWevKOP82TZSAyS7aaJ8ValI2FYb/clYDYEMNm
	SdXaeJ55wbcQnLPf6ONywqjqQE0F3VTw9pLPMOKHBvjHsXHN9P03kLaUjV1cxrBMO/ZUWIcnNIn
	5clFo24YmGPtUNecUlRJS69i6EOtFRwGFLVIu81HnSzeEY7Rl+6eDe9ZrrFZQhgcZqcOy1SfaPI
	QEeYGf83HCK02xFrxLKJjKD14639si7n4UNq2DQt6l1xBUYKJIGsBsGh95M5OVbFEEvVv41hrJF
	QEaRk6vbJDPblln0ukZsJsN3uug/fmrPUKKesCUg4Zq+lygglxNx3hn3OTPyHKf7zpTPcVIWOTC
	XIOncJlB9rMfB+91ufC0L
X-Received: by 2002:a05:600c:1489:b0:4bd:99c8:ffbe with SMTP id 5b1f17b1804b1-4bdccf54b92mr51684265e9.7.1797947081519;
        Tue, 22 Dec 2026 05:44:41 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:41 -0800 (PST)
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
Subject: [PATCH v13 08/08] iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB
Date: Tue, 22 Dec 2026 14:44:33 +0100
Message-Id: <20261222134433.120031-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054443_886769_39AEB8DA 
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


