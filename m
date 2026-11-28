Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF48606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 22:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ycMj9rTJ;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=ywz0sPH7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K0HTDalcPaAyASMyfDGgc8p0YN4QvD+yZQPbJnRsXr4=; b=ycMj9rTJmDtWKn
	0kKU9r6T0a1rAkBZuyvQq3r1up2IZ8fM17ntARjLV9ohb5SfaucQPoONZlSxVnvXYKQszi7JLJo9V
	45Yx+1Ah4dsI4vfszYWVLJV74brEnhf7rsmIbutlJJmoynUQd6FdhpyPjqyn0WHHBZesDGtfkCYno
	1o96ed3UEKV1W61u6HEnheLZ52rWPa5yavIcwZ/A48tZq6Z7Buxt0E1uIocjm6J/UjlF7JTz4VBwe
	rgzi8uZglA7QXpizvkw3QNIVrdJA5sHR4Og3V3IeS00/DV8UsGIMmtM9hCRL286ik39C5deTnhVFd
	h4a00w2IGIB2ozprczeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQX7-00000001FXd-2NbF;
	Sat, 28 Nov 2026 22:04:37 +0000
Received: from qs-2005g-snip6-5.eps.apple.com ([2a01:b747:3006:205::44] helo=outbound.qs.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQVb-00000001EIS-1Na9
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 22:03:04 +0000
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id D315B180020E;
	Sat, 28 Nov 2026 22:02:57 +0000 (UTC)
X-ICL-RepId: 01a2242e-d149-72d1-b4e4-b78438a2e2ea
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903382; x=1827439382; bh=K0HTDalcPaAyASMyfDGgc8p0YN4QvD+yZQPbJnRsXr4=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=ywz0sPH7UVfmYxwxqfT0bLeVwE/gTV/jN6jbH6awMaRSkvo7AoGSxe2VIiXi4v4gKivEIjOFdIC6Q7KWC9E7JXf2x40C8kMRCRXrnDTGXsyD0ZYBCa+WfiNOmh1aIbEQkLWqHvp8crrzf3znavsGP4sLo9VxjFaVHJ2AxJ7VO3NMzWyJ1jRbA87an4LAAzbalXPEipTTX+jZxB2UIgSxN8XNZ1qhPCl5tvK4u+OTmpHVS7KcUWtL7cwSHZ4UWIAHAj9QaZKGeunzw6SDMpg+/BEi++qKSkPzj63/E7EbI0XEZc8YDDPFnRABiDl0THI1U7mozFdGnoSvT+w82Ofs7A==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id 562CE180028A;
	Sat, 28 Nov 2026 22:02:55 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Date: Sat, 28 Nov 2026 23:02:34 +0100
Subject: [PATCH v4 15/17] arm64: dts: apple: t602x: add avd nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-avd-v4-15-35ad7d52c842@icloud.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX0Jwg0Bnnw5T2
 YWFnkeYBNLWU/2yqu7VBngZzrv59TKiT8HpBlhMoPyMeAubvxXUbcmELLMKYkDXCa5vCYXLhRz1
 4HxPGhmDjjgSecELwvyyNOuN0mOMmG4=
X-Authority-Info-Out: v=2.4 cv=LsgHWXdc c=1 sm=1 tr=0 ts=6b0b4f94
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=DklAH-oqaN1iciwkUFA5:22 a=v3ZZPjhaAAAA:8
 a=oI5ehSekA3XTy-s6cLkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: F8nlD5_s4nVWcXQpovPK7evW7UlGercj
X-Proofpoint-ORIG-GUID: F8nlD5_s4nVWcXQpovPK7evW7UlGercj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX+YIVow3wYHYz
 54aYcZ6IJSUBHTZyG1LBN11uL7ADqYWGW6v8cIfT8E7rpUfLL33Nj3ZNf0RhSoBFdaggoA5lWzk
 lnev6oPt0wjAvdOm/dO+6t2M2OjShtgHyF+raB7J4szzAvp0DV8/gw8aC7A37LL3U8B3A11GQQO
 uXJrDtsmmZ3WcuUOBRGeqpjOfXXIxqWb1J+nIDfuaEkJHSxNrtEwACswlDAtDhvM6ttKMXdM1qM
 6V/RF10AeGvEQnrGnMDJ6ox0261qBtebkc244fAq/OT5XZb0DsII2o84OQFIbgg2P5dzQZI3BC/
 nZGOs6ZI7QbP3w2TtxecIEuNLo0uk/xNcCbwVmWDtDVqJzt76gEgXGDLVly+TM=
X-JNJ: AAAAAAABKFczg+PGtKOvC70tf9x/9njpFQgncyJrfAcKDYsJFEYP5m0fqIzA47GF2VcB90
 mjxZf+b8p//xGY+PH62xpUMJIXeRYkmUAYnjqdvArg5ANtKKwrcg6vBqG1e400s9Xu5luD
 u0AiY8r0q+7HAUNV2gc6y0cnKl/hLGfvMRpNXGA9sQB8Qek/l9IljWru3TYlEg4PW0WBJU
 ACZP6LSPR/QB3f5XuMavAKUoZeH7VjuheXOMOVjujAkrEowGNKsuw9l6ONFvNaMxy7f2W1
 yloNyCVqn5exF2myu0l4g25vIT3B53IRTTDcfCvC/Clpy3aA6YAWn88heFdEN4nXLm2iNm
 H7sFtKuFhYa4QZSX+AZ+7HixeAfkoMmtH4m3l5vWIbQUYfWqlpbWXQz9gCaUius3rZBARs
 y76s4QtWL0DncLDfnuovecziTXzHekFCw5uDLcuQsfeQp4vvrHziqLWsgUs2w43UJyveur
 5M+ly1qoYQrBzMJe2j/cHmPHFKxf8OZf8VZIOebCG6KqSQoaLUZ92doas5x0qq781vPCMB
 ZbxOe8YAssXMa6Uy7+focxficpMcSXzS2PKPbqRQUA2iTQIog5+hc8/d+VYw7fp9UWueYo
 bw69YwEoTOFKGCrms1TneCBZs3TIxUbS+i172l/VTZbNHLgH9bwmVUbvCx4xxqLdG4La53
 n4sUem0adJwadTfjVCnWqcBYQgDHafk/yc0qhl8TgSH6Hyna79UX1Aa/BsidcT8laBDAt9
 fCJ30xGcHyKfJ4WtBYKIkOfiKeUCQNbgHbj0FfxRbkZqZi6u8j/MCjc69TUoFiGGynQ2P2
 RYxPpTVhmAAf6MdRlcJDOx4ld1yOFidyBO5KisrT3Hr6T0ANLRmZQNAovaAIiifDaMnAos
 P/jbTgdWd9QG60RNQ=
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_140303_450093_97FEB4E2 
X-CRM114-Status: UNSURE (   7.35  )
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
 arch/arm64/boot/dts/apple/t602x-dieX.dtsi | 33 +++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t602x-dieX.dtsi b/arch/arm64/boot/dts/apple/t602x-dieX.dtsi
index 4044c4f21795..3cccf103375c 100644
--- a/arch/arm64/boot/dts/apple/t602x-dieX.dtsi
+++ b/arch/arm64/boot/dts/apple/t602x-dieX.dtsi
@@ -24,6 +24,39 @@ DIE_NODE(cpufreq_p1): cpufreq@212e20000 {
 		#performance-domain-cells = <0>;
 	};
 
+	DIE_NODE(avd_dart): iommu@287010000 {
+		compatible = "apple,t6020-dart", "apple,t8110-dart";
+		reg = <0x2 0x87010000 0x0 0x4000>;
+		interrupt-parent = <&aic>;
+		interrupts = <AIC_IRQ DIE_NO 1095 IRQ_TYPE_LEVEL_HIGH>;
+		#iommu-cells = <1>;
+		power-domains = <&DIE_NODE(ps_avd_sys)>;
+	};
+
+	video-codec@287070000 {
+		compatible = "apple,t6020-avd";
+		reg = <0x2 0x87070000 0x0 0x4000>,
+		      <0x2 0x87080000 0x0 0x10000>,
+		      <0x2 0x87090000 0x0 0x10000>,
+		      <0x2 0x870a0000 0x0 0x4000>,
+		      <0x2 0x87100000 0x0 0x10000>;
+		reg-names = "piodma", "code", "sram", "mbox", "ctrl";
+		interrupt-parent = <&aic>;
+		interrupts = <AIC_IRQ DIE_NO 1088 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1089 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1090 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1091 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1092 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1093 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1094 IRQ_TYPE_LEVEL_HIGH>;
+		interrupt-names = "mbox0", "mbox1", "mbox2", "mbox3",
+				  "flag0", "flag1", "piodma";
+		iommus = <&DIE_NODE(avd_dart) 0>, <&DIE_NODE(avd_dart) 1>;
+		power-domains = <&DIE_NODE(ps_avd_sys)>;
+		resets = <&DIE_NODE(ps_avd_sys)>;
+		dma-coherent;
+	};
+
 	DIE_NODE(pmgr): power-management@28e080000 {
 		compatible = "apple,t6020-pmgr", "apple,t8103-pmgr", "syscon", "simple-mfd";
 		#address-cells = <1>;

-- 
2.56.0


