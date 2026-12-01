Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDAE606A337
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ds1BxXpH;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hmqFfpap
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:Message-ID:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZTNiYu7T44IJMJxOaREVXHftZ4r+usWUnYYMU9jEHmU=; b=Ds1BxXpHNBiRDxZat0K1UBbFie
	SpO9ocgY5GxODdV9l1Eq7kqLMAluvxbgPouobgMPAFp/rEHZfdtBlC5+DucxvkVhx2kQZ+2Rcylx9
	bOdzVU8Sdr3iQdYoUwHz0vH61smNy59Lqyr9ZzHYENKPFnYNlNV1BZg2xtp0Lq3WZ6jCvyiYHDWlY
	NiCCiDf4nOpro8f6DLEogExMXbA8zdN2je4pUz5cxi5r4ei/gQ6PJa14Syg4UddgDu2qACwjFT5a+
	J14RRzGxExO6V24pckSMnPiaiUyAlHpfK5vLq9ysOUjPH09QIV5odWpw0+GqkOp4Zc6X6lkhzcRlP
	OHC8ublg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKTu-00000007Ftl-1a7q;
	Tue, 01 Dec 2026 09:49:02 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKTp-00000007FrS-3aS3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:49:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NBu9+ZKYinsb8AJAIOXwVGonBcAfXSsemj9dGjsOVNI6B1ZJjDQ/4FIRsTo74NMyRNCOLb8TP23yHxUQe+hd2pMBt0IjHEWIcGK1UCdiRD06zhXq9S1gEEdTNaOF5trWkjz9B0UvDELU/05UZxVXEFDhr0OgKbqZw2eSisTAs+26KmRpOv6W03BkRAnC3i2FMf+UOUCV1XnMkq8gy0vOZ6CZhPeZ9xtIY0hOiwZwNtzg9qbIZhFcKqv7UfGWeeh5QB5/y+hhqgrXj2pCfZz9yEDW3PWjTz+2i/9QP3urCqdeAywa/jRNVOtenZX/NBMyTBSWsThjf1CnEQwj3kzDBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZTNiYu7T44IJMJxOaREVXHftZ4r+usWUnYYMU9jEHmU=;
 b=r87BkfOLJDnD2CXyazaWgftIxSUrUfC4rfDpLUWsN8/FIwTTBG0fj9SRoTuZGLahoxjBbGl/kfrl34STmYCrTAdNs+7DQT30xMv9uHdh0BrfZitnYA2M65/+wgZfFTfmjcQ6NIX3VAlINzWSsHGtE3o3tvtwpYtQXe5jz10HHxRgEgHbHkovCCcd8ahxjePOoIzKGM7vFug3Tkk/RB6iBydsqb/iKSO/FKv8ZyI7n8yobptvT2PtuicRPdvWHZ61WtcnQiYrQbsLRMAakmludPhIWpmfs2mqeNzMLUEhLw6JPM9N+/aUSFGKhl6l8aMPsC6L86GQ1JQb16rk0i1zVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=microchip.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZTNiYu7T44IJMJxOaREVXHftZ4r+usWUnYYMU9jEHmU=;
 b=hmqFfpaph1QRXmLwtgWWraBucFnxWgbJmdACygjzjmyTqvNKFJjIUhK2Qch1y9ZFvSNo51p3HEH3qf7X5gQz+JpPyd7pwATk+gAZPeiFWbzRtwJeiKkq3fIZA5uq0vi7NOVA1MzAi5H/UXRvkTOqZ/mg6DDFu1dJwe4Hru2Q1J79xZ4L4Dn+iM8wplFc+BogfL/4qUaypej7TQoRUCxXGxANGcN5PWysW36vleoXMH6UDf+0vcXYkZ1X2lXXiZxfP2FoH+fRpQeQEwnvzJJKVB6HP3438quCt6XdMFldVxqVSt84Q09kCQdan7ABlPj4Mz6zzFveCBwtkaoQXxeP1w==
Received: from PR1P264CA0061.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2ca::15)
 by PR3PR10MB4062.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:a2::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Tue, 1 Dec 2026
 09:48:44 +0000
Received: from MI3PEPF00008553.eurprd05.prod.outlook.com
 (2603:10a6:102:2ca:cafe::5d) by PR1P264CA0061.outlook.office365.com
 (2603:10a6:102:2ca::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 09:48:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008553.mail.protection.outlook.com (10.167.240.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 09:48:43 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 10:50:02 +0100
Received: from localhost (10.252.7.40) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 10:48:43 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Tue, 1 Dec 2026 10:48:30 +0100
Subject: [PATCH v3] dt-bindings: nvmem: st,stm32-romem: align
 patternProperties regex on nvmem-deprecated-cells.yaml
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-stm32-romem-v3-1-652f63020b62@foss.st.com>
X-B4-Tracking: v=1; b=H4sIAO2XDmsC/22Nyw6CMBBFf4XM2pK2hPGx8j8MC6hTqUkp6dRGQ
 /h3C25dnuTccxdgio4YLtUCkbJjF6YCzaECM/bTg4S7FwYtNSopUXDyjRYxePLidOwtSnXGwVg
 oizmSde+9dut+zK/hSSZtic0YHacQP/td1pv3v5y1UMJqUi3aFhuDVxuYa061CR66dV2/7gpqa
 roAAAA=
X-Change-ID: 20261006-stm32-romem-87af60196bcf
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Fabrice Gasnier <fabrice.gasnier@foss.st.com>
CC: <devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Thomas Bourgoin <thomas.bourgoin@foss.st.com>, Conor Dooley
	<conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008553:EE_|PR3PR10MB4062:EE_
X-MS-Office365-Filtering-Correlation-Id: 492e8bc1-8ad6-43d0-3ec7-08df4f90499c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|13003099007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: PoGc5D4qbn7tb1R9gmNMXjsdz0YlWTSkKEWr8gcpWvMXYMpYH7S4PphP2fY3GRpGmYCvOu+vhW3EOEuLI2muRRpnMQkIogLb5Xl2ysdkzZ6S9R5ncSKCx8DFDg4WgdUeTWuraaz2irpXj8+Mw4Lk/fNSmO4g0fQUUEXanRpQlcZwXSX1LdSDwc8d1xgIJ1/raZ1fo8h86FgxMtBLnBoYdNWVs0uT5WEL0TKUcl68nhGON5EWPBVaYWXSuxmnH9DQ3ZskjnazNIQ+LVD+2oP3AytSASUvALuRg4ASr6pjJq2wMVxDrDQshRsUn3J01QJuuR8HVYGfPK0lAak/jX1/Sj1HZu9Hx9YEvaQ+7f64uV4t1ohTsYponqx8juadZQ0xyOXnb1tUM+B+3C2pKIN8WCH2TdoGCBxnrwWHX7WcFAvozfekA1gWJ+pqNVRX1D5M/v8oo3tv+HoGLGBgb3M3QUUIG8QHMWzH30WzOpWlre2rMRHPcdpx0YCM76cgkY+ksEjPgPP5DbZCOYiyLl4WUSCuI6QHD6YT0kK/6pGLJNjXpHdG+qp/cweQ5zshNs855uTwxesVxlo8Q1gEPQmu/xG6Gb0Iycn39mU+0tSA7wNXljOe3JGHRQE2choPkdHtTBZlm/QMweI68I/mPJjmcQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(13003099007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xbZK3M62IW50mqDbQf+e1hcSz30ijPuJq/UC/3EKLZoa0R0rIvGKltDoZVjn1VI4QvKhPST37rDPGluwVsYfjBvGJUELPJT68nEUYqipl5hd86MqTmeWySykCEPVOZSxpMorVLo/jj9PYh3ZB0aMFqCOC63BnwCAh1MAT/D8uEKcg8RUvWwJ2ZIPgq29RJ8eQwqO34n4C85Vz0q3LXskfEnI2GMlnXOBtXeJa2lbEtkCHfmxykB9CPPQGWNWaodMdrVoD7cGHyzA0oZlcPGEx0RT6gi9TlAJvTrff+8vMbHBsBt6fUCD2K8TyrWsTbaabYOETbRshZbGcJPydE2ke6XlneI976Kn2oie3NieZ5cp7AX10TUmpGCL+Xl0VNsYz6KKAnx33obduA9ksx/Sd73udjIB+uJdryjhkhNMkwpk8V/Cf1D+V+AUW819B4AE
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:48:43.8376
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 492e8bc1-8ad6-43d0-3ec7-08df4f90499c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008553.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR10MB4062
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_014857_898967_0C73F122 
X-CRM114-Status: UNSURE (   9.64  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The patternProperties key only matched node names of the form
"name@address" ("^.*@[0-9a-f]+$"). It did not match nodes using the
extra unit-address index used to disambiguate cells sharing the same
reg, e.g. "trim-rd-cc1@1e8,4", causing dtbs_check failures such as:

efuse@44000000 (st,stm32mp25-bsec): Unevaluated properties are not
allowed ('trim-rd-cc1@1e8,4', ...)

Align the regex with the one used in nvmem-deprecated-cells.yaml
("@[0-9a-f]+(,[0-7])?$") so both patternProperties definitions apply
to the same set of node names.

Signed-off-by: Thomas Bourgoin <thomas.bourgoin@foss.st.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v3:
- Collected Conor's Acked-by tag (no code changes).
- Link to v2: https://patch.msgid.link/20261006-stm32-romem-v2-1-f2e156f563c6@foss.st.com

Changes in v2:
- Krzysztof's comment:
  - fix commit message, invalid node names, underscores aren't allowed.
  - split series
- Link to v1: https://patch.msgid.link/20260821-ucpd-host-fusb340-v7-2-rfc-v1-7-c5e27cbc0795@foss.st.com
---
 Documentation/devicetree/bindings/nvmem/st,stm32-romem.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/nvmem/st,stm32-romem.yaml b/Documentation/devicetree/bindings/nvmem/st,stm32-romem.yaml
index ab4cdc4e3614..a9988b1d63f5 100644
--- a/Documentation/devicetree/bindings/nvmem/st,stm32-romem.yaml
+++ b/Documentation/devicetree/bindings/nvmem/st,stm32-romem.yaml
@@ -31,7 +31,7 @@ properties:
     maxItems: 1
 
 patternProperties:
-  "@[0-9a-f]+$":
+  "@[0-9a-f]+(,[0-7])?$":
     type: object
     $ref: layouts/fixed-cell.yaml
     unevaluatedProperties: false

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261006-stm32-romem-87af60196bcf

Best regards,
--  
Fabrice Gasnier <fabrice.gasnier@foss.st.com>


