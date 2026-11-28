Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95057606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 22:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KMmet2Y7;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=ZPbOuR0L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bHyAw2MG+oHCIz55hRRvqDwMzcpMBeMCiiGPtY+Eifk=; b=KMmet2Y76YCSjH
	4ovyfYe4oF23WnBUydbYzey+lDdz9iy+rBpxZn2dusriE+YBALRX3E/SaK+RsR72sNGMlgsWmV/DT
	ulGxz5ucOfkmkf5pR9pfY9a5+uTOeXaUMeTyMEUpH0y235NcCo0Isc4eZ+sYULuSQNjxtnJUPVkzH
	BrAA0DZHo6WKQ85posZPGFJ++V60HPp+7wr0frqeG6MTGyGs6Qd7FP7TpY5mlatDiVBUECWmHmLQD
	x29jSppowuFjweap+1qAogHKfGXlLhfMy6oD8dNtMtP1TDAuO8yQN3xeoB+AkimgGCXU1b/gs6g4P
	XfmaMjqg1sdo3UKo+iQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQX1-00000001FQC-11sD;
	Sat, 28 Nov 2026 22:04:31 +0000
Received: from qs-2005h-snip6-8.eps.apple.com ([2a01:b747:3006:205::51] helo=outbound.qs.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQVV-00000001ECy-3z2X
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 22:03:02 +0000
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id A02641800294;
	Sat, 28 Nov 2026 22:02:52 +0000 (UTC)
X-ICL-RepId: 01a2242e-bcf5-7c1a-ab50-cad74c516396
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903377; x=1827439377; bh=bHyAw2MG+oHCIz55hRRvqDwMzcpMBeMCiiGPtY+Eifk=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=ZPbOuR0L/vUVw8qOWoHLg9P5HDiD5o/1ULb1cRpqpf7f07dTVlay7dOCWEPkntP5DLJ2Spx77+ZdRML6bF8rFx2W1XvLdjlC9Phq1iyaXZ6NOYqvUuZYAN+h9G+xO14FSwT9Zd1Nd5X9jrUSodjGJSUTdMj1VfG9NsMuNZlcsuCeLE5dDQzN+3ztRF6M/J/y7FTqd7auzET5nIMH6FJhCCEyIe4etexnt65ErInrnMhWntp3U5Pz3mIhyXGwcMjKLghdS8oVZU5vL2N9VAbRVxtonO5gYR8AwvM584KSRn/irTrkC2Pb4oGPntKkCkc2Ni4u5wRWDFcETxvaYgCcnw==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id 2B4C91800201;
	Sat, 28 Nov 2026 22:02:50 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Date: Sat, 28 Nov 2026 23:02:31 +0100
Subject: [PATCH v4 12/17] arm64: dts: apple: t8112: add avd nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-avd-v4-12-35ad7d52c842@icloud.com>
References: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
In-Reply-To: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sofus Forstreuter <sofus.c@icloud.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Authority-Info-Out: v=2.4 cv=MqbHeGae c=1 sm=1 tr=0 ts=6b0b4f8e
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=M9Sav1zvfn_GK7Wt-FcF:22 a=v3ZZPjhaAAAA:8
 a=9kiG86roBcscNhQ-f0AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX+bLomb/30ir3
 xu9n9qilQ6/ih6Cce+PkJTiW2af0oZfiCUAP+5dZK5f1HOzh6HFFyUxWgwWvCe5uMu55VZ7doJf
 OMy3gaWHwJKSOez03JGhnbSsx4g8CbOSP4gj8ioZbNi3kh31t4oprMhzdPzQsmCiw8bySluFXux
 B/0inK3x+Plmv+UddPHCEc4jjfjmiYOWI1KffO7uItcteQ6brSMtHO+ubGVol9rIj/v6r7jHHQl
 ScyBA/RRuizeZAIPAcQ9W1Dyf8tvMP07U2vItS0hFem2eF5E/tHm9Fp8h8EixZrx1MIkhbLvTzU
 nE/uGa9CIaRUechKvh7tyxPBYffIaRWnROd22jUy0rsvKS7rL/ZxgznLxLWWy4=
X-Proofpoint-ORIG-GUID: AL2hN5_VgXuyO46g__APo-TKyRZ8q5Gp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfXyhav62VBHS6H
 issunAKknK3uSr2gv3MCFxWo9O3P88x5yInP9fcd07mdzqiBS04GAFb/tyxWQmT2NZo401tpqwB
 P8yhn7mZdUCgOwHO8hd7Db1nSUAUCas=
X-Proofpoint-GUID: AL2hN5_VgXuyO46g__APo-TKyRZ8q5Gp
X-JNJ: AAAAAAABSY1ugmB6nqmv02VFKFAlnhM7OA54SVivlrCZOP581LZr1+vy1o1OAm10xuYlCa
 Cg0mOvhmvaQ1OKEOdbjxp8anJwyTB0EeNcJ3a6i1eVXTy83Qy1rOa4+wWVqYb0CJSIvd0i
 ZE7SPcNlU7KIwXJ46VHq83t7G0jEg1FUam9Lhaun33a4MpqkNEvhSM0wWPtkeAHIDo8K3r
 o3fVoTajr0sqvSaUHGp/Ras5y2dQv6B+1hATfQPABZLfR1JqIQIE2HRstFEx34YLVLSGln
 qo6PWldSImuIRoyu1XVyK6QuEpi0U8xL4gb265oVusQrRNdPkIEYRx9MwBS5jQEzAHGz4z
 mCCxJSuWaBX9qrT9HbH+5eoUidUsCT36tVowjZBx0rP2fKzXbwWWCKl6jNSdqFBIUVGc8a
 fJ0xq/Qq7GCzCkQ+MOlFLIs/yTPTL3pQWNcPpmo2MYfeYPJyEIJbcmiSOBDn+Uw+/E2+Pu
 ExjnidiSJEOPifBKXdqVCFyA3J0asKhmRpep1v42x8TF1FXTBQFvl/RQeImS/XpcwdvuLG
 F+QWc5+GcUJU+pXnybT442KNst2f16+uQ2jc1/cn1+8RcYTzZD8RqEqXv7E/7iFsr9PATD
 MgIhIhZ5QFAFDNW1SULYSGeCWFNsGMM9h+DnLz6RbMYxwxnyzfP3vNeXijyhD6EfIWCs8t
 tiAr1TDjsvclmKBiFiWshJijopaNZHOaUihY/F3zekNtkwHEyOlA2rKZao67V4cKRfFzu3
 4MbESg8P1SIac0qkYrEQBw58tXenUl5mD3Hnq7k824GpkMjGWDW4zXVcew6SnNlcqauBBD
 NE3wDWWhSA5tR2aXj+iiHwa6PJXw/0DnbMJIRDGv47fO44+RkSzhZ10a9Ud0MDmhlKur+x
 w3Hb3km3WV/K/mlA==
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_140258_121588_659357F9 
X-CRM114-Status: UNSURE (   7.09  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Neal Gompa <neal@gompa.dev>
Signed-off-by: Sofus Forstreuter <sofus.c@icloud.com>
---
 arch/arm64/boot/dts/apple/t8112.dtsi | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t8112.dtsi b/arch/arm64/boot/dts/apple/t8112.dtsi
index ec248ca052cb..bbf123c8e120 100644
--- a/arch/arm64/boot/dts/apple/t8112.dtsi
+++ b/arch/arm64/boot/dts/apple/t8112.dtsi
@@ -987,6 +987,39 @@ pinctrl_aop: pinctrl@24a820000 {
 				     <AIC_IRQ 307 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		avd_dart: iommu@269010000 {
+			compatible = "apple,t8110-dart";
+			reg = <0x2 0x69010000 0x0 0x4000>;
+			interrupt-parent = <&aic>;
+			interrupts = <AIC_IRQ 674 IRQ_TYPE_LEVEL_HIGH>;
+			#iommu-cells = <1>;
+			power-domains = <&ps_avd_sys>;
+		};
+
+		video-codec@269070000 {
+			compatible = "apple,t8112-avd";
+			reg = <0x2 0x69070000 0x0 0x4000>,
+			      <0x2 0x69080000 0x0 0x10000>,
+			      <0x2 0x69090000 0x0 0x10000>,
+			      <0x2 0x690a0000 0x0 0x4000>,
+			      <0x2 0x69100000 0x0 0x10000>;
+			reg-names = "piodma", "code", "sram", "mbox", "ctrl";
+			interrupt-parent = <&aic>;
+			interrupts = <AIC_IRQ 667 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 668 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 669 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 670 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 671 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 672 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 673 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "mbox0", "mbox1", "mbox2", "mbox3",
+					  "flag0", "flag1", "piodma";
+			iommus = <&avd_dart 0>, <&avd_dart 1>;
+			power-domains = <&ps_avd_sys>;
+			resets = <&ps_avd_sys>;
+			dma-coherent;
+		};
+
 		ans_mbox: mbox@277408000 {
 			compatible = "apple,t8112-asc-mailbox", "apple,asc-mailbox-v4";
 			reg = <0x2 0x77408000 0x0 0x4000>;

-- 
2.56.0


