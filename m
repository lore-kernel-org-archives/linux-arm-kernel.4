Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2BB606A681
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W9BJmj28;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eaHItu9k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ctcv7Zn+GGswJvkKz0xUBn/50vweDk9U4uU9ZHQQL+s=; b=W9BJmj28vdrq80
	vwsNjBSB23jz+ZblpXGWVrUdz+SZJCYnxSDOei06zWE/wpyroYguKfVsg28/lY4oNF8ktOB4Xor4i
	em9wKfJrffMBRM43oIYqtNUsBMm+42O1GuymMC4BSytl0/414Mxsa4ifWK9t92fqCmUCpmQXeaquv
	CyRE3PjxihT4mgCx1WMZLBmS9RqJhDmopoG4uTzqoXljZC0OweXnDRoCkV5N5I9VZR52ir2qSiL/x
	wwyCBbulmKrQamnuf/VmryHcjseGPMa0w8+mDPpb5z2TQzAqbrABHgz+E40gQmvZRMmwfXrr4iCaC
	ZRJARtnLI4H0EjtGDV9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavxE-00000009Bqq-1IPH;
	Tue, 08 Dec 2026 14:14:04 +0000
Received: from mail-westeuropeazon11013013.outbound.protection.outlook.com ([52.101.72.13] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavwt-00000009BiF-3Ssd
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:13:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DZ+i0ljmdG6S1cfGucrbr66zVsaiGAy8n/hfD5QVh+k6z0Gme3dwJ9qbtnsZCtdVhx+7vKT9v4ita1XQi5WTdluqYKRj0m8/A1xH84ZPGc1AXusFK45qQhYFEsbAN2MQj+BiRtob2803OB35e/kfPQdoSupvzuulySf2OszQfKV7k4uRXphZ7wg0R6v4yWEfI30zjFZET49NGSemjzdYfL5NS8SxOqPMK3d0RrXkZlo29e6kiX7CZ/xHJaB9Jno01LZSw3T5xHq4h406mgjd/q1/Z7QqYXy2TTpWTAr3FKd5y52WaEE76M4qmI6ER8PHU7rpus/10zggN5dVOQBKDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ctcv7Zn+GGswJvkKz0xUBn/50vweDk9U4uU9ZHQQL+s=;
 b=qYZWQVvWSrsFxnipwWi4H1idOgNS5Mc9ZI96gY+I6HSH+c2n9ypmyef5TwW8HT7fj69oP+bG14FhTshsBt6amXffj8hEDcuKQDGiJfDagmzVLi55agCVXE9qIkkCDnJ6c8mfPsjJ1KVf3wmvXkrwRA1Qb+UraAXJO6CkEesQiTWBruu3Au6kk97hubKoo9mxtVvJlKd6enh+ordP9dfbZEbvlcABWElnG5m60CVWUNdGZyDdVi6LxczlwD/OphPNfhk0dJnGWry/843Jsjd8IFGdL/eRirByIHipg7CPKpbviHHfMXa0va5JCw/VK0/6h1cv2C6XhoKG2Uxik07otg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ctcv7Zn+GGswJvkKz0xUBn/50vweDk9U4uU9ZHQQL+s=;
 b=eaHItu9kiKLoAqCbwM799u9f8jOqn3mdKftDOnJPwJzaKliAWdX/VohcSavJSkNZIvn/5PQXh6blTZ37wOrEcd8N7X5yA2xt+Iuh9qLzL4L2sIurQ6gAF8RSooMw7inTCSdSjXuwNCqFQ6ICtWrJXb/oYiyN16PAIxqu852AZfDWsDqU28J9jBkZ0sDP82leHkD/THIoX4IGelQ3O4frbc/zDLHauWIYPyA6TzBwhlKcY+tB+gms/e6XSWeKPcPMZNcEz3nfnl0GtsChgmSZhzWrdMph055Fg6gf9F4wxpjVxyKG4bqUzEbrCQ9H0LHc/Mkc4CFW6DaT9b3a5ZLxpg==
Received: from PAZP264CA0192.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:236::31)
 by GV2PR10MB6957.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:d6::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 14:13:29 +0000
Received: from MI3PEPF00008488.eurprd02.prod.outlook.com
 (2603:10a6:102:236:cafe::3e) by PAZP264CA0192.outlook.office365.com
 (2603:10a6:102:236::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 14:13:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008488.mail.protection.outlook.com (10.167.240.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 14:13:28 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:14:51 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:13:28 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 8 Dec 2026 15:13:20 +0100
Subject: [PATCH v7 02/10] dt-bindings: arm: stm32: allow TAMP nvram child
 node for syscon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261208-upstream_nvram_reworked-v7-2-d525bdd0b66b@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008488:EE_|GV2PR10MB6957:EE_
X-MS-Office365-Filtering-Correlation-Id: 4349f950-95d1-4b38-8b3b-08df55356ec8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|7416014|1800799024|376014|82310400026|23010399003|10067099003|56012099006|261028144727099003|261022105027099003|261021121427099003|261009223027099003|261026140227099003|261026121527099003|261102123227099003|261021123027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: xlZYArMBeR6h37F/jtjTgvY66zk2BkTgDxd3tNgzlu8p7/4IXLDsZ7pSZY10K4ypq3ccY7kaB3Hm8Ou631rs6D8p4w5NcX6wIRwHmRVitSbbxJLa78dEm3i5hnkhcOY0obwtkQWhyqsq6ARUJqTHTy9SKcK15yf/MdkzUglrXGVt7hKuWeAxn0BSLV9/eo9bhrZ1KHzFrn5zGUqaGRyivXkdvYM/aBrC+ei9frwzGcwzEsHO0nd46D7+sj6hg9EaJfVR31VgI6bJpXZ5ArAPCQ10QdeCgcJibGAeESn9ft+q2+xQvSMR0/XkcBS+LOyuOCaW3D0nGsEn5se9ZdKwBdaMXytG2xtuC9jr5nhfLoAEfnSaWgJIUBLS3IIYo/uHOMT4KrEAch8kZUrjMpWFU4OqvBvHz7tHslTwGMQkOmBdAMK1iFoUEYQqvUzLI9aUjH0jbwOkdWl51XXkZiEPpvvLEo+POgtYl6Ta1KyuB0U9EETSWzia+LnhzUkuVpnWHXs5jy33w1LiFca4Pp9z8RKvvphfMQ726DDJP05BNPfU2sGOumm60amIkdMWK/gmIYC22BpfWJSajLq7hOpB5v99tofLX1iU/o/pJQgHIjb0tQLyKqDbbDDRu5Z+eT0C1Djltw3UDqaL0W95rE2eATYnUjfXyJaMo1zehhaiJVbEKYga7lk9w9Qt64DMdw6EiyfofGncPnT6mBM124se/Q==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(1800799024)(376014)(82310400026)(23010399003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021123027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zNlIEGvnNN27rmrBqGfBzsk+DI4cRcuvyqiJPMCxE7uDtypW35/Mud3/wJkG28NRZqUt3qrPr3VcNdb3RLXDOckfaT1DtGPuBP1mKtJHoG7l7wq1uJA3olTwuf5qPDnwzK/JJWFinH94Buu1EBSyfs9SlxM5FyLfjJfrwSvy55OgQh4JiATJy6jz1syxE5ICSYF4qYSOD9DkTZhD+XfdnEGjvhcixkClF9A8ESbwsrCPfDdzlM22WbHNTRJu5aXo647D8uMT18vfjOZ4Ybp72gdOx1RvsmW2L4vcXJlfMNwPPmjCMuKfIm/i8b/byh8nvPPdHywlHZjlM5GwMdoNEQZNlCdsyGSVi4H7/xInG1AA9dd0FMnTIb3PzYyriLLeLbDK1tMIL+5bREWwyDdvDWfMVGIqznW3sKtUqt7Q8dPwcxc6EHR5Kq3spqxRtwRO
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:13:28.9721
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4349f950-95d1-4b38-8b3b-08df55356ec8
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008488.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6957
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_061346_339623_646A4CB3 
X-CRM114-Status: UNSURE (   8.74  )
X-CRM114-Notice: Please train this message.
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

The STM32 TAMP node (compatible "st,stm32-tamp", "syscon", "simple-mfd")
exposes its backup registers through an nvram child node described by
nvmem/st,stm32-tamp-nvram.yaml. That requires the TAMP node to carry
"#address-cells", "#size-cells", "ranges" and an "nvram@..." child.

st,stm32-syscon.yaml uses "additionalProperties: false" and disallowed
these properties for the TAMP variant, so wiring the nvram provider into
the DTSI made "make dtbs_check" fail on every STM32MP TAMP node:

  tamp@46010000 (st,stm32-tamp): 'nvram@46010100', 'ranges' do not match
  any of the regexes: '^phy@2[48]00$', '^pinctrl-[0-9]+$'

Allow "#address-cells", "#size-cells", "ranges" and the nvram child on
the TAMP node, without making them required since the nvram child is
optional. The other syscon variants stay strict: "ranges" and the nvram
child are only allowed on TAMP, and the addressing properties only on
TAMP and on the STM32MP23/25 syscfg, which keep requiring them.
"#size-cells" may be 1 or 2: the STM32MP21 soc bus uses two size cells
while the other STM32MP SoCs use one.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 .../bindings/arm/stm32/st,stm32-syscon.yaml        | 37 ++++++++++++++++++++--
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml b/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
index a559f8b03b84..b1fed82540f8 100644
--- a/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
+++ b/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
@@ -43,13 +43,19 @@ properties:
     const: 1
 
   "#size-cells":
-    const: 1
+    enum: [1, 2]
+
+  ranges: true
 
 patternProperties:
   "^phy@2[48]00$":
     type: object
     $ref: /schemas/phy/st,stm32-usb2phy.yaml
 
+  "^nvram@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/nvmem/st,stm32-tamp-nvram.yaml
+
 required:
   - compatible
   - reg
@@ -76,6 +82,9 @@ allOf:
               - st,stm32mp23-syscfg
               - st,stm32mp25-syscfg
     then:
+      properties:
+        "#size-cells":
+          const: 1
       required:
         - "#address-cells"
         - "#clock-cells"
@@ -84,11 +93,33 @@ allOf:
         - phy@2800
     else:
       properties:
-        '#address-cells': false
         '#clock-cells': false
-        '#size-cells': false
         phy@2400: false
         phy@2800: false
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              const: st,stm32-tamp
+    then:
+      properties:
+        ranges: false
+      patternProperties:
+        "^nvram@[0-9a-f]+$": false
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              enum:
+                - st,stm32-tamp
+                - st,stm32mp23-syscfg
+                - st,stm32mp25-syscfg
+    then:
+      properties:
+        "#address-cells": false
+        "#size-cells": false
 
 additionalProperties: false
 

-- 
2.43.0


