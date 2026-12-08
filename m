Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C57606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VjOUqpdP;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=DwOihDNZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kgrvYO0ioCyvCXfaQw2CfkbdsyA7t94H7a4znljlMx0=; b=VjOUqpdPOuqm2k
	6+CX1Co/qyQft0NfXr4BI+kNjm5F2fCgAkMP96C85sjgUdmZecnIt7Rt9lTjlbDBwvQaQFvEq+gsC
	d+ke6kLYGcG3KtNFtSoyt/Sap7OpIF3RF8dRcZ74IeVgwG/03/Zfnq+bHjqcjODlqjzDMqP0otCdG
	vCCxGIWe+YvD/LphDcCg10XPX7RGO6oGzN6/RIcTHax7GGaeDxYRuPrdp23+s5Qjv3rny/dS1Riqc
	oHFUUtffKPFeqwpL82779VVPUm1lLzPtR+ao0FLpecxdPxz9IDK9UBrKV/BTLeNlEz24pNku7dbol
	yLiseJ4smAv2KVEXn8mA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavxE-00000009BrB-2JEb;
	Tue, 08 Dec 2026 14:14:04 +0000
Received: from mail-westeuropeazon11011070.outbound.protection.outlook.com ([52.101.70.70] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavwn-00000009Bhv-3ysD
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:13:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RZPvPjNX3p4eHOvana+NjgQUxfBvU/benjQ37Pr3cDTqYca0P+P7Nq9iKYXTHM8CXP+az+zaD30zCXwMszBVku9/VBKW6tzTvgl9nmUONe1W4JL3zUs2C6ru590wRYYiI389R8t26/Pojp3TbMc9DXCPlvPjsNDxAZbbnmzrOxbUKJQtSH0ApA6meytimtwXqKuiFLgd8lEDfbFdsg5VfsYA/s1pKDcxCDN/I7mOasyHICIMTN+9yHwsx+Y5sYbZmM5VlDrOl43Vz7I/YTdRREMLbE+MjjRNns1TeGr9d979Aql4yG9TFFhc+yvo/ICY33702HHHh6oXRKJRAHYgOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kgrvYO0ioCyvCXfaQw2CfkbdsyA7t94H7a4znljlMx0=;
 b=WGYRpVU7ZoGWGWq6TOOsItlfL7gT1AmmfxwSA5jVm8jXSz43/4qMtjV8m5N9evgKRWJMqw28n+HE/b5R/498+Bajn0CuGHuw3YbeLBbnSNpMia5zkgp4bPa0Nv6xkicYCUfv8dlP1VgHgMU5031JczsMIbrUkO5NS3rIDfjN7Pl6sBm7MqKg9ZUVVLIY30oL/LeIGZWY0ccJ/2xkEX//DMUJtle2p/mKLTIerIvxQpnuSl9u59oiVOrYz+d49BZMmSAUs0vrVGt0g+pvBAvjEucZDI6Rfj0IWUC3T3+SP2Exsm7lgLHMpuUo/GJybFyXLYNyrG1Po4AK8vaYgtaH8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kgrvYO0ioCyvCXfaQw2CfkbdsyA7t94H7a4znljlMx0=;
 b=DwOihDNZx88CusYcgZmMei13kvUbJ+o2baF8ArT1OFfO8Q/t9RM7C/CbRzMqJx+KmFhNQrvrXZFHVjmpXTFf9wfyvexkGIIscBavz9LCCG7UUbwUFuxyRZ3iZ4XhYpf+D5mbBxY3TKBbgdjheA5fi/UnDKSoUeWfharu9uOb7RiApzehE2h3c1eSYi1S1zeChHX07B3bk5flsAhD1F+/0hfPsqwB8B2gsuu/ZEaL3DbkypFnL620iZNYvrtMTvwwNejzNFnsh7XiLd+w929L0rr3+b85gKUUpuAMAxnAkdtmPJX4KDCQvVIbPNOPwnnyGGWvNWFZGCk03QeKHVTnnw==
Received: from AM5PR03CA0006.eurprd03.prod.outlook.com (2603:10a6:206:15::18)
 by PA1PR10MB9411.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:4fc::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 14:13:28 +0000
Received: from AMS1EPF0000009C.eurprd02.prod.outlook.com
 (2603:10a6:206:15:cafe::33) by AM5PR03CA0006.outlook.office365.com
 (2603:10a6:206:15::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 14:13:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS1EPF0000009C.mail.protection.outlook.com (10.167.242.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 14:13:28 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:14:37 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:13:27 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 8 Dec 2026 15:13:19 +0100
Subject: [PATCH v7 01/10] dt-bindings: nvmem: add STM32MPX TAMP backup
 registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261208-upstream_nvram_reworked-v7-1-d525bdd0b66b@foss.st.com>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
In-Reply-To: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Christophe Roullier <christophe.roullier@foss.st.com>, Srinivas Kandagatla
	<srini@kernel.org>, Russell King <linux@armlinux.org.uk>
CC: Simeon Marijon <simeon.marijon@foss.st.com>,
	<linux-stm32@st-md-mailman.stormreply.com>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF0000009C:EE_|PA1PR10MB9411:EE_
X-MS-Office365-Filtering-Correlation-Id: bd35fa70-04d0-4984-ddb0-08df55356e6f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|7416014|376014|23010399003|82310400026|10067099003|261021121427099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261021135927099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: Y9+E3tSGWJJOqlcTQamfAp9WEZ1KA+sKf7I84RbGeYsN07a50/0rQBdcETSkJBpFS+0xU4l2+j98oeeU67oNjSApf130fXutT4i0cXyGGOhE5ASXkXr8QV3izVQq6Vne5f3O646PH8KmPrxaW9ZDoqK5xfv4vN8l1CnTweZVBlrhedaekF4euCL5nSzvk7Bs2aNUY7gHSzgHEogIbtZ8rvLxddHiPsk+MpNz7EOTTQ9Nah71Z9swU9EBZ/dHjiNUWvwO/xR/pmB6TVrRwPN0QvkQSjAv4xL8abQAl36RAjZfRapdU1MxEFS7IwxEqyVTD+GMWngvK60IsFsZZfQ4keDcXvY5N0xD3c7HEMEgxQANC/1IshxgUVkvinOd1aoIDlvxv+ZQi+adYMJMwRbiw1FNStVbqB+5MBFhG0oZ0KXitBQ6id7E5ZGEkA5KKf8eCrl6acNmKwpqyqw5LPRRFzrO+6gyOP/qNgvuiWY5AtDTecf6TIjcSHWFveyjisJ6jiFzcWsJiK2Qa3wHrOZDe4ppWo1sLLaV2cIW04PdAvgLPYvqwxSDZJvFK6gemP0TY7yj+o/Cu2EunLfn5v9NyfjkDaI8pKu/kIoXeSk+bi0mIg38l+KCtVTce2dhb8GdY2PIkxdSZ4HZcIDCr/NaBw==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(7416014)(376014)(23010399003)(82310400026)(10067099003)(261021121427099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261021135927099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Fz1PJDuBD94AQXAfATlpDrLAqflHypOUTnpmh9kwbLyOvov/FgzqEKTV/GYBoyI7vk7Uc6CewS/mOrZwvgI2joJCuEESLZBP33NusFjDP5Ecoj1M097caCguu/eSykIKyiVr/5FF+do+iPcUWmoOBhFLtkTga76oq7JnbIt69+GhlHC+qH+injIkBtWek4Hcl43P7DMSMWnkGYaxrn5N525mbdBTPeEqiEPKAvaJw/WHl0ArrwwsTjzHjJRbgkz++eaNwHkrxEsDi3U7rvpw5w9od+EZGAE7lPc1ZZACcioPl/g3R26GsMC2Udr1dF1co/VYx8VY6eVuHZpTS8Y/JZMFdQSvisPPWENWtsOiy8AlOe2Ba/lFVM7CBJbNMD4PfYkIuv39RkuM1zkK7iXaHYZXmqpebnLdck6wEMmcK+ydSw23wCaqynuGnVGMuWxw
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:13:28.3476
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bd35fa70-04d0-4984-ddb0-08df55356e6f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF0000009C.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB9411
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_061346_323722_3D0214C9 
X-CRM114-Status: GOOD (  11.72  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simeon Marijon <simeon.marijon@foss.st.com>

Adds the binding documentation for TAMP backup registers.
The backup registers is a part of the TAMP device of STM32 MPU.

Signed-off-by: Simeon Marijon <simeon.marijon@foss.st.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 .../bindings/nvmem/st,stm32-tamp-nvram.yaml        | 58 ++++++++++++++++++++++
 MAINTAINERS                                        |  7 +++
 2 files changed, 65 insertions(+)

diff --git a/Documentation/devicetree/bindings/nvmem/st,stm32-tamp-nvram.yaml b/Documentation/devicetree/bindings/nvmem/st,stm32-tamp-nvram.yaml
new file mode 100644
index 000000000000..ae0027c77ce8
--- /dev/null
+++ b/Documentation/devicetree/bindings/nvmem/st,stm32-tamp-nvram.yaml
@@ -0,0 +1,58 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/nvmem/st,stm32-tamp-nvram.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: STMicroelectronics STM32 backup registers as NVMEM
+
+description: |
+  This represents STM32 backup registers area presented as nvmem cells.
+  This contains various information (e.g. boot mode passed to bootloaders).
+
+maintainers:
+  - Simeon Marijon <simeon.marijon@foss.st.com>
+  - Patrice Chotard <patrice.chotard@foss.st.com>
+
+allOf:
+  - $ref: nvmem.yaml#
+
+properties:
+  compatible:
+    enum:
+      - st,stm32mp15-tamp-nvram
+      - st,stm32mp25-tamp-nvram
+
+  reg:
+    description:
+      TAMP Registers bank location and size.
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    nvram: nvram@5c00a100 {
+        compatible = "st,stm32mp15-tamp-nvram";
+        reg = <0x5c00a100 0x80>;
+
+        nvmem-layout {
+            compatible = "fixed-layout";
+            #address-cells = <1>;
+            #size-cells = <1>;
+
+            /* Data cells */
+            wakeup_sec: tamp-bkp@0 {
+                reg = <0x0 0x4>;
+            };
+
+            boot_mode: tamp-bkp@50 {
+                /*see boot mode selection feature*/
+                reg = <0x50 0x4>;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..13f5c94b0bf8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26918,6 +26918,13 @@ F:	Documentation/arch/arm/stm32/stm32-dma-mdma-chaining.rst
 F:	Documentation/devicetree/bindings/dma/stm32/
 F:	drivers/dma/stm32/
 
+STM32 TAMP DRIVERS
+M:	Simeon Marijon <simeon.marijon@foss.st.com>
+M:	Patrice Chotard <patrice.chotard@foss.st.com>
+L:	linux-stm32@st-md-mailman.stormreply.com (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/nvmem/st,stm32-tamp-nvram.yaml
+
 STM32 TIMER/LPTIMER DRIVERS
 M:	Fabrice Gasnier <fabrice.gasnier@foss.st.com>
 S:	Maintained

-- 
2.43.0


