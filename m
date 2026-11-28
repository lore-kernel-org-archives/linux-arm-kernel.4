Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF271606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 22:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VF9HvmMR;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=pkY7RGoE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Rjmw76P56YEg48z4UZlT19UhD+Xh58bfuELJ4VDAM2M=; b=VF9HvmMRLHrpyO
	WqLKUqmFShlMIgkESQYaJdG66MEgrzZQvHj9bQalHiFMGL51kB+hwWwN6g3UiLW4t1O1KshktYFuu
	KpRDxSqG3eg29+wvovfiG4jNCwer+DVAql282f1E9rHOJS3Sl24jwQpw8bHlk1wg82jHIQ0Smwnfk
	m71+M9tzYztOfPeFe6Jn5UXTNTtiWyfjmr/5xfr20221YItZKjebjCtkkWqm9GDCrrAavyiObOsGQ
	KsRluhJZPKT6NmV6SXPPpq/nkDM5o/YXOnFDWWboMJjqf/vU0LeAOxbL26or7w5u1RlKp0o1kcBzF
	yu2knh8UxBudvYFFciuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQX8-00000001FZ0-1Mx7;
	Sat, 28 Nov 2026 22:04:38 +0000
Received: from qs-2005h-snip6-11.eps.apple.com ([2a01:b747:3006:205::53] helo=outbound.qs.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQVc-00000001EJb-1C5S
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 22:03:05 +0000
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id 4BE4E1800222;
	Sat, 28 Nov 2026 22:02:59 +0000 (UTC)
X-ICL-RepId: 01a2242e-d700-758f-bf95-d3c01748862a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903383; x=1827439383; bh=Rjmw76P56YEg48z4UZlT19UhD+Xh58bfuELJ4VDAM2M=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=pkY7RGoE7+UsX6G/w4mQJBQKwYchRZB3NsvkGWtEiJz1zOPoaNXSXPJZzb3faOavJvwE4MRndWDLSusjSC5w1WgJNdvPvbFOM+Z/UbI4BqvhWIJh8LSSusepk7sm9Oy+DlCmbM2eQ+0u71KxFs50o3lGBsTAvJSk6K9t/akg//mEuwuM+0tcXpSSFhlQYEz/YzyckAVAeuGMmkkZf/y7jEAj9SoOXtTHO9TROLxrQCU5IWIkM9qj7JxDY1JfCKy+l6Qh4ZH4qWvYlAwvTCmGn8JNTbfaxP4CEP7HDFTWJsMf+kONbMGNuNK1CpFMuQaFyvqxyJWhMy5JLtLBIULlfA==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id 11EC11800201;
	Sat, 28 Nov 2026 22:02:56 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Date: Sat, 28 Nov 2026 23:02:35 +0100
Subject: [PATCH v4 16/17] arm64: dts: apple: t6030: add avd nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-avd-v4-16-35ad7d52c842@icloud.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX9tjxRPZ8d00f
 hy8bYlKhSvCaeLE9bS6Pwyi3lG3wfjFkEI+aA+dMAYADSG+F17PsYe95cwOOswqqvTMCA64puKt
 ozejCJR4Q+vdiS83xVm1auSqpbGL0W8=
X-Authority-Info-Out: v=2.4 cv=PYZqFShd c=1 sm=1 tr=0 ts=6b0b4f95
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=HxOO8S7qDNDRVQTpMkN7:22 a=1-P0SRgB0hgiDeu8hSP7:22 a=v3ZZPjhaAAAA:8
 a=507KCcAgMSliuwDla_sA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: Q2sFsCm5l0Go486jENqd68CIVgbagLhv
X-Proofpoint-ORIG-GUID: Q2sFsCm5l0Go486jENqd68CIVgbagLhv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX2y/nzT2eMsbe
 58LqNxYOCeOfKotckANpY+kqTFAq0CY8mXPpMN9irqe8JvMYLgEZbvJj/RhOaXQ0J/ijkqes4j4
 Mrz508kcfGe9ZqwbCDRZAKIH0yEyMYicRwUDSm15yp81uvJ34zwQ/CfIXrtbK67Jg38XP/zu+hO
 g4oA8i/DmbISMrYGH0OigmWFpgwk6063CHrKK62oCwul4G2UnYSVXxopp7gmAjUwhhIwTdu+WWM
 jMZr2wfrMWlGqsn40UmSiTuaVmJEy+Fh2zV7TgcGDa0eZaDzTIggZM+/J5kzZLhZKdvYqDtepwL
 zyy7aFSHmEYMW4tXgZB6zsJQLP5/CrAPi9yNmJYw6TWj5d3z4FLjzZQ1uWCc/c=
X-JNJ: AAAAAAABAYHlO4TFZKTlocNYnhzPaXbElysV82ebGNzLTTvmw4m1IWrMVEigrgypQXmuIC
 A3sdoSuPOjor1Adse3eG2IATzTKObhZo2BaK0Hix/GUA3dkhNUB30ltMLfc0klZKQ/FMOG
 1aq7oGZ56z1bv+TJx2uGgohoH9IuhEkLSOkvaYcRjA61DQi5AtvVjnH1ZALBvl5TYE0/Sm
 Qm19SKxolVac5gg692R9ZKWo0T/WSwwpmBGfWEniPwe3SvB7Ug/CPW/wi4bsyW/si+dJym
 6BG5/mPHiL6xdecmr7yYCBRU49Y41YTgcp1EIc73753X8JGhgq14LqBcBzjxpAfoRk7w9g
 DdSzaqDohwNzaiNXtTqrD7fAIN0UA1TVYTKEHHFoDGy+bYWFxDWCXM2SfVeceIeYjNYUEj
 KUjTAeJYvkUtLJfg71Wz5oJwWLkrR9h2rl/ePeEXNFgGBhFE8SumdF+bQcL/y5oUnrfNET
 drI0I+SxYeLyqgCveQGDKwlIh1eGk3bdF6PfGzEdntPlXM+4EFWTf2nOtzE8XYXp7GlI1i
 Up+TwqeFv/nH/ekcj923X2v2CmZCU9lNNsiY+4WaYFskdSqUWTMArC5LNHr9Olp+GAtZfk
 3HJB1twQFyEb40YpT0uOoS7Pk/L1fS50HbUGUJh0XLJwKv12q2Q3c0Gxg8lAZSPJrcLyjn
 ZSn/aPr2RCItl50JPJDNbXXAT4RzBUovm0KIHvegJU/P1BrXnJsI3IzhbgBWUCiPS9dtgl
 NRCSxbyRU3I+PbWwCAU1VeEDnlxv1aebhzyirbXNqM9eXyodgHWJq8JOeucMf+SzTC2eB8
 hwvm4t17RopfasRYWRopU4PHcIp6UmRHSHUL33lDITOfOfAXSFf/ZxcHTh4PmraZsOSVqR
 7b1OjKKdfEWROwtL1jnw==
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_140304_448385_2DB3BAB0 
X-CRM114-Status: UNSURE (   7.45  )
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
 arch/arm64/boot/dts/apple/t6030.dtsi | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t6030.dtsi b/arch/arm64/boot/dts/apple/t6030.dtsi
index 524e532830e2..327074092821 100644
--- a/arch/arm64/boot/dts/apple/t6030.dtsi
+++ b/arch/arm64/boot/dts/apple/t6030.dtsi
@@ -380,6 +380,39 @@ pmgr_gfx: power-management@290e80000 {
 			/* child nodes are added in t6030-pmgr.dtsi */
 		};
 
+		avd_dart: iommu@30b010000 {
+			compatible = "apple,t6030-dart", "apple,t8110-dart";
+			reg = <0x3 0x0b010000 0x0 0x4000>;
+			interrupt-parent = <&aic>;
+			interrupts = <AIC_IRQ 795 IRQ_TYPE_LEVEL_HIGH>;
+			#iommu-cells = <1>;
+			power-domains = <&ps_avd_sys>;
+		};
+
+		video-codec@30b070000 {
+			compatible = "apple,t6030-avd", "apple,t8122-avd";
+			reg = <0x3 0x0b070000 0x0 0x4000>,
+			      <0x3 0x0b080000 0x0 0x10000>,
+			      <0x3 0x0b090000 0x0 0x14000>,
+			      <0x3 0x0b0a4000 0x0 0x4000>,
+			      <0x3 0x0b100000 0x0 0x10000>;
+			reg-names = "piodma", "code", "sram", "mbox", "ctrl";
+			interrupt-parent = <&aic>;
+			interrupts = <AIC_IRQ 788 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 789 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 790 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 791 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 792 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 793 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 794 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "mbox0", "mbox1", "mbox2", "mbox3",
+					  "flag0", "flag1", "piodma";
+			iommus = <&avd_dart 0>, <&avd_dart 1>;
+			power-domains = <&ps_avd_sys>;
+			resets = <&ps_avd_sys>;
+			dma-coherent;
+		};
+
 		pinctrl_ap: pinctrl@347100000 {
 			compatible = "apple,t6030-pinctrl", "apple,t8103-pinctrl";
 			reg = <0x3 0x47100000 0x0 0x4000>;

-- 
2.56.0


