Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1536A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MVXJ8+Lo;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Sz5xgevV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:In-Reply-To:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OH13rKm6aJnfQFLS+osl1NkVw8pPuW6Hdy0WTjnOhx8=; b=MVXJ8+LourM3Mg
	SNzoMeHfRpn+cR/y0LnfJjTs0E0teLDOEdo4gv8uvYvUTt81lSfPbNIJGACcWFE1xGH5kxBgHJ38M
	XsahVt9+FoLPZJpYYsIhkXZ5lTXLXHhWnVduK+SE19E/XQABDhRNxK9BdvQBcPdmNFlLGGOw+mpwh
	mApB6Lx6q2iq2uA0igqpp3KeZ8/yxsuYlWIURNqVVS6knaHMTO9oGfeSgb7q45E5nUZSW1k4+65O8
	xW61ThNtb2juVj6BwI2gXTwczQvwZcLDv75gO/M2pvBvpZIvhqQTpzXuSoZNcfwgxG94rwSIUBX3a
	wghz5DdbyANzqc2t0I3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8UL-0000000F5cr-1MsN;
	Thu, 03 Dec 2026 15:12:49 +0000
Received: from mailout2.samsung.com ([203.254.224.25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8UH-0000000F5aV-0jpi
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:12:47 +0000
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261203151243epoutp027af10e9f44fab8ef8bf21cfe656fab09~txx8tZrb12401924019epoutp02X
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 15:12:43 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261203151243epoutp027af10e9f44fab8ef8bf21cfe656fab09~txx8tZrb12401924019epoutp02X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796310763;
	bh=OH13rKm6aJnfQFLS+osl1NkVw8pPuW6Hdy0WTjnOhx8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Sz5xgevV1OmFhB0Xi3TfxN3rbf9PBkIl4nkViha94VSdQc8YwcFxzxTl0FUpH7K5R
	 uQr93K86eO1T62VqjpE3dXZMz/3mRJGgmV8FRSzdAZ0EJuZwxoS4I1zFirV6Hj7Hwn
	 j/7vwXdOdAFUOQBTFAuiKNrkhUnkh6WYyx2vwrfs=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261203151242epcas5p4d477efb3e6adeda4a6d9d3e807b01543~txx8Qe6oz2305123051epcas5p4S;
	Thu,  3 Dec 2026 15:12:42 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.95]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jgJ5j4plsz2SSKX; Thu,  3 Dec
	2026 15:12:41 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261203145347epcas5p4eafb659b5f90098ad8f6c2f1658c838a~txhbXUkLx0839008390epcas5p4G;
	Thu,  3 Dec 2026 14:53:47 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203145345epsmtip1eed4678592af0c7c1bc323dfa258c6ff~txhY9QpOC3228032280epsmtip18;
	Thu,  3 Dec 2026 14:53:45 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v4 13/14] arm64: dts: exynos8855: add cmu_hsi clock DT nodes
Date: Thu,  3 Dec 2026 20:40:45 +0530
Message-Id: <20261203151046.1562399-14-raghav.s@samsung.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203151046.1562399-1-raghav.s@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261203145347epcas5p4eafb659b5f90098ad8f6c2f1658c838a
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261203145347epcas5p4eafb659b5f90098ad8f6c2f1658c838a
References: <20261203151046.1562399-1-raghav.s@samsung.com>
	<CGME20261203145347epcas5p4eafb659b5f90098ad8f6c2f1658c838a@epcas5p4.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_071245_540808_8DED171E 
X-CRM114-Status: GOOD (  12.63  )
X-Spam-Score: -4.6 (----)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add required dt node for cmu_hsi block, while at it add
sysreg_hsi node which contians bits for DRCG and MEMCLK
which are used by clock driver

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 arch/arm64/boot/dts/exynos/exynos8855.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos8855.dtsi b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
index c2617cd5d51c..8ce136e1e4f7 100644
--- a/arch/arm64/boot/dts/exynos/exynos8855.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
@@ -241,6 +241,27 @@ pinctrl_pericmmc: pinctrl@154f0000 {
 			interrupts = <GIC_SPI 395 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		cmu_hsi: clock-controller@17000000 {
+			compatible = "samsung,exynos8855-cmu-hsi";
+			reg = <0x17000000 0x10000>;
+			#clock-cells = <1>;
+
+			clocks = <&oscclk>,
+				 <&cmu_top CLKCMU_DOUT_HSI_NOC>,
+				 <&cmu_top CLKCMU_DOUT_HSI_UFS_EMBD>;
+			clock-names = "oscclk",
+				      "bus",
+				      "ufs_embd";
+			samsung,sysreg = <&sysreg_hsi>;
+		};
+
+		sysreg_hsi: syscon@17020000 {
+			compatible = "samsung,exynos8855-hsi-sysreg",
+				      "syscon";
+			reg = <0x17020000 0x10000>;
+			clocks = <&cmu_hsi CLK_GOUT_HSI_SYSREG_HSI_PCLK>;
+		};
+
 		pinctrl_hsi_ufs: pinctrl@17040000 {
 			compatible = "samsung,exynos8855-pinctrl";
 			reg = <0x17040000 0x1000>;
-- 
2.34.1


