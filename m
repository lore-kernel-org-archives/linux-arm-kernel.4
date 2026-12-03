Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BD3606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vb9OLZKT;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=O64LaDRm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Nk83+LNjHQP0gUkB3eIUq0362lRRS12WtbbPGRFeXlI=; b=vb9OLZKTVDwOQL84F8yM84Ve6q
	uiLMW2y5m6huw5PkQffRHpqKz/Br4BIBtl6esiGwKuCCsdnAPwWNt/pSVP6/nWp1XIGmVM6rv2YIf
	JvUbaetFvFQ5KOp4bMhWTSE78LWzkU5IOmLxqJL6BJHzfcxt3UcRl2XOa2NT6IDxuo6aME4It6GVD
	HWCLCbr4pWx3cTVCPfJxvJcNJDoXv2KduKUI6xJNWot8OEF0+jvigQiWqKHUcUGZAxajvcBtYqDCv
	uln2ab7GjH133Hfdp+dkWwOXnZh7Sttlxn2hktCZoAotbDX3hEIZ6/phLuw8IcrPHFigBU1E/g6zM
	EG7zqrzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZALJ-0000000FOGj-41Pd;
	Thu, 03 Dec 2026 17:11:37 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZALF-0000000FOFI-0as8
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:11:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JJZPkah/XbjGd67FP6mvVFpwPUWfCPtL9Pje0r0TeRyX6WjD2QqWbGXYLU/Qp5RksPchgFyvneIpOk2ik0oqwzyXa2MQWDchq+xU8swNmmID1c1Oxkh3mJEHbLJG4vk2VBsjtAvsPJVhiMXS5OENHjBDeg2zhtJX5s0gEicnrts6zvP1mSJcxFqNJlyclnEx7ZR++FO/16CEtKiTLjoKfZtvKLhSD2laHQw60aN8e3X+HYakMzPACd3IbQpFwktXDHKJvKYVUfy93/gPi+yE/ribqCTS3unrdHcTvFkEJHeAMgqNExugPQdofk21LsUBknOvMd44Ek0LUB8wZzZXYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nk83+LNjHQP0gUkB3eIUq0362lRRS12WtbbPGRFeXlI=;
 b=c1U1j7H64Onv81IE94OtsovntP5VNLeU7lli3JlJ7Ww5CHUTn0v09iuM106uyZxN85IxOyizUUxVwAUgCsOWamd78PnLGshGZE/UuBLC3cgkqWAigoBvecROk3gPKYVIbwuo9woRU/Vo09s2zxrpRJR1QsziIDGfycKM/dWQHTHSXAR99lb2/wAc7DyU1hOMRSGsMntugiIlDcqxTy9QXFgUQ1uzNF/TDPvQdLWA6upYkv4qFJ05z3yzq9j+84K3YSYq0L3i2mzlZ16aoadWWHFbbL/p33lgv7mV73D+39jJhwmzudMArVc/e4Sj3dWOsOT5qIC7J83NTykVg5gKlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 91.26.50.189) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=phytec.de;
 dmarc=fail (p=quarantine sp=quarantine pct=100) action=quarantine
 header.from=phytec.de; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nk83+LNjHQP0gUkB3eIUq0362lRRS12WtbbPGRFeXlI=;
 b=O64LaDRmrymc8B9ANkm+x5G9k56GFTptAW4zR1nsxmfnCUpDWcJHdWZUDA5dbINVBbTkwnXie/iPvCZYpfvKHHnPzW9yjD9XNBOkFsT3xtjSjj3g3phA1EPUNYrFFnlZ3TdriiWWbWc4Pycg2jTHDgUjvYNaiNuOyfYXbgTD1QmByV4hzfl7Lke3yz80NqISzExS0p98vOq5JdxbGD4bAkXznmmyJTx8nKxJmgGi7itv7WG2AdX5GBpf37LXpmCO4vOVRZPnZvGK/J2fyeY0hrTnnrfcTM85FsIh8KUxMT/LpfzXtTqzwhCjwSz+KG2AQy3uc8HXAhk04/EMAHMzDg==
Received: from PA7P264CA0387.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:399::29)
 by AMBP195MB2901.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:6a2::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:11:28 +0000
Received: from MI3PEPF00008480.eurprd02.prod.outlook.com
 (2603:10a6:102:399:cafe::5b) by PA7P264CA0387.outlook.office365.com
 (2603:10a6:102:399::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:11:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 MI3PEPF00008480.mail.protection.outlook.com (10.167.240.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:11:28 +0000
Received: from llp-stoidner.phytec.de (172.25.39.157) by Postix.phytec.de
 (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 18:11:27 +0100
From: Christoph Stoidner <c.stoidner@phytec.de>
To: <linux-arm-kernel@lists.infradead.org>
CC: Christoph Stoidner <c.stoidner@phytec.de>, <devicetree@vger.kernel.org>
Subject: [PATCH] arch: arm64: freescale: imx93: libra: Update LED driver
Date: Thu, 3 Dec 2026 18:11:06 +0100
Message-ID: <20261203171106.130070-1-c.stoidner@phytec.de>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008480:EE_|AMBP195MB2901:EE_
X-MS-Office365-Filtering-Correlation-Id: ccb72a55-64fc-42da-ac42-08df5160781a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|18002099003|261009223027099003|56012099006|10067099003|261021123027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: VfrZOaFxkyka3i9XIvjgqT5T4cVl0ydSVUx07uW58kccN0Orl9Ki9NK6h/sJ5Qm2X6VKKox13QdfQofgRquVANfJhLJvAJ2axPUtS9tMx5EbrWG+GUhUWQ8ybiBAAsVQQZRBd+YiTi+HW02puEmTMXH/D7fYvQbKyPTdXn3Ii105rDJWglNookPwAQXbm/d05BYFoP9EoXnKDkXn0sSrDFpR3vT6gq1O3igk7pFKKw2weL5u9Mv9HRvfbr7edVWoeTwRp0tMcF6qg1V0V1n1bX580kU2oC/UAK4rq89e7u9mX/+D11YYzEAc0efyZvsacj2i+CRbKLQrrU/rJll4seHC/vWAbLPCco5lIgT1F3cVfGvGhb7K2i9EjW9JsiN6DDTX+LzOoeXHM/Q+va/Bzw4X9cE26g3jh2NgaUU53jxuSkjkaM9eTB8/xE+6tlhl5xANltz3H74AuZ8BRzcaC7pCJgtMxPHNLf/HZIB9wul7ovarYPWaH1VrMz8XRoF4KAovp4qo3GJkpbbza8+NH0kh+Y56fFZT03DRhjkw4ky0XC31B/549QNvDXzxzEczgMTdHCw/0a19teQg5zPLbq7UoP2GIv/2oqAvOzcHNcPxvaPH8WOqNbUxr1fBOHO19zviSq3/H6eOqNQ5+0Hxuhh2dlxr7RJ3YqmuWxOy5vZrw4V+6v4k+kiBPR8XF119Am3cdYpEhQzOjehKG2qwGA==
X-Forefront-Antispam-Report: CIP:91.26.50.189;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:Postix.phytec.de;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(18002099003)(261009223027099003)(56012099006)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: h2mGW2IhlvWuOy99JjWGHrIstmtVxpLIghdmM7cciNxOaa2gVkT9XzI5pY2ZWV2JiJ/rcZiPojhFjjA4npTboYxmH4Jrys5ifX9xMFuaPVEP4yOqydBJwGz0oqga++jeP7gjkGyVqfDboYDMmcS2VE8f1C9WBM02dly0plgn1LspZfjBYD5lQbcDGX4g/f/oRnBm26/+iJOOS/FTtpbIX+YxN5pslvbZOyyqUDx8jamlxXNiMWumcrktk8Um2ykOOvH3wX43sHMjgbA/6CYELZcWX8LSEPAVwd3WXpXBO54Y3zQEs5oakhKmE0Xk+ac+wDvU/acCkySDoo1q7lxwWhwqzzRx+69XbQZuOiGIKQMgrJxHz+IgeeTR1oZL6lqfdxnZquotVAUlFJQgQWbGrv+2GkB/PQhE5FWVpEasWnO9SK8n/JA4in3AlG5Par/7
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:11:28.3106
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ccb72a55-64fc-42da-ac42-08df5160781a
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29;Ip=[91.26.50.189];Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008480.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBP195MB2901
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_091133_196758_E99A35DB 
X-CRM114-Status: GOOD (  11.21  )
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

The previous LED driver of the imx93 libra board is end of life and is
being replaced by the PCA9632. The new chip uses the same driver as the
previously one. Changing the compatible string to reflect the new chip.

Cc: devicetree@vger.kernel.org
Signed-off-by: Christoph Stoidner <c.stoidner@phytec.de>
---
 arch/arm64/boot/dts/freescale/imx93-phyflex-libra-rdk.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx93-phyflex-libra-rdk.dts b/arch/arm64/boot/dts/freescale/imx93-phyflex-libra-rdk.dts
index 4f59093b42d9..5f85e2a79838 100644
--- a/arch/arm64/boot/dts/freescale/imx93-phyflex-libra-rdk.dts
+++ b/arch/arm64/boot/dts/freescale/imx93-phyflex-libra-rdk.dts
@@ -307,7 +307,7 @@ gpio_expander2: gpio@21 {
 	};
 
 	led-controller@62 {
-		compatible = "nxp,pca9633";
+		compatible = "nxp,pca9632";
 		reg = <0x62>;
 		#address-cells = <1>;
 		#size-cells = <0>;
-- 
2.43.0


