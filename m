Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E43606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kd9GCVv6;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hGHJfLd5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eY8t3osm0Nmz2yO/ex8FjO7AiqKPyJbbLNu/ldL/Ydw=; b=kd9GCVv6oc5irmLmdHhbz/z9SB
	665wQl3aS4T3EPEEvCRDZHECnGBBMgWc64MZ/45/ylAJ4E3/hrcjKK3B6UekcUnhdVQHUkMOLnUNO
	SUvMGgObdBX26VzeQ/cp2wMczS/BikBIo4sLBkwSpaBAJd54KqfTE8qcmz74qcD8rhfW3hv/guTFA
	+C7nsYJoQBevrKB7icX8JTVXPCJfccp5fsSknFmKusb5cwc6pKgkQC9gcfiFkgLLjUo+IOmhs9661
	IZ1DqTsRbuzfXztdR6sf8eTVWdo6TVP2FBRVHXB0+L9zJXrWHqc/aOyIBjBoOSNKBt7FE9tLbaAJP
	w3TWhwCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfFV-0000000FXse-47tp;
	Thu, 10 Dec 2026 14:35:58 +0000
Received: from mail-eastusazlp170120007.outbound.protection.outlook.com ([2a01:111:f403:c101::7] helo=BL0PR03CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfFT-0000000FXry-1m1B
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:35:56 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=teeT06anUAEy/U62449Q06MLenI2JJuwZgTCQ7+uO7C0uVL4rfMpqKYF5PHE/lpsAKQuAZFr7sd1W9tQT0cN/7Tk6dTxPZbOLGiWmtIm1cz4MfffDQWZVVL1EtIV2xa2RDvFAd+FyE+HDmMBFOdVkfHt5lnIc8xspREQ7XyqhzN3Yyow0olvvPqVIEEtYCwivHTVqUoP0pFrWEVEBotNC+hAU+Xmbtj/dsLQzM6LyMDWc5cr9KkLa1QsypwIr8Fnm5rRB5KvHQtCDGSCd7ESiWPUQR37jQ4+f2TxIZY2pv4TODqD/RB+xC7SroKZ4ygp4EEoWbqL1GFqltgCqw5ASg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eY8t3osm0Nmz2yO/ex8FjO7AiqKPyJbbLNu/ldL/Ydw=;
 b=C+AeR6XnFKGnkTWgKKex51DjUOmPOdEh+HHTRFBmIFfXT3iRqgIDkxEZgvQKOjtETTrUYfmXRSUkU2DgVIEDRWj5mn6jioUI+pjjAkY5O4NDyPxJY2FIwUSoJY1KDH1OuBg1N+qKm58RdRjNSZGheioHAz531abbt6IbQgt6ngbXraSesSpuHTHgFD+qPDdllmfsZHvM6tFRZIY3CcanaBY7E6Xnl5l/vu4KNi1RiFVNnntOxpoxj1cAOZEOuR5/Q/6u8+cClBfi86P64KcwwhkYC1zFQwbnRi6cDrTlnKGsE8wrNaDY78/6z88VAGmTSdZYaBK9Q2KBPAZhQaBo2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eY8t3osm0Nmz2yO/ex8FjO7AiqKPyJbbLNu/ldL/Ydw=;
 b=hGHJfLd51riFilxgSkm+SDwV3Wwn+GgdL/jv8Ftj1mFLx7tgctziAy2yn4l1KvS5LgxcjZNI9G2J5Gs8iXMlqDm3Jm0qfoqkBt/XXrvyXZL/LJ37DeD8Ufs7tpCXYZcw38JgYKwxKCPziO7PMETN6t6FV6H50JQaAgwRRCZgnEM=
Received: from MW4PR04CA0329.namprd04.prod.outlook.com (2603:10b6:303:82::34)
 by DS0PR12MB7876.namprd12.prod.outlook.com (2603:10b6:8:148::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:35:38 +0000
Received: from BY1PEPF0002695A.namprd05.prod.outlook.com
 (2603:10b6:303:82:cafe::33) by MW4PR04CA0329.outlook.office365.com
 (2603:10b6:303:82::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 14:35:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BY1PEPF0002695A.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 14:35:38 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 08:35:28 -0600
Received: from localhost (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 08:35:28 -0600
From: Michal Simek <michal.simek@amd.com>
To: <linux-kernel@vger.kernel.org>, <monstr@monstr.eu>,
	<michal.simek@amd.com>, <git@amd.com>
CC: Conor Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, "Rob
 Herring" <robh@kernel.org>, Shyam Pandey <radhey.shyam.pandey@amd.com>, "open
 list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
	<devicetree@vger.kernel.org>, "moderated list:ARM/ZYNQ ARCHITECTURE"
	<linux-arm-kernel@lists.infradead.org>, "open list:USB SUBSYSTEM"
	<linux-usb@vger.kernel.org>
Subject: [PATCH v2 0/3] arm64: zynqmp: dts: Update USB hub description
Date: Thu, 10 Dec 2026 15:35:02 +0100
Message-ID: <cover.1796913299.git.michal.simek@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1000; i=michal.simek@amd.com; h=from:subject:message-id; bh=Mbd2jIv0ggMvQ8fz05UICOb8aC99MXIvSKFfTskBoWA=; b=owGbwMvMwCG2mv3fB7+vgl8ZT6slMWRL7Zin+XXehfjUuEW1VmscRTW/Tur+/UrPu8uSzentX tG3AUZPOkpZGMQ4GGTFFFmmM+k4rPl2banY8sh8mDmsTCBDGLg4BWAi318yMqzr3ZXol2Gze5Kb 4KYX4nGPLENfS+z+n3PjGMv2wgubJqQxMuxvPRHOGfEo7mdLMKegXML6R2UrVA+fYAxe4GgudOD dP3YA
X-Developer-Key: i=michal.simek@amd.com; a=openpgp; fpr=67350C9BF5CCEE9B5364356A377C7F21FE3D1F91
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695A:EE_|DS0PR12MB7876:EE_
X-MS-Office365-Filtering-Correlation-Id: 864a19ec-d050-4e76-35dc-08df56cadc19
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|10067099003|261102123227099003|56012099006|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261009223027099003|261021121427099003|11063799006;
X-Microsoft-Antispam-Message-Info: An2d5vY63Zuf0TZxojWa7YHiPlht4LlzYpk5/FJyjJqqNUoir3abCRj/6wrIBAPAQZFIMWItDolP0Ba9BRRkLXjXeirrWgK2igbMP6PDnatad0ASFTN3mJzxwUlCf7j0aV9qA142doQArwLS05j6cM5qzKzRngC1Nrq9DO+wLj1Nxm2hdfkZqOsdkqWqb7slIz7tiYUxwQ8kdAt04W+gt+ahuwMHnoB6yV1Nf4OF2HnyoJiMF1o8f/BN9sVuSfvtVR+SRlstf2HxheWDhbhP1q4m58xwJFckag12Mnwh4jSMZ6ZeH9zJCrRqx0IfbSmPK5awg1QDuzcC0a6Pmn9InhTEKYwQG2Ro+BJVU2p7yVhHDgyu0Yfe+sgrZ6JfvB7zF+9Wubsa+wZv06429YHp1BP004j8cqvr5NlztRX4X+UXbJDUVoVVCFA7OsitrdVoQqHNR2zie2AoDqXRWOQXtRhz0oILjLHaoE5TZzgBsyykx3Hr9BVqrQQpSflSDZ0xFCnilBLpnxO2XS8NnDC4+Aaic6TJH7a/XrLTVR7UdJaDPsGyAA2oUCaEKO11TYs71rnNySL5rIwOqbZR2v3hwlNbNiowD1LjKoniQLFA0Du+ZiwHxDPrxChYyCfjY5IuuX6U2p64+dHeBVgjwxIzI780GtD/x7vEjvccNBchkpqbl8E5omxupsNFc81lJ54v8YnmChjBHbLnzFemH+41vw==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(261102123227099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261009223027099003)(261021121427099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ZJU9kumknLsbAbmdQB7ApCYztNaA7zCa0ieps5/WoUGperAxF9t7ZTbNvoB7tPP8aOLAgOYaHlejUGml7FmPSrPGPCuVWUCPJXDlDYgF3lovHwoAlORqIvIu4f/jChvDYyn414tvk/jCUnUXxblwsc9CpHn0/jPAjRVIT78qwTG9VrSR96mIvxELeFRvOcw5ZjPm49ZLI6qyJRPrkvw2kF/IAGbTWHIw486twvsp7fXKQbaUyTpItIMiyUKlW1aBlu9CtmORxqWQqbp77U6EWte70D3x1xBxIQJDuahGCKrQeRpAl8z5fFqGegRdZkRLWjnUVrNSH885jAvf/uliZzl9tuaEF9fJqkrvj7TlmhLARzCvRjV50Smua/3G/lesWwqM9OC6iRfpgnfLIFFFujbktPXCGS7my6jQKhp0gfohFZwdwn4j5JXoel8PjMRk
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:35:38.4907
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 864a19ec-d050-4e76-35dc-08df56cadc19
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0002695A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7876
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_063555_461374_9A3262BC 
X-CRM114-Status: UNSURE (   7.61  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.9 (--)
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

Hi,

this series update USB hub description available on Kria SOMs but using
gpio-delay driver as reset provider with also defining power regulators.

Thanks,
Michal

Changes in v2:
- Just define post-init-providers without post-init-providers.yaml
  reference

Michal Simek (2):
  dt-bindings: usb: microchip,usb5744: Allow post-init-providers
  arm64: zynqmp: dts: Wire gpio-delay driver for USB hub reset

Shaikh Mohammed Suhan (1):
  arm64: zynqmp: dts: Add USB hub supply regulators to SOMs

 .../bindings/usb/microchip,usb5744.yaml       |  3 ++
 .../boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso | 34 +++++++++++++--
 .../boot/dts/xilinx/zynqmp-sck-kr-g-revA.dtso | 43 ++++++++++++++++---
 .../boot/dts/xilinx/zynqmp-sck-kr-g-revB.dtso | 41 ++++++++++++++++--
 .../boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso | 34 +++++++++++++--
 .../boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso | 34 +++++++++++++--
 6 files changed, 171 insertions(+), 18 deletions(-)

---

-- 
2.43.0


