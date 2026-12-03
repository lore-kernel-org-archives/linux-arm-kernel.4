Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC051606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pG8LxXI1;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=RcL35k6e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=S8I9lKuANTNfAYii/DfpIlbKFT3TcygVzV7sROQZXo0=; b=pG8LxXI1cY27goA3n5jEfdMEnc
	H5XfEqHsRBkIqdnniSrOz/WrUAdvXEXl3PIta8LtPGRXZS6TIQXC1kIebgzkypYJTMLV89fbuone5
	PamCW7TcxP9tyrXEYB/hMIMbJ38N5rsm2J1wJ2vZftRMUEe89y9dma2VQQYXMtMZzgqweRaC8j2u2
	3XQT6EVLptithQBS80lIu+2us9UfxeMf/49QKAXrdhfYaAIapIEe//fe10ehBaRRhIIgN35NhzWMb
	ahOYbVAJCdoBzSe/forarNxpo/wBRhCEKMUXGga53HhsgFpvGrEx7v3gFOopdkfpin3zMghpETmuG
	hfZTCxtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZARD-0000000FQHG-000P;
	Thu, 03 Dec 2026 17:17:43 +0000
Received: from mail-swedencentralazon11013002.outbound.protection.outlook.com ([52.101.83.2] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAR8-0000000FQD8-1zHd
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:17:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z6NxX1dTzX7ol0fWhRUFwnUM5S1WJ7xUDrrdVmFUI6OoeouazF0j/riePL42+58C05xQ+a/rGfk/6lVuGEkbFjZW82eIbqy+64WGAtWZiYsSJWgSW3QRMSS8+latJSJ5Q5n8BgPaWH3CL6cxCz9j82PyGXWeBEhZqCVjz6Gz2ciEGWHvXLSgF/+C8r3STczhnCQU9eo9YJfAAmXxJztE8S881T7+Bi1g/wNzQBgeXJ7SkUhDSmbs5pjLR82VyXOhniaz61Rmm9FywWaeLNu3EHz0WjI5juxWuCZyeANaOLlrVVbDg7Qh3qTQmM4tX8KuVH3vTIrd8TFz8td1ibqurw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S8I9lKuANTNfAYii/DfpIlbKFT3TcygVzV7sROQZXo0=;
 b=sKKEAqTAVaJb344PMsxXmJIh4M8Q7PRRQLgEvdUibf1LHjF0C7RNY5/50uaVwfRRf3kz7v3v/u0Fpc7JGRtTJYepghmR69KBb6Dlh8LQsGmpJeoD41pQpVxC5dncGMhPnjxop9M0z0oYF35k2hZZ5NVP86W3rZJ1wz471IOZpTOYxzjTb4clisHDl4hjveFTA8AEG4Basz0Mtzvi/7NPV5beIE3W7vBFPBd9aoI8GLnlIVfv1kjJBkh2Ek8SByrARAo/ILX0Fq+KPbRCj6/yNOl55apelvj7xoDXOQmkbqaghbjGAH7iJIU8NlvA388sCH4ZUJ2IW6IGxZRw27Dv/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S8I9lKuANTNfAYii/DfpIlbKFT3TcygVzV7sROQZXo0=;
 b=RcL35k6elnLjkjZ6KybnvD0vgg2dRTFaQVqvjKbJ52Zt8msSq66xAXHJmHDGJYsQtKYVY8gZgHBzWFxOHB/tlCPQoS33MRFBe1Y/YG9xzAWeSxtGHzi0m6gpERC7P/oB7PcSaXFPNQNcwEzBaceyMJ4X13iKWzsDOSMF9K94/YJAJ9fpnIk71mJNwJvKlF2JZQ3xKGCtlpdEPRaeQ5pxJtssSDQZ+djqghbKtwydYRguszpcU4trwqJYkaxd5oeKH5W0HtSophmNuM0/IxYGo5gFmavY2IsLGjQGin6Hn2Zkt45Lu3C2DONvC/lXpNFuJcArblR2xxjvT2VPnLyOvg==
Received: from AS4PR09CA0028.eurprd09.prod.outlook.com (2603:10a6:20b:5d4::16)
 by AS1PR10MB5505.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:470::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.4; Thu, 3 Dec 2026
 17:17:31 +0000
Received: from AMS1EPF0000009E.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d4:cafe::79) by AS4PR09CA0028.outlook.office365.com
 (2603:10a6:20b:5d4::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:17:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS1EPF0000009E.mail.protection.outlook.com (10.167.242.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:17:31 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:18:38 +0100
Received: from localhost (10.48.87.100) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:17:30 +0100
From: Patrick Delaunay <patrick.delaunay@foss.st.com>
To: Ulf Hansson <ulfh@kernel.org>, Alexandre TORGUE
	<alexandre.torgue@foss.st.com>, Patrick Delaunay
	<patrick.delaunay@foss.st.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>
CC: Linux STM32 <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-pm@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v3 0/7] arm64: dts: st: add STM32MP2 power domains
Date: Thu, 3 Dec 2026 18:15:58 +0100
Message-ID: <20261203171721.1525015-1-patrick.delaunay@foss.st.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF0000009E:EE_|AS1PR10MB5505:EE_
X-MS-Office365-Filtering-Correlation-Id: 677289a8-66eb-478c-3ac9-08df51615087
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|56012099006|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|10067099003|261009223027099003|18092099006|18002099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: PVe4GvLTEbaS5dZOoGbCyzBioLlZzJQU48WNuvOoyAWGQ5Ar6WTObI3Lzl+y3V7NBrqH69AAomxdOC6keEH5+CdBtcABrQTELJHDwK1FfE7iMxiQBjaA5uXBflXwhuE5gvxk0/mNooemQp7vxxV3K+mPZ3pD9uaK36tXVnFBr4JLEsZjbHzcDrKfF0qoWkhGOsYaM9x6f4LRdovalDFxOl7WTV6rOP+bH0ShhhNtngBXGtRVg+R35RJDPx6ePVdRfd11hXKSXT2ZZ8Q/VP4DUfxvbZcIALKeMvYvPYf1UJj+ypx6BKSp9kJl7x1LC1XCL7ROTmVABeu4V0N2iKZyg5RB5Z0j6VDcTnmBGCvVuMFJOueDZyEsgMtP8gx89bUB7CloPt6nAV26ScNVa46id2zSWXsXhtZHN2Xyuz8Nc0ClfbvKPfahWNgfwWl5L0sZw8NVXzW7ggkbHH5WsN4IyOG1TBybGno1IbYDfhoAHzQxpcOOaIB7BiZmfYk6YCMKfGtwvekyE2JKIVo80CBI4F9KjtHJ1Jjwl+Dy51Kzgf1hIk3tKjWnSBEt3gLd2OKACYi6GJt+dT4h5dZbXsmFYm63lE+ifIU3PgoPOFFi8q3B1f6cTaDr3YKCbogrqBCjCEjOSq/qrLmpI5kmZgVYFA==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(10067099003)(261009223027099003)(18092099006)(18002099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5SEiKv8DvVG7RkUpVFigfBoKKaD1vcV2iw9WyD0D0uhD5Zc4razvREHQ4T9HFkPz3q3UcoBq059FEi6mZTyJketT64YYLTNx+iMxKlWQgNQ/1fYqKUZz2zvS2vJoAbymouqmuqgmuaeA9xo5tpIL6Gig4F5ZsANW2bdBhMzdUeEBUtqjalbqgkyT7AtHYTp8ArA8WdpyQiy/TNPfkerVV0UxZJpC7d9e+9BBbKpy0Yj5ZanXWj78pvJ6KJ5wRtevcIUc8VVh6aSnTdQJHwE+6thasj1L5rD+LHI7rEjBSeS1HW4SPPp70inceRKbOZ9RQ/XJHqY510Sd1IZLgiKdJvYgIZTCc0gQFhCI0krmytZWRs90YnWVsC77zb+AJb5Mjtuklbba5puyJbFrwVE85xfB7YKhT1Z0/4/R5/gUD3BRgBVSS7jukHJm2eViiM1P
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:17:31.3731
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 677289a8-66eb-478c-3ac9-08df51615087
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF0000009E.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR10MB5505
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_091739_162327_8DA286E2 
X-CRM114-Status: GOOD (  14.40  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hello,

Version 3 of [1], updated after kernel test robot issue [2] and
sashiko issue [3].

This series adds PSCI power-domain topology and models the STM32MP2
D1 functional dependency for STM32MP25, STM32MP23 and STM32MP21.

Some peripherals in the D2 domain, powered by VDD_CORE, are assigned
by RIFSC to CPU1. Their RCC clocks are available only while the
Cortex-A35 cluster, powered by VDD_CPU, is active.

The D1 domain describes this SoC restriction (see the PWR table
"Functionalities depending on system operating mode") in DT rather than
requiring individual drivers to know about it. This domain is placed
below the PSCI cluster domain so that active devices prevent the cluster
from entering an incompatible idle state.

D1 does not control a separate power switch and does not model the
wakeup path. Wakeup routing is handled separately through EXTI1 and
the retention power domain (PSCI domain with GENPD_FLAG_ACTIVE_WAKEUP).

The series adds the DT binding, the generic power-domain provider
driver, the MAINTAINERS entry and the device-tree changes for the
three STM32MP2 families.

Regards,
Patrick

[1] arm64: dts: st: add STM32MP2 power domains
https://patchwork.kernel.org/project/linux-arm-kernel/list/?series=1224766
https://lore.kernel.org/all/20261127181958.113639-1-patrick.delaunay@foss.st.com/

[2] [auto build test ERROR on 9437ee8b6cf607e883b36e44bd755968daaebd48]
https://lore.kernel.org/oe-kbuild-all/20261129082229.8EW1ds3V-lkp@intel.com/

[3] Sashiko: Linux
https://sashiko.dev/#/patchset/20261127181958.113639-1-patrick.delaunay%40foss.st.com

Changes in v3:
- update Kconfig dependencies to solve an issue reported by
  kernel test robot and sashiko
- in the added domain: remove GENPD_FLAG_PM_CLK, devm_pm_runtime_enable
  and add call of pm_genpd_remove_device and replace
  pm_genpd_add_subdomain by of_genpd_add_subdomain

Changes in v2:
- update commit message
- update binding description
- move additionalProperties after required
- rename "power-domain-d1" to generic name "power-controller"
- remove "generic" in binding title

Patrick Delaunay (7):
  dt-bindings: power: st: add STM32MP PM domain
  pmdomain: st: add STM32MP power domain
  MAINTAINERS: add entry for ST STM32 power domain driver
  arm64: dts: st: add D1 domain for STM32MP25 family
  arm64: dts: st: fix power-domain labels DT coding style in STM32MP25
  arm64: dts: st: add D1 domain for STM32MP23 family
  arm64: dts: st: add power domains for STM32MP21 family

 .../bindings/power/st,stm32mp-pm-domain.yaml  |  48 +++++++
 MAINTAINERS                                   |   7 +
 arch/arm64/boot/dts/st/stm32mp211.dtsi        |  37 +++++
 arch/arm64/boot/dts/st/stm32mp231.dtsi        |  54 ++++---
 arch/arm64/boot/dts/st/stm32mp233.dtsi        |   1 +
 arch/arm64/boot/dts/st/stm32mp235.dtsi        |   2 +-
 arch/arm64/boot/dts/st/stm32mp251.dtsi        | 126 ++++++++++-------
 arch/arm64/boot/dts/st/stm32mp253.dtsi        |   9 +-
 arch/arm64/boot/dts/st/stm32mp255.dtsi        |   2 +-
 drivers/pmdomain/st/Kconfig                   |  16 +++
 drivers/pmdomain/st/Makefile                  |   1 +
 drivers/pmdomain/st/stm32mp-pm-domain.c       | 132 ++++++++++++++++++
 12 files changed, 361 insertions(+), 74 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
 create mode 100644 drivers/pmdomain/st/stm32mp-pm-domain.c

---
base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
branch: stm32mp_d1_domain

-- 
2.43.0


