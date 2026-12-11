Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE9D606A688
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZoC3UPQd;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=JQSidGmA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1UcC2nmUXqptcBCcZtsibfRaJx6p/TCxrwODSpFkFEQ=; b=ZoC3UPQd7EslYN
	AXux7XXPiWs84xT20vpXpI8FmwY1i7jw++weNLXAYO7XewpQOQiWphx6XtAMT7N4BQf0rRDVJz/l0
	AJyQgNtVGsRo94xtvessqOXWmaA7y7yURl0JOb5cU02cemCo86/jky8/4QVAPWnnBzvssU9umNIg6
	Xvastgv2KfZ1YRtvmfgNt0kZhIlPCPUAT7rggRXVQ0wDLEUbASgufhcDNcz+l3Ep94IKTYFEL5x6s
	FCKBU9QXmlICKU2erjWLY9ivFKug+dIoe3CXrtvkGHEJUp1cCm1qs1r7xohBCZzYYG0LmYYxrbkn7
	luLjYsZVv0aym75OIO0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc12h-00000000r6B-2aw8;
	Fri, 11 Dec 2026 13:52:11 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc12e-00000000r54-3A3b
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:52:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XnABy6zRibSvs5NoHUd87p7mvgqIpFacXS1d7HP1/tb6o281LkCHg2+ZFYUWVzQxAk0lE+FoUr5Xxom9LYQkTlZrvMmQ66kznFCDREwx0Xkgy5IvKhFiVmRsF/7Q2X9pQJ8ArgfDHcAaYiQJvKYsBCluZ6uzi1Q5e6RIK2wlFwXvG+VmpFkZeBjMD5Q16ysPOiXzkEmJ/rfSJ2KspdDVFavow7mBUHigGKhOIXtzApNCax86u22YPsc9twIBEPCNELEdG7tl+ocOfiZkGrtydZ7EuDkHVL0/mWoLf79NntMbErUQAPgI7jp9AFopufJ4CGImJDSQsYzJyRpz6RZuQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1UcC2nmUXqptcBCcZtsibfRaJx6p/TCxrwODSpFkFEQ=;
 b=MeVz0v4Oca5KeO3Uix4UjjUJy370xlf5GRHv06sU+6wfeNlL/nYlo60I8+g4xVigEG0Z9awYofjHULYzParxr2l5+mwI8PPtIg+Wqfch1ICcqNxi++ygaoezm06zN0oqNP11FfQaXUjbG9vWO6NAV5oIiUCGiN3BLBMdUQRnHvQHnEpU8iEe5yYZVaHdlo+IYpVMTkhzq9dPDb8OVuiilSoWyvSGgd0VquJux64HQFccQV4d81OJmok/VcfERrJavUq+S4IETkmsIvjNJynh05htpg/bB0YxH3e3V8fzyU6twfEI4WdyJjtXlHV5KyGu2n2swJM1UZ3Dfp3aLWipHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=st-md-mailman.stormreply.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1UcC2nmUXqptcBCcZtsibfRaJx6p/TCxrwODSpFkFEQ=;
 b=JQSidGmAa74QtWN3bKEvCnh1iKOHfD+KpGOqyKsrXtD006IHl83x3pkCVbWEyEIUh10Ijtrb1paevV8lZxeFEsPDhtz6g1gxNgGwXborek6Ghc+hBi4n1v+Usji+5H+w7Ixk1+7vznosQ8cBUqk2K8MGpavM2oVaIMDIEEqryHlcqZ0FnB1KPFXAvyDnqPdQMkIW+CxoaLtv+uoijPtetYHqENK/KSfmtV8mZvoUPL9L4F0NQUHKEwSqESlBtBdqTV9QxgMbDay4K7KeUkUZcbKU4Q5r9Y1UjZpGKdqVhoknP9u8gWVzD4FJAHZ8nIq+7kPyf1saHgAP3/376zo4fg==
Received: from DUZPR01CA0140.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::23) by AS8PR10MB6922.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:57d::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:52:02 +0000
Received: from DU2PEPF00028D0B.eurprd03.prod.outlook.com
 (2603:10a6:10:4bd:cafe::74) by DUZPR01CA0140.outlook.office365.com
 (2603:10a6:10:4bd::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 13:52:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D0B.mail.protection.outlook.com (10.167.242.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:52:02 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 14:53:13 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 14:52:01 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Fri, 11 Dec 2026 14:51:51 +0100
Subject: [PATCH v24 1/6] dt-bindings: remoteproc: st,stm32-rproc: Add
 st,rproc-tee
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261211-rproc_tee_v23-b4-v24-1-d447103b16aa@foss.st.com>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
In-Reply-To: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
To: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier
	<mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Fabien Dessenne
	<fabien.dessenne@foss.st.com>, Arnaud Pouliquen
	<arnaud.pouliquen@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>
CC: <linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D0B:EE_|AS8PR10MB6922:EE_
X-MS-Office365-Filtering-Correlation-Id: 19628778-6f1f-4a90-39e9-08df578def30
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|7416014|376014|82310400026|18002099003|22082099003|921020|10067099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261026121527099003|261022075727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: lVEpS33HaRPpbPnX7OXixcWYF07/ZG0ak2/D19wPuf5SulyH3h9Zh/4/xU5LeppRH0ND6qTYnMpXQAlk5+y4vjRR8bvkM0+6/45426NMt6G22FCFRs3Jv4ZCM2vGvdtdaENfChg+LVwi/kshbttHC0cU3RjF/0+kY7dRPEH8RQcwsPPSsq35ccvbWx6ejgCGF5Q7ApfDSQiXRTgNQgHTJVccXMSNFMxIU5uSWnnREZjnybnaeV1XhCRABkc5zv/h2P76lrsnMTHXgA7u8zvbqGjORlqO8WLYCiCvxW71sSFooHt/eYrJReMG9UYw1N2A8Zl0IGMZfocW88RwRcjZcokSQvV7svihbuz0p/Fz+SrV65eRsxHEVu2InSPiUv1TXcyUsvbT5ZYwId0fAeyLUFwKP0yYW5djLtpAjMZ4hFxrsrfA9PJcRAQLdLL8lItKoQHxWkp+2gvsk2FGtNgg+UPct64iwmuxyPAGpZG3aOnUGzIPGD+HR4GdXHw4GPUrg3K78nDVY36AANZF9NvT9X935S/8YURWYEC+HLjzL9JvRtg7anqNF/LWI350TqEY/D5NqHZAcjrOkNM9ANenacGouVEUGoejsrbD5uu2lKCjflewcRxwYri+ivrqRmQiKP+WCi32s3BeLEYJXzn6m+HNUeDszadXnvjeQlq1pdgdv1PNSKf1P4jqSNQhuUWg+/iaFSAnhQc5auwOtmit1Q==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(376014)(82310400026)(18002099003)(22082099003)(921020)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: z3X4UCuPnjcPhP+y6s9L/iWRBNcyiwuSMoBCjX+LZAcT9XhMa/nx0fLbMFMZkGmiU/06SkAd79DTo8klzDxAKXZnrQJXtRh/ZDgjKC+Al8W0q+uHpWofUh2c3BYiDlCiG+wgZheNtHgC2zzZYyI6A71EDVss083mDh4Sjz4U98vn8GZDapWiZzTlByLAf4JoJFXrRw/OFN0+AqysdXJuSIHwAeFZs39zrQT6YUNalNRcCSYv9CVJTVERqA6SoGhQezotjFCNPgaii63aLHHClZjkiQinvI/ETS8iB/wYq0RVHmOrw856w8sdZGygjzYHVnBUX4wtG0o9YmxFsVO4pLCDtBq7/IhrogeugWpJZ+vTHu8X7JrNaBJnfgpskEOYyt4c/fJL+TN7m6aChSwhKAHZF6gxJkEGeHCzNGtv/pW/8KDDVup6xJQEpH/ENw5W
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:52:02.3605
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 19628778-6f1f-4a90-39e9-08df578def30
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D0B.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6922
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055208_802995_B3883A48 
X-CRM114-Status: GOOD (  11.12  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An STM32 remote processor can be controlled in two ways, depending on
how the secure firmware partitions the system:
- by the non-secure world, which loads the firmware and drives the MCU
  reset and hold-boot controls directly (existing binding);
- by the secure firmware (OP-TEE), which authenticates and loads the
  firmware and owns the MCU reset and hold-boot controls. These are then
  not accessible from the non-secure world.

This ownership is defined per remote processor by the secure firmware
configuration: the same STM32MP15 can run either configuration depending
on the secure services.

Add st,rproc-tee, a reference to the OP-TEE node plus the identifier of
the remote processor in the secure firmware. When it is present, resets,
hold boot and the TrustZone syscon must not be described.
Existing DTS without st,rproc-tee are unaffected: resets stays required
for them.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
---
Changes in v23:
- st,rproc-tee now references the linaro,optee-tz node instead of a
  dedicated TA node; remoteproc-tee.yaml (v22 1/7) is dropped.
- Rework st,rproc-tee description to describe the secure firmware
  ownership.
- Forbid st,syscfg-tz when st,rproc-tee is present.
- Example: drop the firmware node and optional syscon properties, use
  4-space indentation.
- v22: https://lore.kernel.org/all/20260414152904.1679724-3-arnaud.pouliquen@foss.st.com/

Changes in v22:
- New patch: the st,stm32mp1-m4-tee compatible (v21) is replaced by the
  st,rproc-tee property referencing the OP-TEE remoteproc service.
---
 .../bindings/remoteproc/st,stm32-rproc.yaml        | 50 ++++++++++++++++++----
 1 file changed, 41 insertions(+), 9 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/st,stm32-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/st,stm32-rproc.yaml
index 843679c557e7..0fae14952ddb 100644
--- a/Documentation/devicetree/bindings/remoteproc/st,stm32-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/st,stm32-rproc.yaml
@@ -143,24 +143,48 @@ properties:
     maxItems: 1
     description: Default name of the remote processor firmware.
 
+  st,rproc-tee:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    description:
+      Present when the remote processor lifecycle (firmware authentication
+      and loading, start/stop, reset and hold boot) is owned by the secure
+      firmware. Absent when the non-secure world controls the remote processor
+      directly.
+    items:
+      - items:
+          - description: phandle to the OP-TEE firmware node
+          - description: remote processor identifier assigned by the secure
+              firmware
+
 required:
   - compatible
   - reg
-  - resets
 
 allOf:
   - if:
-      properties:
-        reset-names:
-          not:
-            contains:
-              const: hold_boot
-    then:
       required:
-        - st,syscfg-holdboot
-    else:
+        - st,rproc-tee
+    then:
       properties:
+        resets: false
+        reset-names: false
         st,syscfg-holdboot: false
+        st,syscfg-tz: false
+    else:
+      required:
+        - resets
+      if:
+        properties:
+          reset-names:
+            not:
+              contains:
+                const: hold_boot
+      then:
+        required:
+          - st,syscfg-holdboot
+      else:
+        properties:
+          st,syscfg-holdboot: false
 
 additionalProperties: false
 
@@ -192,5 +216,13 @@ examples:
       st,syscfg-rsc-tbl = <&tamp 0x144 0xFFFFFFFF>;
       st,syscfg-m4-state = <&tamp 0x148 0xFFFFFFFF>;
     };
+  - |
+    m4@10000000 {
+        compatible = "st,stm32mp1-m4";
+        reg = <0x10000000 0x40000>,
+              <0x30000000 0x40000>,
+              <0x38000000 0x10000>;
+        st,rproc-tee = <&optee 0>;
+    };
 
 ...

-- 
2.43.0


