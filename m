Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3B9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 00:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UCdgYyPn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XSQPniMb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vAEE95hut1QPKAMuBump/Jle8gF6xFgnz9MIPSQSC1Q=; b=UCdgYyPnJ2AXst
	MS7CobQGBc1boGl6mvzR4NDSm4TaXK/oqBlq7Ap3zOQHSQxX3ZhHELQWEx4QDPwXrwvv3IcNZ7ZQz
	vwfbwDPRvyqc45L6F9jd2LhUxYWPTSCiUpDGeV53hpPGdygWyWCJD28CktibHOSkbMPH9aZ11hwv5
	qzo0BVltE8P37yUlznAZSbg0rACg1OafYa8BHTmxH6U7Qfd4/6Dp+et386KXuwkLILxHb/TrIC7Nk
	fK0owcowx2Vhn25EjuGVwPFjjgxrgAeyjcn72hfgWudLhZR4KjzpfxtOm2peJ7JEdq8x9SSdcNvlv
	Gbu3bGzW1HIKLwCODbkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzD1-0000000FOdf-43XL;
	Thu, 17 Dec 2026 00:18:59 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBw-0000000FNXw-20sB
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:53 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4e8cea62795so58066f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 16:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466671; x=1798071471; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vAEE95hut1QPKAMuBump/Jle8gF6xFgnz9MIPSQSC1Q=;
        b=XSQPniMbAica5S2y15QtBX1mqmqRTfIvKLU4uwYG04yldkgl2Tk+m0Oq5JkfHOrnYL
         c0e6GyXn/PqP0IN7SR56czID9aetFEqVLjVV7uCrxazaBzKzzoPiu2WB/CxNZIvoewFO
         ZZmOvfzKFYePLlnX+r+nMUh6JLtIHiFBzqykGqHBsY+WPCwkzbYB58ehzWhAS7awUM0F
         aIAqHrPk0pVldjbEmZLVStFdS1GfoxH0PaOBrtFiL0QUtolNuZOU16iK5J68gddaf3XR
         dHyA8bJOLgBqIwGCBau6HcDdWL61VTNy5GdxSTVjtFmG8Vrf4SrtlS2CraN4kUxD04Ya
         bSww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466671; x=1798071471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vAEE95hut1QPKAMuBump/Jle8gF6xFgnz9MIPSQSC1Q=;
        b=LqdSmX4cv93RDr1xKnx51uaDtxKk64LtWKYJlEsxBsRBLazIpTEE0NYqEtr79J/cBK
         K2y2S/gDj0+AolSkNlafEEGWncRybedeXVxCPfT410FyMC9ev3hObuH0mqLTyOGnL0x1
         67pM33smCuFFwJDW2w0KYiQJ6jIikYhF0y38yU3Ijk8pu5pm10Svi8sx9UqSkwxSc4GJ
         xYB685C7UkHMgN6cinM20RVUKk91VZl26NLDMnIRgj7rBo/xFl54vdVm7GQ8guFoKloR
         2e0m51wIARt05xfM6bgXaS9ssCAxlRa0A94EatnZ66zZmCVf+vzDmjzw0PmTdpnoOv8u
         5lCg==
X-Forwarded-Encrypted: i=1; AL+hErErNBf5tnL2rR0IEn/cLrtKo1Gq5W3mG1QyxuYGDbr1O1VewTanhNDee3W/q16u9INzg2jcisGYYiZr45vYOxUC@lists.infradead.org
X-Gm-Message-State: AB4q+uE6YTm0AW9Ipyd6EDHtmwFPG8bOOQD2gVcGbAzqfaN2XEWLCOoA
	dIALvQiiWzYtvx0S3dp2K4qJnNq6eLG3hE1+6wHeM2ooI93vGFNPd2tJ
X-Gm-Gg: AZFdTZe5WB11kLIGZHFCSR6QORNebCSxXjLnJGt53XmCSNr3XRASPhvE4x9Gx+nKIl+
	AbRMNmOfJ1kjrNWURBlDALdu7APzxH/3KHeN3djiN28rz1NbwZW5KI9U7UnIdS3BnbftdrcDYVr
	r74LebkalMkc9e2Daw0oDILESvaPf7zHb21IFF+HvjeX8k3UMwc5SLnHvv0BXT7UqTFGx9HAPaS
	3jIYjKW0T39PWemDkh216CEvzO3MXNedSZr5MeJ2wwHYvpYXIA1w4o2oJ+ukHaHb5VtKBgTY/VE
	dxcLh+sBiHxsv1WUlqr6UcBm8aQyOlA3YFQJkK6OlRjH5vjSb1bWu5/fHepY1QneMXd2ywm10Jz
	EbWpcrnwHQ9lW9DzN+dZ96jRB9oKjxgjTp26PycV2906VFBa3CZcwQNbrhR+leBTG8ABxTXmav4
	KiHf+HZMmPHYM4CfwdCu1sPrsJoQiMGk9Cpb3tuF30xidw01j2YHqJE1oC4iqw7g4AuzHpHhFaC
	ov2bt5B2fFcArnNC2pRxj+RemuFnuzUvg4MwOWgj39iDuD7Q/PVz1OMqSgZvGt4LzbeClaCT+Hd
	kHV/EGisKkwj2sh0MyLmQOcm3A4/w7270ZvvffiyzquM+X8vu7VRV7XoxVy77J73VCid3KE3AMA
	kDzQa5FwJVJ/jQqxNyc/aBixq
X-Received: by 2002:adf:ff88:0:b0:4ab:1d39:92cb with SMTP id ffacd0b85a97d-4ec1af38b6cmr251335f8f.2.1797466670533;
        Wed, 16 Dec 2026 16:17:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:50 -0800 (PST)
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
Subject: [PATCH v8 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Date: Thu, 17 Dec 2026 01:17:35 +0100
Message-Id: <20261217001735.3242899-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_161752_541318_2E49A6DA 
X-CRM114-Status: GOOD (  17.18  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
would downgrade those SoCs to the RK3568 ops as well.  List
"rockchip,rk3576-iommu" and "rockchip,rk3588-iommu" explicitly (plain
v2 ops) alongside "rockchip,rk3568-iommu" (RK3568 variant: GFP_DMA32 and
a 32-bit DMA mask): of_match_device() picks the highest-specificity
compatible, so each SoC gets the right ops.  Matching on the IOMMU
node's own compatible also covers RK3566 boards, which share the
rk356x device tree nodes.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..53f74fbec 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1370,13 +1370,39 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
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
+	 * compatible.  of_match_device() picks the highest-specificity
+	 * match, so listing the SoC-specific compatibles explicitly keeps
+	 * them on the plain v2 ops.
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


