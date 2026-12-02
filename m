Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60090606A331
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SRfoWYnr;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=YvxfsGul
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jDVup8R2dTFMp0kwjkABVMzbUanJG6YCqs/6Qwv4lv0=; b=SRfoWYnrZm9zbN
	UqMbTdLpTAz8Ls91wp7ZFpvrYOU3e40+lIJGDZrMO1IiVN5P3N6qY3xnrqJTd4rheRFPCxC+v37x/
	7pDiXxSp5nKpqBNmse3FrQ8h+YxBI8nDYJDL0/SLpqM2cmBufVKt9U36O9uOof7EKk4oYszWns/br
	u007Vl/u+24uRkNsVSS4pKJlXvX/dgNjZVh5LFeL3mYsVFlPMUff6MbI1mgIzVj8SyqDjtPZWywMI
	/+D6y0tuMtl6gcYXTh1Ik1bxIB8O39owg8hX4yvbKvhXdsmiE9DBQBc9QmL7Is7Jz8dLJjwfqeWxA
	5ttoSez43NQfnn4O4NsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjbQ-0000000BV0P-2aY4;
	Wed, 02 Dec 2026 12:38:28 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjbO-0000000BUyS-2USJ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 12:38:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VRfnLuLEMCo7ja28Ic7f66f4YU4kJ/Wu1Gf9emlfylw4/rC3ImQ2Ge0f3iJ+W1onvz79eYrBD0YFU+YrEp9vwWJIhDJDh8yWtIk1va79J1aKIofpceuSz94ObA2889iufR02rcfEmxFgQ/lmuBXsoXW29COGhcd/IiFqR4YeZylhnqwTXmDYlr7g0ANROvxyaIrHcAqJTTbGWdlGNFzqbTUlzDJCkbcdLEeOiQt4DmVWsTgsh7p5schfos1jY4g84ux+3AkP4rTtwz9p6yamriyMirtUzeHWgvxYwfiqPwGJDKTN9V5HMoXe+pBk0e4fg3UFWOz//LKiCo5aJUY8Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jDVup8R2dTFMp0kwjkABVMzbUanJG6YCqs/6Qwv4lv0=;
 b=TQHtc4GwbWiXV2St1B/nawFw/WwLjnxqD7jUkQ0hsPa2VivASU+D92aC2ZyHtKboDnMdYWCh78P48w4t5g3kheAY4hY2Gy0KYrr9yPCxGpeA0KN2LDzDXPuFj0KDGK9MY4nZD2ssHQRrsuva+VhNXZxZXJDCSTVJDmwoHVf9y8sg/vBDRfAJ9/0FK72JUzl76kHV431fkEP++M/Vr7vt3hy2H+1Pe6BLFgtKN+0kXtufTG7boCkUbWjSDjYZUtkxfzgW/gsm9U5DaUnigQDxzID92CDZyu4s2FZaRtWFvcG8hPoNFLiDcdIjMgBH319B3Piq9b6PCHxM3MY8ewXzBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jDVup8R2dTFMp0kwjkABVMzbUanJG6YCqs/6Qwv4lv0=;
 b=YvxfsGul6ue4oCTnRWd+2rP/Ri+jnq7QrV+SoYxNlJ72z5u9+3iPpKEl4E81TjziozFQMcLaid1FVToaIhqroABTQXu2UtImiQUzxo6MKlluInbFOVrY5kU5zJLr4hir74iQUehtmB1LYbkwx7KGOiquuukh6pg1rA+uE00coPMoDY0XxMenoboZ10kpnfJKJ4Cbl8YkW79GqkBVYbDoJT+sQNMBRDgkpgPRlQGersV5RNMIj+3uaCzsYMBfPhZuO7gV7lkQnG6+QteplB3VSn2lMOhw36HHB9JVNgCLaHa/NIXWiKOt/V6SFMTIf5Xi9sO8weZo7vZM1JCV677ZHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by VI2PR04MB10548.eurprd04.prod.outlook.com (2603:10a6:800:27d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:38:21 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 12:38:20 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Shawn Guo <shawnguo@kernel.org>,
	Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Richard Zhu <hongxing.zhu@nxp.com>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	LnxRevLi@nxp.com,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH 3/3] arm64: dts: imx943: Add fsl,max-link-speed to PCIe EP node
Date: Wed,  2 Dec 2026 14:38:06 +0200
Message-ID: <20261202123806.1212541-4-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202123806.1212541-1-stefan.ghetu@nxp.com>
References: <20261202123806.1212541-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0050.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:92::13) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|VI2PR04MB10548:EE_
X-MS-Office365-Filtering-Correlation-Id: a0ccc8a1-0bc4-4df2-9e26-08df507125cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|19092799006|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|10067099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|56012099006|261022105027099003|261022075727099003|261022113327099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: X9tGIW+ensXBQ604d+CUSZEbnCzkLL5iA6dd0t4A4+7A7QS1FugJL3sC2bm31MlCjHRw9/xmHUPefULzGHiqrX8PT+77AvJ5ONT2on+ZvwovXIvl2mKNJ2hIegjU57KlCStMBlaZgF8UgE/2VxPaPhD1f98yqHdeGi9jKeoFOfHBFrNooIToeX4rkrAZU2fIByekhjqLc7F4GsIAvWTGzYnTlF0bI1wKU1TEAdSRYDBBifLdNAuvEy9kobufXmEnII9Ii1S8tuEzCccEsyS0+biUGsqohK/tirwn/shTXPMaCoAK3/82wmWfaF4JfNY9YNUkxHCgJfrTE1law6aTFklgGMsXX9s1wU3Ziw8S78E93UjiXnF1mazu9o/EO/O9+iSHzsuX/OQD1KFhqKV70Q7biXfr83oJTth8zmGBniqTcYwWJJBZMWXRxYB3umZcETPmwZbYXs9HE7JNZtSBr0HA4d8hWw7nVpsOgAAZmYZ8NQqwD3sUzat5qBltctYXzL3jdMra4noGLYiiEWp4RdPCiQqzPG52sf44kBs+Ashmz5ODOhxBBbC6aJIxnGkRxm8pVbelhDMd+TkcQwKk5eB+2G4YAqFSujWnF78c2JaNchCZLzbuVP/NdGA9oXhoClVHynq7zGtSjiRQPI+w5KCPf03kvL01bcDNxo5wsys=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6PR04MB4472.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(10067099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(56012099006)(261022105027099003)(261022075727099003)(261022113327099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+298++jxGwZz55uuyYv2oD5B0vefBASj9C4SxILsDXryzU8GQ/aFDqaoVdeS?=
 =?us-ascii?Q?HmCkdV8R5aJSmbj92ucQu2pLbu+Gdj3J8vXg9NP/zqOhNUvQnQPWI0w8N1KY?=
 =?us-ascii?Q?z4E7AX7u29bnpBnrM3XPDFmoAleLUXHAvzaAFCriGolBpJ+vKNraWokDwLYk?=
 =?us-ascii?Q?y1CySR6TQG8rmXYRTKT+6R3/pKf3rZ6pq5NnDDhGyaM40wyLC0RE7kxtNxdJ?=
 =?us-ascii?Q?TB54MViGCBS+ohC2j5U4K2BLxy+OUL2gNRWSLnieE5oYIR0cfh+xus4ApJ5a?=
 =?us-ascii?Q?tYcfGjwpcWojGeKUg+62+1AAyvwtGHO7dYWVNcj+vyha3nIUBC2WDFiUXJg2?=
 =?us-ascii?Q?UkZYW8JpnSoxAqoQgvnj0DAjmlVgVpSeDJFfZCLjyY390wCO0/Lnte2w9yrf?=
 =?us-ascii?Q?6U2wr/DKYf8RwgRP5idy+1m67mBuKkwuZkO2jCUYmnGpPTDu7bqgAz1+fDQD?=
 =?us-ascii?Q?B1AKnIPvIdfjBLbusVfV44qFnIk4M5uRHd2nLgNlei1wW4WRPbcRuEzHI7Wx?=
 =?us-ascii?Q?XF3CgsSw9KPjU1jOp4sMjAAy+VT/ToofjMy0UyJHl47BAqDl0iDnVlkJrYVH?=
 =?us-ascii?Q?Y1ZEJDhSw+1UNXhfdKPX5X8N9hpzBc1/+EWqgpsYwqKhit7KyBK0/Fgwv3Ky?=
 =?us-ascii?Q?gLSE/KehDZSnlLxLZFEWxVX9mN9JmRXV4nkv33vxbiPWuO611dS0HVxGOZYq?=
 =?us-ascii?Q?pmocRySzdvLaeCjXXEiFdyzl2O0fCQCB0RtIDyi2SuKiME6XvydzfiN/FWhh?=
 =?us-ascii?Q?9hxxqaujx7wDJZkwqrS/gO8rW7XMEJpv4A+7uXZmfnUXte32n/Bdxql/7oAw?=
 =?us-ascii?Q?/t7Q7oUUQaLi3XO1EZyhbNtsgDGuwnzhYPp8A7sl+H2QfYb+j6jH6vVy7b3D?=
 =?us-ascii?Q?ZnWPV0yU5lV/jByJeaKM7fsyHQmrtNnDtilXNX8U/S7Ivyuz0mx2T06NDkyz?=
 =?us-ascii?Q?CdpD2sih8SLJAcAY6TyAVvEDW9hDEaxGRN81n8SZFzBenfyXGPGpS4Mg305r?=
 =?us-ascii?Q?b1gooQsp2rwzYk3eYJNIpWFpheX84kvLoXXatdbj0Ds+OThmZ6uNuunG4fHW?=
 =?us-ascii?Q?xPAe8bQ8pUtLCkaB25f9fu1Om5pKfRYd6hIZXjEaEFmCAo5c9XaWtqWBS+dj?=
 =?us-ascii?Q?83uC4xDQCRK/gIOINzIOOy7MAn53zWAj/ypQHtYBxu3jfEBYcNIBfiW+15m5?=
 =?us-ascii?Q?BOLfCuKD0TyqQoa3Fxulm7QnPUXgSfd+lyyIPPe17bCbAq8ybF0NY/ynI/Ah?=
 =?us-ascii?Q?Ayp1xXS8O7Hmb27MdM7GmIorDXQeYQFzdOWldt/NI5/KnKUj8/jDAvNqrVGq?=
 =?us-ascii?Q?jKclRUk4H6XK8LZSFpB6nc7CVLS5nR9X4fbOX/dHTof8UjPIjlqUQ8NnCpcr?=
 =?us-ascii?Q?mCWui+mKKz7T7PecFO4koFHrSVexzhUz9IPEEY1IchYmQ0Knnq9sB2MRPy0D?=
 =?us-ascii?Q?sET38uWszCRks/jhTd5SOSkNrYS0zJA87zSw/UhiDmRlOeSzgFU5OWNmxrRN?=
 =?us-ascii?Q?qE00X8xfZEvBFDDJb1OaoHp4Sw6+qNtr54jcucCZCiDI+Q0OqvqttGccVEFq?=
 =?us-ascii?Q?UqZFa0rr7RgmcIwt7dAydxjrQCE5zv+XuRKbZIVyqvTym//IGJpq/W6XdZ8Z?=
 =?us-ascii?Q?UHU87MyILAaVNJS9WojrGe6rrc6CMQhvGW/UEYpG9GF0z0MWsZV8rHCxQcMg?=
 =?us-ascii?Q?RMq/vIJYMkQiX366yK2AnDAS5Yxjeu9KhaDFkuMoazqHgAMs?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0ccc8a1-0bc4-4df2-9e26-08df507125cc
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:38:20.7010
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ttAAIQnIuiQB/CyXoO0sdD2lbHNpKJkUcG0nUNqCTVDpCU/VQoow4Xb+CixhKsRwlN8y4M4W3oG7Bk5ZXyxNDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10548
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_043826_647199_CE7C498A 
X-CRM114-Status: GOOD (  12.05  )
X-Spam-Score: -1.1 (-)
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


