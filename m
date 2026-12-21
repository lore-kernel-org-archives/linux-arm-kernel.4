Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C293F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L3LLfD+l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=d6NdNhIJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WY3Gefre
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=; b=L3LLfD+liaY8oX
	iVBLP6w3XNYx8p9wf/o9tO55LrK8141BoPQ2xbkLXPDjD7ai/rcfEqsxs1wVwC0ziG/ppR1sMqh42
	g5qhrebfUeQNytX6QIc6yeDFUooUefzRUZ7YHdOCi861q+VyBRW6QrfGrXNo7NWWMkwHGjabRJlPR
	4teM8RjDIev9LW8adac7k21wyvgy7ibvnhfBHm/lDuKLh38j52OGp37L22G0DO24S9xMCTrEvqDX7
	jUPTUTmImRaYTJzn09EHO8sB5N0dqNAf/a75prPfNkE8mMn9LsxDGpjgZyRAPWqhzrTbbW7S7S8qo
	fa9tY7R9ROri+l0mt79A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZVx-00000007ZjO-2X3Q;
	Mon, 21 Dec 2026 09:17:06 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUu-00000007Yn5-0sjz
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 21 Dec 2026 09:16:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=; b=d6NdNhIJLBB7ZNPZSF3HBFI2rM
	3RdAWXQtuV1L/GgwLnE+XvmwrAwtd3KWOYquW+V3NkEBjomVQsam9Q+zknrvParobRrM28it7/+hl
	56vLr0bOr8lEYoNoRm7E2pMtyt/8grayZBRhNyD1nFPyUzb35zKetFfo/ROCOP12YJgZbVN2XkxC8
	+/mh7I9U4Hf3sDPiwWKNyiP1Gi7zTvcJofDXb+jz+j4K5SQSKxZGyET1rVw9shL2FLZPhulrpvdAt
	KdNdUtUyASDmOrbhawLh99VZVFkG76TAaQz0kugjBgKV44he9vR50IhQ/P9Edhe1HgIIwy40Rjjy2
	3zENY4Rg==;
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUp-00000009yR8-3jPs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:59 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4efce28383aso524317f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 01:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844554; x=1798449354; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
        b=WY3Gefre3dO9CM5FImql7WkRGQM/csFeKb5IG/t+mxFEfv0vkcNETjv6IbiytikSs7
         htpmruoLJOT6W/wSdzJqAWHzs+HsMcvpJTBjty8eIvnuLugArkiTxeDXfDYuV0riLHCf
         c55zmyYdAj4EJy4OE445yeyojLD8nfZ1w4rJAFAcgJQqB7r+mTOPwdn+RyY7ED0Pnu6s
         JrGU5cCeombS5otCforyYqlgeSevmWmYiz8fL5PR2XnlqltAo4yv4/+sGe+HiRCOMdYH
         q1/eZY6frMZl6NXnfEMPc/QGywyY0f2bXnxdl8H5BVovoZRd+g/ejuOC8aqNt0mjn/6N
         +mYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844554; x=1798449354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qlLaOM3RO+JeGToxgc0bxFSWnlkE8EIWtYa7d7nxPkI=;
        b=auK/EfAN/m+qNzcZIBZHcwj5RK/LoaHLzoqg7TrxMi1k6+eDrOGGk5LCZJHudamimd
         EhFLpHRRk8q3dKb7OMed7HUjHSwQJMr1qh0bbIZO5R9KF5IFXUIHB+oj8SKYRhAYu7tB
         HCC8vPI3bHtb1Fi0HNBthLDlR1b1fDZHF1WjYb71QCUWjgqtrgSquqZ1YWuY4Y3AwgQe
         rZ81mZfVmoHs08YcYZ6nj6a3rS8BzDSGFwvau4oWJ50cN0io7tojNPv7LebRRgREisVV
         SIyCcgQ8Uuf314kkkCDiG0q4tjUqHbUpEH3icWJvroG1ju+74TEcXe5C3X6Zlg4WJ47x
         Wz1g==
X-Forwarded-Encrypted: i=1; AL+hErHXcjX0kuM1IiYWQ2qazvn+mxSTwfjHss0m4VN45lr7MEt3isgQNWv59PjW5jh+Ba3+lwMYfRy5+5gz8Sqc0aur@lists.infradead.org
X-Gm-Message-State: AB4q+uG2gjbDTf5Zyr2jcukRuOR4yf61rg/ZOScUJt6/MXXQH/atm3PW
	Li0tlfQLpepm/k764N/9QF+DGo3FCmHnLhHE9/EbcS6UL4MNdD000n1UwIK91wCZ
X-Gm-Gg: AZFdTZdoz50BIBoJX4JqE5aZJXJWtPJ9N1m6CyKT9wfmV3BqnpZTC06ICzEAbXYZXlJ
	kBqvXwuJb6cRBv4f5Nq5isIbQ+pC7yLuQiWXSfLwBDh3QPVu8/F79lL37V12JP/W874+SQEIsSd
	VaDj+b+EO8d7VmTJCGalQUnlfWIdal9COD8j3f59KaLv3b6+nlhlsdi4pzSc+mRC6z6sYFzbo4l
	AAexNi0NFQTH9QS9k0Ff7N+2bXVbC2FTXdTwv7DXt+8GTAhYY62l21En4nsE6nR0R4B6iTeJGCy
	MBKe+vWb+EovdNHJlxM9RBRnO0P5ScEQL9tCwZu2zzkJ+XD9Ksy9udsyTgVp5qE69HBnHNMfBSY
	PJvPCd7X3Kl/c1R8Ql5Q6tufYV3C4f0tauGtYboKDtEHdt3PdtxOKxVeeVa/xI9U+eUtpPVHEBl
	94JzYWa8DZ+odbXYyVJp53gKgIc1DRrKOoUJVOGx0fz+lsMW4bbb6D/7Gits+yj5kJLKmXmwsnu
	OvxfZt3bcIoxh/2VVaTDD0nAWOy/uWckLGcJA8i3QM/BWBXT9I92n7aKb7oqDOX7a2M72WHGVEO
	1RakB42bg9qVhWSeV+7UkRBx73nXVrXwFiF1j98UxjwyHKyKdLv6qKGgVgCLySkJTyuU3fjP6R/
	ou5omjsgYxaxbsDJwM4TQ
X-Received: by 2002:a05:600c:1f8d:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdb2545b0amr107757675e9.8.1797844554190;
        Mon, 21 Dec 2026 01:15:54 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:53 -0800 (PST)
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
Subject: [PATCH v10 05/05] arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible for the NPU MMU
Date: Mon, 21 Dec 2026 10:15:49 +0100
Message-Id: <20261221091549.17221-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_091555_978976_0F4100CC 
X-CRM114-Status: GOOD (  13.06  )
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


