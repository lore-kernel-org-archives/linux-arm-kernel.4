Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C37606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EMbpXilV;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=CtpKKWPd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1jiBtX4Ba3+AOtblQng8rkKQXXVAg3PoGDD4Mv/wwq0=; b=EMbpXilVMuAiB1AoBeCiOWbcTS
	k717GWhFG6dTV6QRK/fdIw2Tvrqr+KvLnE+PKq917yAdQ3M2U+SJ5JcxaPHZMBxT3OJgegQuzSDau
	MyA0OjGsmhgIwVgHZTctZ3AEwI+VUUaqwT1aMUU7Cfrx0stUlBSkEGUTUv+SAu9WEvblQC1tJuMJ4
	251tC8vSbMYMaGKSpytQ5WvfM2GrK/sGk/INisCg5SosvuybDkalUIlaMCn3TNV6djKWjo9uSPEma
	GVrDLXMLvxoeauBj1uXj3uHwM3IhlA7l+PQS2FXmM16H5BbF0JCYvI1fQXZEUI50AvbYDs5R5NCMo
	h+IljhOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayQI-00000009i4w-3yZJ;
	Tue, 08 Dec 2026 16:52:14 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayPz-00000009i13-3NJe
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:51:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sb/mMkYeYZfpWBFFuXN0WSAQtkxcbGq9q8rHuPfgQZYO9tv7wc5ZbMIGPb0Yug/CNWgu/9bc2ix3k00uP2hHf+iTZiE8SBcgkLTSIjJtRVhLyN+U2E9eiyMBCqWO/lvGKqATgoHh32PVqD0IFczjsY1bID1NeR/PphUyuyA3fAuttfcxrqbPXZJ2gvj+VRNT3slMbgChRKCcnj4mfcAkta0XvDwkxnyDUih9Cvdg0eeL86fxRyYgXtj4p63m7PWTUwF5iKlwLNqFNQKYT82fn7eVSCaMWLV3iwS47vt5QHoat2qXJyHHLl810ewScRRofjkDF/hDyZeUdQWka21/jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1jiBtX4Ba3+AOtblQng8rkKQXXVAg3PoGDD4Mv/wwq0=;
 b=jEHW4eBrJxq+mPWwhMZxz3unbdPXwgu4X8/JqDfOW3oDa0MwN/RBQv9/uFATqxtghDFg0x+A+AwTlyNgwP6Ia729fxnOf7JWGk0dOaicOHIrq2Aduwi4zOWxKjdjf57LZN8L63rHkYG1Lxdt1hMLAjH9cbA1pQxeKjOch+WS24kfVYf830M1gp8UzmWDOl628EvbWWeaSSiONlb2JFWHQVAC2JUyNZqdUFSWQ9wMJ8QIKdkbIDVDR0mA0A0wT8Edc3h5DISk8zMxHw5QcSMPd6m6xSNmAyp1a5Cc4uec3edfevomq2CtKZTm9TyNEUHstZM2hvs+XjomcA8gGGzXqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1jiBtX4Ba3+AOtblQng8rkKQXXVAg3PoGDD4Mv/wwq0=;
 b=CtpKKWPdswEcdmLuF7Jrkwp5+AizgBEe/eppBGkTFMYJgmMxv8UF4coEvuqkzFBb6RoyiIRA6eBsU/K3m6E7YQpQI1Y1SIJfMW1XghZbyqBCKZLbWqEdSmN5uPy2dm44rQeQ/ots5QQ9TOFiSWeioYoV5nncPXVPIBfBv/lYo3PvJ+jCnBYff66J1j96BLrucZRDwq6lkwx7TYjB2CGZOhnOTaX6ZLKyiSO4f4+zKCAhZ6G+nV0pJDC/Z+f7eoyzar4FS9ucbtvclifrfwG94+rmIFG9qQyDYGNMfeM6S7vfiISoPcr4Jx0QjNxy3zjAKhrkJjV5RwdQDC0WXaPv9w==
Received: from DU7P191CA0006.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:54e::34)
 by AM0PR10MB3699.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:15f::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 16:51:46 +0000
Received: from DB1PEPF00050A01.eurprd03.prod.outlook.com
 (2603:10a6:10:54e:cafe::50) by DU7P191CA0006.outlook.office365.com
 (2603:10a6:10:54e::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:51:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB1PEPF00050A01.mail.protection.outlook.com (10.167.242.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:51:45 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:52:55 +0100
Received: from localhost (10.130.77.120) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:51:44 +0100
From: Christian Bruel <christian.bruel@foss.st.com>
To: <christian.bruel@foss.st.com>, <lpieralisi@kernel.org>,
	<kwilczynski@kernel.org>, <mani@kernel.org>, <robh@kernel.org>,
	<bhelgaas@google.com>, <mcoquelin.stm32@gmail.com>,
	<alexandre.torgue@foss.st.com>
CC: <linux-pci@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <fabrice.gasnier@foss.st.com>
Subject: [PATCH] PCI: stm32: Add atu reservation for PME_Turn_Off
Date: Tue, 8 Dec 2026 17:51:42 +0100
Message-ID: <20261208165142.962459-1-christian.bruel@foss.st.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF00050A01:EE_|AM0PR10MB3699:EE_
X-MS-Office365-Filtering-Correlation-Id: f6170fbb-1f88-48ef-0ac8-08df554b8b37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|82310400026|36860700016|23010399003|376014|11063799006|261009223027099003|18002099003|56012099006|10067099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: w1/1XDPsscHVsIUTVO+paa6z2N8Y+2IivaOVz/3jDF0qFq3UR+3pxpkq/ltdA0IOqhQe223BTLwLrLHxMtYudT3wZsowW/q+2WKrmKb6RumMQY5Bw1NjSIpMTRAjaedOe+jBPOxylbud2E9t57DWGAbYE0MBYtzVikNLZEoCeJMKfgqISBH43EQ02DNi2axCi9rox8nCmy1BZJ7tdq+t7I1Bjspp4Hf1Nt/Gk3CDOvf2vfxUmKIt9bQkv0Tz1Ezc8yQLSJDxbSSTm3OWWC//ZvPHGfhMfV/qmaCjY9NEq9YLkqDxAaKesMglxEQdwWZ2Y91v4eJiJUW4gEsttHOqoV17EKlNHd8OiN3rkxOOedEA30/JhvF288vGZrtx8mAjhQRFPh7kI+Zs3oVWfuFqUESL4BHI/yA/br0iUPgropmLodtWsUs9A4oxXtVGxmZc3crTbCnCBY6uSxF6bdAVcDs4dfls9WwqHXD24YrAgsBKyXMwE8teOD8sUi4BK31cejKhC5ldTOeB/kaMTxEquZyKiRho9qzPYgsWyHDFRrNpEUhYr54yVEM1ljYnjhzXBf/sJWQexXkFe7aHRoV6W+uXrbI/A5GrfpkRYbILqqMYzewz6zUO91cwyZ0HViljIUMRDJj6RvWGTGlScA2geMPI5Dz3z5bB0MCaMEGGK7dbGD0xNZI3vXxcwVzaxyFseECQG7BxNx264HSvnNjCTQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(11063799006)(261009223027099003)(18002099003)(56012099006)(10067099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: EwfOwPZygsJ6KW4BdSis7zib64zHFWMO8tvDHc+fzxLXUAoUhAenjIj9BtAGBztmb+ttA4FEpTsfK0OOLL1EWU5lDbYRl3VwNzzaq3TxDnFT3NNPFRh+0PeDmD8XVZ2YlKLehPe5sJl9uZn3DCmWBF4KnMIHJT7ISHezuWwHlMJ/VVh0mAtk1/BnnSfoOrBMzy6DAFY5vVWucNqI2auRk79umAF/4ZdZ+zUtoVxMD4SXK43d6VdoaDAKRNr9XGSmCCaVuuAMjsBW68Tc6StQlJMp9zz+rrauYRDBGt2a7Pl8k9IFQhuHRIVRYVjiM4rzoSTLLp9+8D6qVDUhhBK2Wh1Jn4F7afPr8QUHRSfAtVBQuNDG96KqYQGXZsXtvIiac7i5ojwvF3vP8AW+kUtZWCkF4uiRsw7aBKaKlSBIPIgDfBLerfv1mQ8qMnVkAWno
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:51:45.5259
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f6170fbb-1f88-48ef-0ac8-08df554b8b37
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF00050A01.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3699
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_085155_962780_65ACBA99 
X-CRM114-Status: UNSURE (   8.84  )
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

dw_pcie_suspend_noirq fails to advertise low power with a
PME_Turn_Off message because the MSG TLP was not reserved. Thus set
use_atu_msg to use the generic dw_pcie_host_request_msg_tlp_res().

Fixes: 63a562b33a9c ("PCI: stm32: Add PCIe host support for STM32MP25")
Signed-off-by: Christian Bruel <christian.bruel@foss.st.com>
---
 drivers/pci/controller/dwc/pcie-stm32.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-stm32.c b/drivers/pci/controller/dwc/pcie-stm32.c
index ee6a65d92ae1a..8aeed0feea7f5 100644
--- a/drivers/pci/controller/dwc/pcie-stm32.c
+++ b/drivers/pci/controller/dwc/pcie-stm32.c
@@ -310,6 +310,8 @@ static int stm32_pcie_probe(struct platform_device *pdev)
 		goto err_disable_clk;
 	}
 
+	stm32_pcie->pci.pp.use_atu_msg = true;
+
 	ret = dw_pcie_host_init(&stm32_pcie->pci.pp);
 	if (ret)
 		goto err_disable_clk;
-- 
2.34.1


