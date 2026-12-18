Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D782B606A6A8
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 19:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jrwvXn8S;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=A+opqALo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H5uKODv4pnhawkPuf2a+NamEAcHb4wJd5As34a4bc/8=; b=jrwvXn8SyO0fdX7UeC8KOF7xxm
	2wA+qdbLMhXDmEVCgFz22s1fC6KM+xCI4e0u1GY2HjyZXbZH5MmZgYykkd9+zMnHZmn+XgHpGSctr
	7qk9I/gwPTZO0RA4fCZQWHQNLqSjPdiqj5B5KfMuBUnT0Ivzoc0tbvfjNuZZ08/OQXMPJuaoQHK0e
	iaU6IO189AgMSFWGCNWWqDCWLiuUhuHyYTkQs+XfeD0U887ZofnAhyZI8uLSDmFbVeZ/VYwk4JIbS
	jNH+IKEgeRfn/UC6E/ElLlZkDMP5FqaV9s6Ak57oGI1FK+GBiDrts5k/yPvR2vV3E8XhCPReqmRPA
	dg0BPEGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedQk-00000003VUK-29eo;
	Fri, 18 Dec 2026 19:15:53 +0000
Received: from mail-eastus2azlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c110::3] helo=BN8PR05CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedQg-00000003VSr-3kh5
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 19:15:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PdphjLanLjGTf44nnFdf5CIgieV5kAsocyZ89+3l1RwgUN3NKdG0GRZnKVyezMshsGIN6dcIw1aQ9FRqd01zPaxp8gQPjWJD5Hy30u107cTjvIPkoGEnHPuSKwHLbqmdjBKYFFViFVfB/ZEVvDIAPp+PBDuNy3cY1vaFg2+xV3GMeVDajhwlt/NYql68D3ZQfxzoEin1RfNzRUliKBVCsaheUhyNBzgzOFv6YMusC+ixxh1DNHSTpEdxEOqHq/JsFOZQfDXZhe0mxrxU3rhycIo23hy2mzoZKMMNlY8qanCudWW+wwDTWpzAtyrBpIV9K8bkHp8JngxOlNuKTsYimw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H5uKODv4pnhawkPuf2a+NamEAcHb4wJd5As34a4bc/8=;
 b=qFhEX5ueIzIc9FHFA3+d3zK0OvSc4PNQqI7B6cFll96sJqSesy2H9mCNCqsJ4MPI0Mn9AkIwm+7YLgN97FFekUKffkouPU4+Oac8Sulk1cRI85DlFDXWjnJfh3R2amCF8gbZpC3Yrv522rxjJczU4GLtiYYlj1Y5p2PPg4+ApUEHg9Uq9fONQgSe+TRSNOfgSLzcGL7urX4Pc9waiOGtExskrR0z6pQyC213MZO5+ESyP3IVs3QUruwXNbrkc/ojfBRf1QZ1mlJmDW5wUDQQCQR0xdG9sM1cL/9NvpvmJEv6H2rwVUJ7A8/42f/tFO6fXxJJHSlVlmoGjd7e1qem/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H5uKODv4pnhawkPuf2a+NamEAcHb4wJd5As34a4bc/8=;
 b=A+opqALoAhDO17eokOFgEkcQ/4CDdt6CETHGG9o+7jXvIHFEfyCZt66OnJ97uPPO1YC2dF05KJvjKJVo2aAwZofB5EinCUw++sioeH8b9vCRFtU7rxA6NhmSAAgBGBGS3D3O8nutxfwlhvAk2brZuDEFYloMIvywxuv2s6/XAT8=
Received: from BN0PR04CA0061.namprd04.prod.outlook.com (2603:10b6:408:ea::6)
 by SA3PR12MB7999.namprd12.prod.outlook.com (2603:10b6:806:312::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 19:15:40 +0000
Received: from IA0PEPF00000044.namprd04.prod.outlook.com
 (2603:10b6:408:ea:cafe::ac) by BN0PR04CA0061.outlook.office365.com
 (2603:10b6:408:ea::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 19:15:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 IA0PEPF00000044.mail.protection.outlook.com (10.167.249.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 19:15:40 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 13:15:39 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 11:15:39 -0800
Received: from xsjblevinsk51.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 13:15:38 -0600
From: Ben Levinsky <ben.levinsky@amd.com>
To: Mathieu Poirier <mathieu.poirier@linaro.org>, Bjorn Andersson
	<andersson@kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, <michal.simek@amd.com>,
	<ben.levinsky@amd.com>, <tanmay.shah@amd.com>,
	<linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v5 0/2] Add RPMsg support for the AMD BRAM remoteproc
Date: Fri, 18 Dec 2026 11:15:31 -0800
Message-ID: <20261218191533.2655637-1-ben.levinsky@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000044:EE_|SA3PR12MB7999:EE_
X-MS-Office365-Filtering-Correlation-Id: d8d90376-4ed2-47fe-66a4-08df5d3b4ddf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|36860700016|82310400026|23010399003|11063799006|56012099006|6133799003|261009223327099003|261009220027099003|261009221227099003|261009221727099003|261009223027099003|13003099007|18002099003|261102123227099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|10067099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: +yANDjTjddGKCWH7ycv5y/iZCOqdQbOoqt5pAljSFflh4pdUBnuYBgB/RcIg5/EEIDS+RYepegVzWeYjbqL5lIFfNyr05HzfJ3eP88DjnJxVRs8iCZgilUAhfa3aKHEyWTjibP3YfT83pdsAcEGmOV+QEd+Waz9y5iw43dv3eSpelkgSmpyVk7sWIP41InT66ftZnkAF9r6q2u4BJ2hRtVbdeNvrXy3wIqQ4t42JccyuknbQ3p0O0CHXKoC3IfEBPUzAPHohUdRkiZLuqKpFE6Bxf1+DQ/oo2WO3/5pXl3zVJ2phxu/R12Jcbp4fUlVJN+SFysq5WEcHxA6uTZjIFTgp6Zsx7AzkFIuxcrLNc1ri9GPuFWzieMnYwJ1MmOCET6NWJgnUlFY97fu56Vi0b/x4BxIV1eRr8KkFvH3rcxKTKyUPEaY2FE6PshB82tMg72n8l/dIO0Di5saE1HAX2DQerSD35kCQBUKnElL04pv1ENP2DWlj9Le/DIeBJ+ny61JMkveDf8tC8ZpT2zYChSzQvoDrpmcuzTLJ8hUV1fffIbTCMaAOUNHbAGeeKgFMv3FQkHvIsZ50pkBj4gxq7yw+H5wC0nb/H53DfyIDFZruWgGhXmQZSIgc3kZT1Lla32hStsvyzQYEHxXlUWcwUQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(36860700016)(82310400026)(23010399003)(11063799006)(56012099006)(6133799003)(261009223327099003)(261009220027099003)(261009221227099003)(261009221727099003)(261009223027099003)(13003099007)(18002099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(10067099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GrcTjhNSczLmKFK3vA1mxIEypex0xRsi8Tax3WNvw1VXRj9m3cPPd1E4g28iOnQSI36Wd3xAcpWPFsJIZyt6sqo9VO+UKVScCzX0V76pxG9TqP5VhC1/z7kPANupirj8kehXnUg7oiDSeOwcCjfZci+spe1BmLRSM2Iz/IPqrKMnZHBmcmJRBt3b4eJ9Tt5TejLdC+PPUye9W0/7DJ1rwRjNCOhaARobv36sSGfmt4JsVKhagzXbdLQD31b4GlevNpctHXXAkMwKQlj4lA0fMheISqiE49t4fZosqKvRvqgJZyNBOlw82qs6BE1UeVj3sK7HtHj7SHhPKq1xHyohuWj8J2ZM1AibZOTGAsB6B4py3PgLWlIFyr4IQy9yaFQe32jLd2ocWED4SpoYb9DLFwi24kxdC0gHSkdaiOIfIMtel8EsZ4xcQjX0dCelCf4u
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:15:40.0406
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d8d90376-4ed2-47fe-66a4-08df5d3b4ddf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000044.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7999
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_111547_105862_FEA02A4B 
X-CRM114-Status: GOOD (  11.69  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add optional mailbox and reserved-memory resources to the AMD BRAM
remoteproc binding and use them for RPMsg support in the driver.

Jassi applied the mailbox binding and controller from v4 to mailbox
for-next as 7e476485a652 and 002eaebc5cbd. The AMD PL Mailbox hardware
configuration needs those commits for RPMsg integration testing.

Changes in v5:
- Rebase the two remoteproc patches on remoteproc/rproc-next.
- Drop the extra RPMsg Kconfig help paragraph.
- Share one mailbox client across TX and RX. Initialize RX work and
  persistent kick payloads during mailbox setup.
- Use the same mailbox cleanup for RX request failure and device
  teardown. Release RX, drain receive work, then release TX.
- Submit the persistent payload directly from kick, with vring writes
  ordered before the notification.
- Use one named notify-ID limit and document the RX callback, worker,
  and kick callback.
- Parse and validate reserved memory once per prepare. Stage carveouts
  and unwind allocations on failure so a boot can be retried.
- Keep the unmapped RPMsg DMA pool out of remoteproc coredumps.
- kernel-doc updates

v4: https://lore.kernel.org/linux-remoteproc/?q=%22Add+AMD+PL+Mailbox+and+RPMsg+support%22
v3: https://lore.kernel.org/r/20261119220405.2838553-1-ben.levinsky@amd.com

Ben Levinsky (2):
  dt-bindings: remoteproc: Add RPMsg resources to AMD BRAM rproc
  remoteproc: amd_mbv_bram: Add RPMsg support

 .../bindings/remoteproc/amd,bram-rproc.yaml   |  21 ++
 drivers/remoteproc/Kconfig                    |   1 +
 drivers/remoteproc/amd_mbv_bram_rproc.c       | 308 +++++++++++++++++-
 3 files changed, 327 insertions(+), 3 deletions(-)


base-commit: 7ad834322f1d5d4dc923aa6399346b4bfaab19a9
-- 
2.34.1


