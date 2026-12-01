Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA096606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3W1m7TyX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=o2RdSdZv;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=QvP3PUsu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vRLUaFy1ath78uTKlHKRkk8NAerTNstj2h4DeGV+/jI=; b=3W1m7TyXFhxAeV7tMpH3wCWFkK
	DqENyh0+x3xLIh6I++ZhDeFZ845bPJfpAa5a6EfjcVIIi1+Vd9BN9KRFfaq5Ky6TOY3M1bCv+kVA+
	e0boouHb7euXuD6mTAnkv2UebtioKe4BcrHrcQ7UT/TWbvZGbugxha8AJ3blk+G0AajZpGjB4pSbR
	DQi8C5rgEKw9Gw+Eq68Hel2EAy6+kwJTzeoPzMnBuHcPnS6MsskqQ00ZhLYPKxmmKbpEdfGsxWFDs
	OzjBaYvhXjs44nOempHc2dKBVHA7Jpym1ta00Bz/aXi7XN9QngjUBLq6RqP/EQI0+tLzfivz3Fpwa
	2e1iDmGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM5X-00000007bXY-3tPC;
	Tue, 01 Dec 2026 11:31:59 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM5U-00000007bWZ-1Bpb
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 11:31:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=vRLUaFy1ath78uTKlHKRkk8NAerTNstj2h4DeGV+/jI=; b=o2RdSdZv9iZXi0+pz7nv8goiw1
	Cq83aCNNPPYWn8NZpOyEnaaztKL1Kbxiz/KZvz/TkHm6AI643CEQMgXhcvq8AAWCezgWxSIXcGnwh
	WL8r+0ukpCHtxUOffMPySy/VxQ+5rixRTgtco3GfZ9jMhpZMdGqUN+YXk8CppS9B4CL1CUnSvOsDa
	nFfvEmX3YWQXT4sU29cGTZrdzJeWVRtBl33Xsx9CyrW1UJuyzIZKT4EHr5nttl3zzswd/MGBbbXEs
	LnSO6iJDndgEs08E8D2mxbbwDgsjw2pFhxjSI7BlJH6usL4Y4EHiJkqb5FAEGcCa/TO/q5UfVS5+7
	8qDf8efg==;
Received: from cp2.siel.si ([46.19.12.180])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM5G-0000000AxXN-3GhD
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 11:31:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=vRLUaFy1ath78uTKlHKRkk8NAerTNstj2h4DeGV+/jI=; b=QvP3PUsuCRx8kzjdbh5nnFU7Pj
	Z1y45GL0FK4qQ0AjsKUTMiRkmZnO/oRXPYkc7QAGUm9+PWRMxt6HDTGVQLiQtH1HEuqp+2vO++U+w
	QRNngAuPnP/IGPR6hAx9v5UXPgXy4NX5Uhs7J891CHenfmwTO1Q6TIKvjQHRrD8o0CBsYdveK65fr
	EG0ErHH1S/osqwWICR8FjIWmdNqQxPSPiN4BiH/wDiRvXMRTvHbKR04uL5lEoUAnjA7yI5jKRq+Cp
	KKHCol/14IyhEy6tbBLIJdEZ5lm5mZY5AoPe5dSfvW6VNTkmbGJSc1x1unxOkUtDeSURzS2w6HuLX
	8UwxfpuQ==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:44752 helo=and-HP-Z4..)
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <andrej.picej@norik.com>)
	id 1xYLfH-00000008rP4-031q;
	Tue, 01 Dec 2026 12:04:48 +0100
From: Andrej Picej <andrej.picej@norik.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: kernel@pengutronix.de,
	Fabio Estevam <festevam@gmail.com>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	upstream@lists.phytec.de,
	Andrej Picej <andrej.picej@norik.com>
Subject: [PATCH] arm64: dts: imx8mm-phycore-som: Add CMA reserved memory region
Date: Tue,  1 Dec 2026 12:04:41 +0100
Message-Id: <20261201110441.3741481-1-andrej.picej@norik.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_113149_966757_612CA535 
X-CRM114-Status: UNSURE (   7.89  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without a linux,cma node the kernel falls back to CONFIG_CMA_SIZE_MBYTES,
which is only 32 MiB with the arm64 defconfig. That is not enough for the
display, GPU (etnaviv) and VPU (hantro) buffers and leads to failing
contiguous allocations on phyCORE-i.MX8MM based boards.

Thus add a 256 MiB default CMA pool. Allow it anywhere below 4 GiB, so it
fits all RAM variants of the SoM.

Signed-off-by: Andrej Picej <andrej.picej@norik.com>
---

Notes:
    Why in DT: the i.MX8MM has no IOMMU, so display and VPU buffers depend
    on CMA and the SoM should work without a special kernel config or
    bootloader setup. "cma=" still overrides it. Same approach as
    imx93-phycore-som.dtsi and imx8mm-tqma8mqml.dtsi.
    
    Peak CMA usage measured on phyBOARD-Polis-i.MX8MM:
      idle / display, GPU load    15 MiB
      1080p H.264 / HEVC decode   59 / 49 MiB
      4K HEVC decode             138 MiB
      4K VP9 decode              242 MiB

---

 .../boot/dts/freescale/imx8mm-phycore-som.dtsi     | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-phycore-som.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-phycore-som.dtsi
index b764f7734868..e5b29fa75b95 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-phycore-som.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-phycore-som.dtsi
@@ -28,6 +28,20 @@ reg_vdd_3v3_s: regulator-vdd-3v3-s {
 		regulator-min-microvolt = <3300000>;
 		regulator-name = "VDD_3V3_S";
 	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <2>;
+
+		linux,cma {
+			compatible = "shared-dma-pool";
+			reusable;
+			alloc-ranges = <0 0x40000000 0 0xc0000000>;
+			size = <0 0x10000000>;
+			linux,cma-default;
+		};
+	};
 };
 
 &A53_0 {

base-commit: 4fd36177c1281252290436f27a034d4473aa2744
-- 
2.34.1


