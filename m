Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A2A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 06:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HUZI+XID;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y3Z5KRuV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+LEt6XkpXHXt2MU3H9mH2L3SCtvZQM5n9ZdeJa4wTus=; b=HUZI+XID5rAaGv
	EzCnPDomOKGB1FBx1nebj6UqqsOxhDfx0U78zDOwHenjyr1EZOVTcGDijTbR+AD5drwlUSfamAOmb
	nUJe58DNhK7o4pOHL0wzTntohtGZpu0bSgAMcMbksHiO00ox3Yo/S6s33LtGHqYVRCmOKE7jMyl9D
	9O17VC1SlS69eVoMjF8Z+WZq1wixakr5Y0Q1vdprRq3XEfnLtbNsqUY7l75NHCqeyuVgltaxbDWpK
	n+P4LhTYjUWZ4rMrotAXhmiHW0E4aaW8ugtqyJxKynPEKC6l39OcTSHC/suyqt84ZbwiLf19lEX6J
	vJctwaCNiO4eNlhre2Zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xftMD-00000009pYM-3eTg;
	Tue, 22 Dec 2026 06:28:21 +0000
Received: from mail-southcentralusazlp170130001.outbound.protection.outlook.com ([2a01:111:f403:c10c::1] helo=SA9PR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xftLi-00000009pLn-3xVe
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 06:27:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W0JQp8iS69z7vMXrN+2f3Vdf3iN8yZUFsV+E7VmXkY68kFmSfDWDyF7kedvM2nl+fAscf1oMc80oY0kcbF8tGkA0uSQ+KlI/orozfYAEfxv7+A6mXMZDgMNMoDL79pDzIGrMWzNEUvzzyvYtX/7nE73LPxYOMgFdcqYINYTpv/0vanvcPaeyyJPeGcuOVYmcW/IZfJTxCFBHGefYZS2SoXY0zc+KrDBG3l4TP+KGzAnQcnc9JSONnEFJnKw2Ylt50pdJYepprYEaD+UhnbdRJg5uNKxXxkBCLWyqXh8WPj1BzKk9q2Uz2LswvzIvqyqYhP8YgjeTipSFczvDe6unSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+LEt6XkpXHXt2MU3H9mH2L3SCtvZQM5n9ZdeJa4wTus=;
 b=sg7zFfgz2de/Aena4Xlc67v68tFs6lqG7QwP4swC6X2thcQtF1XJB3pziiTTLviyBVhao/4pdOo+lWlzJlnUW/7/ALNzvGW1FLyA78Xbhr1wu7e5kCTjx+AeYMCQDC83VOilmX5LzEzSU2KhyMjv/E6FIPPVglnFeK4qJY7L/inLJ/ifsP/t4x/Njd4CnWs57aRBdiv/W65YBwZoLSiypKDgQdg1+KVKKFarhyXFDgmv8wSEUGbMMwyztxar1Nm5KB5rlCpd5TzRvr/POjUyJS4LNbZhwtm0EMJUqL3Q2PYs4Op9trjlAQzGw2xDVJ70OD0Nif5LhGkhvipbJ5+jxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+LEt6XkpXHXt2MU3H9mH2L3SCtvZQM5n9ZdeJa4wTus=;
 b=y3Z5KRuVZOUt0WWaknVQAJJrXSnW7XUUD9RbVAFMbvsMLfBxKn8ZfpOa2eElgbHDu1ebfdRtFeFpi9wOJ7wM8KCe0uGWSOjka6opNz4UiiWDdX/w16Ob34b62Qnxw1z/dCeJdmwjVno6V6QUSJgwjEmB5ktplpz4UouN9LNqIpY=
Received: from SJ0PR13CA0112.namprd13.prod.outlook.com (2603:10b6:a03:2c5::27)
 by PH7PR12MB5733.namprd12.prod.outlook.com (2603:10b6:510:1e0::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 06:27:42 +0000
Received: from PH4PEPF0000B60B.namprd21.prod.outlook.com
 (2603:10b6:a03:2c5:cafe::50) by SJ0PR13CA0112.outlook.office365.com
 (2603:10b6:a03:2c5::27) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.5 via Frontend
 Transport; Tue, 22 Dec 2026 06:27:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH4PEPF0000B60B.mail.protection.outlook.com (10.167.243.86) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Tue, 22 Dec 2026 06:27:41 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 00:27:41 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 22:27:40 -0800
Received: from xhdappanad40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 00:27:37 -0600
From: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner
	<dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Michal Simek <michal.simek@amd.com>,
	Conall O'Griofa <conall.ogriofa@amd.com>
CC: <linux-iio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, Dileep Kumar Nagavarapu
	<dileepkumar.nagavarapu@amd.com>, Sai Krishna Potthuri
	<sai.krishna.potthuri@amd.com>
Subject: [PATCH v7 4/4] iio: adc: xilinx-xadc: Add I2C interface support
Date: Tue, 22 Dec 2026 11:56:54 +0530
Message-ID: <20261221-togreg-v7-4-543f4ae2a589@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221-togreg-v7-0-543f4ae2a589@amd.com>
References: <20261221-togreg-v7-0-543f4ae2a589@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60B:EE_|PH7PR12MB5733:EE_
X-MS-Office365-Filtering-Correlation-Id: 094edcaf-8c65-4840-2201-08df5ff4aedd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|376014|82310400026|23010399003|20046099003|6133799003|22082099003|18002099003|10067099003|3023799007|261009223027099003|261021123027099003|261102123227099003|261102130727099003|261028144727099003|261021135927099003|261026121527099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 7Ro0sTs57tNj0ohhnE7tU2H2ufnLBS08D1a9l9acXoDBYo3ADzgD/9QqanXL01k1B5ca7Sjt7SB1DvIEx2caLY8FprzXbKRrzpVZljrLo+gqLjE3XOZK4Y0i0nJIiWjg0fIOK+wiqudk4CJnA5FxTcjvRaNGEXFJGzDMNAb+jY2ff8N8RqBXwgunPXh1Tfb0KufZ/NXdsh+nmAE/jLh+Qdbh2Xzm4Ckd4ROgwWH7Lchl16VjoQSQ2qn6sRpHauxUQpRiTM/YZ2yas3/nzAmtJXY5RMdEjczUwMjAzx2ab1pBwc/yk2ho9yVeB4/7/TMAc4wOmt7Py/EdRSV+KgeBHLpZMFbV5WdckCRL09zlACuh/Tts+BtEjGtmT1F97F1jzMoa3DPJ9Uy1EeqzdPSgGswoLOx5U2hmFOBoHusxSzocphS3HASpJMXKezgVfIK1ZoT+1bp7ETBTRsueZxizD8vlDzJZPO8TxagK2UKO1I32zRLSLIKqfZFaKXMsuzk6NH6zntcPXNu3/L9niAq9YQHNrDvmcosZXX6nvc40yVIzajzqCz8ItVIBBbgLT97gWKqWT7PlyaSuROpf4a4FxUvmKJHFzKycboBbfmpa1nmc+NcuIPVrM0qEKqmGM+/4+oIOineCYMu4+R7DG8DwkDRWeeDFHFKKNgv4RqRp6ezOrpgHcYxl3Ba9DSTl0PaLq0hfkridVsqJIrJ3H0soHw==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(20046099003)(6133799003)(22082099003)(18002099003)(10067099003)(3023799007)(261009223027099003)(261021123027099003)(261102123227099003)(261102130727099003)(261028144727099003)(261021135927099003)(261026121527099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ONEijboo7BxwZccwvRlb109iCfrdkNVpmwybEqIU/V07KOlDwtPwLNnTFWnJq4F6vGgbpbCKwrMmQqqy9wZdCVT77TBuKYos0Kuwv+YAFJkcRfcICv5yKowE21Ttx9hYRHljkvmmWWlRuKSjvCXBl2g/9b3GtauN8xGwKV2FKzeMleCow4p4cpky+a1l0zE3jEmzYerbZlNdoS2PTDe7tDxq/c0umS4dRqwZBQDqi0vt00c0nd1SqcChqOa0BfMRa9urrD+vmgAKnSFBBu7sfPSisXpvwiwnobWmPwHOUQ1qIMGor8gGcv28Nd5Ze4t774l2jhl6beeyFItEx9WrQCesoBM1ZFi10fCoRTruW8nDsh0IJ22JhZ78zSc4UYkZOZyZmRtxohuJIEujyyT28IqLMvIWwfD/sxCq5GhB2puLDbNvjayC77S+B5FI01UK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:27:41.8080
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 094edcaf-8c65-4840-2201-08df5ff4aedd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B60B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5733
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_222751_050222_63F412B3 
X-CRM114-Status: GOOD (  27.67  )
X-Spam-Score: -3.0 (---)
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add I2C interface support for Xilinx System Management Wizard IP along
with the existing AXI memory-mapped interface. This support enables
monitoring the voltage and temperature on UltraScale+ devices where the
System Management Wizard is connected via I2C.

I2C path is read-only and supports only the internal System Monitor
channels. These are converted continuously according to the System
Management Wizard hardware configuration, so the driver does not program
the channel sequencer, and VAUX channels and the external mux are not
supported.

Key changes:
- Implement 32-bit DRP (Dynamic Reconfiguration Port) packet format
  as per Xilinx PG185 specification.
- Add separate I2C probe with xadc_i2c_of_match_table to handle same
  compatible string ("xlnx,system-management-wiz-1.3") on I2C bus.
- Handle a missing get_dclk_rate callback in the sampling rate functions
  and hide the sampling frequency attribute, to support interfaces
  without clock control.
- Create separate iio_info structure(xadc_i2c_info) without event
  callbacks for I2C devices
- Add xadc_i2c_read_transaction() to perform the DRP read.
- I2C path still uses xadc_parse_dt() for channel setup, so the
  external mux and xlnx,channels properties are still parsed, and an
  invalid value fails probe. They have no effect on the I2C path, which
  exposes only the internal channels.
- Do not access the device at probe(). I2C path reaches the PL
  SysMon indirectly through a DRP bridge that may not be up at that
  time; a path that is not up shows as an I2C error on the first
  register access, and the next access retries.

Co-developed-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Signed-off-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Signed-off-by: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
---
 drivers/iio/adc/Kconfig                |  15 ++++
 drivers/iio/adc/Makefile               |   1 +
 drivers/iio/adc/xilinx-xadc-core.c     |  52 +++++++++--
 drivers/iio/adc/xilinx-xadc-i2c.c      | 156 +++++++++++++++++++++++++++++++++
 drivers/iio/adc/xilinx-xadc-platform.c |  16 +++-
 drivers/iio/adc/xilinx-xadc.h          |  11 ++-
 6 files changed, 237 insertions(+), 14 deletions(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index b524c9c0a0cf..7fe21cc988c0 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -2242,6 +2242,21 @@ config XILINX_XADC
 	  The driver can also be build as a module. If so, the module will be called
 	  xilinx-xadc.
 
+config XILINX_XADC_I2C
+	tristate "Xilinx System Management Wizard I2C Interface support"
+	depends on I2C
+	select XILINX_XADC_CORE
+	help
+	  Say yes here to allow accessing the System Management
+	  Wizard on UltraScale+ devices via I2C.
+
+	  This provides voltage and temperature monitoring capabilities
+	  through the same IIO sysfs interface, but using I2C communication
+	  protocol.
+
+	  The driver can also be built as a module. If so, the module
+	  will be called xilinx-xadc-i2c.
+
 config XILINX_AMS
 	tristate "Xilinx AMS driver"
 	depends on ARCH_ZYNQMP || COMPILE_TEST
diff --git a/drivers/iio/adc/Makefile b/drivers/iio/adc/Makefile
index 58e60e601222..726093f4de1b 100644
--- a/drivers/iio/adc/Makefile
+++ b/drivers/iio/adc/Makefile
@@ -191,3 +191,4 @@ xilinx-xadc-common-y := xilinx-xadc-core.o xilinx-xadc-events.o
 obj-$(CONFIG_XILINX_XADC_CORE) += xilinx-xadc-common.o
 xilinx-xadc-y := xilinx-xadc-platform.o
 obj-$(CONFIG_XILINX_XADC) += xilinx-xadc.o
+obj-$(CONFIG_XILINX_XADC_I2C) += xilinx-xadc-i2c.o
diff --git a/drivers/iio/adc/xilinx-xadc-core.c b/drivers/iio/adc/xilinx-xadc-core.c
index 7c12a1d94839..eb136a0ec56f 100644
--- a/drivers/iio/adc/xilinx-xadc-core.c
+++ b/drivers/iio/adc/xilinx-xadc-core.c
@@ -198,7 +198,7 @@ static int xadc_power_adc_b(struct xadc *xadc, unsigned int seq_mode)
 	 * non-existing ADC-B powers down the main ADC, so just return and don't
 	 * do anything.
 	 */
-	if (xadc->ops->type == XADC_TYPE_US)
+	if (!xadc->ops->has_adc_b)
 		return 0;
 
 	/* Powerdown the ADC-B when it is not needed. */
@@ -221,7 +221,7 @@ static int xadc_get_seq_mode(struct xadc *xadc, unsigned long scan_mode)
 	unsigned int aux_scan_mode = scan_mode >> 16;
 
 	/* UltraScale has only one ADC and supports only continuous mode */
-	if (xadc->ops->type == XADC_TYPE_US)
+	if (!xadc->ops->has_adc_b)
 		return XADC_CONF1_SEQ_CONTINUOUS;
 
 	if (xadc->external_mux_mode == XADC_EXTERNAL_MUX_DUAL)
@@ -328,6 +328,9 @@ int xadc_read_samplerate(struct xadc *xadc)
 	u16 val16;
 	int ret;
 
+	if (!xadc->ops->get_dclk_rate)
+		return -EOPNOTSUPP;
+
 	ret = xadc_read_adc_reg(xadc, XADC_REG_CONF2, &val16);
 	if (ret)
 		return ret;
@@ -438,9 +441,13 @@ EXPORT_SYMBOL_NS_GPL(xadc_setup_buffer_and_triggers, "IIO_XADC");
 
 int xadc_write_samplerate(struct xadc *xadc, int val)
 {
-	unsigned long clk_rate = xadc_get_dclk_rate(xadc);
+	unsigned long clk_rate;
 	unsigned int div;
 
+	if (!xadc->ops->get_dclk_rate)
+		return -EOPNOTSUPP;
+
+	clk_rate = xadc->ops->get_dclk_rate(xadc);
 	if (!clk_rate)
 		return -EINVAL;
 
@@ -624,7 +631,7 @@ static const struct iio_chan_spec xadc_us_channels[] = {
 	XADC_US_CHAN_VOLTAGE(24, 31, XADC_REG_VAUX(15), NULL, false),
 };
 
-static const struct iio_info xadc_info = {
+const struct iio_info xadc_info = {
 	.read_raw = &xadc_read_raw,
 	.write_raw = &xadc_write_raw,
 	.read_event_config = &xadc_read_event_config,
@@ -633,6 +640,12 @@ static const struct iio_info xadc_info = {
 	.write_event_value = &xadc_write_event_value,
 	.update_scan_mode = &xadc_update_scan_mode,
 };
+EXPORT_SYMBOL_NS_GPL(xadc_info, "IIO_XADC");
+
+const struct iio_info xadc_i2c_info = {
+	.read_raw = &xadc_read_raw,
+};
+EXPORT_SYMBOL_NS_GPL(xadc_i2c_info, "IIO_XADC");
 
 int xadc_parse_dt(struct iio_dev *indio_dev, unsigned int *conf, int irq)
 {
@@ -694,8 +707,8 @@ int xadc_parse_dt(struct iio_dev *indio_dev, unsigned int *conf, int irq)
 	if (!channels)
 		return -ENOMEM;
 
-	num_channels = 9;
-	chan = &channels[9];
+	num_channels = XADC_NUM_INTERNAL_CHANNELS;
+	chan = &channels[XADC_NUM_INTERNAL_CHANNELS];
 
 	chan_node = device_get_named_child_node(dev, "xlnx,channels");
 	fwnode_for_each_child_node(chan_node, child) {
@@ -731,6 +744,11 @@ int xadc_parse_dt(struct iio_dev *indio_dev, unsigned int *conf, int irq)
 		}
 	}
 
+	if (!xadc->ops->get_dclk_rate) {
+		for (i = 0; i < num_channels; i++)
+			channels[i].info_mask_shared_by_all &= ~BIT(IIO_CHAN_INFO_SAMP_FREQ);
+	}
+
 	indio_dev->num_channels = num_channels;
 	indio_dev->channels = devm_krealloc_array(dev, channels, num_channels,
 						  sizeof(*channels), GFP_KERNEL);
@@ -747,7 +765,7 @@ static const char *const xadc_type_names[] = {
 	[XADC_TYPE_US] = "xilinx-system-monitor",
 };
 
-struct iio_dev *xadc_device_setup(struct device *dev, int size, enum xadc_type type)
+struct iio_dev *xadc_device_setup(struct device *dev, int size, const struct xadc_ops *ops)
 {
 	struct iio_dev *indio_dev;
 
@@ -755,8 +773,8 @@ struct iio_dev *xadc_device_setup(struct device *dev, int size, enum xadc_type t
 	if (!indio_dev)
 		return ERR_PTR(-ENOMEM);
 
-	indio_dev->name = xadc_type_names[type];
-	indio_dev->info = &xadc_info;
+	indio_dev->name = xadc_type_names[ops->type];
+	indio_dev->info = ops->info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 
 	return indio_dev;
@@ -783,6 +801,22 @@ int xadc_device_configure(struct iio_dev *indio_dev, int irq,
 }
 EXPORT_SYMBOL_NS_GPL(xadc_device_configure, "IIO_XADC");
 
+int xadc_common_init(struct device *dev, struct xadc *xadc, const struct xadc_ops *ops)
+{
+	int ret;
+
+	xadc->ops = ops;
+
+	ret = devm_mutex_init(dev, &xadc->mutex);
+	if (ret)
+		return ret;
+
+	spin_lock_init(&xadc->lock);
+
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(xadc_common_init, "IIO_XADC");
+
 MODULE_LICENSE("GPL v2");
 MODULE_AUTHOR("Lars-Peter Clausen <lars@metafoo.de>");
 MODULE_DESCRIPTION("Xilinx XADC IIO core driver");
diff --git a/drivers/iio/adc/xilinx-xadc-i2c.c b/drivers/iio/adc/xilinx-xadc-i2c.c
new file mode 100644
index 000000000000..1b82e3e4398b
--- /dev/null
+++ b/drivers/iio/adc/xilinx-xadc-i2c.c
@@ -0,0 +1,156 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Xilinx XADC I2C Interface Driver
+ *
+ * Copyright (C) 2026 Advanced Micro Devices, Inc.
+ *
+ * This driver implements I2C interface support for Xilinx System Management
+ * Wizard IP on UltraScale+ devices. It uses the 32-bit DRP (Dynamic
+ * Reconfiguration Port) packet format as per Xilinx PG185 specification.
+ */
+
+#include <linux/bits.h>
+#include <linux/bitfield.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/property.h>
+#include <linux/unaligned.h>
+
+#include <linux/iio/iio.h>
+
+#include "xilinx-xadc.h"
+
+#define XADC_I2C_READ_DATA_SIZE		2
+#define XADC_I2C_INSTR_READ		BIT(2)
+
+/* Byte offsets within the 32-bit DRP packet, per Xilinx PG185 */
+enum xadc_i2c_drp_packet {
+	XADC_I2C_DRP_DATA_LOW,
+	XADC_I2C_DRP_DATA_HIGH,
+	XADC_I2C_DRP_ADDR,
+	XADC_I2C_DRP_INSTR,
+	XADC_I2C_WRITE_DATA_SIZE,
+};
+
+struct xadc_i2c {
+	struct xadc xadc;
+	struct i2c_client *client;
+};
+
+static int xadc_i2c_read_transaction(struct xadc *xadc, unsigned int reg, u16 *val)
+{
+	struct xadc_i2c *xadc_i2c = container_of(xadc, struct xadc_i2c, xadc);
+	struct i2c_client *client = xadc_i2c->client;
+	u8 read_buffer[XADC_I2C_READ_DATA_SIZE];
+	u8 write_buffer[XADC_I2C_WRITE_DATA_SIZE] = {
+		[XADC_I2C_DRP_ADDR] = reg,
+		[XADC_I2C_DRP_INSTR] = XADC_I2C_INSTR_READ,
+	};
+	int ret;
+
+	ret = i2c_master_send(client, write_buffer, XADC_I2C_WRITE_DATA_SIZE);
+	if (ret < 0)
+		return ret;
+	if (ret != XADC_I2C_WRITE_DATA_SIZE)
+		return -EIO;
+
+	ret = i2c_master_recv(client, read_buffer, XADC_I2C_READ_DATA_SIZE);
+	if (ret < 0)
+		return ret;
+	if (ret != XADC_I2C_READ_DATA_SIZE)
+		return -EIO;
+
+	*val = get_unaligned_le16(&read_buffer[XADC_I2C_DRP_DATA_LOW]);
+
+	return 0;
+}
+
+/*
+ * Only the internal channels, which the IP sequences by default, are
+ * exposed. xadc_parse_dt() still reads the external mux and xlnx,channels
+ * devicetree properties, but they have no effect because the driver does
+ * not program the channel sequencer.
+ */
+static int xadc_i2c_setup_channels(struct iio_dev *indio_dev,
+				   unsigned int *conf, int irq)
+{
+	int ret;
+
+	ret = xadc_parse_dt(indio_dev, conf, irq);
+	if (ret)
+		return ret;
+
+	indio_dev->num_channels = XADC_NUM_INTERNAL_CHANNELS;
+
+	return 0;
+}
+
+static const struct xadc_ops xadc_system_mgmt_wiz_i2c_ops = {
+	.read = xadc_i2c_read_transaction,
+	.setup_channels = xadc_i2c_setup_channels,
+	.type = XADC_TYPE_US,
+	.info = &xadc_i2c_info,
+	.has_adc_b = false,
+	.temp_scale = 509314,
+	.temp_offset = 280231,
+};
+
+static int xadc_i2c_probe(struct i2c_client *client)
+{
+	struct device *dev = &client->dev;
+	unsigned int conf0, bipolar_mask;
+	const struct xadc_ops *ops;
+	struct iio_dev *indio_dev;
+	struct xadc_i2c *xadc_i2c;
+	struct xadc *xadc;
+	int ret;
+
+	ops = device_get_match_data(dev);
+	if (!ops)
+		return -ENODATA;
+
+	indio_dev = xadc_device_setup(dev, sizeof(*xadc_i2c), ops);
+	if (IS_ERR(indio_dev))
+		return PTR_ERR(indio_dev);
+
+	xadc_i2c = iio_priv(indio_dev);
+	xadc_i2c->client = client;
+	xadc = &xadc_i2c->xadc;
+
+	ret = xadc_common_init(dev, xadc, ops);
+	if (ret)
+		return ret;
+
+	ret = xadc_device_configure(indio_dev, 0, &conf0, &bipolar_mask);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to setup the device\n");
+
+	return devm_iio_device_register(dev, indio_dev);
+}
+
+static const struct of_device_id xadc_i2c_of_match_table[] = {
+	{
+		.compatible = "xlnx,system-management-wiz-1.3",
+		.data = &xadc_system_mgmt_wiz_i2c_ops,
+	},
+	{ }
+};
+MODULE_DEVICE_TABLE(of, xadc_i2c_of_match_table);
+
+static struct i2c_driver xadc_i2c_driver = {
+	.probe = xadc_i2c_probe,
+	.driver = {
+		.name = "xadc-i2c",
+		.of_match_table = xadc_i2c_of_match_table,
+	},
+};
+module_i2c_driver(xadc_i2c_driver);
+
+MODULE_IMPORT_NS("IIO_XADC");
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>");
+MODULE_AUTHOR("Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>");
+MODULE_DESCRIPTION("Xilinx XADC I2C Interface Driver");
diff --git a/drivers/iio/adc/xilinx-xadc-platform.c b/drivers/iio/adc/xilinx-xadc-platform.c
index 5ffab93da59e..6650fda5db0c 100644
--- a/drivers/iio/adc/xilinx-xadc-platform.c
+++ b/drivers/iio/adc/xilinx-xadc-platform.c
@@ -437,6 +437,8 @@ static const struct xadc_ops xadc_zynq_ops = {
 	.update_alarm = xadc_zynq_update_alarm,
 	.setup_channels = xadc_parse_dt,
 	.type = XADC_TYPE_S7,
+	.info = &xadc_info,
+	.has_adc_b = true,
 	/* Temp in C = (val * 503.975) / 2**bits - 273.15 */
 	.temp_scale = 503975,
 	.temp_offset = 273150,
@@ -544,6 +546,8 @@ static const struct xadc_ops xadc_7s_axi_ops = {
 	.setup_channels = xadc_parse_dt,
 	.flags = XADC_FLAGS_BUFFERED | XADC_FLAGS_IRQ_OPTIONAL,
 	.type = XADC_TYPE_S7,
+	.info = &xadc_info,
+	.has_adc_b = true,
 	/* Temp in C = (val * 503.975) / 2**bits - 273.15 */
 	.temp_scale = 503975,
 	.temp_offset = 273150,
@@ -560,6 +564,8 @@ static const struct xadc_ops xadc_us_axi_ops = {
 	.setup_channels = xadc_parse_dt,
 	.flags = XADC_FLAGS_BUFFERED | XADC_FLAGS_IRQ_OPTIONAL,
 	.type = XADC_TYPE_US,
+	.info = &xadc_info,
+	.has_adc_b = false,
 	/**
 	 * Values below are for UltraScale+ (SYSMONE4) using internal reference.
 	 * See https://docs.xilinx.com/v/u/en-US/ug580-ultrascale-sysmon
@@ -606,7 +612,7 @@ static int xadc_probe(struct platform_device *pdev)
 	if (!ops)
 		return -ENODEV;
 
-	indio_dev = xadc_device_setup(dev, sizeof(*xadc), ops->type);
+	indio_dev = xadc_device_setup(dev, sizeof(*xadc), ops);
 	if (IS_ERR(indio_dev))
 		return PTR_ERR(indio_dev);
 
@@ -619,10 +625,12 @@ static int xadc_probe(struct platform_device *pdev)
 			return irq;
 
 	xadc = iio_priv(indio_dev);
-	xadc->ops = ops;
 	init_completion(&xadc->completion);
-	mutex_init(&xadc->mutex);
-	spin_lock_init(&xadc->lock);
+
+	ret = xadc_common_init(dev, xadc, ops);
+	if (ret)
+		return ret;
+
 	INIT_DELAYED_WORK(&xadc->zynq_unmask_work, xadc_zynq_unmask_worker);
 
 	xadc->base = devm_platform_ioremap_resource(pdev, 0);
diff --git a/drivers/iio/adc/xilinx-xadc.h b/drivers/iio/adc/xilinx-xadc.h
index 4bb6a33972a3..423d1ef1fb6d 100644
--- a/drivers/iio/adc/xilinx-xadc.h
+++ b/drivers/iio/adc/xilinx-xadc.h
@@ -18,6 +18,7 @@
 
 struct iio_dev;
 struct clk;
+struct iio_info;
 struct xadc_ops;
 struct platform_device;
 
@@ -86,6 +87,8 @@ struct xadc_ops {
 
 	unsigned int flags;
 	enum xadc_type type;
+	const struct iio_info *info;
+	bool has_adc_b;
 	int temp_scale;
 	int temp_offset;
 };
@@ -216,7 +219,12 @@ static inline int xadc_write_adc_reg(struct xadc *xadc, unsigned int reg, u16 va
 #define XADC_FLAGS_BUFFERED		BIT(0)
 #define XADC_FLAGS_IRQ_OPTIONAL		BIT(1)
 
-struct iio_dev *xadc_device_setup(struct device *dev, int size, enum xadc_type type);
+#define XADC_NUM_INTERNAL_CHANNELS		9
+
+extern const struct iio_info xadc_info;
+extern const struct iio_info xadc_i2c_info;
+
+struct iio_dev *xadc_device_setup(struct device *dev, int size, const struct xadc_ops *ops);
 int xadc_parse_dt(struct iio_dev *indio_dev, unsigned int *conf, int irq);
 int xadc_device_configure(struct iio_dev *indio_dev,
 			  int irq, unsigned int *conf0, unsigned int *bipolar_mask);
@@ -224,5 +232,6 @@ int xadc_read_samplerate(struct xadc *xadc);
 int xadc_write_samplerate(struct xadc *xadc, int val);
 int xadc_setup_buffer_and_triggers(struct iio_dev *indio_dev, int irq);
 int xadc_postdisable(struct iio_dev *indio_dev);
+int xadc_common_init(struct device *dev, struct xadc *xadc, const struct xadc_ops *ops);
 
 #endif

-- 
2.44.4

