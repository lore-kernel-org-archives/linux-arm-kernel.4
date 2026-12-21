Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F422F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rkHNvTPn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=X0Vv4EC4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2Fy3MRC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=; b=rkHNvTPnJqcXZ+
	dP8mJmAv8xJH9liqBCFKQ5dgIDBUFp2uuigchmzk34Ok2wkGiuUNZzkG1qYpNyyRECy6E1MmU7eTE
	zn7mJLl2gXlmcx8E8jKU7B5+1GXH83ACd8iZyMsgpeBoooaRa8jCrjiCvGLP8YlXCkm9Z5I6QWdKW
	hHpGJlq8W14J11d7rJfCe20Fnx4r9MEbkDYC8kjd/3khw0PHfkNwgvXWd4U4NHa2Aab5nDE9d5N0O
	hq1Z9/MVwPc+NcvCJpxrCGSonmFtb7WChLEkq5vbKdZFXEsfLchTbr7dz5yl8t54tg48XCM4EZGTP
	CQ4iOelwL0uSXO9SsX4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc2u-00000007uxt-3ZcZ;
	Mon, 21 Dec 2026 11:59:16 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc17-00000007tHZ-0VW2
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 21 Dec 2026 11:57:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=; b=X0Vv4EC4XJDDP9rqoFKa0AyiZJ
	AD65Vz0YZJ4oB2TMyM4O3TJzciGBb3SluUbRUvJEAdcYSKAYq4ChaDs/CCMW/O5RqPxL2ZmRf2Q1M
	MUPhpA+5uKumTH2Z5xJuFJaq41RlSZpVNzqAYm8rY4r9c3WjkSFwjfjEmjzO/am0xxkz1qqinVhAh
	AelXh7ni0xJRZuPP8mtf4Aod9aaQO+8eqjdhGf++mWxhRbt9jt3ilhkXNz7HHybRzKw4PdBA3EGb+
	Q+TK5CZRjP33bbnlaPj2UpC8z/UwvAgzsYBwqsMmEVzA1/KQ1B5BsiEz19Hb2T6AltMh5W6c2Kx+O
	tZmNkb1Q==;
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc13-0000000AQAE-2NFc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:23 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so30575055e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854240; x=1798459040; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
        b=f2Fy3MRC6TAUxVru7mI0iROsp0cq73RPvqoWT8lY6xzVT325kuixD9LLptcmc48QQb
         JmBFK7vw90CHxEu3F4t2ZYID/q+utxGAgNE3rfiWPGkL5QkZLWjhtQ9taHFYc6t4KBYS
         5lWXVxpT7velhwIQkaGA16r9JDKBrm2sG4PRIXbLM9Fih2swI9dLw0dh1vGPri43C3f5
         D73hEtf01sKEnLd2aLkL9swqQnnTB1lFtVJMEzXeNDINvhF9UsFcsHtyR1s/lpWSXpvr
         HO0grpXlKooRShqnVWAtye5N4eNkP0YTqm+ceg2ZmL/4PxkNiq3nloYroH+tiw9ZYRTC
         6nhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854240; x=1798459040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
        b=RGlVaWG/6K0ZEyxcfOITQAKGm0xRzFCryqZ+KY/p8KXOtQHPo1DpDPyzsjaKbkrdOj
         8DXXdswaV090rJvSCKifgrX0D4CgHpzLD4cyi6ORlgF4+QUfzZAI9lF4bA3/zPTjpSTS
         0ZL1T7FThFLUFhENRTDW94Tb9gggDOg9LsxNFvldB561A1/J0gJ53NQOXKr+EsjSuONv
         tr7VM5ppLN+5CR3ZVrule2sVq5HkIJq2qCaDSrLvb5pPSasN51cmPG3wwrbMMD/LFYqe
         AMmQZxerWXyzf84/KDyv3M9cyXvcf99urtHKS/+Ey0ZlIRZd6Pfkeeoe4ER6xJjvIf0l
         9ZJw==
X-Forwarded-Encrypted: i=1; AL+hErEWv6ehZJP3zaM+55wen2F6nfxLi/qDbfIAEDcTRDofGrXEexMfR+dq1YP/koV4XDrQuH651/8rjzQA8as5l/pe@lists.infradead.org
X-Gm-Message-State: AB4q+uFqRhxpShNTdu+TwwunTqet4+diiscdXSWG/FkPTy29rk1m27VF
	Jmaf5zCKHhPb6EAwFbtTALgbC1QfGTRJFyg0RBimTf3DyaW111LriikJ
X-Gm-Gg: AZFdTZdQExF9C/5+1Rwanz1LTPMLLQx7t83WiWBCI5PABlGRUkVGy8nURIqYuZ/vib+
	xtUmtH6IwNkLsUvv23Pi++vleZ05pnUVCf0GBsyk3bMZuEYppAqwSLVuso/RWgKQlNV/1/5mEbh
	s87HtXX01cTUmcOLG3SSr9k2AM6jDzgQmFYXAkdydon+cSJ7XqffrBALxm8wlevWsvRwQWq4Iz4
	O15ueMRX8hJgxbN9m4wTDXiRJ8Idvd0wnzJxCXqGLaE0jLc4KOTamSRlJ45VeFI7gsEJk1OzoHV
	2i9+gsMORczpsZ7mj3TDwsb3xAZRMABZn79TthuO2ZXC2IPa3p8p6TsETfhb/YSx5nU5xpGEqaC
	+hJYh2MeJIiAKq/g28fZFnBFQCAjeZOqjZxqzJH8KUNyrR0U8MmJFZGGzwj1u2llDUNJRCG1LaS
	FiAawO5yNGNJJ6zJ1kqvxYfcHLnLHH+Ps1HgtmNmg1L7WqQwuxjr/8iEySai2y9UBdAiPrf257B
	VgnHXZQWE6vDfWCObqzLK+a6Sejh3jXyZ1bDbalCXN9GRlfmESL5Gcabal2QCaOMVGCUvfxf0K5
	rJQXzHQkp2yTi2l7VCnO8qmc3wHW/d19Nm0SLdytVf9EBkMboX55xR15x/TjhIAfx/25FKtTN9c
	SDi1PgCFJJO/DyVjYQQhs8Lo6kZp7u4dL8bR69jhs/A==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdb2567e7dmr115503145e9.31.1797854239970;
        Mon, 21 Dec 2026 03:57:19 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:19 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 05/05] arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Mon, 21 Dec 2026 12:57:14 +0100
Message-Id: <20261221115714.99826-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_115721_849341_CDF1A41D 
X-CRM114-Status: GOOD (  14.49  )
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

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu
(binding added in the previous patch), so the rockchip IOMMU driver
maps it to the constrained (GFP_DMA32 page tables, 32-bit DMA mask)
ops.  Leave rockchip,rk3568-iommu untouched: RK3576/RK3588 DT nodes
list it as a fallback compatible and must keep the plain v2 behavior.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 7d16dbb27..2117ce4b7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -29,7 +29,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-npu-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5


