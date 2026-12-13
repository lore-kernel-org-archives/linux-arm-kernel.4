Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A834606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 17:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C/w96f7D;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XqF5/r53
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9Qy3FJhx4hIEgd0qkNbNagU5wK5yvTUM7XnxdJiPrF8=; b=C/w96f7DmLL1OYAZKQn32yuXUE
	0LdyEUrGgPQWTIjqAJWjW7DCoH/J7ZAXMrYBjOURDJdJ5j6XnIGsEv5bG2bV7W30xkM0OVrTyyImx
	Qn7ZnEI00/nG8MLjAGKdkYtiiU4Vy1gX0Y5Rzv0UiW82q7FqwE6OF6EiFx046Wo8MwRcWlpXtrZ/D
	145VtC6p4X9VdHXca5VNCyujFmmd6qhrtHHJcAtBpHhXP1j7rGeEpJ1UKe/TX87XXsUCXwtsBL/uv
	aNidSiSaFVseRcFbSIw4soJ+hhw6pJ0vzE8cz08vv2X9zljZyxv4DTWEmMNJNT5OtODzcrUDjKvhu
	OKKcI+sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnlP-00000005UEj-0rGH;
	Sun, 13 Dec 2026 17:53:35 +0000
Received: from mail-eastus2azlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c110::1] helo=BN1PR04CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnlN-00000005UDn-01v6
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 17:53:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VrTYxCUE/d+ijmrmoZbJ3UhjcR/eZSj3hnEdX4iNsg6/gCHw6Vxfm9M3ir/W2UZb1/r+5Jlkf7lwvuOlxjzps8tUPn3gtGvhn8Qau1EXcBLrI+NbaWQ82D7zAZqIsd0DNyHCyME6tAyKSWqmnpXhHKIwiB0ReL/bdzb19s2QPTzMDtvu/Ky/7B8xwFRXIGbwj8OZ/NQVwiKrDYF5CzTs3+036LDOI7CdTR6QJYlIPdUIi1JFA1ZPqmDEPmn1H9ZI2OJI47E31q8uY0Qnrh/NUwcYcLkt+def3GpwtDCAZVCIKEJPh1RXWPKxjfAnKhuvehkJCNYOA1q3LQ/+zbMAMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9Qy3FJhx4hIEgd0qkNbNagU5wK5yvTUM7XnxdJiPrF8=;
 b=PQ+x6hzvK/v94z5R0dfS3RWx7KJwafN6rl8pQeDpNtTzs8ybz64g7JtX3lsh/b5WVqt8/8RbTuzu0HtxGAGC3Mzf6kwIkqcV78tjhevMjwyFR6azH0GSlHkO52UjzOD7ebv85MgeDj5cYC5b1OAk95cGCg3xIVPZl7WPGgTLEc4Z7w908NnEsLH21rA8RsZOw4DPNg5ehocASHEUsvLCj9P/Um6sNRNIn8ougKm0yG65aBCW+5d+Bn5Ar+XsQknUSLJskIWiPMx2EstKk8rRUqR3Uz+HdLlvTbhLiT9baRnZ7qaB5WeDnrLEOPQCd5La53vvwPojfExtIx035JQu9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=codeconstruct.com.au
 smtp.mailfrom=nvidia.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nvidia.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9Qy3FJhx4hIEgd0qkNbNagU5wK5yvTUM7XnxdJiPrF8=;
 b=XqF5/r53BlMGiPZEtGiNjSGXQ/zXfgcroAfxDJ/q+zNvjuFSdQhY+YCX+4E6zkpMBcO4vMvQ5T90TBg2DB5CyB/zSejO+3pnbi6rZAlrZ6kjOwtlXXbPsOml+ko6KKiZgpCj9bpMZFuqEDakIAZxiK4NT6EXcrpm9l2L8L8pCnYB4xp0ULCaJQEiMYCfgBxOT3Nhp8oEbM14pmgsmTOs025DRQo4ZAeZe+3Q7gTHiLW0MnbvqEmx/lJQ62SnFaxH7Ot/ddMjGTp0AHs1G/WkE/Y5SqmJJvQof5xSWkNg7HeYZa9MzuF1qILkN66sFM63cyZEXazaS5L4c2hPWQ4SpQ==
Received: from BLAPR03CA0020.namprd03.prod.outlook.com (2603:10b6:208:32b::25)
 by DS7PR12MB6311.namprd12.prod.outlook.com (2603:10b6:8:94::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 13 Dec
 2026 17:53:20 +0000
Received: from BN2PEPF0000A892.namprd04.prod.outlook.com
 (2603:10b6:208:32b:cafe::28) by BLAPR03CA0020.outlook.office365.com
 (2603:10b6:208:32b::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 17:53:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN2PEPF0000A892.mail.protection.outlook.com (10.167.248.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 17:53:19 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 09:53:07 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 09:53:05 -0800
From: Jacky Huang <jackyhuang@nvidia.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>, Joel Stanley
	<joel@jms.id.au>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andrew Lunn
	<andrew@lunn.ch>
CC: Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>,
	<devicetree@vger.kernel.org>, <linux-aspeed@lists.ozlabs.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<openbmc@lists.ozlabs.org>, <jackyhuang@nvidia.com>
Subject: [PATCH v6 0/2] ARM: dts: aspeed: Add NVIDIA VR-NVL BMC support
Date: Mon, 14 Dec 2026 02:52:22 +0900
Message-ID: <20261213175224.479259-1-jackyhuang@nvidia.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A892:EE_|DS7PR12MB6311:EE_
X-MS-Office365-Filtering-Correlation-Id: 544cbad4-02eb-4081-e7fe-08df5941f934
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|1800799024|23010399003|56012099006|11063799006|13003099007|18002099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|261022105027099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: P/un9+1/E3zDyXRf+MCiLW31vYbWGVVfgZPWKeu8MGdYDBYayXE4tTXQOnmYjNSMbTk5lHWrXXnVssxjhDBcDzKDtOKlt+E3Xoq17ZLRziYpFCjAuWEvCvauAIp6jItsyPyF28wrcvvxSD/3lx20o5jOCe94IKimTTi8dvOqNZrWmcYsHOB/nokK6Kg5g9c4wtmlC2q0jKfC2fwFVwR9pUlwZ/8tjWjIRoa3kif5AVqKnLpJ7EGLK3RMxy6HeWsvjvm+hcrRmaY9F2OM2syJtxqxCai/oTjNR/RWY/kE0yjf5X5BxhrHS+KR++hrLaLUQ/GUMjIQkAXQXxVGsCTb/x6SJHBLgdp2fkTCFfKfjdpsQM8B4D2AXJb59AinUA1LqCBoNUNvUXGhyW2k5u15cTxndqvwtf5AkhzwGQaM9M6XuaZPQlb9MWtILbH/+knHrVpR+Q/IKOksP/qKr2DlpQwQDJjdLOKlhpQpqnpQqCpYjkVk1QQkwFKEZuDJ/HSK84ZpduVZvx1Jmc/TlaH1KnNizJFR0331FW3F1IpE4njkQIzPWcXPLhkd2HPJX06Y5rkWuxLs8FjAldZOqLRGhS42o/G/uFQCf22RC7cD+yhmuqwxCDEaQAstX3kmuBDd/yvqI4xoGpZqJudtvQ34g3rnK43HfGsGfGwaDBRlQbyFBDH4e6BMN9vIlAXr7RgvF+o0Srnh1wC8nEhba3qAVA==
X-Forefront-Antispam-Report: CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(1800799024)(23010399003)(56012099006)(11063799006)(13003099007)(18002099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261022075727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uK1K/1Kkt1D1QT4Z4UsxP4D/cWWxqcsmOQ3IaxCWroVlMPMTCMGtC6CP2hAbutn4RSObRjuCT5GNrKCAlixNvV9WUihe9XSeLvWkxNKEBRRUMbRaqbRFtBBrqdTTvuf4WpaFAYdtlfPIvr1dIEAFybvUjpmBmc90H1yhmNpdkMjCmuurXQ+XtHjZLkNKOihJXZ33kc2O0i41BKyqGCO1EWIrR0Pw/C8+E8W5kLRXxcF0dOQge+L5cgtCdUi7Ai3k3WYJc51/XApuk0eoddiIa9pWgcPjLGLmGAz2i9JSh4V/0k8Lm0kO/GheWEwuEUZ+UrOwJIOuw854AeLFN5+3BeW76v/EsdRFpycP4teHDKpWxWebnHL0fU1DhkXsNinb3iXzN7QRMqDNB+erYLkux5tR2ePw7CLf4QLz6uoT6/ZksYt1b5Z+jDV3TjwFz2Ep
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 17:53:19.6971
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 544cbad4-02eb-4081-e7fe-08df5941f934
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A892.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6311
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_095333_063365_F5283C31 
X-CRM114-Status: GOOD (  11.32  )
X-Spam-Score: -3.4 (---)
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

NVIDIA Vera Rubin NVL72 is a rack-scale platform for AI training and
inference. Its compute trays combine Vera CPUs and Rubin GPUs within
a rack-wide NVLink fabric. This series adds the board compatible and
device tree for the ASPEED AST2600 BMC that manages each compute tray.

Changes in v6:
- Replace deprecated LED labels with function properties.
- Drop the unused 16 MiB framebuffer CMA pool.
- Remove the redundant status property from flash@0.

Changes in v5:
- Use the standard OpenBMC 64 MiB flash layout.
- Add USB compatible strings, I2C buses and SMA GPIO expanders.
- Add the NCT3018Y RTC.
- Update GPIO line names and array length.

Changes in v4:
- Update property and node ordering, spacing and line wrapping.

Changes in v3:
- Reword the &mac0 comment per Andrew Lunn's feedback.

Changes in v2:
- Correct the compatible of the PDB I/O expander at 0x75 from
  nxp,pca9555 to nxp,pca9539 to match the actual part.
- Pick up Acked-by from Krzysztof Kozlowski on the binding.
- Pick up Reviewed-by from Andrew Lunn on the &mac0 and &mdio0 nodes.

v5: https://lore.kernel.org/all/20261213160505.441064-1-jackyhuang@nvidia.com/
v4: https://lore.kernel.org/all/20260728085640.1001890-1-jackyhuang@nvidia.com/
v3: https://lore.kernel.org/all/20260710054849.3178747-1-jackyhuang@nvidia.com/
v2: https://lore.kernel.org/all/20260706101526.2556226-1-jackyhuang@nvidia.com/
v1: https://lore.kernel.org/all/20260702165524.2168091-1-jackyhuang@nvidia.com/

Jacky Huang (2):
  dt-bindings: arm: aspeed: Add NVIDIA VR-NVL BMC
  ARM: dts: aspeed: Add NVIDIA VR-NVL BMC

 .../bindings/arm/aspeed/aspeed.yaml           |    1 +
 arch/arm/boot/dts/aspeed/Makefile             |    1 +
 .../aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts   | 1647 +++++++++++++++++
 3 files changed, 1649 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-nvl-bmc.dts


base-commit: 5b5aef54019395591f2dd98b2fd60c947b8840b1
-- 
2.43.0


