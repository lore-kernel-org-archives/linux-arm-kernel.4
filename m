Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B0B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HTkreDsx;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=dWtgP7qu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H3iHg1XcUQhXsM25kUO1zaPK4wIqbtLCk5IOa5ApBN8=; b=HTkreDsxHXpOXb
	GPBaAIdVxb+jGCcTNPglkIsa+7ea87W2rCQ+liOe8WU32+lcV7BfKdstctyw/a9Hdm+52opGlAdi0
	56MnVn3sBga/CyEKCla76+2tzlocbsDJvyrL7fpIYY7CMfHkVbEGWuAPqwpKHI36tJe56Ji6SSXsU
	ELx/9Pr9Abz2i79axkmaFNmUr7DexGm+zF/mjv0cPm1q6bzeFlldTo0pihPybpTCljoqyvIF0tTMB
	M/5rxB/XWYcS7YwE77bRyZw3fxMBihBvjVDACHhwDynM1EtTLBkjzukNyWVuPgY8pgpEpIZ/e9AzS
	/So4yc6VkjUfDpQRvMxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVId-000000058Yg-2OHJ;
	Mon, 07 Dec 2026 09:46:23 +0000
Received: from mail-westeuropeazon11013061.outbound.protection.outlook.com ([52.101.72.61] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVIb-000000058Uo-1X4U
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:46:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LOgSq8B5B9X/OimASafLol/ysWCOMh6iu9Gi90xO4Xb8juz72s+e8SEdSPUtnkwhlppzc6WxpN4Kqdlo33oqAG4iRnyxRAnf9H/UZiy03tDn2/TWMhgFFZm+neIJedAkF08kXx1bcLtPOSTxBXZSsnNBZx+6GY2hxC3at+ivVoxeu9mRPLqj2Bki8Ee9o5xoGiTKwEYg46p+WTou775xTXuK+cr4ncLwFfgeRpOEAnf+bAiKh50Xi9UDpsCF7FVP5DG51dsH1r6iAni+VYgUXt1sD53OndldTJN9Az1N19+2L4LpW57SMeOB1pOZN2w9LUY7HRI1pRX/gJzFlif8hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H3iHg1XcUQhXsM25kUO1zaPK4wIqbtLCk5IOa5ApBN8=;
 b=GC38yU2/JQB45zQSjfTVZLMVd6EOyp7QPaSxoy8xKwkFIpIzWI/vC/3xhkWPEpFKgm0nxIlJ4fvGyFNxwx0O2oTsZYBM5pKd0WuIZUcHFWVcUn8CMlalxk+Gwc3aofvdklgHzQeXI9+/3KwftbxZ13VaXjqQAUIRVApHq8LqyERxZ2U61Uj9w2UEJMLYfT/u6uHNMnJi80K4DxqMEi3zekWcFnhcdlOwqtoa3aTmW4JmqGVeFA7+PpuV+swin7/p4vy2XMbk4eMkQq6hOvzCo7kcqIfk0D5C5N4MAAOLBhy+au3iEZKsO10/pN0DzQKws4tHbiy80u6GRq5BaSNG7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H3iHg1XcUQhXsM25kUO1zaPK4wIqbtLCk5IOa5ApBN8=;
 b=dWtgP7qunczwBO7Vr0Lzz0Y8eycokD/JYJEG4RbLMag34Vl4MVGKvekdqV6p6Jif2LtP2wb7W47ZUSlTG3BWMJQ8QKI5P0xZVhTB04vF/ADRmmMib6ZTHwZp9VHYYQ8QIgglzL8Kb0h3Zmyb5Kx1qvjqzwA68bgsN2kjq/hYpcAHxcaYwoR5E6Itpq9LUlA5bHlgmEPR2d28N9YHB+kEU3op8PH/a4AxsRYaaB3Pi7VJNLuV20UTC3mRrRu9IdMwQ1RQVG86HcTJbM+qdTbBe23zzjeygG5SF09H+EO7XTTlFNi7xBQEmyobCeSBj/LddWHU12EdO5ovmKJY+8+0cg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by PAXPR04MB9232.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 09:46:15 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:46:15 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Richard Zhu <hongxing.zhu@nxp.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>,
	Shawn Guo <shawnguo@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	LnxRevLi@nxp.com,
	stable@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH v2 4/4] arm64: dts: imx943: Add fsl,max-link-speed to PCIe EP node
Date: Mon,  7 Dec 2026 11:45:58 +0200
Message-ID: <20261207094559.2858121-5-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207094559.2858121-1-stefan.ghetu@nxp.com>
References: <20261207094559.2858121-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0219.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e4::9) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|PAXPR04MB9232:EE_
X-MS-PublicTrafficType: Email
client-request-id: 021b7fb5-a42c-4dc0-a2a7-fc21cbebc6d3
request-id: 34618856-eef0-4ce0-6fc1-08df5446ef42
X-MS-Office365-Filtering-Correlation-Id: 34618856-eef0-4ce0-6fc1-08df5446ef42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|19092799006|376014|7416014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: H1QjsWM5OQMx1nQGW0WTveVERlZsjdeXCvmIfv7FyxaRbaQRIEPptQJS+XfSZ/Zcfh4PA2BASrfnXGZPMrk54Lq/Audljb9gZ5SeSgAnyqxYpY5DklWg4amhw3WbRq8vPEO1F27OtbcdWtbV5+kJKZrgODnLibVQdPxZOSbUr/JRzDnGk251Iaw5jB+6bObiSdUISQGL0Ms6RQ82oaVnL/Nl4l+KX/8Mub51gdTKw2+vDha8jQNjp6Bxn/WwXPKzL4BoFoaSXAo3tzNL4rhYsM8mUMvOhXJdDmnmBdfqxqtQwrr8iN8Z7b4aQDYjP6hPuEn+wF3qeLUituJeTkDtyNWwNUHf1OYve00Ru7dbGvTsCOcIFOYOjEL8ZZTECJkoJJKpKADYivEU2QBUocZ+/za6MMoACTFgsIxAPQAcTQ+0xPRHYsvGm4fEddTQU2Mr3OM0VOIYMZe0C7AsjMBAyw3zD2O8oWJ0AGd6EKCv20r6LDXSvNjKb9k1sx/WaHMt9jhXOB6hLY8q/Sr61Oe7yX2zRG1tqyqY+2XxYeiQUL3XQkV1tuynPbXETJai/j8MS6iAERDRqYQNUJegZa7HzP5Mak6MzC2y/djyH+PNTgoSHMclnAix7HIaExPsZDlGkWecW9OiqNpeByrn/96Po+5+GOJ87GlOqK/dU5O5VHE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(19092799006)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?W2vRBGNs/mt6Zet6AcOeN1KrBARZu1c2/sACWCkOQYIiC4iLzv6Rj3ZHBJsE?=
 =?us-ascii?Q?N90OAi7ECWnR1Jm8JcynmdVBNfusovAQTVHS6ZN593PgXFf1binu9NAgbMhe?=
 =?us-ascii?Q?NkmZcUqDmWUSTU3Hd3fYYok2sgzVenJHzH4m0KAnGEXXIZa/KIYPKau1SkVd?=
 =?us-ascii?Q?HSdBWHK3ZL7Y33A9ViSePXYVp1ctVdUl1LXHsWa8pndH2gsfcAEShYS+booW?=
 =?us-ascii?Q?/VlVbIJJt4XZNPDTW8L0HVWDAMWXLV5cHZYQbaIoUABzoaMw4B30OK0w0kNm?=
 =?us-ascii?Q?r7CpPC8/YUlAJQwkJJ7sEaK793KxBg2iwbLr4Zu9lQsnm2/n+xpwIlnz7OJY?=
 =?us-ascii?Q?5VjRFpalkJkaVbd+16gZBOZ8tV2shKNES5D+bqdn7PKFFoEsni8r9V9nSZ/e?=
 =?us-ascii?Q?pZTIFm1NrIlJ3RuHfqn24SzE3lLlcuYgaZ+QUbu9uszKt/wovNgEN7r3gBiW?=
 =?us-ascii?Q?C9H/UtqzbLaQB8zn3xLg6PPunlqS21xMcJ83nkf/emsroUjtCc6tecpUlrK/?=
 =?us-ascii?Q?3oDLNYyzNwK0Tzc2rciPWk2zTh84O0WJbvCH0l2gglwKd6ugE6jlA/iiWfS/?=
 =?us-ascii?Q?9paAW8QrhllGdnLGcy2b8cfc7oJcF3NA6h5vegd6KIOHIm+kyRVACiAxuURN?=
 =?us-ascii?Q?mr3IUOyeN0TiceM2CMIaIApN/snIdIGkkFoHxjEJH41ZDsHgci9dmXWfWYCh?=
 =?us-ascii?Q?tHz5bprH6p1P7rzDXxZiYvRMEk9mrZblT/zqelxNOKzuOmxZK3ruAECRzKbE?=
 =?us-ascii?Q?6MJRdgpNPz3Kj/4NB1w6kNGvrABQsNfrwl9o9OEnhxmrcrTHa7POzZqJiaTb?=
 =?us-ascii?Q?GjiC8tK1T+iNXphcIC+svdUnnU5IBgNbPs8YL6HpqH9ukfPoGi3nIg1o1+cv?=
 =?us-ascii?Q?khjffjSeORi5tpsX2vA+cOPrdxpylahBen88F1dAhyeR2IdG/BjC+DJkAc1E?=
 =?us-ascii?Q?/xOodQuS2WBVKWnptqS1+nidRuwcGYbqkjWEfHRDKivyHr0+OrAHHNlA6pmy?=
 =?us-ascii?Q?8oz/lvNSgHe5TGGnotUQqWCjPSNyFr2mlklI6LE677uwJUWpE9Mw5FzaWVSL?=
 =?us-ascii?Q?VP6HWnst1DWLbfo6WfaX2EKEmUBiU61ZKQuIiQTJqll9SoaXKv/PPFA06hGI?=
 =?us-ascii?Q?kXNQ/st+308yIpKMykVt8VGaQ2iD/9VcWnsggytJL/5QW3cahGNa7SwWkftz?=
 =?us-ascii?Q?hNKGcY4rhkZ31r7DkoJc9BRBqrokpyffSzBVN/XaTRikhrT/rXX416U7r/Xb?=
 =?us-ascii?Q?xW930lQffAoINpCHCVyyjfsRVWy0BfSVhtpsrkt4K6KJcUaLUAqHS68SYDPj?=
 =?us-ascii?Q?/B00AI6DEBtvxVWZdi7ii8dZyGDehx2ZhSd/CpoyU5gf/NlGJEOw1VTMoznW?=
 =?us-ascii?Q?E8BJdgvRjkyTr/pA1hOFSjMeuVoVObBAMqShqiWbnejfmV12rUG1WC219BrK?=
 =?us-ascii?Q?Am5Q4O6QXNAPxmcVBpSFZpYuAfIrM44rwfSwqkuXc9IdoALZtCC/wFpPSO0c?=
 =?us-ascii?Q?WNZKFX0wWttY0+T5KV6RFOWL1JKdTEED0uaerrd6Cqi3PLTsr8QNNgnH/mEU?=
 =?us-ascii?Q?jAJ/KpPDAFBioegF3BMmH68jVw3SZ0bLls7x1VWCsjvHhnwAUKhAJdMZ1Aei?=
 =?us-ascii?Q?xDfUcMOzcRuAIDIF2aFeg5vGHsIqV+ZOfqrbaqKR+qOsWxF5dCnXTABCIe0P?=
 =?us-ascii?Q?+shyvPmB1mLRD+9pNZ9zwd/kqS5hlBC/qlIFReSer8AqKy/R?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34618856-eef0-4ce0-6fc1-08df5446ef42
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:46:14.9929
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hvRH1Y56zo4guiIOUdZ1VKWc/ZlJYRZgAff3EFmnEUSesm6FYrt2JmFo9WfsIrOESXoMwYfz1ruBzn0jaxq9sQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9232
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_014621_411047_B8A38223 
X-CRM114-Status: GOOD (  10.15  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pci-imx6 driver initializes pci->max_link_speed to 1 and only
overrides it from the fsl,max-link-speed property. The i.MX943 PCIe1
EP node does not set this property.

During endpoint initialization, dw_pcie_ep_init_registers() calls
dw_pcie_setup() through dw_pcie_ep_init_non_sticky_registers(), and
dw_pcie_link_set_max_speed() then programs PCI_EXP_LNKCTL2_TLS and
PCI_EXP_LNKCAP_SLS to 2.5 GT/s. As a result, the endpoint is limited
to Gen1.

The RC node of the same controller already sets
fsl,max-link-speed = <3>. Add the same setting to the pcie1_ep node.

Fixes: fa6067fd8ea7b ("arm64: dts: imx943: Add pcie1 and pcie1-ep supports")
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
Changes in v2:
- None

 arch/arm64/boot/dts/freescale/imx943.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/freescale/imx943.dtsi b/arch/arm64/boot/dts/freescale/imx943.dtsi
index a564488d9cd7d..211605e29bd8c 100644
--- a/arch/arm64/boot/dts/freescale/imx943.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx943.dtsi
@@ -293,6 +293,7 @@ pcie1_ep: pcie-ep@4c380000 {
 						 <&scmi_clk IMX94_CLK_SYSPLL1_PFD1_DIV2>;
 			msi-map = <0x0 &its 0x98 0x1>;
 			power-domains = <&scmi_devpd IMX94_PD_HSIO_TOP>;
+			fsl,max-link-speed = <3>;
 			status = "disabled";
 		};
 	};
-- 
2.53.0


