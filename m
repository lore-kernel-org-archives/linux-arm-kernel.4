Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A74E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HfwJK+bF;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=ihCC5AAj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kzYl8++lr3qIg8Tro+cY7qEnolJm17CqHRm9URkMHdk=; b=HfwJK+bFsW+Nfk
	keez9TyVP8tezitr+pSBw5BKxy1tDWF03BxgCuA6K5KxKTBHDm2D9fggB7Pdgq66UhOGLawqtscXM
	UYY66onG//h/vL+2sHsJ7Gdh/cY2QUv2nq+6vhFSIo6b1r4QAGTR3FyfKCguitxIwuoCXY1OFtyMw
	/wRWc9qkWijtMHgjYMLe+9o+Q3wuxTDaJOPyKPFlrqfsq0/r+BqTbwvA5Qm5UFU2E444sHifLwIPQ
	HL2XWHvYW+tzQsHf1FGGuX1eM4jSK26Ch1sUU1nzTf1JbZSNcGLAa7ljnFMHjMaFpVy8BKF/VfgK0
	LeDCcskvNfMbOp4azxLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVIa-000000058Vp-146h;
	Mon, 07 Dec 2026 09:46:20 +0000
Received: from mail-francecentralazon11013020.outbound.protection.outlook.com ([40.107.162.20] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVIY-000000058U1-0uWp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:46:19 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uN1DizRSE07hvxZ9a/oZEuX1jUFC3jUeMhN5BRbElfbX4mWLJrEbX4I/Gp1p4U4M03vMcax2UoNW+qpnhYojeQ6d0tf7PTyr7Zx5Glc/sqXZpLk4JTTWb7Sr4tywQ78KYS2V/vxWRpiSd4G5EpwZt7Dhrbd3eqrqKUGtiUtzKojUHKFrqLSIFDid8aWHYEHwZhiIVXshWjVJdna8VbF0FY4KKDa4zcA/9JyXnSg/loRQn+ZMuChLrs4vF7NbM+EuVaxdygvqDmJHObGWMJMwO22pczk8OBPeyu/oxQ+BCO8Iwyh502PDklTPEEdSdS7FEN+I7l6XHiAfDWLfl7+pow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kzYl8++lr3qIg8Tro+cY7qEnolJm17CqHRm9URkMHdk=;
 b=RBEmGx1hZh22M68Qcf+k7w0WK9fT7cxUhyoB3U3FRkUdFLuneh649oZHZB+0fra8EJKU1kupw4h360c+sWeNu7Ogl+JRlIzUQVEAqjiSlnIduq1PnIDFRCvGf3fKtx8jPXuFJUC7+DbU7pknBviFtg58IkeRgLQbiop8lkdyPYkS1MAUxN0bGZgHmvStxHj6HjNkdMLTB/bzYvvWOST9v21WZHH/WvVNK1FddAUfwrcJPF+LnvH4ijzwQjmw/UOf0uvbCGtTQx5LXrj6CzghsVg8AXwdWM+uDYt5+UZjpVMitSBoDDB+QDL70uN2O2TjqCzj5Aij8WV/1ak/gJmLSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kzYl8++lr3qIg8Tro+cY7qEnolJm17CqHRm9URkMHdk=;
 b=ihCC5AAjFUqhV0+YXF7PB7HKgjIOaPukO4+8CafR+hLkVmvL0x0PZyteflm1SejjoeRBC+QsfqqjTYoQi9Ubb0KHEXX+/1mjw7QGQrQDXxt+BSzFdAwZYYwZ1A732RBz1kOOJBvmPf0Buh3ihqDF2IGlQ2PIPhA7Y8lOrAC5ApYN9pX7ZG86+Vme+mBBqE65qSPjjduTLP8980DN3hUaNwk8kUf2yRxzuBmsHO6RWgY+Mpo77DW1JdwRDW9bNn8WeYSJANjO70NnirJcNOJzJsKY8PVWyecMAd6sVtsCB0ywPRa9Qqys3ds5TgrDW/WHvLPgNc07fkABZsSzYy8FdQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by GV2PR04MB12272.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 09:46:12 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:46:12 +0000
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
Subject: [PATCH v2 3/4] arm64: dts: imx94: Add fsl,max-link-speed to PCIe EP node
Date: Mon,  7 Dec 2026 11:45:57 +0200
Message-ID: <20261207094559.2858121-4-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207094559.2858121-1-stefan.ghetu@nxp.com>
References: <20261207094559.2858121-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0065.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:93::11) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|GV2PR04MB12272:EE_
X-MS-PublicTrafficType: Email
client-request-id: 90c087be-6d21-4baa-af98-46644d4223e3
request-id: 6f7112c9-6ead-4e20-8429-08df5446eda9
X-MS-Office365-Filtering-Correlation-Id: 6f7112c9-6ead-4e20-8429-08df5446eda9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|376014|366016|23010399003|7416014|1800799024|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022113327099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 1VeWlqTdltb1MagrhWOjp83Se2jOrx5BL45vEn9IAgKIa7qL94HNUStd33FtV4axC+KG95Ee3yB7srlcO2VusL/xsONzaSl5l0K8DFm2H8yf6VVMPj/LYXIvmhdHu0TWEeIGwWX5AJvtAA0LQouLGwNbTtPs/3Xa1ufGEX8mU9SkIANsbAvXpg81Qa7W9AZX8b3V1kLnVCzyopC+K/t7iGrQF/BOGBetjBSRsYpDgUD5MVwcLIhVTjrMicHlgGwFNVQ7wB0sWnyJw0EpcDoAXrqOBA/Wwl2QeWhu0CeSCaElze9sfRyCLjs9Y92iM6fLuy6vzd46xIRPvmA2xBLKMY2KL7c/N8LIKQw9rB5tIx72dLgHwFaaz07KG/UjnUTTT/Iept8+FvShXY2GUsyg7vFS8Uh+TuAiAmzzVBX9mhLrmBMo4rj86BD6osjfPv902qxjRUST4JgCmvn2DrGCYrUP8QCQ3bsSMT0EMw6TAcx4efd30/SKCVXl79LAAqr9Tyoki1iOYIRIZI2s5AT07nIW7a6w4vGU1rZoeitSEhUW6Re0qZZZKGg2Ruj6PrIaIOlCCAYZCBmco0Z+RvRxFVZB2XKz+1Zw54TSXhdP3wQY+InisFawrsEVMMzxKx+fbtZM+ys4viQyZmkGz/60Ma31nK1CisAPybWaKYJUWpA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(366016)(23010399003)(7416014)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022113327099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?AwG7SHHcN8WMbF38wlUCNqnf/PQXOW1Im1iFUgPI/jIKOZ0p/ZtmZC3y+COZ?=
 =?us-ascii?Q?ikN04BYMgWF5yKA9RQZA7APutaWvhClEvkLCeen5h+uD+6NVcSvdNH+6wzl2?=
 =?us-ascii?Q?gD3/LOG4m6GuVGlqA47cZYP+LawIGpzPrPgSR2dwTfM+hRxEx9qG/aHEl+IB?=
 =?us-ascii?Q?hvpWMRtMyfvNAK6LIAcu1CzJbooV9vojnV0hxxATbUdfL8Gi4W29lq/q8PvU?=
 =?us-ascii?Q?xm2x8ys3SojMKt2xR2/gjC5L7ZkZxO/O7LzoGWhWBKAXf/KHG632QOpnpX41?=
 =?us-ascii?Q?qCMFJTd/2DxboN3f/f2lo8BtnbK9dn+hpQFPWiPuGeZMqrLpoZeD0Ro5j1lm?=
 =?us-ascii?Q?2iL3gjIjwx028/cx7Y2v9EC7mjwXjqOI/wAZ+fkIE5d+yt9/RMjWq4x56qdE?=
 =?us-ascii?Q?rDbpq2pVjNaH51YSefiTDl9TOo2OUWbYlpNYwIKPMgzq/hFIiHcrR6jQaKbV?=
 =?us-ascii?Q?VYTuO0NwtrN150mpUA6vp9O8vUH17E3Fj589IJi51fDM2uBSS48H46/YtwZl?=
 =?us-ascii?Q?H0RxkrWsE8dMk3K8yVdrNXgAqBr26Nekc4y8HUuFscufwiASQ/lmCBfLxdWK?=
 =?us-ascii?Q?xuv8Dc2FOkr6UyM3Jp69UXxZmlGWbd/N/eE44GlPKm6o8eJRN/Vpm2sSDfps?=
 =?us-ascii?Q?nFGfsoxK466P/foCAcJHd9yCS6zUFF1DbRbNq8csLLPkAGqeoUahLbze/Tg5?=
 =?us-ascii?Q?9ycuhsRv01qv/w26zM34HfIbo4PmSbdipQM4qNsIWit7L8xBomIMfX9iA7fA?=
 =?us-ascii?Q?wo7nA5dkkaj1fcn5hn7EUfSftlhPcY+2t6QEeoU0ECr8KoZ1PYxu8gmHoGHS?=
 =?us-ascii?Q?Z8prXlKO2Tqfg2Aj2GnvzGuv0cx+NpYL97wfiwekxDkd6ZtWEIGdeTcVRZze?=
 =?us-ascii?Q?HOAE5aZP4seigp8l3x/E8B2cHJudZYR/88PxnGX9laNnXIR8TdGGquBMQ+8a?=
 =?us-ascii?Q?0wMfw+SkWAb2czXXvdsO4t8Ljtg7JQxK0Lmv1J/v+9cBh8mM0kEuWHa/fw5j?=
 =?us-ascii?Q?dIGikl5/Vbr1yDYHpNu6bES5JEYsAhcyIf+3ySop8jBkuMXdYZ42NAq+2pJ3?=
 =?us-ascii?Q?xuEUaYKgXnvy85KM20NlhH+3wyX1CGRAXH9JzeK3FPVFF3MNyRQJmsLTaXBu?=
 =?us-ascii?Q?s6t/1GGsnDqX/HpTaKlXNTn6HxoQZ10wyGAVTSVPdhOO8voTCg3CLHf6vdYf?=
 =?us-ascii?Q?DmhAYdrRNSyE5MzvLJ4ZWg03blJs3uGh0vS8crn4Pv3quWfU/nyKfkPl5BpE?=
 =?us-ascii?Q?2IbRoaGVHzLrrogYgXtfKYQRAtnfv9ryr5h9AxVt6peMA4oOO1qXKLFS2YO+?=
 =?us-ascii?Q?iGouIdJqI2qLhT93cYymlkXL6/53uneMEfXENtfQxR+qmigagVGQpa8b/hip?=
 =?us-ascii?Q?fV7IYEingpBNRWuCQrg5ynbgHkSPuXIvj5rtpMWJed2DSrM14eZr59gsxOED?=
 =?us-ascii?Q?UyvaqAszjdShtGeNAS/iv81hp4CyAlOr5vMBH/ZditV5uYcK3yvVPpMd6OwT?=
 =?us-ascii?Q?tQPYcnFhcZVvGZ5tQuarKXQH/9QaZiDdPhpX9X3lTb7ahj9zve5KwZVxNnRZ?=
 =?us-ascii?Q?pfjb+7C7wWEwDaA3xoAG8QqbJ4EELYYKwS8IBoNS39d+c1AQo7PqfEFJevkV?=
 =?us-ascii?Q?ShYKgoOzKYrRvRz7cuOJE4ZEbgS9W6z6w4uR7lxO3mag2fj/d8XneoX9LKX/?=
 =?us-ascii?Q?b2RXKP7EDDi56X7aSRBqC7l4zZ6UD3QrJE/M6jDbiUCN0q6V?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f7112c9-6ead-4e20-8429-08df5446eda9
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:46:12.3046
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ySJjeQ3eOAAUrt/JlEjD3pe/lJdKetvAgWyeCmg98e6CjY1/6Viy2refrtgzAZCxHFsip/4u1jIf2VKo668mSQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB12272
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_014618_265187_97F63C9C 
X-CRM114-Status: GOOD (  10.05  )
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
overrides it from the fsl,max-link-speed property. The i.MX94 PCIe EP
node does not set this property.

During endpoint initialization, dw_pcie_ep_init_registers() calls
dw_pcie_setup() through dw_pcie_ep_init_non_sticky_registers(), and
dw_pcie_link_set_max_speed() then programs PCI_EXP_LNKCTL2_TLS and
PCI_EXP_LNKCAP_SLS to 2.5 GT/s. As a result, the endpoint is limited
to Gen1.

The RC node of the same controller already sets
fsl,max-link-speed = <3>. Add the same setting to the pcie0_ep node.

Fixes: 8cd439f177589 ("arm64: dts: imx94: Add pcie0 and pcie0-ep supports")
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
Changes in v2:
- None

 arch/arm64/boot/dts/freescale/imx94.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/freescale/imx94.dtsi b/arch/arm64/boot/dts/freescale/imx94.dtsi
index b2bfe651b7be1..b3ddc7c796701 100644
--- a/arch/arm64/boot/dts/freescale/imx94.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx94.dtsi
@@ -1469,6 +1469,7 @@ pcie0_ep: pcie-ep@4c300000 {
 						 <&scmi_clk IMX94_CLK_SYSPLL1_PFD1_DIV2>;
 			msi-map = <0x0 &its 0x10 0x1>;
 			power-domains = <&scmi_devpd IMX94_PD_HSIO_TOP>;
+			fsl,max-link-speed = <3>;
 			status = "disabled";
 		};
 
-- 
2.53.0


