Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78223606A688
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 15:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3uvn1H47;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=F0nAzcSD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KtHFZfwD8YCLtCJ566NMOs4gbwige2Lwy01mzOyWniM=; b=3uvn1H47GJn5uLgqTAiY8M5P8S
	m9R0qEweCIEIVHXuloYxP5uX0oHYgBGTUIR3azeMljIXSbPvpqCU8zJcF/PWwJ+bNhu4Wk5ZYgd0s
	TrxXrihUqccKqMtVD3vjzKaHiB2ojzFU2mKMeIJOVP9g8Tumcu1alagWun7KIJZxS/TwMEDJrQgbY
	mx60fErPALxenacZucHZ5eG8M6Hn+wuJDmDTB5nrlRsyMV5PIiZgv5kTrFqlmqM1vx77AkmE3TuZk
	ESuYPDqOHU+IUQjeLzW4CwiEuuH/kIapL/FHyn6hHeXOUHDS7LCS83XyVK2m/bNtaR/GW6XEsWOH4
	70g6lDLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaD1-0000000672P-3nAr;
	Mon, 07 Dec 2026 15:00:55 +0000
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaCx-0000000670N-2bUH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 15:00:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vm3UPoNcafJkwxJullS4Du4gqG/u0KzqEAyXmM4vL3rr5cJ3Us7Nq51RIDPXpVEXs5/trDELLXVWaw3Kgzv/uXfdFPxalvVGkupS0cemdLSHQuQUeuLQYCOnHH8zQvQ8RoASFhCoCFDKpybiSyze2LZ7ZO7ecstatDR1Fdk/3gMvBGuMEpUYrw1TQDzp4B+RfLqLpl/Tw8wE2lzRP6q9rkAS85/f2C3m4uchQ9O8pbX6X01RK/W7RVGu+cxSrEmOj03hMjZ2hcLLbLNPyBf8k+A2tBaPUp80c3hrpa//iikxPfWo5AjJLxqnm9yO+UvAR1FXYQK1r0eMsk2XZBwzfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KtHFZfwD8YCLtCJ566NMOs4gbwige2Lwy01mzOyWniM=;
 b=fsONk1HV8lMWhTnTwnNOEb6byz76ET/le/S7c3ZrhJ0Jc2L4kMDhxccsXVg2WHEHt5rE+6/42BDhVyY3QzR0dMFqcn7nlZo3n0QhkP/kF9HB0qR0qS3A4we7IBnor7UI5q3O1oPABBWRBzziyoz6Q4lXuav5S83i/TA/uNxBfcDdJna4lED9LeehmgPZbfQSnT6kBj1QqpgNWGNcm6w8TWwspdj1NETcwuRbai2uykerD6xvGCGnLQU73a3ZQPv5caR1dmxTeP2FjNpIHITaMQCeh+DtRGL0xyWsr8JFQ3LtG78ccoKpoE3V1ccJEVMw4kRBhp3eENcAlAoYWG79fA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KtHFZfwD8YCLtCJ566NMOs4gbwige2Lwy01mzOyWniM=;
 b=F0nAzcSDKWKaUFeFNO58Z6e6blqpDYrAHsCxiEhQZmIW+2HVIp8Us19OHl3+BJP463GMYrxvYgPUf8Icl1PLQmLdvMSlrMlthzFLbxJyjEecL3MmXlNkLK0jdvl5upqQZvI40V5PiMDAxSLpKwMRy7P95kfND/gVgSRz4Qlw0arClZMFGwlf8YwCkazf2HREUpYfwpdpP+2vd9T57nvlhy3qb8hDo5FG7FThWiNkHvCt0t6698brwlLjALVsAVoAwGkso9Gz0oz1N2gsFOW/t0w/ZuHlqOUlRjjB3GSrgy7yBAGMvvSy5wPB5LjbQ1muU8yZjbXd8CnFY/65iIcdBA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by DU4PR04MB11816.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 15:00:45 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:00:45 +0000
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
Subject: [PATCH v3 0/1] imx9x: PCIe EP max link speed fixes
Date: Mon,  7 Dec 2026 17:00:39 +0200
Message-ID: <20261207150040.2949859-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM0PR02CA0167.eurprd02.prod.outlook.com
 (2603:10a6:20b:28d::34) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|DU4PR04MB11816:EE_
X-MS-PublicTrafficType: Email
client-request-id: bb38cd1d-a5f0-48cf-bf22-52d36c0601c4
request-id: 1f9fc7ae-f76e-4974-3942-08df5472dece
X-MS-Office365-Filtering-Correlation-Id: 1f9fc7ae-f76e-4974-3942-08df5472dece
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|18002099003|10067099003|56012099006|261026121527099003|261022075727099003|261022113327099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: dgxw4+bZz1oGRw8uMYJT+W0p0GTMj+MqEoclp9p5UR1Jm+ekgiPM/F+1WGRHUeDpGMVDbj2uRewYUB20DtAt87Rw25dBi0nQSG0QQZc+yATgwaQBnymvH36fteMXxH6P47TPdPHEWj8i8q2vJ63ZjEK8M36HIMF5FIgkj8m9dGkZcXkPzaWvH4V5/YWZUGlbevj4UM+PTlBkPsnoVnwAxF+ttWTdJ8sqi87iFsWKCeH5La8A9vQm9QuEb8UF9l7+agbc/oj9g1NIWYjmgeeBoidP9YxZ2Ohu7uNjxNzoKVJ2KHSIPU6UH6Rhzua9VyU2fDTV64woZ33GK1eIN+VxIZsO8Gg6jilwGK9eJzrqt18RBb4DYmsKt1LNaTO6cAtoFWvKCBdJGJGhbD6zv3X8LfMsBDMM9FcxSY4kQO4WoD6Up15xk7U75fACodjl72vNVaJWOeHJk+quu92ohNT23mC1dNaoDhfa1R6yZRF/cVs/a0LbmW3YpFTyBlWR1+EmRFrutp3sp4UTn74PoAoOibGxd4TZgkb2z2hU0cXS+LwnRZWEyHKhlqilZeznZmlbB9653uKiSg3sxqyww5ueDjKCC3iXTe8LwpDBjfbFlYbjRlCVMysrz3beBXw4WPcb
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(18002099003)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261022113327099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QppfNlRcTcD5btNha2GvOlhSf2FBO+yoV1pNdyVFXhMOZyLL+VIpsGHkRn4Y?=
 =?us-ascii?Q?4DyqRd6xGeWtyyN5lAFglcGALLvmH5ySmM9bTkwDBdiT49fEiq/uvRdZPLbD?=
 =?us-ascii?Q?8LbaIisaLeYVljWvcXyAvzHaP96MAOPdLujePQGVjslBw4IyRSNJXF16W3P0?=
 =?us-ascii?Q?TPOBOcPqy5ty2JpN8tLfOR67ccd3D6Zm8h6p2DNJogp3o+tDoGlkQ+xklWAC?=
 =?us-ascii?Q?WAC/Sfi8xAtL2AgTOU5cSRTnoWtrwwBXsYu37eA9+XNF2707uuHxvOJwzNJp?=
 =?us-ascii?Q?imWXP8hvpNjhT61rTA7Pl3la2f/e5RAzwevOOPURlGbP4jb6aatVRQsdNVMp?=
 =?us-ascii?Q?aP06FDPq8eEE1mbuGeLpOdXUdgy0DOWJav3QIiTK6IR5SeqOeVGhsH8uBvTe?=
 =?us-ascii?Q?DiYZbip68y9f95QYprios7jL0wQdPE5AMyrNS2cvvR0TUTtMFs2LLPLcpp1z?=
 =?us-ascii?Q?zSXUbNJHnCIQL8Je06Fp9soRYT1Tjybaj4lexocRCUjRRlTkW+5zcEdNCLqW?=
 =?us-ascii?Q?hS8+UzyS/IH33PDXZqh7RUhZHMmM+Op8eFyR0OpCJarcwKVkJ3p8bNZ4tk79?=
 =?us-ascii?Q?Vm6JHJWFlxy9j8QLyLCgnpvu/GfY8q4KdDKWY9mhS+Ch1vsHJPkmeEbxMPum?=
 =?us-ascii?Q?ibQwW0z2ZD7rK6/JkhxPI9pkQ4KQJHYkaaw8MKEr7Ni+5UMHPuWpnx+C/HNe?=
 =?us-ascii?Q?mBzNe+2/eeu10Ch7NMSsHvk0RsOS7SJL/DbEwjiGh8n6TaMXAjY8ek+h9neq?=
 =?us-ascii?Q?afYQxPAr+VdXhog6jhTsrP7lMvlDcKE/ZdPhKGo354jlJi2XowtDaAQz3wYi?=
 =?us-ascii?Q?7aHNyIgMaJWDPu6cqS59zaJBo02MA05qKDOfGe4djyzaHlifnyicXMo1HxKQ?=
 =?us-ascii?Q?wwAEKfdl2E+I0yJ0oE8gZGdLYzp36LbuknnyJcSQczPwUQ5dvYeSfEJo+rkR?=
 =?us-ascii?Q?IbsW+evYTLEY3lCk11V6V7OiNu03AY+VWYOH0JdsUq5AM5CL3R4jPnjQtPEb?=
 =?us-ascii?Q?fctg6ye+FvnDC1Nve9JTKCxbjnJQpUibqadm450ZKRq2qYyNrgGUHHHlW7MK?=
 =?us-ascii?Q?OQdlPbT3EAMq/Hn0TjlQXP8D0cnPlGCHFxNrKunocVsVAy1ZZgivSgMc1DVx?=
 =?us-ascii?Q?jUX66Z+jzq2yVcXvvJgmb3Is/78iOTyl89aO8S2e9BW/nzLkmhtnmN5oxehX?=
 =?us-ascii?Q?pdZVzZVu3BqjCje0q5/Ailc+o1Pm+4zgLlChv1pAyMi105l5egs702AVo6Uh?=
 =?us-ascii?Q?GonJJ4yMBHeKOWL1WBm/jAVTeA7HEBDRWbDTTlrdH5vTabRhscELHA7Sar0q?=
 =?us-ascii?Q?zRuqTlWWtOHRJnUNmFx9M8f//JSg/XVsmqcBXU5nzbSkk6kf/iKsoj5mPpg2?=
 =?us-ascii?Q?CmAc0g0JD+p13PEG/zIel3ZqUd7BEdPcmW573C+DICZ4eQUmCtLvn3NAidHI?=
 =?us-ascii?Q?gLkzQzis2b70NwPLYG+TyELA5f+cfzqLaj4UvwH9Cv7XHuT/WC/VAf1KrSeY?=
 =?us-ascii?Q?jr1B7xXV0suSQsyoMhLZ812v4icCeXGqIAysp6kKflFdBtwKPJXamJed5hXa?=
 =?us-ascii?Q?YqZg5ECMEifoTvPgjxNgr/yr5yV/68ZNJJK1HhJy+lOt0BVOVb2ENooF+qZZ?=
 =?us-ascii?Q?8noifP4s+GPDvJt95ondVB6SjWB+I+CjELYt9nIJ6FE63QCL5odXVDVNmN1a?=
 =?us-ascii?Q?Ghbd5tJAP6WvNsZCCE2aDhswMwKMiX3EIjjNMM0yfoMRLxQNxXfnJhMOC+Ox?=
 =?us-ascii?Q?dxXFiOmdyA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f9fc7ae-f76e-4974-3942-08df5472dece
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:00:45.1930
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r6byI0YlrNrKDnzEN3RpbO0CI/1jKG0dxJqb+c2/H2tHicmukrlFyKRTbkX77wOmqHweRVu+sGrFaX1fi2vEgw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB11816
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_070051_677293_34ED8917 
X-CRM114-Status: GOOD (  10.57  )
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

Instead of adding fsl,max-link-speed to each DT node, this adds a
max_link_speed default to struct imx_pcie_drvdata and sets it to 3 for
the i.MX95 RC and EP variants. i.MX94 and i.MX943 use the
"fsl,imx95-pcie(-ep)" fallback compatible, so all affected EP nodes
get Gen3 without DT changes. fsl,max-link-speed can still override the
default.

Changes in v3:
- Drop the DTS patches, the driver default covers all affected EP
  nodes (Daniel)
- Link to v2: https://lore.kernel.org/all/20261207094559.2858121-1-stefan.ghetu@nxp.com/

Changes in v2:
- Set the default max link speed in imx_pcie_drvdata instead of adding
  fsl,max-link-speed to each EP node (Frank)
- Add patch 1/4 (PCI: imx6) with the driver default
- Patches 2/4 to 4/4 (DTS) unchanged from v1

Stefan Ghetu (1):
  PCI: imx6: Add default max link speed to i.MX95 driver data

 drivers/pci/controller/dwc/pci-imx6.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.53.0


