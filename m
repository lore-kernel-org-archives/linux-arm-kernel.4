Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5ED6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 04:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nQoGauF9;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=abYpzP71;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Px527S6J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=psUEezRQ1/f18hyleUsYShxW4EWgeoBbFhLjOCQDabg=; b=nQoGauF9Zm+hg2
	5PFm5xAuLt1nl+eNmnePJ6GxoM1aixO2jy6Y4CY5Ev9+xGbQrq9o1u7KIDJ/SmuLmOpN7U9yovD56
	v61No5Van66KV3ZHpF0IN4WJnKGd1PukANSPVSsG80fIikVIwbRQYQsmZlbBvLjNGWF5/UxlwFHiY
	eyPPOU+obVEp0zDjvFNgjibyWIv6tWG4iyuu13c6FP06dH6nbB73XQ3SZFT3A3Y2GpW1dCPa96ZbD
	2xMirRQLog80xjI+JU4KK4aANs17c7LhM8HQSzw4JrLndlbiq8CShyjtfq29YB9aDucjp5ue3m9Lb
	gqkpQW2WB0KO1AQYNKPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xilLG-000000052gz-2x62;
	Wed, 30 Dec 2026 04:31:14 +0000
Received: from fout-b2-smtp.messagingengine.com ([202.12.124.145])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xilLD-000000052fT-0Im0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 04:31:12 +0000
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id EA8EE1D00126
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 23:31:09 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-11.internal (MEProxy); Tue, 29 Dec 2026 23:31:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1798605067; x=
	1798691467; bh=psUEezRQ1/f18hyleUsYShxW4EWgeoBbFhLjOCQDabg=; b=a
	bYpzP717hAvzHz7/lqa2dp5CIGRRieMLVU43LqVf7eGS5pVKmaOCVC/lffp6bES/
	Q6wQExL9MRZarPWhRrSZfdxYoR9ievBJXV1tiOAqGa7yi7wJzPYQJGjduwv5AZdP
	CfWfCle7kJkACjhvuwBOnF40aAykS6oANA9hzc20lvXqKrrd6M7kWlvtv9lzHbD9
	R8YiXGijopQTCCEECvzJtlAphERhDwm5VIbvSuoSEWzLrBmoOmhH29SNZkWz9A9W
	k29kN6VMnkq8w0A/56d54CEt/DDyCQlmBZnlAP0YLLF8wXb/RUMEHyzp059r+uKG
	9WJL6Csh4U60axVrD8QEw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798605067; x=1798691467; bh=p
	sUEezRQ1/f18hyleUsYShxW4EWgeoBbFhLjOCQDabg=; b=Px527S6JVujuzrlOn
	u3fOwKaJCl8ii7YjkHlcuoEtrNPon8DVbVENgzycXF2DKMkJSnEGSObP+gQ81y1i
	D+iWd3XJeS2cNE5lhlo1flhC+cv7VJG6Cmr09uNK+wfRoc90qTik2mNMsP/rTdqE
	8OVu5Cr5jpBxknalEVDnKzT1huj08H0DmOtFdH5FKYlfTzzO6BsBSYey7n9ynQI/
	noWTbTpqvalBg3Oh4iiR2e7IBVx+EUaB3jbtKBD4Meh0i0Wet7RjJlj9Sz2IemVS
	DyzA/SvQlih1hThtevzfOk7kXcQMi4wsFra3zw1VlYSd65EGTHVcH/mRtZbIPGjf
	8qhQQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798605067; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:LWnMmHETnqJPN0mcjxo5VBx9F3F4CozkhjMQ2ANPQUCLRmW
	xSEbDOFyRVByG3mV2yIAvVvdxD9iVR58SM1ar7zDcSInN5hMEqjW7BBz40ReL3Xo
	5qkU9OgCGEEnbhuTPd+ox30OqlgBPfDMTxRPpvH+QBbCjUd2wQNw4UAI3HVsnn4n
	tkPe5OWpiJN2AmkiBsvf0swjzPgngna46XGyuqvVLMdk7UDnQUqrK3SPNvrwDAyv
	x2M9QRHkLWH94mN1fkBuHA7pXWiLqu23Pz12a2PW4ku6Ude/efiN4sLoPjMQswLS
	CwgQyYwkEkobKTh3jNX3tCiYPkOgJ8c5mkM01Cw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CSunkEwEIe17sbgKmLBpif6IUH+0+F2T8/tp3RyavGI=:pboVbRT8zoqTTERdY74ZizN7iu1M1DXpNuN3Os6H2EE=;
X-ME-Sender: <xms:C4k0az-dnGpywArWO309wD3Zt180ww1xrIaNJPwBG6oaw5I6vc_R1A>
    <xme:C4k0a6Zmr9RqLZa3SQspdfdkm-1paZLbRF9mfPTRazspnrQdGB-miy0i3GV20wiBb
    7dKZf4WftfXvG7ZFJTdqsvTSHhvXted4MyCOyLoizj-YYfPBf1g0Gkr>
X-ME-Received: <xmr:C4k0a3qLr8bg0R288FBDs_wIAhkhuKZdhI92am-h30JI5etqZUCI7AGCZ5Mjplal-h6NuPLl9wSSmmKvJR_L84x8Pfs3oE6Id8eG8_ltSQ>
X-ME-Proxy-Cause: dmFkZTFfzxTLvyWk8itE7j6MFmtjysQAltcBCbS4C8O0I/oCnrqgZw0krlXTMvC2JT1xRX
    gkaFpk4HwvP4enGm03uJQ/h9cTHdBFaEl36/az1rItzzkZ6SQv+ijF4nNxgk//5mn7M4YH
    w50Hwb2UjEDTKP808gWuRLxp4v+ns32hS/vjjg9l9BhRbiQWbnMiGezDV+AuWXQi73H1bv
    GpO5jtYmFB2TjKbF6rx247mmCgSIZK8BDfXzI+5xHJIvHqVkC3OWY9BYU6ul3N6q1/YaFS
    ZdQp4jGCUEOU5rabFGKy7JfAxeebHM3Vsbw7t7Wgey/nCg5pLIvOWV7g6cf5c5zUqG2GOK
    zegR0jCPA9csiscrLllZHL0Dj2Vd16zSYBPL+s1Sw9ornLcVGtkpEF1dS+1JutjC3P+o9Y
    mtgJL2+En8vYWiJLD9xxXB/9w3ztZeoE80BbTvqBxrTbxRxFw9wV21FAb7Z26etoN2v8cc
    587f/jdpkmOVEeD+xZKvnKcV9pdCbjvhbNMwYdG6dW3rt/bktbALmIuyCpQTfwKT2Cishp
    P69Y0kh9fxY2UE3i5ddKCi0T98KJNI7xrQ5K5OT+dAnGNFj0lf7AIsu/x9Ufsp/acC2kcz
    uF70oMqF1WrNw2zMqKt61YbXEfZXkoftd+bSF9e9UDylhMhC07jhna/A46ww
X-ME-Proxy: <xmx:C4k0a6aark3ZhgO6M_-Umh6seOAFXD00ruggVQ2UZrGWtmoK7dviXA>
    <xmx:C4k0ay4c8MG-FC9vCtRM8MyPEvPixQdCBlk1uwffmfq3X2scaQ_bGg>
    <xmx:C4k0a9TqD40WbM2Yeo3NLGd_Q8rCOfUM3Ozih1WWGbrY3bis2p9Dig>
    <xmx:C4k0a6sz6EtOLjrIidgoIokqNpUov9cu8M6Q8ldjYQRj8k7DYRs6gQ>
    <xmx:C4k0a9clPPMa6OMY9fPRY3nFRChAICtV1R7-FVjpzkU5QAy6vud5DgC8>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 29 Dec 2026 23:31:03 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Heiko Stuebner <heiko@sntech.de>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Igor Velkov <iav@iav.lv>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: rockchip: add the missing clock of the RK3576 vdec IOMMU
Date: Wed, 30 Dec 2026 17:30:30 +1300
Message-ID: <20261230043030.3150867-2-gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230043030.3150867-1-gahing@gahingwoo.com>
References: <20261230043030.3150867-1-gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_203111_298300_57ADD6C9 
X-CRM114-Status: GOOD (  11.82  )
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The IOMMU of the video decoder also needs ACLK_RKVDEC_ROOT_BAK. This went
unnoticed because the rkvdec driver keeps all of its clocks enabled from
probe. When it leaves them to runtime PM, the board hangs as soon as the
decoder is suspended after the first decode.

Fixes: da0de806d8b4 ("arm64: dts: rockchip: Add the vdpu383 Video Decoder on rk3576")
Cc: stable@vger.kernel.org
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
---
Reported and discussed here:
https://lore.kernel.org/all/179606297701.348956.13811482124364500509.b4-ty@collabora.com/

"media: rkvdec: Do not keep the clocks enabled from probe" should not reach
a release or stable before this patch.

Tested on a TaishanPi 3M with 7.3.11 and that rkvdec patch, only the DTB
changed:
- without this patch: hang after the first decode, 2 of 2 boots
- with it: 60 of 60 decode and idle rounds passed

 arch/arm64/boot/dts/rockchip/rk3576.dtsi | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576.dtsi b/arch/arm64/boot/dts/rockchip/rk3576.dtsi
index f8bc79ac47ac..9d762b299698 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3576.dtsi
@@ -1396,8 +1396,9 @@ vdec_mmu: iommu@27b00800 {
 			compatible = "rockchip,rk3576-iommu", "rockchip,rk3568-iommu";
 			reg = <0x0 0x27b00800 0x0 0x40>, <0x0 0x27b00900 0x0 0x40>;
 			interrupts = <GIC_SPI 309 IRQ_TYPE_LEVEL_HIGH>;
-			clocks = <&cru CLK_RKVDEC_CORE>, <&cru HCLK_RKVDEC>;
-			clock-names = "aclk", "iface";
+			clocks = <&cru CLK_RKVDEC_CORE>, <&cru HCLK_RKVDEC>,
+				 <&cru ACLK_RKVDEC_ROOT_BAK>;
+			clock-names = "aclk", "iface", "aclk_bak";
 			power-domains = <&power RK3576_PD_VDEC>;
 			rockchip,disable-mmu-reset;
 			#iommu-cells = <0>;
-- 
2.43.0


