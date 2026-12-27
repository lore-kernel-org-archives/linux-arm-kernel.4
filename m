Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896E2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 06:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RFeQBde6;
	dkim=pass (2048-bit key, unprotected) header.d=heitbaum.com header.i=@heitbaum.com header.a=rsa-sha256 header.s=selector1 header.b=fCAiK7l3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1mBI25mcSr60iUoA3V5ZHYWZNa2eCcdwQuU2jxbAWwY=; b=RFeQBde66UAGBE
	8cnVsUfifq+YsmouwpGxbBenFuIyhox+GikvNCvkVdexLNLaVRnfRzQvxZD24PZXDrs01WMrMcreT
	uL+EjPA4A9xSxaBCqtCTaZWcVu+ITKP0RAZFqNHn9l88Knj06P4Xve1D7ltRNXUMMxLcxwmzfJmwq
	sWHfufXVGDMkFo2g+Qg76o/RAoiQSBsRaGeMgCABsCbkd4DGzIX+HYUrgKxMSnKLkK3LF9tt/H8Eh
	kcZopJoWK0CuvFkxXWLDV2PcsXXaLx30ek4UOyEl73JqaRHgzjsfuxUZjGBpqR8xfc1h4PRRjMGwv
	W8MulDXszsvNWtV1o7eA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhiAm-00000000Vgq-1x6M;
	Sun, 27 Dec 2026 06:56:04 +0000
Received: from mail-australiaeastazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c40d::1] helo=SY8PR01CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhiAj-00000000VgD-3KS6;
	Sun, 27 Dec 2026 06:56:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bJ40JTeRalc7F1XBWhpXDaYXMDDgUdI9noj6WoFN3ecBAZzG+LCyQ101DPiZkL+1dPIufzfBkO45xkeythz/QnrxSs4yQ5cj8V61a7M7muulmVipP9VeDmDhabk2He53MHlDrW5GbVL2oeFMqYZYbuK36R7YPxEm8J667P1ww8YR/kd8anfk3+9n8KuDWR3YCIxF84TGpCgGFd+Yu+f0Zf7dnFKhTcRJsRU9XXe6smipc0OXiCermeaxBPp1ojyUpfxOh2NTk/c27USfRVUkkH4pp71ndx1IEw+Zfqf6v+E1e4d4FgsH1M4/0UcIKtxfGxPr3E5Tt7Z5V8bIQ0oeeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1mBI25mcSr60iUoA3V5ZHYWZNa2eCcdwQuU2jxbAWwY=;
 b=hkuzozJqgcym81j7zcykexLbdknr3DdAs2OdUtFFm1akWaGohdcPRzVTuJ8MOgCvsaQd0cWuPWyJFvapZSURu/xv3ocSQec/Db4Y7VVn4dwIKMQOxRzN0q7FOlX94ndW+rdhWKhX91Gs+EmbYpK/+kmRPBXIa3IpuffhO4RwpsrxTIw3Mb+hWKxlYwPmlnc/Po5xhoux6kEolgTMtx8tJi9oUgwA4Uz2YiUl264GpJFuNMMJfZDrp1NiFso0P1Zfy86tW8CCEmywG9/gCf1TCX/OKbQjRgqNSjEifWbee/t6MjRmIEsQBZN+7VpVmPvTLztaCRs5xrntD0YS4vznwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=heitbaum.com; dmarc=pass action=none header.from=heitbaum.com;
 dkim=pass header.d=heitbaum.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=heitbaum.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1mBI25mcSr60iUoA3V5ZHYWZNa2eCcdwQuU2jxbAWwY=;
 b=fCAiK7l3VxXNRGP6ikGl51Amx/lHeYaodyZ3cJGTyDTEnWrs2CcZYj7zczARknt8F+wuginOfYcAxbkoglt2Ksc/Q1UUIOq39mKzlFjr83LnDw4yIyRkXxH1vxK29TBPS/q/9jOBkAbHySSnm2hBgUsos+LE89T1y3QqXEn4C/7XHCeflveV+zMzP/o3GkYPYgzHBAQXm6QO28w9LgFb3fULzNuhgzpjjkbz+dwiSXvllgK/+D1MNs44q258N4r/9MrqRAU+jYwzN5X/AjMzIiWpPOOnv9U6L2ngxf1gSePfqaQFKhpSvT62rirTO7R/z1tdphUXfusM8AR3wENv1g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=heitbaum.com;
Received: from SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:369::12)
 by SY5P282MB4512.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:271::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 06:55:48 +0000
Received: from SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 ([fe80::5187:184f:1cc4:9777]) by SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 ([fe80::5187:184f:1cc4:9777%3]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 06:55:48 +0000
From: Rudi Heitbaum <rudi@heitbaum.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Rudi Heitbaum <rudi@heitbaum.com>
Subject: [PATCH 1/2] arm64: dts: rockchip: rk3399pro-vmarc-som: add the core regulators
Date: Sun, 27 Dec 2026 17:55:24 +1100
Message-ID: <20261227065525.1579-2-rudi@heitbaum.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261227065525.1579-1-rudi@heitbaum.com>
References: <20261227065525.1579-1-rudi@heitbaum.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MEWPR01CA0044.ausprd01.prod.outlook.com
 (2603:10c6:220:1e5::19) To SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:369::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY1P282MB6587:EE_|SY5P282MB4512:EE_
X-MS-Office365-Filtering-Correlation-Id: f9a6ea3f-0a61-4fbb-89b4-08df63e66f41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|366016|261223233116899003|1800799024|5023799004|56012099006|22082099003|18002099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: rsq4a7pS7cwG7MDjp/95n7AvCdosdtORhe9KC150n17uRni5EyEksZai9kVFOGjwsLu5gEL8wKMs1J0N82xe6yXbXbDxuHLtnFxfZnuiObzvJkkr542Tus0+uqCk20XnLcn6vZ4W+qDKKquxqxbL9m0jEs+/3MdID6hdXaaBcL9Vn6mFVvweQ+2IhuV1p4qJQSS+fUaRdO1+S9u3YCb+fnx87zfFEu/vEo0X+I/ZyzBp1bPa3fTc/Babg8rkxWDw1+yRi7cG1GJqj8p2wPgdL/bk0YddTFKSjM2Uo2nxGIP5ciulDr76Zjo/EyA45dDEFUfBkjIIDS+hW7je8wDr7qvqXBZ5VWMwESDjvELZ1CxFvqH3VslBdpuUEigC+awo57dj5Z+TS7rALZoqtM+rFq9wcW7x0BEu4YAbecx2kbKFa9vsKLH3+ZWksfM1Hg0CrNKvIWXiUcgm5i9yJrnFVZSwrwEc3ubpXI+ZzC93wO68RbuXOyMbybTeNNsJJeykZ41f1qDDwOK53FuUUkeHpaJeZCU7g5dOYvsiUZV0pTe4dNx2sij0VYGkwBP0+KYP08QsG5F+SIX1j17WHIBmWIDvhk0zFHbDmp3aB16qBK1wk2taE4F60adsB5mWvuG0q9VkrfETGrh7CVZxTML8ddFrGLb02+CFAz2eAawwNtU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(261223233116899003)(1800799024)(5023799004)(56012099006)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZzIPSGfx+4wb8ORun4gOAJsbdhU+uzybXegyDgZSiFXvthr9KT5w+3kjIrNP?=
 =?us-ascii?Q?A4eMt8ET8NZ378kKAxEFUs+3AUNz60M6JOamfMdKddUNJW+HwgJ0f+kVXppJ?=
 =?us-ascii?Q?7X4dxXVaUv1vLUChZU4koU2Pq05dE5KEEc/7zOPmxFzra8dwc4c7+mZ4Dn+T?=
 =?us-ascii?Q?MKsAx5qnwgRA6RVnTyEMZQNFXlgNBOEo4lOZJcq+mytu9Yl0f+oT1xKDv/dZ?=
 =?us-ascii?Q?7AspYjTmQLvZjBlFW8tbrGigJQsQuQq15lKx8bqDDVo4BQakp59+DevV7KoE?=
 =?us-ascii?Q?qQUcGQUTkSbUd0UjpP7e+J99n9+6inrjvuVEW25AZtJ/937SWdjFJrqDDJwX?=
 =?us-ascii?Q?5XFpswhyQgDVq7jSabnasXbZ778VuXgiiQRAbe4zRgaFy3AviXjPMSQHLoSf?=
 =?us-ascii?Q?MuJeyulIUcxDU9ekoNr10yQPWGnpEUd416P0qrrDIqi/90Ng3DLMJBIp+A2w?=
 =?us-ascii?Q?waHGI1FxpkjNdcIluBZsp1bMRmqd0dgt5+p91ycJ6WQhVTf+HDGlbhFVarrl?=
 =?us-ascii?Q?B9QasSBzI2o1FJhZXBTvEyBNzF/y2+2O2PrQJCmiF70ZakNyrnKBXuhyV0HM?=
 =?us-ascii?Q?cJ9HQRalYnqoF28j43V0+5q8/7tWygsOrZT8M0vEkyVcOhP5g/UqOP8J7wRL?=
 =?us-ascii?Q?btOT5QAuKh7x+HBJj8z4+Uu0CW4Afm9bOlj+47CIk0IaU9W6IzXO6XxS71MH?=
 =?us-ascii?Q?gfJus7m1oCjOIBolnZps31CzXT5/Yk8OvvwiFfHwDJREdYfiJtPEJv32Q8Ck?=
 =?us-ascii?Q?tMz4j9PBpR6nVKdaT3XdVVEMV6MxDlDVvg6D/WI/ouscMqkerNHftps5M84I?=
 =?us-ascii?Q?xfHumRQrm3eX3NQPN0vUarVsnFupXjO20cTK9taoL/ju2l0u6Zv9ph95rFai?=
 =?us-ascii?Q?lxgd/uNL59i6ZKR2mgZRlmMl8li0dG2eJzIDNnI0lvR8I7v+LSC+lRjqUdMr?=
 =?us-ascii?Q?8edD9jTi/AG88sc/ZwtGg5XPlKl650JrGgFdFTK1mU31U0Rj9aF290r0HLja?=
 =?us-ascii?Q?UayU7fiNO0u7wZ0js0a5OKc4fi1m7ksjndP6xxy/2CZQGHeGWvU+fpm4ZXdi?=
 =?us-ascii?Q?cg2h0J8/KeLTXRM1LmGh+xSZDhKUG+Vi1XjqBLwxLLpuAAuwRrf8YGOEVpDf?=
 =?us-ascii?Q?uH5O2W0zpWdW4sBBWUrSkZHK8ioppkCK1UW4ovUmzlQmganmc2MJs8SauPDy?=
 =?us-ascii?Q?Wtc978HtSbl31X9NWd9E5LDSOp8s+I3E3DtP2wNkQHOy84eMJ079LZfMtE4+?=
 =?us-ascii?Q?gi/qkpEETZN5n+rQTopaws867chfmMt+H4wKnU181bORdpgDGXsy6qp99Zgq?=
 =?us-ascii?Q?AGodCvUVdEgMwBDECN3tTRaADjeuWYlsWoZDYYC6o0VE0t/TUflkIawd29Lw?=
 =?us-ascii?Q?ns26WL+4+/9TAFn1WDKbMcyEZu3DvfSChUk+oA0UcFcHBG4jOBhI5cYc6p5W?=
 =?us-ascii?Q?9l0EMFp5hZvPumw+nQG//ZNHl70YIy6q9mxTzT+hVLTKds6andJNhcAtUuu8?=
 =?us-ascii?Q?XfOH715XG64vHC2svRqYbaO+yXyBe/GIEdHfFLu+sQP9f1jhpzLKMoc+Qh70?=
 =?us-ascii?Q?N8o8le3ZM4h+IRZ+9Dq7lSVs+F0W0WKz7vTQ6r/IpP/lofllXPmqv0W+nk2p?=
 =?us-ascii?Q?N7+u6gCD8TXEsWpN4+d7YvSlnX+9MDnWc7r7qIPiZJgoTMeU0FjQFD7PwwUM?=
 =?us-ascii?Q?V1lLY/FceIGTvEyAtdMcchnlYoBDV/0eA4Z3Tsd+LgOonHcY?=
X-OriginatorOrg: heitbaum.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9a6ea3f-0a61-4fbb-89b4-08df63e66f41
X-MS-Exchange-CrossTenant-AuthSource: SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 06:55:47.0710
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 35ffebb5-7282-4da6-8519-efab29b0108e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: odbGggvjDvaFjsQv1FmVKOXXK66mGcbfbSx+sWfdIIphGWaXs9JcZ2dTW91gcpxmcUeblpC8RlBQnURS7yoCuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY5P282MB4512
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_225601_839531_AF729E29 
X-CRM114-Status: UNSURE (   9.53  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vdd_cpu_b and vdd_gpu are tcs4526 regulators on the som's i2c0, alongside
the rk809. Nothing described them, so the A72 cluster had no cpu-supply
and could not scale, and the gpu had no mali-supply and stayed off.

Describe both and give the A72 cores, the gpu and the hdmi phy their
supplies. The hdmi phy takes the always-on analog rails the pcie phy
already uses, so that describes what is there rather than changing
behaviour:

  dwhdmi-rockchip ff940000.hdmi: supply avdd-0v9 not found, using dummy regulator
  dwhdmi-rockchip ff940000.hdmi: supply avdd-1v8 not found, using dummy regulator

Values read from the vendor 4.4 device tree.

Signed-off-by: Rudi Heitbaum <rudi@heitbaum.com>
---
 .../dts/rockchip/rk3399pro-vmarc-som.dtsi     | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399pro-vmarc-som.dtsi b/arch/arm64/boot/dts/rockchip/rk3399pro-vmarc-som.dtsi
index 074f09c6d11c..46ef524ed368 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399pro-vmarc-som.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3399pro-vmarc-som.dtsi
@@ -47,6 +47,14 @@
 	cpu-supply = <&vdd_cpu_l>;
 };
 
+&cpu_b0 {
+	cpu-supply = <&vdd_cpu_b>;
+};
+
+&cpu_b1 {
+	cpu-supply = <&vdd_cpu_b>;
+};
+
 &emmc_phy {
 	status = "okay";
 };
@@ -57,7 +65,14 @@
 	snps,reset-gpio = <&gpio3 RK_PB7 GPIO_ACTIVE_LOW>;
 };
 
+&gpu {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &hdmi {
+	avdd-0v9-supply = <&vcca_0v9>;
+	avdd-1v8-supply = <&vcca_1v8>;
 	ddc-i2c-bus = <&i2c3>;
 	pinctrl-names = "default";
 	pinctrl-0 = <&hdmi_cec>;
@@ -286,6 +301,46 @@
 			};
 		};
 	};
+
+	vdd_gpu: regulator@10 {
+		compatible = "tcs,tcs4526";
+		reg = <0x10>;
+		fcs,suspend-voltage-selector = <1>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&vsel2_gpio>;
+		regulator-name = "vdd_gpu";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-min-microvolt = <735000>;
+		regulator-max-microvolt = <1400000>;
+		regulator-ramp-delay = <1000>;
+		vin-supply = <&vcc5v0_sys>;
+		vsel-gpios = <&gpio1 RK_PB6 GPIO_ACTIVE_HIGH>;
+
+		regulator-state-mem {
+			regulator-off-in-suspend;
+		};
+	};
+
+	vdd_cpu_b: regulator@1c {
+		compatible = "tcs,tcs4526";
+		reg = <0x1c>;
+		fcs,suspend-voltage-selector = <1>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&vsel1_gpio>;
+		regulator-name = "vdd_cpu_b";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-min-microvolt = <712500>;
+		regulator-max-microvolt = <1500000>;
+		regulator-ramp-delay = <2300>;
+		vin-supply = <&vcc5v0_sys>;
+		vsel-gpios = <&gpio1 RK_PC1 GPIO_ACTIVE_HIGH>;
+
+		regulator-state-mem {
+			regulator-off-in-suspend;
+		};
+	};
 };
 
 &i2c1 {
@@ -320,6 +375,7 @@
 
 &io_domains {
 	status = "okay";
+	audio-supply = <&vcca_1v8>;
 	bt656-supply = <&vcca_1v8>;
 	gpio1830-supply = <&vccio_3v0>;
 	sdmmc-supply = <&vccio_sd>;
@@ -365,6 +421,16 @@
 		};
 	};
 
+	vsel {
+		vsel1_gpio: vsel1 {
+			rockchip,pins = <1 RK_PC1 RK_FUNC_GPIO &pcfg_pull_down>;
+		};
+
+		vsel2_gpio: vsel2 {
+			rockchip,pins = <1 RK_PB6 RK_FUNC_GPIO &pcfg_pull_down>;
+		};
+	};
+
 	vbus_host {
 		usb1_en_oc: usb1-en-oc {
 			rockchip,pins = <4 RK_PD1 RK_FUNC_GPIO &pcfg_pull_up>;
-- 
2.55.0.windows.5


