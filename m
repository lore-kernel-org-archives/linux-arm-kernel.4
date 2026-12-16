Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE42C606A326
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oSJxC3Yr;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=oFsEyLDB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HJwpUlfsvLzzv07byXV1cDFLzpC+Al5KEYkzwPLKU4k=; b=oSJxC3YrCQYxyK
	iT+ZnN2Ce2VZnGJ67qhKbeFr9980xE+bzxB/W22dQ3iF7EdDM9ot8PfSuTFqpe+DIJXLhmUTVD1mp
	m0r1vNq3lSLBiexNpS7onUVvEwXpqywYrsHvi2Zzs4aKkf4lQgsnKehlMcOK4O2kka/X2tEdc5LkC
	kSINg+Z7l9U/zu9urdi4ClWc17xibV1uT0M46qE0GjMM/VE0Tw9U85ZnqiRDYN3d9jyGAly7/R18m
	KFPsIdPnHOOdrW/Ll1bet5SXX2TjC3S7Ds73yUHecCN0iVPSSbi09Z0ix0G88pkUxBty0xHhGsXyG
	xkyBn7hHvMI6kugUBlQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkxB-0000000D4dk-0Kgk;
	Wed, 16 Dec 2026 09:05:41 +0000
Received: from mail-westusazlp170120002.outbound.protection.outlook.com ([2a01:111:f403:c001::2] helo=SJ2PR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkwz-0000000D4Su-068D
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:05:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NIpOqJz3oho08M/1iTdYQV2vDgEz0PsR9RnK0ytwqKb0sPMiO7XvvgqukKSGy82GlVseSYWdDJ7ZuvbP5rHLCZrtmVlFaeEt7jMV/2rJ6ikSCdRTdzlFOyG4fpZQI9y2ZHcGlH9zLsuVuYPC5t0VuiLKLyYuQFq2hqRiz8JgGBEDePbkpCWLXCbZZMIBNKaRDrxTp9juhzviL1LNq08Z/azNvTKBxsGjb/+b/nbqnybSqiVu3KYtxTzg1XSTC7pO6Z0rR40Z+T9RTSIEgiinx6EQD6KAnmZNUV3FwVrVyP477/WyKONmobG9/hQJ/R7ekpycoLC6KRKWTDs4c+Hlvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HJwpUlfsvLzzv07byXV1cDFLzpC+Al5KEYkzwPLKU4k=;
 b=dEb2hwJnOSkXPD+z0t79cMd/Txx5bMj3j7PZTAyMR1mnfBZUkvCVacYJquUOHYjxXhSWsKD2uhU/4FetjWE509rBuCz88wL1rysgtsCIPC7xpTvZcozdsSTeIN1RfnF9cH3pxn4NXDfn4uNo9ay3gMXVmsV5Hifuens1V1rH7fGONZhGxBKUjECzxXffwuyH33J23zTfrQBVoq2oSlf2dnv3I+d0G+CuGTSWvMiKW9ZrtZQp8/YbsA7+8yhcaC/mcboObp1KEE9GVpvl2iJtTpaw21+tCIZ+AdeOX4NwXaw2NtJBny4W0wyxhcCEQiFm4PNcef3aIeN/I0IMgafZ3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=amd.com smtp.mailfrom=axiado.com; dmarc=none
 action=none header.from=axiado.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HJwpUlfsvLzzv07byXV1cDFLzpC+Al5KEYkzwPLKU4k=;
 b=oFsEyLDBFB3QuQCR1p4j3HF+H8G1VegQlDmmJFu8bEXW5YdOu9D4G/45tQburppCnMVDYPi3a2MfyAaUBFuhUUmb5CGnldUBVSyZ+VO9jozpDRevrBHaltkD4SNrR4nxl4mTMqDbLxToHhBeRuMacF0W4bth0vlvlNc6XmKsMiYCrv38Lt+qQhIjKLiiDldWc7alzu0J0TGPHIrWKp/8NX6rkIj/hzyUeAaMlI1pp5osGnulOsMEIZPoKpSk+bzhAtly/et5ZtpFwbRvxxGgGE+y4j2lgsJ8EpoLnhK7q39O6Vd4g0zbNE5Vrzv4gM0anuQIeG4EfrgJbzrayciqSw==
Received: from BL1PR13CA0097.namprd13.prod.outlook.com (2603:10b6:208:2b9::12)
 by LVUPR18MB988356.namprd18.prod.outlook.com (2603:10b6:408:3a2::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 09:05:22 +0000
Received: from BL4PEPF000003F3.namprd04.prod.outlook.com
 (2603:10b6:208:2b9:cafe::21) by BL1PR13CA0097.outlook.office365.com
 (2603:10b6:208:2b9::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 09:05:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114) smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com;
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 BL4PEPF000003F3.mail.protection.outlook.com (10.167.249.7) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 09:05:22 +0000
Received: from axz-uw1-build-vm02.corp.axiado.com (unknown [10.14.1.22])
	by smtp.corp.axiado.com (Postfix) with ESMTPS id 751ED40BFE04;
	Wed, 16 Dec 2026 01:05:21 -0800 (PST)
From: Swark Yang <syang@axiado.com>
Date: Wed, 16 Dec 2026 01:05:15 -0800
Subject: [PATCH v5 2/2] i2c: cadence: Add support for Axiado AX3000 and
 AX3005
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-axiado-ax3000-cadence-i2c-support-v5-2-1bee67d20069@axiado.com>
References: <20261216-axiado-ax3000-cadence-i2c-support-v5-0-1bee67d20069@axiado.com>
In-Reply-To: <20261216-axiado-ax3000-cadence-i2c-support-v5-0-1bee67d20069@axiado.com>
To: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 openbmc@lists.ozlabs.org, Swark Yang <syang@axiado.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3319; i=syang@axiado.com;
 h=from:subject:message-id; bh=Pn4oOb91Iz99einIRGMX2Wn/xpQUSF0f5qkvWHhPUqg=;
 b=owGbwMvMwCHWlWK8+EozbyzjabUkhmylkMAvrtzutoK87ZuaGAULmgrS17DGXn72QHBb3eYg0
 9JfAvM7SlkYxDgYZMUUWb7qfMs/mat9r3PvylKYOaxMIEMYuDgFYCLJTxn+cETnriwJbw1ikJjf
 90V5V/mdpK60E/Llr0JX/TpqsfT8c4b/ecWqwvML1+TKT+X4V6N6QzlbKCzGLcVIboll7JqZYpU
 sAA==
X-Developer-Key: i=syang@axiado.com; a=openpgp;
 fpr=F52CF66FC96D2BDE89BDA9758A6433A3D4830D5D
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F3:EE_|LVUPR18MB988356:EE_
X-MS-Office365-Filtering-Correlation-Id: 100ae779-b176-4873-9883-08df5b53b728
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|36860700016|23010399003|34070700014|1800799024|376014|7416014|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261026121527099003|261102123227099003|6133799003|261009223027099003|56012099006|261009221227099003|3023799007;
X-Microsoft-Antispam-Message-Info: eRaJPlaHb+kjUgsU7anRy1qCiw5VOrzgCsS5ozksrOob6BDLqrRY0GOaC64KSR0+MJwQOMhKMCo9SkM0Qn2JFX3J7/R00sjOA6noboT2/2iihXNipGQGm/ErghChEbngXjhsuzd4AvZuulrgO83nRRdZpCgJY0wiJGn7htIYZvqB3cCFhFyBkiTHkN3gfFgWTZjFrSppz5Dwvsxxt/9iKUVAupGuT8F14ajuHAWysDQQ/D92PHlNP8b4bs0pJJJiFpBH3bAXfo10YhSZWOi/i75SfcC6VIR63usXlHowqEsg8l/shKgqLDCf4tXPC0C/asPHf0ceXPnOICD1kQ4Ut5qZE+LxsU5nH9/eEL3pEb2FZEcDbnVd6kSxi1c9xEFxrautHp3jLUEXrsW9kYq+hifXIOH8PAtkKQfXyNzokhRv6AbMfTvykwanaFJJHjTAFtiJNI//GEerEAn7JV5BCAuLOg6LUVxnRBqIfa/iJuBE2/xKNY4eP+pUC+qwRYO9nt72mpzFhrbgVgLMMPx8pmPUO8WZv2aX6Bh4L9QjOhKQCfF/hRMKvRh5oGaoTvj7OnW5z/zxpUULpFIYYi1i8CoQGdRJuJRGLz6C6C1GXf/BSdsb+rsoVOYrboOaozmloluYGCVjbj3P1NBlfHegErkWWJ0X0kcsQ0hP/5kDA5xRCG/HENMi5W1ZNWO5NML+RNYyaJQ6oSHIl5FGnPmopw==
X-Forefront-Antispam-Report: CIP:64.62.143.114;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtp.corp.axiado.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(34070700014)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261026121527099003)(261102123227099003)(6133799003)(261009223027099003)(56012099006)(261009221227099003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 94HuS5Yup4GoTrH5iaKow16EhQZ/j3LjR7R2FygYUMj0idoOsJWzHSpnTqMk8LC5oRmoYkY+zAWvtwyADmRoPQwftbJbVlXZwD4BOK+v7Iy9J0XnWsRwH6cKGKiFxJwzhAmL12VxcFwqN4AUvZANj+0zCZ8bWkCoYNxzSu5DfH4sVRYNN8E51C7imoS0I22jLmNWScEwxfQGSrts7ZqYGKQCx1bu0Qm74RRjxyUa75nA2QYkOgsRYMDSDz7orO5YAPMesA3kbOqRt0rG5NNl7/D0jJN0meH+1nI6tVm1267Dzh629kUOi1U54ljwzYrDwsk93z2Dc/qLkEWYh4zHXwhQkpbqA77RGKig2tABQoVOU+cGXERY4ArjqGT6qLc3nF+B0otTIxrzIDBlWGRR1Z88ur6LNK3YrAGW5h5ReMMi9pvM52gfxI/LKDOSQhmt
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:05:22.1493
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 100ae779-b176-4873-9883-08df5b53b728
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7;Ip=[64.62.143.114];Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource: BL4PEPF000003F3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR18MB988356
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_010529_082332_5EF4A459 
X-CRM114-Status: GOOD (  15.77  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Axiado AX3000 and AX3005 SoCs integrate a Cadence I2C controller
that supports SMBus Quick Write.

Match the "axiado,ax3000-i2c" and "axiado,ax3005-i2c" compatibles and
add a new quirk CDNS_I2C_ENABLE_SMBUS_QUICK to enable this
functionality. This allows the controller to support
I2C_FUNC_SMBUS_QUICK, enabling features such as bus scanning
via SMBus Quick Write.

Additionally, enabling SMBus Quick emulation in the I2C core exposes
the controller to potential 0-length reads. Because the Cadence IP
does not natively support 0-length reads (writing 0 to the transfer
size register leaves the hardware in an unsupported state), also
populate the adapter quirks with I2C_AQ_NO_ZERO_LEN_READ.
This ensures 0-length reads are safely rejected by the core, preventing
potential bus hangs.

Signed-off-by: Swark Yang <syang@axiado.com>
---
 drivers/i2c/busses/i2c-cadence.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 0c6887da47d1..8c595d155e81 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -128,6 +128,7 @@
 #define CDNS_I2C_TIMEOUT_MAX	0xFF
 
 #define CDNS_I2C_BROKEN_HOLD_BIT	BIT(0)
+#define CDNS_I2C_ENABLE_SMBUS_QUICK	BIT(1)
 #define CDNS_I2C_POLL_US	100000
 #define CDNS_I2C_POLL_US_ATOMIC	10
 #define CDNS_I2C_TIMEOUT_US	500000
@@ -1175,10 +1176,14 @@ static int cdns_i2c_master_xfer_atomic(struct i2c_adapter *adap, struct i2c_msg
  */
 static u32 cdns_i2c_func(struct i2c_adapter *adap)
 {
+	struct cdns_i2c *id = adap->algo_data;
 	u32 func = I2C_FUNC_I2C | I2C_FUNC_10BIT_ADDR |
 			(I2C_FUNC_SMBUS_EMUL & ~I2C_FUNC_SMBUS_QUICK) |
 			I2C_FUNC_SMBUS_BLOCK_DATA;
 
+	if (id->quirks & CDNS_I2C_ENABLE_SMBUS_QUICK)
+		func |= I2C_FUNC_SMBUS_QUICK;
+
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
 	func |= I2C_FUNC_SLAVE;
 #endif
@@ -1442,9 +1447,25 @@ static const struct cdns_platform_data r1p10_i2c_def = {
 	.quirks = CDNS_I2C_BROKEN_HOLD_BIT,
 };
 
+static const struct cdns_platform_data ax3000_i2c_def = {
+	.quirks = CDNS_I2C_ENABLE_SMBUS_QUICK,
+};
+
+/*
+ * The controller does not support zero-length reads. Enabling SMBus Quick
+ * commands would otherwise let the core emulate a Quick read as a zero-length
+ * read message, which writes 0 to the transfer size register and leaves the
+ * hardware in an unsupported state. Reject such transfers in the core.
+ */
+static const struct i2c_adapter_quirks cdns_i2c_quirks = {
+	.flags = I2C_AQ_NO_ZERO_LEN_READ,
+};
+
 static const struct of_device_id cdns_i2c_of_match[] = {
 	{ .compatible = "cdns,i2c-r1p10", .data = &r1p10_i2c_def },
 	{ .compatible = "cdns,i2c-r1p14",},
+	{ .compatible = "axiado,ax3000-i2c", .data = &ax3000_i2c_def },
+	{ .compatible = "axiado,ax3005-i2c", .data = &ax3000_i2c_def },
 	{ /* end of table */ }
 };
 MODULE_DEVICE_TABLE(of, cdns_i2c_of_match);
@@ -1510,6 +1531,9 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 		id->quirks = data->quirks;
 	}
 
+	if (id->quirks & CDNS_I2C_ENABLE_SMBUS_QUICK)
+		id->adap.quirks = &cdns_i2c_quirks;
+
 	id->rinfo.pinctrl = devm_pinctrl_get(&pdev->dev);
 	if (IS_ERR(id->rinfo.pinctrl)) {
 		int err = PTR_ERR(id->rinfo.pinctrl);

-- 
2.34.1


