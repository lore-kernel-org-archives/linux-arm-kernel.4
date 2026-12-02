Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA452606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YpgrroY7;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Dlmng6G4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7T3qtBQKS8WE/qdrTyVlekwPGdt2jGoLySMhwjsiejQ=; b=YpgrroY7j738dI+UIY6Od5/1wY
	CxDBiIVufhAemntIjORQ66/4uQu+XZvq2ygFMFQxOaXxZror3lMkbNZs55kKZqSHv8XMjXTu2Hr9M
	G3sK/gtxvJb5cgnBq84lEUWIq2JSxD8AwB89xqOUJx1R/l3lkzYMQ25CWj+dsL47X6jMlcjWEdgpC
	jEzd0QB5rF45oJekksGBghO8J//R2dNn+ujgapTKk3D3rzAsmZAVswMscC1Ok4mOLSrwuzDwzrDm0
	lx0GUILHhqUXEJJvPreuSYGHvS3gDMcYBYKtu9nv62Vg9YhmMp9Zo/Hsm+4efGtIGNZg4XuVLMvtt
	Kh4eiyAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjbK-0000000BUx5-0Y34;
	Wed, 02 Dec 2026 12:38:22 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjbH-0000000BUwT-2QGV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 12:38:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sMs7HMqP4CUXOwvJPdyRys+qHpCmcPkkb2lJsaLlXFkIc3J01jmzlhbW6VWTqcnQOHD+7fmy0U7KBMAlS5d7o2wzW7c0DIOk2A8+evQyKgx2vodR9e6jHM+vl8W9njSASela2ljE3KkbM4GmmJVdP0VZI+SxstyHyqxbIKcrcIrayt+aLHqmHwCxHBwzRg0THOI2/m0Z6SsccgIJ7VBrpTHCWT6ce4O9fpuxDRmBO7nafXKiDrUAfRaBhucwWXJ0qGNee+3FPtmaPba/FcBkCXwHdu7QraF0aGkjDPt0/o2ZMhceOWSDyWiPUZsGohSOC0ah+HBNc/zZazra+QN+eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7T3qtBQKS8WE/qdrTyVlekwPGdt2jGoLySMhwjsiejQ=;
 b=Io0Hdy1kUURJSpHJBoDpCM50Wwg9Q+BJOemxbKBiTlEYMZv1OasSzaifHnxOEj4/CISPIgSDQAcrPrZB4GNumEMLGY5o3394zm1pw8JjoCU6cTid9w5UxBrjetedsRQRSwJYqwz1Eb5ahS0Gam2qS2RSTXNfAhbuGhyiBaVYw9SlaLKHbkQICxjcYMmJOqQ7uPXEjOyVZgfCVImZDNqtkNS9GIXzqbZBX4Blb6XvuWEqub8/e7/7gkmy28HqhyrQlaXDnbkM/daEqmz3s0KM6t0YeBeq6TtBr9uUu488Wk5oXgEI8h/lryl2oVatYBlEfrM9EP71GCXnuOoVZmI0pQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7T3qtBQKS8WE/qdrTyVlekwPGdt2jGoLySMhwjsiejQ=;
 b=Dlmng6G4Ly/gvsGEaV2aK4qALIsa0TC8cuoqaWMdWS2v93lFAuPhDMO0KgC0uL4ScRYgPIT74ucitkzBBA+btd3IVTbbdXvMdRCnOS4dTW+9YkTAQ4kzlGsiOFS0V2n1OpEG9J+NTIqy8DqWpN5gcvBXNdKy82uNX48xFjKnsW+c4WLAo/lCFtpdnZr1GjCM0KbyegkS+kYjf10NYcjS0ZXD4XWZ7ZzjZ2MMkNR/Z6BITZPdk+T+I5xMlo8kdKWnLIWyy91xrpdBG6GyqGmwAFw0D7jjDvWUeYoy+N+mJcYCExMhFjq/jLfXAwntPBDupqvWzF784FlnPd35vjLIfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by DB8PR04MB7081.eurprd04.prod.outlook.com (2603:10a6:10:fe::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:38:12 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 12:38:12 +0000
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
Subject: [PATCH 0/3] arm64: dts: imx9x: Add fsl,max-link-speed to PCIe EP nodes
Date: Wed,  2 Dec 2026 14:38:03 +0200
Message-ID: <20261202123806.1212541-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0319.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:eb::17) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|DB8PR04MB7081:EE_
X-MS-Office365-Filtering-Correlation-Id: 1da682c1-9995-4d5e-934b-08df50712094
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|376014|7416014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|18002099003|56012099006|10067099003|261021121427099003|261022075727099003|261102123227099003|261026121527099003|261022113327099003;
X-Microsoft-Antispam-Message-Info: qbGGWI4v5LV6zjJ+cFe8iuzsB5jEgXxjLbTalwSesWgdAGHCADytHgbdNnya3dg5qqIUzKqzCm2c5B68CM8WBiPVlqnu7MB1cjKzHEQV8cca+SbPWOgtxBHGRjD4QwZ/kwFevSiP9JLhm14sjzuspt58tgEHR+NBjql+H2Y6WiYMHst/goyOo1l7ZOBh7zUKKD/CDLVhUEOtc4Znx1mxqxtuxPVXoUNWg61uOcQbkZhgBxd2qREXXkDicxexOt0YWnrpDpdpwpBefn50vOdtx219/fEAL2Rf7mK1nQ1Gwq5QTLfrBPIx9jeBzE4tjyZD2XgD1YgaV8rjx7TblC/UCl0hOn6rI/0y45tLihnBgFa+U1rIGyZjh4IqM8uKkrkz4mDnrc7YDktpFSYVSrJU4YD3j9QuMnYYN0klPWpgabLlniZard9Hn3t+X4v5k8XPrYBJOS6KDqkn5nh+ML7rxHCD93FaKtWFbYySXjWWJDsShkYecamCasWv904oWGnL5ACYGY6mo10hoKcWOLJdgm/7+QmoFVQkMu1VCXGGYG6YhEpdaov9aMSrY5s0KQqP8gMGcMFj080KbhgU4RJt8vr0lhvCdbAwJZDlAUifrlqkB8RZWRGUdKEBMod3Z6ekEDKSPbpJzytbDM97CbFC4pkkYVCayT0h6bXrv5Y1wcM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6PR04MB4472.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(56012099006)(10067099003)(261021121427099003)(261022075727099003)(261102123227099003)(261026121527099003)(261022113327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GSlhTLQlyxpWDKAGCmRxHCkGmDTzKmQcPE278kUUNZadk154HJSyRGS0y2uN?=
 =?us-ascii?Q?3E4JzzNSec9Nh3fNE8VcHEzV1t3zo36COckLbMB1dz5kx++2sBGl8NRI1qcS?=
 =?us-ascii?Q?7Xb/E3fL5TpSeAMxZ9ieI18rCW9NYDOQuzHcFq76igZLYZotFD1XoJStusYU?=
 =?us-ascii?Q?rfCILQC30sm7jIU5XzjsQd8kZFwPMYzOKeO/uo5eWmOL+A/COfCcCrhsY3N3?=
 =?us-ascii?Q?jSpHhyWJHhO1gOWgxumLFiSFeo+yZvOXofR1NmeKmAQjPV6M5XYmgUkDGbzC?=
 =?us-ascii?Q?AXAb2LqyBIRfVkRLZshxnxs18f0Qy4NXl9Q/w2sKpq8loLcp9z40sZ//nC1K?=
 =?us-ascii?Q?9rGt0RcpiuSv5ehUyDQRevV5xuLgn7FAO/ze5gJajE5bOc+Qf/Urhjt+KlCR?=
 =?us-ascii?Q?UtoF1/eKGO9TmOFoQOTN54e5ZxH5p8/GLDAR8NxZ+b2MWf1/9yzT1cd6o9qp?=
 =?us-ascii?Q?TglxSVPBb7WAJqvjwaDsDKKKYHL3cOUicpQt0i0WiHZB+e3yrDVotK89qN16?=
 =?us-ascii?Q?Sif1yIYenI2HmbhIu6ly/5zEwNLnzNixq0hZ8Y8bqQgNq9uP4RME7WcJNja/?=
 =?us-ascii?Q?4PWz7uhtLJsqjDGf9lOCY/3z0z3OeUppn/emxEjt/nVBvinJ7G+BfBspdPFx?=
 =?us-ascii?Q?mJD4kAgSarDEJvYlHZM4Oa3huspPqUxHx6iyrR2B1aDbTt0ZgxSNFgSxo3hM?=
 =?us-ascii?Q?8g5eFdCJtTsNJ1cmhx0lVFyYTTnieWQiR/WmrA/oRsFXnLZFKr8b/Xrr/kwC?=
 =?us-ascii?Q?tUSOWGXguPV4vPQtx+DawlB660GWkNjtfGdHk5BApK7KZSsSEmb5y/bNz19t?=
 =?us-ascii?Q?/Fn/sKMhcHNAvL3UglRPLFjDZwupeRRBD7FarkU59oz9DRW4TXhZtXFBlukG?=
 =?us-ascii?Q?ZEeiwm5doOo9VemJX5JU66IxJs1OKMxYWnz/h3ThG4j1NgaWhJAqF4pMbT6K?=
 =?us-ascii?Q?HT8JBHxw3hh/3M0UyLUP5lYOl8a0JfrzZcuh42/RpFcN8kUOZ/NP4LTTlNbI?=
 =?us-ascii?Q?GJoYGdPVzYMvYST4tFe4PmFEW6li69VO9gTKKAfwVNWb/6QV7H/9u4n4wwzi?=
 =?us-ascii?Q?Fu7o30DXNQrHCSugznf+l192DOPSVK9cpbNs6nBPLjPwutKO/3Tt885T75oi?=
 =?us-ascii?Q?XMxafQuSId7H8Y7zu/wHqsN+lJOiP+9vEOX4O2eSjwOi+rp3sj2NV8R6kBw2?=
 =?us-ascii?Q?ZrbGZii3OPvAaAgzogCWF9i3NuF61Vr/c+iTLRbn19GtINdkgsVUbeWKABGn?=
 =?us-ascii?Q?AuH9o4DOD43AY0q7mupcpu1kj20LuHm342VAGYmEi8KZj8exdMf2zpVP9uI0?=
 =?us-ascii?Q?QfWUydpRHd2ioHnoHmRt0YxJ1PxmfAttBVA0Xz4dB66gNs62eaFCraN8iNXe?=
 =?us-ascii?Q?Lc5LJPWz84WqgGvxD0k6VGhhrKouLC7Gr++f1aTaghW8mQw8jDmsNDk5bygo?=
 =?us-ascii?Q?MdFgGIdRoDA52sfceaBPRtQBupd/KkM0B4XTse+epu6MAvIhysiWAtGrheNe?=
 =?us-ascii?Q?QOWJvr9M00+QkJRuKdrvXolR6tEA2XpOy+iqDh0n9mg5qng0aVLr2AdFrEL1?=
 =?us-ascii?Q?xdoR9L/Xs76BX8RlXqUvmnUEPNerSeZe/d14LoOe2TmKQVbuChO5c9tNnR7T?=
 =?us-ascii?Q?RAKZFa1RqOESDaTzq6eniA3I2p4dCUwMIqEzOpyDgxlcdx934dNNo54HLZJd?=
 =?us-ascii?Q?sf0FGCp3fmDyv6oWOEjrf0/5dCOqdlvkdIv/7LySlQiK+v/J?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1da682c1-9995-4d5e-934b-08df50712094
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:38:11.9489
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NdIPRpRVtGN5TbursA+s5iGA/HEz577XhCJccjByFPHR/QT7iy5SRfC3XB/TxewArHWes3YcpNRudOTENF//RQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB7081
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_043819_643925_553CD0DF 
X-CRM114-Status: UNSURE (   9.85  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The i.MX95, i.MX94 and i.MX943 PCIe endpoint nodes are missing
fsl,max-link-speed, while the RC nodes of the same controllers already
set it to <3>.

The pci-imx6 driver initializes pci->max_link_speed to 1 and only
overrides it from that property. During endpoint initialization,
dw_pcie_link_set_max_speed() then programs PCI_EXP_LNKCTL2_TLS and
PCI_EXP_LNKCAP_SLS to 2.5 GT/s, so the endpoint is limited to Gen1.

The EP nodes of older i.MX SoCs (i.MX8MM/8MQ/8MP/8QM/8QXP/8DXL) already
set this property. i.MX94 and i.MX943 reuse the i.MX95 EP driver data
through the "fsl,imx95-pcie-ep" fallback compatible.

Each patch carries its own Fixes: tag so it can be backported
independently.

Richard Zhu (1):
  arm64: dts: imx95: Add fsl,max-link-speed to PCIe EP nodes

Stefan Ghetu (2):
  arm64: dts: imx94: Add fsl,max-link-speed to PCIe EP node
  arm64: dts: imx943: Add fsl,max-link-speed to PCIe EP node

 arch/arm64/boot/dts/freescale/imx94.dtsi  | 1 +
 arch/arm64/boot/dts/freescale/imx943.dtsi | 1 +
 arch/arm64/boot/dts/freescale/imx95.dtsi  | 2 ++
 3 files changed, 4 insertions(+)


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.53.0


