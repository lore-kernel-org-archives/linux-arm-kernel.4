Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C60E606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 01:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gYM9+HPj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uZbg+HafXKfZ6Nx4NiC9AWmU7/CLW+GDS1T89LzQ1Uo=; b=gYM9+HPj9rH4VYg6yyk8Hzo6+J
	iUORbspJT0sK15jEBR4uKNTPx4cn7mril+A0zStNnBulpNCQ739MbN507grw+S1T9hW2cDYhAmu1+
	TlxZsLKzrePwtZ+pRCgJRmdw0UStZ6G4298yEWhjgxFVdCL9MbsqJkA66PUZ8ME+K06ru1S0LuEOj
	XBGDAXPcNqPF2YhWNdp8az9n8pEPnaWLxreZDw3MbUEnD1649E9y/f9UowJVXVjfLxuglGU+S5qV7
	j1uY4nRDwZlrlhzLD88KPTkvbbzab0REVy+7+eiDpij9LTc+fxkDYaBSa2e7K4WcHMTOXq3CN7E9h
	kTuuO/gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqFc-00000002qPm-0h7O;
	Mon, 30 Nov 2026 01:32:16 +0000
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqFZ-00000002qOH-0kR8;
	Mon, 30 Nov 2026 01:32:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f/XVJI0J9FQJ622s1aFUVeLPF1PTFx0wGCvaynLKYNwUAcyXRxPygelQ+e4E8gy1SzPevK7/A5kFXF3HvjlI6YHEcdAW3XEUIR5ONp6N1Fee+ShAbjc6DcNFUW1G68vFPrm4J9xjS3UDmdRi/KZ3KG2/ilggsQHJ++C1kTLgwleHswN6R8JykpwBsw3z31GBn0F/UeHFQFJ5sLRTKNBOZNjK7rA06QUtqJ6leFVYxLWoBIzxv1seW5BLkiglg9Cb02eB5Aja+CGrHN5keDtE2ypQf+G6cj7hPisqDTFpsz8wsKCJxEOL+GD3k3ZddxNjTJLl0jbNkJggCYWT5TZijg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uZbg+HafXKfZ6Nx4NiC9AWmU7/CLW+GDS1T89LzQ1Uo=;
 b=kGUFIcF08XL2mZUf+ItsYLBu7ifyoIRdyU8DwEhGGMUpry4DX1TJq51djpf3KKIWv76/bT7o4wkt5rV6YyfSTZMEvz8VeRXF6BfScZH3aDjevmlKT4KtX2OdUb1BxkRMS4sEdCL7SrngmTw4ITaT+ExRy7gxuUdmKDROGmSjZgCBWZnrovcKHyB0a9xd79Trey1QIEryVCODySmmjaOsNsWdKKu5dOcGLCtD/1xJpEPVOXxVAKTObnAj4arorHMKuX8Do6ytFojgob6/5LOeES5yT/rt1K/ql+cPbBtMTzsiqVIhHuAce5LHwho0OENaIXbtMWom8A74LQGemHImYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=cixtech.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SG2PR06CA0236.apcprd06.prod.outlook.com (2603:1096:4:c8::18) by
 SE3PR06MB9137.apcprd06.prod.outlook.com (2603:1096:101:323::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Mon, 30 Nov
 2026 01:32:03 +0000
Received: from OSA0EPF000000CC.apcprd02.prod.outlook.com
 (2603:1096:4:c8:cafe::71) by SG2PR06CA0236.outlook.office365.com
 (2603:1096:4:c8::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 01:32:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 OSA0EPF000000CC.mail.protection.outlook.com (10.167.240.58) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 01:32:02 +0000
Received: from hongliang-System-Product-Name (unknown [172.20.64.180])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 3A0B8427EFC7;
	Mon, 30 Nov 2026 09:32:01 +0800 (CST)
From: Hongliang Yang <hongliang.yang@cixtech.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Gary Yang <Gary.Yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>
Cc: linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	Hongliang Yang <hongliang.yang@cixtech.com>
Subject: [PATCH v9 0/2] phy: Add CIX Sky1 USB3 PHY support
Date: Mon, 30 Nov 2026 09:31:58 +0800
Message-ID: <20261130013200.2967788-1-hongliang.yang@cixtech.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSA0EPF000000CC:EE_|SE3PR06MB9137:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 0072ce7e-d914-428d-c456-08df4e81bc3f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102130727099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|18002099003|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: gS7xyg5F6+wqjigzeqnqvmvG+I6BRGwijyIkW20a4r2UuQQ7hlcq4NMv9J7nQrJZ/X8WTLWcpUmE8X2r2rGoZRiVSr51ddD6HDZqAUcVpUdI9dpExdtBe0/Mex2its2z4PjjRxGiwahnfkKHLbLjZp0l5CygsPhW2wGwCP0pNXgU+Z2NyujikIsf3y9ODPynoWGWMIRWID38OWQvxOwJ/Yra79Vhbix0ZVpWKUf5GMhSwKgsl1IhS/gKf6S4EH4lMZqgGVGOUWSy4OnLHpumRHbXeB5lE900YAQXjIdfojHDOoEmA54GyKRLPkh1qCEv+YGBEWTXB5n+mVI1rsQ9ndnkO+1AhYtYogLOomQwnt7oJSD5F80F9MCdhvbfyMvKwjjg6094yECc24pvCNzbYad9RleWpADrhZcHK3WsScZagBCZ0fwLZfHLIpp21JTKKuLIzu/XFpBG4/i6FnLvdQfas8B5ReHQPAGPV/sxaTY0GKOuQCNuChDl/aP431dikdIxNrsoIksmejHgmnyhnvWZmRfkLwBojNHLQMqQxiWVfwnh5oDX4w3Xj/kJ/+gltm7rUwleV0Up1eNdMOgPwEagFrj9iLNv9nTP3TBcKVbsXY0JrIPWq/Ra7r8LOfdLvzvJKwViypYhYgNyB0qiTLLQfkFOB2hQTmKfzB/Y7lPRJQrHCXf9gXUwRAg3oEpiuFSOXkkOGfDFTcZSUdWvPw==
X-Forefront-Antispam-Report: CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102130727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: OwUNorAlDqkhBkiRiDX+zhdgAxr18xllnuvwuedn/2vQaeVJgQ5S7tL0uaDlC5l8EoyFWY+wnyL1qc8dAPG/nNaLv42H9wyJ1Kp/C6x7CfuVOd0YuzacKm4anc6qjf2ijC7yRYdpWaC2FqKzKtrJk7Ozd0pOXeJ5a9hjvZODul1JThArU7BzZ0bawU0+1tzgrmVdrug42FWt+asuMa9hsKaxiJ4+8oBTEEbzxkoS1tKQ/hdQNcNE6/vzHcVseR8Vfc3uvnhEflB1yCOhcNAN7WsI/L6e7YFQvKXi5CPsYdHQzgOdSX5XnQLncCu8cu80AhbHBmWh18L5qGkW+eLBe//vQnQ0EF7qnL2rh5rImnKAOjmpUAmhdh2g5M0+izABrodSL+3shwv2hoy1ZKDotS+AAMaxQS7GkAeM6sN8e6NUB+/4IUyx77+WAk89U6xK
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:32:02.3690
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0072ce7e-d914-428d-c456-08df4e81bc3f
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: OSA0EPF000000CC.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR06MB9137
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_173213_240008_A5F84446 
X-CRM114-Status: GOOD (  16.07  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the USB3 PHY integrated in the CIX Sky1
SoC: the device tree binding and the PHY driver. It is a PHY series
only; the arm64 device tree nodes belong to the SoC subsystem and will
be sent separately once the binding is accepted. The PHY and the
USBSSP controller series were split in v4 and are posted independently.

The PHY provides the SuperSpeed lanes for the two USB3 Type-A (USB4
and USB5) Cadence USBSSP controllers of the SoC. There is one PHY
block with two lanes: they share one register block, the same clocks
and resets, and one initialization sequence, so the binding describes
the block as a single provider with #phy-cells = <0> and both
controllers reference the same phandle. The PHY core reference counts
the phy_init() and phy_exit() calls accordingly.

v5 described one child node per lane. v6 collapsed them into the parent
node, but nothing in the binding or in the changelog said where the
second lane went. The second lane did not go anywhere: it is the second
lane of the same block and has no registers, clocks or resets of its
own. The binding description and the commit message now say that.

Tested on Radxa Orion O6 (Sky1) together with the USBSSP controller
series: the PHY probes and USB 3.x devices enumerate at SuperSpeed. The
series applies on top of v7.4-rc1.

Changes in v9:
- Address the driver review comments of Manivannan Sadhasivam: describe
  the PHY block in the file header instead of naming the internal IP,
  get and enable the clocks with the bulk API (the two clocks are
  always handled together) and check that both are present, add the
  missing blank lines before return statements, and use lower case for
  the remaining hexadecimal literal.

Changes in v8:
- Rely on the PHY core for serialization and reference counting of
  phy_init() and phy_exit() instead of a driver-local mutex and counter,
  and call the Sky1 init and exit functions directly from the PHY
  operations; the per-SoC callback structure and its duplicate error
  messages are gone.
- Drop the register macros that the initialization sequence does not
  use from the private header.

Changes in v7:
- Removed the arm64 dts from the series; it is a separate SoC patchset.
- Describe the two lanes as one PHY provider and say why, instead of
  dropping the per-lane child nodes without an explanation.
- Renamed the register header to phy-cix-usb3.h: it holds the register
  map of the USB3 PHY, and the usbdp name suggested a USB/DP combo PHY.
- Fixed the module description and the Kconfig help text.

Changes in v6:
- Dropped the per-port child nodes; the PHY node itself is the provider
  with #phy-cells = <0> and the driver exports a single PHY instance
  shared by both controllers.
- Selected REGMAP in the PHY Kconfig.
- Used dev_err_probe() for the reset, clock and regmap acquisition
  failures in the probe path.

Hongliang Yang (2):
  dt-bindings: phy: Add CIX Sky1 USB3 PHY
  phy: cix: Add CIX Sky1 USB3 PHY driver

 .../bindings/phy/cix,sky1-usb3-phy.yaml       |  78 +++++
 MAINTAINERS                                   |   2 +
 drivers/phy/Kconfig                           |   1 +
 drivers/phy/Makefile                          |   1 +
 drivers/phy/cix/Kconfig                       |  21 ++
 drivers/phy/cix/Makefile                      |   6 +
 drivers/phy/cix/phy-cix-usb3.c                | 316 ++++++++++++++++++
 drivers/phy/cix/phy-cix-usb3.h                | 180 ++++++++++
 8 files changed, 605 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/cix,sky1-usb3-phy.yaml
 create mode 100644 drivers/phy/cix/Kconfig
 create mode 100644 drivers/phy/cix/Makefile
 create mode 100644 drivers/phy/cix/phy-cix-usb3.c
 create mode 100644 drivers/phy/cix/phy-cix-usb3.h

-- 
2.54.0


