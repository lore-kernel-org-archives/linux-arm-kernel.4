Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08452606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jTAu41Ic;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=K5tN4qCn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=90u4KHmq1d3caw1ZMJ04URQU6D25upXw73WBwNQ2JPs=; b=jTAu41Icj5ju85d10gR7yJKjmV
	pAJQc1ewpVeZoVYouXxCTyM9n78mxSfx6JB4w1wC9WQhBYtFRzY9HfkzcCstDJa+w1fwzA6DADEdo
	A5JPd+sG94xQ6yGqE06WI5x3peLuEwAwjc2cvxlBYpIrAozhnwzzz9Z09HutctQo799NVEPQ7lKkP
	9OedBNV87ET4CDXWtnKOELbjPmIrLGgoZ7TWOsEZ3wAbS44C1BvVzS/Wzh7QoK0ASh4gApKIZ/xi0
	JV2RBHxUfjHmhy7IMizkLEbITvjqULsR3iITXfJyy1Yx4ya8Lh/dKXEdp2itmxugejKNhxUm3Ajh8
	knoaQ5+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVIS-000000058T6-4BZc;
	Mon, 07 Dec 2026 09:46:13 +0000
Received: from mail-northeuropeazon11011030.outbound.protection.outlook.com ([52.101.65.30] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVIQ-000000058SQ-1NXK
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:46:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wJjHnaSTynQzB4n+nq9xU4Vb8C3LoQdLRDoELDRCA5BgyCVjCtW8RLjBwdvkB3mQpAqhKqg/RCuTQPsFAdi4843kQITwOWtJIuk+PXxomraA277XaLzT2kW7pBkV+JSzw3GBX/lza+KEIpEs2OE3W6vakasgWSuyhv1JDYSwkH0nBieHe1j98NDMZAlNDuZ9EVGM7giQgFZss8wHrA8mzIL+uqz1r7nwgVu5LTScKRamAfEWflAtr1lYsdKDnd0q/zSNdezHQS8LfwtObmcYrJCdEtWB6D5/jkBsrqPhT8ow8mJEwtbZ/qWlhpIrSExxnFyb+/p6sgXgI5c3hSPSDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=90u4KHmq1d3caw1ZMJ04URQU6D25upXw73WBwNQ2JPs=;
 b=Z9eoiUFgXVHHYr1Fyva374bPoRfqYiQHdbcplOfgxgZqftZaQeaX2b9XBDq95hzm7as+esbRh5SGCZZvWWbszY9KhiN+oyJhw6I2Co1yWr8uUZ4SLgrIE9KFvxGJvzjlqRFw7aE7LVAKt0ET+aiuEIzuQvj00FEOY/2tc1FfJ4ZQ9QI9CKM8+3Wx6ly1hZiUFFerDoXgb/vvLqm5lUdw8b0Mo2rcslkyNFqgwfB2v7ZaaDwu9zXsA4xBmus6htxH2mKWcvtioTAU9HTSHlDviYJojlHz2znrdkJ6QBVPnZSErdmtHlS0svS9vMQBl6XdCUUuZiAsUbnAbFDjOvIKeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=90u4KHmq1d3caw1ZMJ04URQU6D25upXw73WBwNQ2JPs=;
 b=K5tN4qCnxKUo+2Mk+28dQegWKOkFVpg4mbTP5oKA3IXm1kUwr15QVGQEa+Y5fY2Fc8D+vTZkpOeDYnVFS5WC6YdjE0xGap/7PWY/065T/CQxT26tcLeqmYNp9DQ/DXLc7yXq/RgjW93/32ZTfzlZ7r7cfgr0M1Fnsa3Y2fkeXkWioXnZ2aChCGA9yn7waunkMrbvvHJ6eSgubse5D5xJ7nPtof3QgFzwrdXRkPHVUPEjGtcXtvzNDu21odOdJDOGBk7dqcz9pfg1SuTWs/2JF5t+82cy0MNNclwEQnB2id4364PmCXLKvi+zk7QZSKW8wKZHPYi6T82fx4LbQ6dkAA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by DB9PR04MB8432.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 09:46:03 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:46:03 +0000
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
Subject: [PATCH v2 0/4] imx9x: PCIe EP max link speed fixes
Date: Mon,  7 Dec 2026 11:45:54 +0200
Message-ID: <20261207094559.2858121-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0176.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b7::7) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|DB9PR04MB8432:EE_
X-MS-PublicTrafficType: Email
client-request-id: 376bc1f5-0417-410e-94fe-4f7986a273bc
request-id: 04797dba-4bfc-4f5b-ab7d-08df5446e86d
X-MS-Office365-Filtering-Correlation-Id: 04797dba-4bfc-4f5b-ab7d-08df5446e86d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|376014|7416014|23010399003|366016|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|3023799007|18002099003|56012099006|261102123227099003|261026121527099003|261022113327099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 9qrn8VU5VPA45K7fceWza9Uve2pVOMlVo8/gQ3qSi1qlk92n1fMI1ZIhGK5slDAxqkwRWWV1B64Vt2Z/5/4JRPJrowD0l0wtSU2fWGNc54neZ3WQwaU19SPa0hci1RVUp0lM3sTVv/VkiGiej7tULnwyYEE5SuAShK3hI42WI8Wnw7lSk3yJka3BtMglhIKQvaLeANIKVkLM5xYEf8CdM/mKzNVs+no1OAGZqgIlgAVSpJj1L98w+lQdRjqFmA+a0+blgzg8OyR49iZkwDWpkYVadTSMKNRLHk9sHj/64tVx40PfZ7C3TKy8IkDdu7f+5hZ6PoLmhvmBjxN98nbmXu2RptmZiWJzTziG1Dt3L2D18VlPViLLjR/Z4BbTYdE4hQLzdd2kvvTz3Xnmliq7ylyZf6rznWhdUoyyyqiHKWoj8MmjM1M4tj/7kjpDxU7pPBm3ELqgcloKFVFzIlUnOqGKPi7pEMyBqKOrgh5StA/pEsQdo7/SC9WuqGm8tkhDO8gpSMFvqWwffa/GAS0FTZPu5tLsZ6f7Ud8UvXeJqRnvCyVRpA5rtwDzgdYuXy3Y90XEnB7n0fZWDflRZ7wif27qM0rHDaN8zYKURKUlkP9xfRmCb7DmEqAwvPuerfkkI5BSWOKRT0sktcR73xviYFo5Iy0ogstyDN8Dj78NzHg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(3023799007)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261022113327099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?83hrLvVqyPu5uFO2/A1iqHcYUXgRr4jNmL6S0psPrJr+A2nQve0qu+FE6bjz?=
 =?us-ascii?Q?P8U5+z5qdcO8Xs2Sy9n9eqi+iUkT6lUbkB+/oYj6Qnw5lnjXS0KTxrFdWCoW?=
 =?us-ascii?Q?D+pVIq1VeFIZ2KDdFq1yx9q1SoDNCQVWCmAK1eq8uaD01qL0+iUcddwq3RBf?=
 =?us-ascii?Q?8Hh/9/jTZRucKMptSIn1EWaFJnZa45o/Oac1j9oyzqzKZpFXHkgd2PZiTTcn?=
 =?us-ascii?Q?3VisEjlQVBvuSDPfOk4WCSvTDW6VoiN6RFQbs9bnmN79rD5nHdUhWyNYFtzR?=
 =?us-ascii?Q?+eYsfCL3uNW2SmUv58khGWiWCmLGV8DbwwDco/9xaqeo+AgLfb0cijpX16FH?=
 =?us-ascii?Q?E91uBA8KhG5domfB4xq45+TfVxwHRMXo1YEgtBmE9/QUzlUcP0qwTG0/S7Ac?=
 =?us-ascii?Q?rlH50uTA8lH+DixkIE8TdwEwTVDXn9t7yGUK+kA1/3Jlf0XtUae6leMKAa+Q?=
 =?us-ascii?Q?xt9kiTBSXKCzS43FhONH6yMdORqqLB+B2ipHxObURf9q1DYa9lMfLAWokm3c?=
 =?us-ascii?Q?0cUDK2bKMuW+tlVWdDtffTGeSVL8WGp0wzXpXLibLi3cCCyAN5MSkdyj89tj?=
 =?us-ascii?Q?GbHfAkXAVCCPbT9hsV0epR4I/YAEvZZoBPGLD1/+LHBe1qsE7tdGiR97DglH?=
 =?us-ascii?Q?MsPBRKPEyLbUkz9tWCg+xC7HGeEx/Vf0BbxeyjoH5B9F0sbVhGp54lbwS4tz?=
 =?us-ascii?Q?rISDfxDIK/XvRgZPiETZGVui3d3sSknd3Yef4u5GrZTFKCVC8/oJxLF4D47k?=
 =?us-ascii?Q?q7gkZLT+E4M18XD8sJjdrrUd7Kki3yXESADNgE/DC+Wyjjy1+/17AMfqMW1P?=
 =?us-ascii?Q?VbWZqEHa7NONQLvDlUuXzla5oLdAZqzMne42LbIAZwSKGKKbOnKJ3jduyUFl?=
 =?us-ascii?Q?q97zlkO5ff277hBZqE7Jy6Rl1lowQRKvHtmkXtvd8SFcae23FHZYiiO10uMy?=
 =?us-ascii?Q?2x2bE28Yl15/guqSGmTVGowvJFA+wmx95lRFWiYIfjFs6kzPbXW973fCg1MY?=
 =?us-ascii?Q?3a+0Y8do9TwwqTrJ54lYD3aUoXiJuHedQEcnLkLe2bLhRy+eRDrnpmd98rIv?=
 =?us-ascii?Q?fa6UqhYOAwquHKTapaBJV7A6OCbSj520FOwGV4MRTG35xQVkWZ3gj9mW8OtN?=
 =?us-ascii?Q?BDeins7aDhqh2PnYQUalkvOzfIYAVtM0zkZd+OkZwCpcbo1z/gWSO9jydzwN?=
 =?us-ascii?Q?QKirbt1f2bTdg5W1/1Vv10QfojQBEEJ/E4VvnPBConmc3AA0kYMITBOe+rvH?=
 =?us-ascii?Q?RnyW9SqzSimob2Q3NF6SvSIMioi/B8vkuW0Vfyyk/x7DOFtEqp2++RKFMf6Q?=
 =?us-ascii?Q?/uE3oOQ0A1Fiz2bedE7hKnmi4ZRH451L3w11sA+yGLhXZf0Vxv0wrLm7AzJX?=
 =?us-ascii?Q?Pp9thp9R5L1g4Dx6I76kaiJWTtvjwOOdj5CiL5m62zLHAxMlcr+IJHvCPn91?=
 =?us-ascii?Q?zrdzkS6nmJIdQ9dcrQP8b2RR633F9GXQKr9knK4ZZTYNWIW9Dz78rCRuyNzb?=
 =?us-ascii?Q?kh2Z5HiHGRzgJY/o6raTv3eJIW0xRmNoKVNu9prsCJDbFcN1FVnCMnHM57Qd?=
 =?us-ascii?Q?6pA8RkXXBvOHrFEehNSLfKeZLDm+mZgzFf9GundNOxtSiKssAizve9Aylm8V?=
 =?us-ascii?Q?puAyB+SmJbiT4s3aQkY4lnn7sjGi27m2ZIiR2gIWzBWvPpFNZHtQntymU5/5?=
 =?us-ascii?Q?WVGGDP/iwqU2K/CWjUMKXEKDIckaQjjN9K0GHzdLdqXHKTKkd6yEZ+/Xd+QC?=
 =?us-ascii?Q?ufuah+kG3w=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04797dba-4bfc-4f5b-ab7d-08df5446e86d
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:46:03.5414
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xfcEOZVTQocKS51ZK3p3JhKe3uToRl9RMYOho7runSw7V6MVoM4763aFRYNhxJywmcIHQe6XihpMj1Jw5owwsA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8432
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_014610_394151_D453ABA4 
X-CRM114-Status: GOOD (  10.80  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The i.MX95, i.MX94 and i.MX943 PCIe endpoint nodes do not set
fsl,max-link-speed, while the RC nodes of the same controllers set it
to <3>. The pci-imx6 driver initializes pci->max_link_speed to 1 and
only overrides it from that property, so dw_pcie_link_set_max_speed()
programs PCI_EXP_LNKCTL2_TLS and PCI_EXP_LNKCAP_SLS to 2.5 GT/s and
the endpoint is limited to Gen1.

Instead of adding fsl,max-link-speed to each
DT node, this adds a max_link_speed default to struct imx_pcie_drvdata
and sets it to 3 for the i.MX95 RC and EP variants. i.MX94 and i.MX943
use the "fsl,imx95-pcie(-ep)" fallback compatible, so all affected EP
nodes get Gen3 without DT changes. fsl,max-link-speed can still
override the default.

Changes in v2:
- Set the default max link speed in imx_pcie_drvdata instead of adding
  fsl,max-link-speed to each EP node (Frank)
- Add patch 1/4 (PCI: imx6) with the driver default
- Patches 2/4 to 4/4 (DTS) unchanged from v1

Richard Zhu (1):
  arm64: dts: imx95: Add fsl,max-link-speed to PCIe EP nodes

Stefan Ghetu (3):
  PCI: imx6: Add default max link speed to i.MX95 driver data
  arm64: dts: imx94: Add fsl,max-link-speed to PCIe EP node
  arm64: dts: imx943: Add fsl,max-link-speed to PCIe EP node

 arch/arm64/boot/dts/freescale/imx94.dtsi  |  1 +
 arch/arm64/boot/dts/freescale/imx943.dtsi |  1 +
 arch/arm64/boot/dts/freescale/imx95.dtsi  |  2 ++
 drivers/pci/controller/dwc/pci-imx6.c     | 10 ++++++++--
 4 files changed, 12 insertions(+), 2 deletions(-)


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.53.0


