Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70559606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SyM/z5+R;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u2gc4nl5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SIeOyZW8B4sZoLmERNKKmBXfkan+hOaelSOvCiSrDtU=; b=SyM/z5+RgOKwZ2
	CU2cAoHH52B2CjTq5mAnIEvptHzsDhoRzq0KVN1CmLF1c5vVd3iZ5VtjcPBzA4O8dNcCH4mywS0Sz
	SI4wKriiHpPtjlLxN/z4fi/8UxLs6R4VDYYjdUojD43ZVGnjypKRGIyxnG8xz8G6Nt35PBRqye9Ub
	gVW+ZbseXMG76BY6c/L5tsEXfeQ1rMMxb5ei6MfzBQfVXjcz+pY+WvfXO/QSoMcyLbc7vpOVchj5I
	kDFXWy0Cbh789N9EGM3QLTMR1mIVbfX5HwJEvsJJ7GDY6LQC9UzE29qW1uaSaQ4065lMH4CPTdl0U
	zCD5J6bMhc2kn7y1Keag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4W-0000000AeDX-1EDR;
	Tue, 22 Dec 2026 12:34:28 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz46-0000000AdUU-0tLZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:34:03 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so5529515e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942840; x=1798547640; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SIeOyZW8B4sZoLmERNKKmBXfkan+hOaelSOvCiSrDtU=;
        b=u2gc4nl5zJrU7tE9l21AzhDvdVucn2TJwKEWuV5nkQZV6HF5jbBgST/hRhNfuVZuFS
         3Q4dsi2rE3ksVZ+48qRCGymq+CPBDmgJ6kncvmI0Ccyfs6fd58v/C7hliZpGe0pSqDoh
         /JpzA/pRj9rRZ2TA177jBMz+7L5Fo3C+sswBqWExb0Div6hIARH/lqnHNtxQwv/spaHM
         0ihyq1eFUizruyKvfzMxbt6K6ua8fWRWoNjNwJ1bCjlwsNVxRU2nY/QkTOue1XlNam2l
         BX353OYCbBRJfDfHUIPNXJwIkFqMRxZB6g5e2bU6puhuNZlgFrFtx8/VH0Z84bskzVcl
         7Ojg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942840; x=1798547640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SIeOyZW8B4sZoLmERNKKmBXfkan+hOaelSOvCiSrDtU=;
        b=ByYH8MjHUC1FnZokwme/R+CFs+kKvgYGZ0B33C6RkIt3+UqVqysWV2LBf84z0McRtg
         gv/tsTgaYY5Ob/GTwGBrUH2rvw2R61LGkw7/UWfdda1FFYPNnTJTN4jbM7q4RiFQ3vSo
         xNdw6ZPW6PRvsRhBxoAis290fOpJGsalygtClNBBm3qv9glvRSPae8SSYDK232+6QnXq
         8Ni+/wnPexiO4sE57YyixZHnuXdawIt5627aRlrUBqC3eEK8Pmd+iURDVqSZ9B2beZFV
         S1o67++EN6fDW9c9OEfo+gy/BISfbf/HeX5qM7u3YfOPdq3kVtJ6HoYSKsAysGBFg/XG
         cyVg==
X-Forwarded-Encrypted: i=1; AL+hErGDjIHmHEPs2K6bfxMJrJ/O3+rBRUUxhYuPX2XTo1QdwOs3R8W5cTutZawE9hVa36OiVq2KaqYW9txo+ukXQtMi@lists.infradead.org
X-Gm-Message-State: AB4q+uH3Wy6K1fq2QusLk8w4lyGGUJy7s+0DUTuCViuzvI29yq3pB36I
	rrYUEqmxKyMNIIKvBsppfHud+ZYAL80hpvcLHqghRZ9wkA+c2Ds2ckIb
X-Gm-Gg: AZFdTZdDWH7rzJvsa/hCM9h81kLBwlWokqcOCwSTr8y9XcmsEYsmWlk53HZlwhXD+/H
	lvENQjb9t1AQWEu+EFajKfgWSuzY/I9wPiJrKp/J6s7Rtdv06SandaWxM1+B9eOsyoJWYfQqh3L
	P73e5z/nDfPRKYwks4GCMPt6wWlAXxeaWozZ1++1qAV0U77wthcOC82cJUVxAKq/bVXWVG74qIV
	kLryyHpzlp92RC41/zS/GQToXZ2MDcZDFRBCKkngyRYk6oW7CHKu4sSa60LHYfDWEry4vC7dXM/
	JOPlnMaxIL6xS7qI05+Fl2hxp1RD9BQRTPjBoDLW/jYGUjr5MK6UFZo8wqr2VhtG/LfI6S1a6Ab
	Wjm65jkF501YGKwfLhO6Uev7DE5CSwlTRCdF7kW/ze3KX1Dpgwxj6c1iMD99HxfaI2Jv2E16yMr
	SQfWXjjtzUSknGyg03nfjatOJ+VbrWzG/i9WrahDrct/gMcvFXm/VvLNgVyeIWOeq/bwroMCVm2
	oqCYTK77Qbb9nW93LEab5Ux3fVmscdi41RTd5N6n2h12B8DBb3vv1mvsPybiCArHIC4O0miJfnd
	a2TmjAPiw6MmyJ8WKSucrysDc7bqMf+uz2YktdhyXFeZ7JHZ66wiz4M6yiFperLoKTnuxthGrgf
	mukTEfI3nasllTyaw/ki9
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr34444295e9.30.1797942840180;
        Tue, 22 Dec 2026 04:34:00 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:59 -0800 (PST)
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
Subject: [PATCH v12 05/05] arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Tue, 22 Dec 2026 13:33:54 +0100
Message-Id: <20261222123354.89289-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043402_278990_2D9803A5 
X-CRM114-Status: GOOD (  13.83  )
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

Link: https://lore.kernel.org/r/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-chips.com/

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 94ee0c6f7..a7c2fe560 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -36,7 +36,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-npu-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5


