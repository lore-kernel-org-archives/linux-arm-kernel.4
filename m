Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28F1606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dY6bdVdM;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=O4eLMmQJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R9oqPZsSrXlL4VMI8sNk87y5Lu6nQkwjhk3beWg5Vcc=; b=dY6bdVdM+7BFQ2
	S4yW5T5PD+NFiCEJpJdgwjumjP0g1rufSsi96tiALoA5ZEhk18tUETcRe9QmFPEItmn9sYaXegpkZ
	mfGsZWPqYhIIRrvZxCh+xGVZzW4ZFmYARTna03ZlEW9BR0imSaQtUVFvNCnKmoApo+MZTleTiqjqN
	ZxaJ/KjMo1dcaS0VX/j4e8fzw3jxH6aQlLCJNGjctZ/2rVr/2rcr4Pn1j5YtEnFh4b8o/kzhY4SwV
	VAqPpb8+kiasEmndTHqdNxl55obO64leOdWKrKGX8OoSgwQ0HOXjK46NcYNI1QhGYIIfdtZk1YnKd
	fS5YbAKcudEd6hE69hvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAyK-0000000FVDS-1xoe;
	Thu, 03 Dec 2026 17:51:56 +0000
Received: from mail-northeuropeazon11022105.outbound.protection.outlook.com ([52.101.66.105] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAyC-0000000FV5u-1dcF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:51:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vnDP/jRfBXEz8gJVzglfXPZmrCEoNpnZQuS/JHsl22jH0DEZoVzzfE1O15GKFnYeLI+Ymk9wEZx5DBybfNT6JYc4aqX678b1cA53e/dXeTdcfq1oihqgwI7gs8gcAZrgQ8321xemtkNW7rQhMbmCINUKi4K3s8g62QpuJz7y+XqbCLnuVd/KOOklYh/FBmJyL8Mjx07NSjlcbNE5Kaal8RcgmxnEr1L9EX+RSXFPHYaCaJ7d0AphGOg+VQmSs2OYHf800/kdX4deTQX4flURlzeI/rHIp1SePZ96pwR5T90NJy7vfH8hKDxhAV2p3Bs/joOh7lH9KFU+jVZ5+zVtPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R9oqPZsSrXlL4VMI8sNk87y5Lu6nQkwjhk3beWg5Vcc=;
 b=asMnHvpXjoKLs6JMMTnfGJ9PAKZtllEwxYRYAoLA/hqszBJ3eYZJiOMPqY9WDwdgtlttND/aRv+B5yOEEx943lgXfgwUMTk7HCqsRikS4+INaSOto+3PrGEcqj3rLO5GEe+eQx/MPcVbrv+rLhxMP275rPyEHZcRGCz56Px5rAWUAlySEOuX/SuWDUGFQ0NYvoqIPmeTXgAtugCZU9m9mEupfBePiIUUOSOP/DmTJF5O2qxNu0BHtB/c7eYuTLGdEMLskNXYBYlXp/tE2cliBkL4QaM84sNXV5tsSrLfv4hqf22hk+zjwCVsjc5DWBCBzunpc2SDizNcGXyI2LX72w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 91.26.50.189) smtp.rcpttodomain=kernel.org smtp.mailfrom=phytec.de;
 dmarc=fail (p=quarantine sp=quarantine pct=100) action=quarantine
 header.from=phytec.de; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R9oqPZsSrXlL4VMI8sNk87y5Lu6nQkwjhk3beWg5Vcc=;
 b=O4eLMmQJg+SWgk9xs8YWOaqssHBOYudfVLFk93MyyTqmQolyR1gvEY1rAZxoMQLn9ZOKIX4QQi5dygwCEjC0ZwZv4Z4YksrjQFxGnBd1vnCK0DcymyAJK5MFYtir//diAyR/JRBGAvf9KWL2BhElgDzSuhna57QO76GIjESnrA3tuud2kMRz8HLsgqN1qSToNt9Kg7ibqIZJ6UoucVA/uFmcwnt3DC1dJUytFubHJBM4w9B/fidIpAeB2I3bj9TPIf+39+Ki8oZke2XiPKHR9k1Xc8soanP6WAuWHaVWrOjAwVq+jQodJvzcD1ucx4yiL35jtuppj14BKf5s9akCqw==
Received: from DUZPR01CA0224.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::20) by MI9P195MB470791.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:290:b5::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:51:43 +0000
Received: from DB1PEPF000509E3.eurprd03.prod.outlook.com
 (2603:10a6:10:4b4:cafe::4e) by DUZPR01CA0224.outlook.office365.com
 (2603:10a6:10:4b4::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:51:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 DB1PEPF000509E3.mail.protection.outlook.com (10.167.242.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:51:42 +0000
Received: from llp-hahn.hahn.test (172.25.39.126) by Postix.phytec.de
 (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 18:51:39 +0100
From: Benjamin Hahn <B.Hahn@phytec.de>
Date: Thu, 3 Dec 2026 18:51:25 +0100
Subject: [PATCH v4 6/6] dt-bindings: arm: fsl: remove outdated PHYTEC
 i.MX95 FPSC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261203-wip-bhahn-imx95_upstreaming-v4-6-c5e940fb8e1a@phytec.de>
References: <20261203-wip-bhahn-imx95_upstreaming-v4-0-c5e940fb8e1a@phytec.de>
In-Reply-To: <20261203-wip-bhahn-imx95_upstreaming-v4-0-c5e940fb8e1a@phytec.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawnguo@kernel.org>, Frank Li
	<Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>,
	Yannic Moog <y.moog@phytec.de>
CC: <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<imx@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<upstream@lists.phytec.de>, Benjamin Hahn <B.Hahn@phytec.de>, Conor Dooley
	<conor.dooley@microchip.com>
X-Mailer: b4 0.16.1-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796320290; l=1635;
 i=B.Hahn@phytec.de; s=20240126; h=from:subject:message-id;
 bh=0/c2I/TD30KD+sWSuZkQ55WEbbBNvUKzudOn69lzXKQ=;
 b=ZZjdMIuPx/lr5C5N5YUf99b75q3+GLMXrV6CPNwXJUbcrj6fRaXM7iqWCTG2i+a7Pf0HfgSOA
 +4H4+3c9unNB9fWOwiO3pNyavWKqS2pk9cA4w3xdZYRleZm1n1ZrrOm
X-Developer-Key: i=B.Hahn@phytec.de; a=ed25519;
 pk=r04clMulHz6S6js6elPBA+U+zVdDAqJyEyoNd8I3pSw=
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E3:EE_|MI9P195MB470791:EE_
X-MS-Office365-Filtering-Correlation-Id: e43a34e2-ca90-4e02-c7a0-08df51661730
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261026121527099003|261021123027099003|261009223027099003|22082099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 4jhHpYQ6VUspUuYJL3hUJaZIMpR9eTfX4cv0K4+NfqIkpMzTRxHRyp/uXf2Y+vw6rs+KU7FoMkPCeU+I3RAmIvsLMm/i5cflJ+MAV80Ibkkut2ZwjW4VH5m2+iJyH8tPw5mkFqsmXWhMJ4aOpVLsXzwM9g7Gw+5eygLOX+MJ5PrrSdJ3iFPx9xSq5byytYytpXQBxeEc/F+iAi3LyL47BsTGcB7C/AXamL4ETTIiw79Rj3GS0u6BUFKmhwkWNeFzDd1hQvi9bsTWiK5z/BQq5Mbx6PdXuynSc3rgcL3zvhjvn+tU1JBmcjfh1SXx9uyuZWwCpyvH5/Hs9f5tmowxFvQLNax/ywFNzkzC/OwvYgquJn2159bYKEgMxw+reQx1/ulH+JxtsjR3imdO3HJ7VNh7jQMcd16UO4D8a28CTF1MPyRuETWb5Y5I7mhCWYYAVX1KMwrJWl9vmuS6jhdP5Mct8jifBmIgx3W3m6gbt1Yrxw4HosNvak8B7D9YfSRbD1M0bZNhoLY7f/f9laQtTxxE3ICyTp7CHhAe+eg0MH5U5jcgMc2VJnivyiTfH9K/y8Z6wXJSlUEzb18C0y2MLNedgaOIbWNat/ss5CTOyFoXbCnCskkseHfSoEKzUThqWhEkl0r29azf2RlSHr0Fl63QtyLeAIVRcFmK2G+JSr3MWXlFO/FI7EV5YDQwMz+2IRhs/4H96WKfyaLQ6xPMZA==
X-Forefront-Antispam-Report: CIP:91.26.50.189;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:Postix.phytec.de;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261026121527099003)(261021123027099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Aid0O5rZ2BY4UUIpzOb/XNhQJPKUwfs+k0zu2zcRqZEeGzY4eOa9Ee72e/M50vZzXAXhRVc20yL0UtGaykHpdxFY1TGOHdYDLp9AkjODlvz8hgyGQEIgXpi4jkaoXRgqhsaEREKvKMPHg2dzAuW1ALeUh5pr7cCZXGk4RlqNCmcIbJEoVbF2lHSJLFxvzhFwZiWueuKzrdf4IdSILf1//geCuNcYhQo9Cq/UPoewfLhV9eMi2hxaF7DlaEOUXKnBciyNtnp9mgGBADGzOr/ypC/W21LEosedM/CVgS2ufSOe4/hiDicrf7jV+s+XrdqXVpn8Wg2p8ByOnKlBmWNNcKeYhwYw2iRQnXieGWeVOz54h0uhKjkafrB6ksjDd2AcU9ylv1PKtReX+HxL8WY+YDy4f9hM432jFpo6OscBFqk32dby9Gjb/cK1lOHWypa+
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:51:42.6739
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e43a34e2-ca90-4e02-c7a0-08df51661730
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29;Ip=[91.26.50.189];Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E3.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9P195MB470791
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_095148_479481_B7DAB4B7 
X-CRM114-Status: UNSURE (   7.42  )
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

Remove the "phytec,imx95-libra-rdk-fpsc" and "phytec,imx95-phycore-fpsc"
compatibles from the fsl.yaml schema. They were used only by the Alpha
hardware version of the Libra RDK (1618.0) and phyCORE-i.MX 95 FPSC SoM
(1620.1) built on i.MX95 silicon revision A1. That hardware is EOL and
it is superseded by the phyFLEX-i.MX 95 Libra RDK (1618.2) and the
phyFLEX-i.MX 95 FPSC-Gamma SoM (1620.3), which use the
"phytec,imx95-phyflex-libra-rdk" and "phytec,imx95-phyflex-fpsc-g"
compatibles.

The corresponding devicetree sources are removed in the preceding
"dts: imx95-libra-rdk-fpsc: remove devicetree for old Libra" commit.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Benjamin Hahn <B.Hahn@phytec.de>
---
 Documentation/devicetree/bindings/arm/fsl.yaml | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index 8bbc4b6da3f6..ec0ef6d1f772 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -1626,13 +1626,6 @@ properties:
           - const: adlink,lec-imx95           # LEC-iMX95 SMARC module
           - const: fsl,imx95
 
-      - description: PHYTEC i.MX 95 FPSC based Boards
-        items:
-          - enum:
-              - phytec,imx95-libra-rdk-fpsc   # Libra-i.MX 95 FPSC
-          - const: phytec,imx95-phycore-fpsc  # phyCORE-i.MX 95 FPSC
-          - const: fsl,imx95
-
       - description: PHYTEC phyFLEX-i.MX95 FPSC-Gamma SoM based boards
         items:
           - enum:

-- 
2.53.0


