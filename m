Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E100606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YPTwvbrY;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T4F7Adtn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JBCom0Jgas+wEbvfE7VISxgOyEUo8seh3rXb0S2JpIU=; b=YPTwvbrYH5EV7OoM7pNqmWFu8Z
	zkBo7MTz/tcPb4wyBtdy5gqVPnanpn+T9bGeqM765DWwDsjJpHnBrYDQW8WiLDyPRIvj6taoRrlvt
	XCcRBAjVT0QqLSkowmjvlirayWvF4UijQjOmLG7udLQhx3jI0fHRuasHDSdL5nDxnHSxHvZ1RMky8
	t8GziIVl+62LNT5Y3soPkz/CGOIKUcrIrIyefYm6NGW2WhInl9l11O4lEqzp4geBw6fW0jkyRE9yh
	IpWcKaOasqwXdpzZ78g9ZG4iG2StUEjd6fTU3kg6DUM3XmFMQqu8Kfr36IesbSU3lTsTZZ8NvEyrB
	kO16F/bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKot-00000007Jge-2EZS;
	Tue, 01 Dec 2026 10:10:43 +0000
Received: from mail-westcentralusazlp170100005.outbound.protection.outlook.com ([2a01:111:f403:c112::5] helo=CY7PR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKor-00000007JgF-0r03
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:10:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y+HZZu4SW33lmD6ON1a2JW14Wgqb8VPsJGH1SnJm9qzqRNwFdLeC7YRhhZGi4/PKa3AfnCGUvgIFOY73XtZFYPRLQK4L703/s8+pH7JfLlsd7aQXQ62F//bk88hQpdPm92riYHr8MHIh/kA6Fbb0Z1w13WIZOZEvaDLuTVz8L7Ft09S8Ov5pOQ9raCBdkNGjnCHsBwnDC8XFpiFmhMr51IcWpWyQs+q+qojZ79HJRRgIWe4lKgk92z2eTZatgmxu3/O/l+eW5lNy7luES3NFqjMxuiF9Yh7MuzLKYnI+YGv+Io96/FaiPhGWLV78YreJm15oD/d79WcDstOHznbyPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JBCom0Jgas+wEbvfE7VISxgOyEUo8seh3rXb0S2JpIU=;
 b=SxdhLjocWUDmoXZidlVy0Tzf25d5h92W71W/pU3K3p/EoApz1DcWNyIrJDiM2JBSWZL75KAIO1QjSjQQn7vAXXNXTVpdZy3Ud3BVC3YDKJsHzQ9foo/wgQ5JdP++qlo5lpS325f9aG5+3lE+UX3ExNTGKQd5aglaXBxfZqfhCRXdcACVRJWLXmKHG4B6Y6mlfZ8NJRwhcax0M9/DZ0giupcHZJllLFYMHkL4XFKT8D3EUwfQnu5q0GfF2y+0XGJ4W8wG2dwg9xe7F2bSqoNPqx81/bPaNXjUjPd9p7Kvk2S9hnO46PEvlWn6yMg2Oh/8IJ/2w1x/EveczlSXsIw2HA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JBCom0Jgas+wEbvfE7VISxgOyEUo8seh3rXb0S2JpIU=;
 b=T4F7AdtnQjMZGoX52oOiO+t+uRRROPjMXmXHH13I1swqiixn9MxuXyqkkxaE2WQzw7bw84P7OlveX5kA+KYTCcoJ5IBTXLTA5Kg/Mfqhid9zeLw1eEJXsrhHzUekxDq9BOa06Nfkdltf679367Ql2ayZubimE2pTY6LSCoDs2MA=
Received: from DS7PR05CA0078.namprd05.prod.outlook.com (2603:10b6:8:57::24) by
 BN5PR12MB9486.namprd12.prod.outlook.com (2603:10b6:408:2ac::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 10:10:35 +0000
Received: from CY8PEPF00000050.namprd05.prod.outlook.com
 (2603:10b6:8:57:cafe::29) by DS7PR05CA0078.outlook.office365.com
 (2603:10b6:8:57::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 10:10:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY8PEPF00000050.mail.protection.outlook.com (10.167.247.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 10:10:35 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 04:10:33 -0600
Received: from xhdradheys41.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 04:10:30 -0600
From: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
To: <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<michal.simek@amd.com>, <arnd@arndb.de>, <gregkh@linuxfoundation.org>,
	<Aravind.Thokala@amd.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>
Subject: [PATCH 0/2] char: xilinx_hwicap: remove the driver
Date: Tue, 1 Dec 2026 15:40:00 +0530
Message-ID: <20261201101002.336643-1-radhey.shyam.pandey@amd.com>
X-Mailer: git-send-email 2.44.4
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF00000050:EE_|BN5PR12MB9486:EE_
X-MS-Office365-Filtering-Correlation-Id: c9a363de-e194-411c-709d-08df4f935760
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|30052699003|82310400026|36860700016|1800799024|376014|11063799006|6133799003|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: TEd2vEulAwcZXG7lcrW0bgeeVzWfOPkMrojteu9gddn3pKIyRpiDLb9GbA1SdO8FdGuL+srVdbttVx4OATkbjt80p+NTWFnf1YvK6PLDEsEiHb2gNq1MfFCh2rPzJ9+8GRC3o1XmUJ1gZcoey5UU5hh6nHkIk9YIyUHmlYJPAO8U7Ec4PXkLxG3cd1hBRnpapQRM/J8JdBftS4ViMzYl7o1BjGCE/SQVlJKDquLzc2yeIlIw9nZHGQ4/9A6xKGOYSjBI+lau+yin7kcYM+f95kM+r14A28ELLOAwzxc4ZrZ/D04R+Xx9dl5PG+pfdvI7ZepScjGuAxjqTTlWAwDJMK5+E73iIcpHzAWuuhD0iXTgHQbN6qFzrFN41FrDdCcW6MYq7eEBNN9BQtpCBjvcA7Oi9IIrvEulAilZGIXTDfwrJh5X8yoVKbEZPppF1UNpPMfFzeB2Ll2GpURGlnhqh1BCAlXMmIRshto4K0l32Sm0rMrxk1hats4/AIbhKJ9H0rURoTP/DHDIvzF6NGnTtq/V7THr5VObBne+M7wHrnPbw0n2qmZCQ7RzQufXB1I1dtSj/mwpZfVkxNQeOfl+18hzfB2EgNwfpWzBsc8s4ty1QME1vjDzNTMjFKvyTaawy3CWRcJTSQkpK+ZUwEu8ZxJdjNLX+rl+H9pWE2dD0ZH3W0ArCEyNMf48wzJM1mr+AksJeX4VyrgmEYIwU+z7rQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(30052699003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WcWpVSdCHUEZtKwlSNn1XZ/JekQMCBUt9nodTke1WGHX4oLDgv88mLv7XAytFJ0Xt3y1c6g+SpJP3/eGENgvWrM3xMzPBfWLMzVRnJ+Y8AjAc4nrHnC8aSQSC/qKJRCzBq3IfbfHZ2QpnmcH5vRgHPFoV8qjsXA5ycudJy1O3YoSRCL1VB2EP8t20SJln0wmXkAwUj9gD/OlkL4XSJ3ggwojRtFHCUTdVE38BdrdUOETMXumyFRfYgAXexN/SBJ5R2e2qcsWKsInpgIoD3BLV8Xt9fnb3QLZK/hqzmoLvyaObKITk/4ZH5YW0Y136BAH2gg2o68GPgeWENpnpNW9tNgRI8myTLEVOKmdJJVvM/N7scgkBQ2d9wFCdxtwvAlpteknSbrL3SlKJ+XQsh4GEDs4EnQVgKCzWVohIocBtZvd0t6/I+PwK2i3BhWwMGOl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:10:35.3685
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c9a363de-e194-411c-709d-08df4f935760
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF00000050.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN5PR12MB9486
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_021041_244733_ED00C65A 
X-CRM114-Status: UNSURE (   9.60  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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

The Xilinx HWICAP driver drives the opb_hwicap and xps_hwicap soft IP
cores, which give access to the Internal Configuration Access Port of
Virtex-II Pro, Virtex-4 and Virtex-5 FPGAs. Both cores require Xilinx
Platform Studio and the ISE Design Suite, discontinued years ago, and
the modern Vivado and Vitis toolchains support neither the OPB nor the
PLB bus these cores sit on, so no new design can instantiate them.

No in-tree device tree carries the "xlnx,opb-hwicap-1.00.b" or
"xlnx,xps-hwicap-1.00.a" compatible strings, and the driver depends on
MICROBLAZE.

Patch 1 removes the driver. Patch 2 removes the matching description
from the legacy xilinx.txt binding; with the framebuffer and USB host
controller descriptions already gone, hwicap was the last entry left
in that file, so the file is removed along with it.

The CONFIG_XILINX_HWICAP=y removal from the MicroBlaze mmu_defconfig will
be handled as a separate patch through Michal's tree.

Radhey Shyam Pandey (2):
  char: xilinx_hwicap: remove the driver
  dt-bindings: xilinx: Remove description for hwicap IP

 Documentation/devicetree/bindings/xilinx.txt |  18 -
 drivers/char/Kconfig                         |  10 -
 drivers/char/Makefile                        |   1 -
 drivers/char/xilinx_hwicap/Makefile          |   8 -
 drivers/char/xilinx_hwicap/buffer_icap.c     | 361 ---------
 drivers/char/xilinx_hwicap/buffer_icap.h     |  54 --
 drivers/char/xilinx_hwicap/fifo_icap.c       | 404 ----------
 drivers/char/xilinx_hwicap/fifo_icap.h       |  59 --
 drivers/char/xilinx_hwicap/xilinx_hwicap.c   | 796 -------------------
 drivers/char/xilinx_hwicap/xilinx_hwicap.h   | 224 ------
 10 files changed, 1935 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/xilinx.txt
 delete mode 100644 drivers/char/xilinx_hwicap/Makefile
 delete mode 100644 drivers/char/xilinx_hwicap/buffer_icap.c
 delete mode 100644 drivers/char/xilinx_hwicap/buffer_icap.h
 delete mode 100644 drivers/char/xilinx_hwicap/fifo_icap.c
 delete mode 100644 drivers/char/xilinx_hwicap/fifo_icap.h
 delete mode 100644 drivers/char/xilinx_hwicap/xilinx_hwicap.c
 delete mode 100644 drivers/char/xilinx_hwicap/xilinx_hwicap.h


base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
--
2.44.4


