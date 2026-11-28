Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BA7606A324
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 22:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GCqKPCp5;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=yXoWlovG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tqnp+lbrPCw0ENJk4Qj2QVBn4aRJ+G1P0p1FL4O4bHs=; b=GCqKPCp5ISjyxT
	maZw8XSRf0vNC63lMDq1N64dOx7+WAwaMYKKAHFwRTIZEqk3BAhzllTmx1ylVvUNbKM2/w2j6aFjz
	ci8cd3HDjdyp2vIgr40XNiUG8DA+vTvVaUERvybviRhwYOh2jVd+TKd1MP6+JPY4AQGdi7Bwf5Gjg
	QlgVaMbgcskQjN8tlS1mQM/lBnbx9J3bMdiinOx1rke0/ZSKmMI0wIZ95FLHtQHSPO1w5ZLNLTbT0
	gawScTntTQSuCPeTVArj1TyUaCrX3/+/FId4aKlEFSt+zONpfXtk3QSdyzRaeWnCj2rzWkti/5GTU
	2ShJjLggeUfuWIefU16g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQWn-00000001FIT-2BXq;
	Sat, 28 Nov 2026 22:04:17 +0000
Received: from qs-2001l-snip6-11.eps.apple.com ([2a01:b747:3006:201::7b] helo=outbound.qs.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQVU-00000001EAa-1gUP
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 22:02:59 +0000
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPS id EFBE51800289;
	Sat, 28 Nov 2026 22:02:50 +0000 (UTC)
X-ICL-RepId: 01a2242e-b663-7b82-b64d-418cd22b6df7
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795903375; x=1827439375; bh=tqnp+lbrPCw0ENJk4Qj2QVBn4aRJ+G1P0p1FL4O4bHs=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=yXoWlovG0oa40MXpVAwgusBLA1MJpTGVYVfsSnmvsACn8WlKHVbkRODFFF4vzWPWFZRfQgmtN7EDGcClkwxeX5q9ZTl+POkqp23TjWpexuM5bLv4HVU9W/17srP14aYQ5wSEim0wTAllS0plaY42wortcQgXGhPseugPbve7f1JND7D2L7VuhkhTfoe0GjHlyVVLnSCqKalSpAd1LiUObbcNlij2Sg2JUFUTSvv3a+voA6Ymx9Eb0L652zokQ3OjQQ33jyJ5jd6KibjymigrykpP/LI+aqQtC4J/fUunBTekgpLRV+WYxFL2CoX76iev3KTy/9y26HUXstiGE/iq+g==
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-11 (Postfix) with ESMTPSA id 6A1DD180021F;
	Sat, 28 Nov 2026 22:02:48 +0000 (UTC)
From: Sofus Forstreuter <sofus.c@icloud.com>
Date: Sat, 28 Nov 2026 23:02:30 +0100
Subject: [PATCH v4 11/17] arm64: dts: apple: t8103: add avd nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-avd-v4-11-35ad7d52c842@icloud.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX2DFR49hoSqSz
 X6LP4bt1LUP8SKRLq4E5hQsL94kKl0G6GLmbJAvLHooFpLyOwoj1OQF0HheneX3STWc43PEcLf2
 5H+7Y9/OpWtvcNVzfyz7oTCr+Aot9gbz2RKTWpmJEusyKxeqn1JYziAvNsYtaJWZnlBL1FdKIj9
 WOblEbVBIsvzTIdjCLi2r1qw1gTmnIuQb+4wX3m2Hvh2vcNJBm2FYkNmFA4ST1AD+CRFS2X6ZYS
 TrbfjNVjGI0lniVjSYalXGx/2WxccbsMFN7aDUcpNfP8lL9OAJ9cre1Bzvh9HEKEN9Cgnbr2cQm
 Cuv+NLTxlw3W6JTTL/YmNAxnUImLIpvhpxz72INWAo+03u0FqrImWCjpwHfbm8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4NyBTYWx0ZWRfX3pvdaYtfZ85c
 sqK66lRirKbPdQ1TQHs9Fs++1roypAe5m+ZW9vicvFZ/eWZAPKzBosep8qDoxYTJwnatT4KK7Un
 IQIjbRMcujB9vmIU7prCSBd4S6PcpZI=
X-Proofpoint-GUID: RocvEnS-LmuIXRE-2sz2Aadw-Locpv7W
X-Authority-Info-Out: v=2.4 cv=b7sncdGx c=1 sm=1 tr=0 ts=6b0b4f8d
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=kLM9Tyy99jAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=yaxh6YJ_awPas7vOTcGR:22 a=v3ZZPjhaAAAA:8
 a=X6JhwUuqzQq2NhyfIN4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: RocvEnS-LmuIXRE-2sz2Aadw-Locpv7W
X-JNJ: AAAAAAABEWViXs8EIFTB3xfz55POBccOLJQjbhACMukigrMb9Ikp7Ls2oxOQQUehGFTQFE
 5PYKyTTPFireVDfRtmNKTa508bS6PyNEpBtLjXQnCQarYO0aJrQnKCU+mw/7BrPC14XT0l
 RPiEg6LgZUsUk6OeW8uhh7hQ7/R2USnSIsqJtXguDlNTbH3L+LM1Rk0eouCPaRmwwaPOdZ
 I87kqBi/kS4HONI8Oqv9q2bQ9y1G+hkaNJbL+VHBaCWoZ0jXVEg+uaIZIir2nb/OGqBay6
 Z4G0PhlweNgW6YF2jsgezzC/koawu/d1nwYThk7KE9NVM1IxTXcKEt+y5UI+jzbd3gkTGj
 FsdqJ6ZHiuu+veDtIK8i+U7+ReLXdS+T7q1mXKCqfrImsp53E22xi0mzzPSp9EUvSJ6tUg
 g/LtlPetTGMv+Rw2OnlZOmToUzn8y8XqNkOE+ye5Kxei1Dsth+fb9YrfCXKBnUFw8zJ164
 e/Syyh1FSMtHWaGRZPY8cIhJ84ufrbebCkhvUb0qMruZW/8jNQqqzYuH4+T4UUpY65nZAN
 Hyox/NfZ6VbNPNa4RVzxEslGMUdSOaPuTU3rFrCZuD0lfbO3SjQm92kV/cW4eJ0E7rcwcV
 fLYwKWAYCkQ0/+dWm3kDhAFVFFLqu8OZmvN1/Xqlzr02aKYGsIRtkWhRnkmkF2pZm7CZLh
 RQgd/jaOIajt3o6Tb62qj+aiaIKauIZceEHiYWmDkJ9VLAZ6ddFcMosGmlzyf87HXlStcq
 2u5oDg6KgMj98q7RPpLXwWfCs3n44grD8Xpe2K7E04OabXcKxzh81/bc+WV+pXIKIpD4iT
 bLBxXEOYCyDVFsZTyaJht6tUrbj776QBQdEn95qo0Nrym6XI6poglu63dY6+1y+bKppEk7
 Bx6XVuZ469jyqXRSnA1g==
X-Apple-Category-Label: ODA4MzgyMTIwOiRjYXRlZ29yeSRfUGVyc29uYWws
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_140256_524744_2F2A8175 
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
 arch/arm64/boot/dts/apple/t8103.dtsi | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/arch/arm64/boot/dts/apple/t8103.dtsi b/arch/arm64/boot/dts/apple/t8103.dtsi
index 5b68bf0df4e6..a37f135af616 100644
--- a/arch/arm64/boot/dts/apple/t8103.dtsi
+++ b/arch/arm64/boot/dts/apple/t8103.dtsi
@@ -984,6 +984,39 @@ pinctrl_aop: pinctrl@24a820000 {
 				     <AIC_IRQ 274 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		avd_dart: iommu@269010000 {
+			compatible = "apple,t8103-dart";
+			reg = <0x2 0x69010000 0x0 0x4000>;
+			interrupt-parent = <&aic>;
+			interrupts = <AIC_IRQ 547 IRQ_TYPE_LEVEL_HIGH>;
+			#iommu-cells = <1>;
+			power-domains = <&ps_avd_sys>;
+		};
+
+		video-codec@269070000 {
+			compatible = "apple,t8103-avd";
+			reg = <0x2 0x69070000 0x0 0x4000>,
+			      <0x2 0x69080000 0x0 0xc000>,
+			      <0x2 0x6908c000 0x0 0xc000>,
+			      <0x2 0x69098000 0x0 0x4000>,
+			      <0x2 0x69100000 0x0 0x10000>;
+			reg-names = "piodma", "code", "sram", "mbox", "ctrl";
+			interrupt-parent = <&aic>;
+			interrupts = <AIC_IRQ 540 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 541 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 542 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 543 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 544 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 545 IRQ_TYPE_LEVEL_HIGH>,
+				     <AIC_IRQ 546 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "mbox0", "mbox1", "mbox2", "mbox3",
+					  "flag0", "flag1", "piodma";
+			iommus = <&avd_dart 0>, <&avd_dart 1>;
+			power-domains = <&ps_avd_sys>;
+			resets = <&ps_avd_sys>;
+			dma-coherent;
+		};
+
 		ans_mbox: mbox@277408000 {
 			compatible = "apple,t8103-asc-mailbox", "apple,asc-mailbox-v4";
 			reg = <0x2 0x77408000 0x0 0x4000>;

-- 
2.56.0


