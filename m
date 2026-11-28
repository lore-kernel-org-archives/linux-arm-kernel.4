Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1F4606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 22:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1WQzy/bj;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=HqcxBoou
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=viMGcTYq/oQhX+gEjhmu/gv9pYmESFXqS75O2R4ZFyY=; b=1WQzy/bjcC36rc
	R4kR+WStpdxnUvp5MI09XwFsbx8CLl/v8K04DWp02D72g0ZOFimLfPRrytqBc3evf6ZVVoGUom8BZ
	8gDnAjP7DnlwM0ABDTeKx8XhD9wAD564EIfD2qQvrOZn+GViz1IYiAdTFBuF48/UMsFJILaazkBLv
	0zq94Nwa+vEhKNnbIA3TtB40n5QdWk5fuBQGfdahY8o4RLwn9/kA1ETH8yiXBD/FcpC17yXMKvlkX
	apKlL0AoEgG8tKNXY8Hza7pJA52eDy4T1rfaxhQxr8NWlizIJIF9mlM5zM7m9z+y5jvnHbslW/Pl4
	hQQwe76fvYeDjkwFPQNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQX6-00000001FUs-2284;
	Sat, 28 Nov 2026 22:04:36 +0000
Received: from qs-2005d-snip6-3.eps.apple.com ([2a01:b747:3006:205::24] helo=outbound.qs.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQVY-00000001EFh-07Zr
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 22:03:03 +0000
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id BEA8C1800296;
	Sat, 28 Nov 2026 22:02:55 +0000 (UTC)
X-ICL-RepId: 01a2242e-c959-741b-87a5-6f361f0e0a10
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903379; x=1827439379; bh=viMGcTYq/oQhX+gEjhmu/gv9pYmESFXqS75O2R4ZFyY=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=HqcxBoou9qGGtH5MERRAQS3xpZG8G3HqNvjD50rZel3m7p0c9BTYbGgbiIQKuMHYCIWD8xYpaOHM6CEMG2j659HDvkJsfiYqfwv4lZssKWcYJSdVB8tS2JOpjSWdBLYGn/0nyKro3E5Gw/r0sLUINc4CZEg4F+KQ0CefpYKqVsjVaa1V3X+bVRUObqx/XmoX4ZyMurr42ZRqItmiiofjLQ4QWDRnpgUlkkiHD5fRJh+3FobnJQFDwZHkI27l0yMgp7x4LjRvXm0WXf/nVSMIx+dR1PfEbN3hcWQLP/oHgnFoz96fYfrjy4XX/a6TER2XNJR+5oglACi976ssYZi2Bg==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id 96CE1180021D;
	Sat, 28 Nov 2026 22:02:53 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Date: Sat, 28 Nov 2026 23:02:33 +0100
Subject: [PATCH v4 14/17] arm64: dts: apple: t600x: add avd nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-avd-v4-14-35ad7d52c842@icloud.com>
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
X-Proofpoint-ORIG-GUID: yiVUYO-FqP-f2gfjc30eL04GEo5Wn9OZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX4L6W5nBUWrNm
 BzTWIT61frgoQhWTkvYwdLbmCSUxz3K1lg/pPdw/HV4zqlK+2JZj92G1Dw91PvknE3hZ8xGkJCV
 4llZ8hR/5z4o9XMD+/TyqYkDAhKHhrvqHRs2eXREGahihpE9CKU5foRvGOqLmvuodDYQYISkc/+
 d6/4n/NvowOBNgzMZlP6u1m0aS8KCDr0PElaY/P5LxhsRXUvOZSB+3NUTVE2oYozhM06uhplFp2
 RqpzZaVS4xdUFsdUhGXEN4W2c/0dQXPvMGm1msb7m/kffo+UGBudk1hQRNcFS9IAN/Jh33vh3Iy
 5Wb8LiZdZZU5Auvr9tmyuWAQsY9cmXk+uG7XGZ+N/uwkBtU8koRlC1M87Edx5c=
X-Authority-Info-Out: v=2.4 cv=F4vC5ahN c=1 sm=1 tr=0 ts=6b0b4f91
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=HxOO8S7qDNDRVQTpMkN7:22 a=0OSefl1wAvM1iDVUJ7Ah:22 a=v3ZZPjhaAAAA:8
 a=oI5ehSekA3XTy-s6cLkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX+sJZsUq0fjjf
 S2ElUmh14t6KKuKG0UDIlIP9WvdC7nU/MP/ha/2ZUq5xoF83vRfizmPAGJ8qaMq8T2y73uQR+mu
 GYQvw3uKNysMuJeqfOyBpJfXKgrCELU=
X-Proofpoint-GUID: yiVUYO-FqP-f2gfjc30eL04GEo5Wn9OZ
X-JNJ: AAAAAAABykK6G+OHQQOQrk+YtZHtSuBuKGmG/jlwWjK2FVXsWs+iIJdRMpb/0x/Su38Z/C
 3YoSnQd+/B8jSQ7qMF3dZaIATzg2zepDU8R6YxTiSWVrGWs9TYOcHYQ8VzwQAWNSPmRW9S
 Y2YicaQjRc6VKAA4GVg7uKiWeoOgf5BqFuQNqTdueLf+ubTgGLWWO4d/DsvidVLCBgofjg
 WItNvnc5aFYG6A1Zwe0EmTuHC/Nlkb7orkWRsuXROldppanmK5K0oCMLOV0ka1oHZaVluR
 9eObL5/os1KSylE9P3FLcnXg8dYsfrhoWuceMUHBmo2DgLz4kfwyeXZOgLaMvFB2oQXc6c
 DMbJlZjpMJAsUnBq8/1Ll6Abeb6XV3eah27Tb2vK1hFJAVAqY84/iU3rTVtvFaPzYr0rd1
 40GrYSAS+bStHrZvHrqheu3+zDydR6T97oWti3tRHd3vhNFHfUoW2Ea7AQknIN/LrXOsuB
 9bLBMhKOvzR/iO+F0nZuhg3sn/31VT+NuCzkbz59AXjJ9hDvDH1+zZI0TPjG63aF9gJbwj
 lkg1sCkILJpavCgN3RvXPfjshmXAK1pBc7ClzObUVtBnnaX8aMzRvT0yRpIy8DFsb0oX89
 ZApRsMEMDVdFk4MmA92KGoqoLMbPuC/1w+XpcOBQaY1bWbRPaeembY5Y+k31vNlJ7nH0GR
 IrG4TEt5Lp3Ewb9XG/LEF54T3qi1sQdNGMwXhcQwF1wW7GHkb7IxEXjgwA417Qq1hBiy+Z
 TfXgqrSy5hiei9iZsiFj3/6X5t9SBuw9pt9auCbEtSD7SXEsBLkhP8j+ZeLAtDnTwrPf37
 Zkh4X3TjTRATbZHPriNDVUQZPHchC1R3oQpB5gNe4Z0ZK/48c4pCBBXMOOJiX12vkfkzSg
 2iJNN2/jsG2eeOnzs=
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_140300_177369_39F1EC49 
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
 arch/arm64/boot/dts/apple/t600x-dieX.dtsi | 33 +++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t600x-dieX.dtsi b/arch/arm64/boot/dts/apple/t600x-dieX.dtsi
index 7ab60873faf1..77e2772e5a4e 100644
--- a/arch/arm64/boot/dts/apple/t600x-dieX.dtsi
+++ b/arch/arm64/boot/dts/apple/t600x-dieX.dtsi
@@ -25,6 +25,39 @@ DIE_NODE(cpufreq_p1): cpufreq@212e20000 {
 		#performance-domain-cells = <0>;
 	};
 
+	DIE_NODE(avd_dart): iommu@287010000 {
+		compatible = "apple,t8110-dart";
+		reg = <0x2 0x87010000 0x0 0x4000>;
+		interrupt-parent = <&aic>;
+		interrupts = <AIC_IRQ DIE_NO 1018 IRQ_TYPE_LEVEL_HIGH>;
+		#iommu-cells = <1>;
+		power-domains = <&DIE_NODE(ps_avd_sys)>;
+	};
+
+	video-codec@287070000 {
+		compatible = "apple,t6000-avd";
+		reg = <0x2 0x87070000 0x0 0x4000>,
+		      <0x2 0x87080000 0x0 0x10000>,
+		      <0x2 0x87090000 0x0 0x10000>,
+		      <0x2 0x870a0000 0x0 0x4000>,
+		      <0x2 0x87100000 0x0 0x10000>;
+		reg-names = "piodma", "code", "sram", "mbox", "ctrl";
+		interrupt-parent = <&aic>;
+		interrupts = <AIC_IRQ DIE_NO 1011 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1012 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1013 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1014 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1015 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1016 IRQ_TYPE_LEVEL_HIGH>,
+			     <AIC_IRQ DIE_NO 1017 IRQ_TYPE_LEVEL_HIGH>;
+		interrupt-names = "mbox0", "mbox1", "mbox2", "mbox3",
+				  "flag0", "flag1", "piodma";
+		iommus = <&DIE_NODE(avd_dart) 0>, <&DIE_NODE(avd_dart) 1>;
+		power-domains = <&DIE_NODE(ps_avd_sys)>;
+		resets = <&DIE_NODE(ps_avd_sys)>;
+		dma-coherent;
+	};
+
 	DIE_NODE(pmgr): power-management@28e080000 {
 		compatible = "apple,t6000-pmgr", "apple,pmgr", "syscon", "simple-mfd";
 		#address-cells = <1>;

-- 
2.56.0


