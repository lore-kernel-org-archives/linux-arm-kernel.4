Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C62C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WZqK9AfO;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=ZvgOyLZq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mShqVHdTSMsLVNtJY2W5oLB0394uNhw+tHDmEnboXGM=; b=WZqK9AfOj0F2AZ
	XveuHFRE7ZnaZBbiy/T74HhJG/AVaYiHDI43vvbRef92bOgOA2Tyb0ttGJoRDTHbD0Ga62c2xexjn
	PE1JE7ZZZxV49EkM0jsGVQBja6e8MEK6FMRLgqiAIRObjLAqALVMgQD67R+H469qQOxv81zusyr69
	JV6VfZl4vY26qLaHjo+4oTGiHpqgbor/guqzraJ00gcBuF2y+clVkjli0h631l0Oa/iVSfPnTKjkj
	DbyaXW79yN+kOLRJKzbJu7M8FvcwLWftDPw5XwpT1yIg7Kcq5GgIuBB9jG2Kt3V+I2cf0vX081Hit
	DsB2O31rAKrdqefWxRAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbEs-0000000BkcS-0o3T;
	Tue, 15 Dec 2026 22:43:18 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbEq-0000000Bkao-2GFX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:43:17 +0000
Received: from abreu (ip-095-090-245-083.vkd79.pools.vodafone-ip.de [95.90.245.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 580D74C5E4F28B;
	Tue, 15 Dec 2026 23:41:35 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Robin Murphy <robin.murphy@arm.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ajay Kumar <ajaykumar.rs1989@gmail.com>,
	iommu@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Paul Menzel <pmenzel@molgen.mpg.de>
Subject: [RFC PATCH 2/2] arm64: dts: exynos: exynos7885: Reserve the IOVAs outside the MFC window
Date: Tue, 15 Dec 2026 23:41:20 +0100
Message-ID: <0978c38ad7128b03fa05fc15c14882030dd211fa.1797372665.git.pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797370235.git.pmenzel@molgen.mpg.de>
References: <cover.1797370235.git.pmenzel@molgen.mpg.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797374496; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=mShqVHdTSMsLVNtJY2W5oLB0394uNhw+tHDmEnboXGM=; 
	b=ZvgOyLZqbewyjqsF2dc3yFVgKhvWBQgRzGh66kwgf0uiU+fEqHtBOtG3V5erNDLkqU24byvAQuFq
	fx3OS1hZcgsmP+7VcE+qAC6gmXLBr6O3YsVrFFIndAZZDIDmP71yU5KptTf23a/6WSzTjnL8ii5ZST
	u9DttNGcTmdQpGj47SaDL8JZkW8Zwg/CpBvKY98/35XN5b7AzbgdIB56G9iFdBB8U4zuiT+QhBagRp
	qgvKU39VaSQXuAEe1UeYfG6n6QeD+QsWV2w9pKdkB57GOncI+vIQ13kN+yBgF5cs8EWKZUV38PrcFy
	IvTatjfvXYFo0z9fWC/XPOpGuEWinFCg==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144316_734326_E5B5961F 
X-CRM114-Status: GOOD (  12.56  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MFC firmware rejects buffers below its own base address, and also
far above it. With the firmware block at 0x00800000 and a stream buffer
at 0xffe00000, parsing the HEVC header fails just like with a buffer
below the firmware (the first line is a debug print):

    s5p-mfc 12c30000.codec: TEST iova mode 1: 8 MiB firmware block at 0x0000000000800000
    s5p_mfc_set_dec_stream_buffer_v6:601: inst_no: 0, buf_addr: 0xffe00000,
    s5p_mfc_init_decode_v6:1784: BUFs: ffe00000 ffe00000 ffe00000
    s5p_mfc_irq:681: Int reason: 32 (err: 00000037)

The vendor kernel gives the MFC the IOVAs 0x10000000-0x7fffffff
(dma-window = <0x10000000 0x70000000>) and puts the firmware at the
bottom. Reserve the IOVAs outside this window for the MFC, so s5p-mfc
puts the firmware at 0x10000000 and every other buffer above it.

Tested on a Samsung Galaxy Tab A 10.1 (SM-T510, Exynos7885, MFC v11.2,
firmware 2019-02-08) with ffmpeg 9.1 (v4l2m2m): the firmware block is at
0x10000000, all buffers are below 0x80000000, and H.264, HEVC, VP8 and
VP9 decode bit-exact with the software decoders; encoding works.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Written with an LLM (Claude Code, claude-opus-5-5), see the cover
    letter.

 arch/arm64/boot/dts/exynos/exynos7885.dtsi | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos7885.dtsi b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
index 7ac1c20361df7..1c64b95b018c8 100644
--- a/arch/arm64/boot/dts/exynos/exynos7885.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
@@ -171,6 +171,22 @@ oscclk: osc-clock {
 		};
 	};
 
+	reserved-memory {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <1>;
+
+		/*
+		 * The MFC firmware rejects buffers below its own base and far
+		 * above it. Leave the MFC the IOVA window of the vendor kernel,
+		 * 0x10000000-0x7fffffff, with the firmware at its bottom.
+		 */
+		mfc_iova: mfc-iova {
+			iommu-addresses = <&mfc 0x0 0x10000000>,
+					  <&mfc 0x80000000 0x80000000>;
+		};
+	};
+
 	soc: soc@0 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -253,6 +269,7 @@ mfc: codec@12c30000 {
 			clocks = <&cmu_mfcmscl CLK_GOUT_MFCMSCL_MFC_CLK>;
 			clock-names = "mfc";
 			iommus = <&sysmmu_mfcmscl>;
+			memory-region = <&mfc_iova>;
 			power-domains = <&pd_mfcmscl>;
 		};
 
-- 
2.56.1


