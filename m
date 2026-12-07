Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A875606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 07:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PYw2n1/U;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ygMSSBu+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QbHaWOa7dXdsEiIseEdCLSKNeh8YbBHsDjaogTa1MM4=; b=PYw2n1/UcWNt/bM1ssm5B/UUSB
	RG5MWV4CZBNtFH9EdLiv0RcUVOsOmq11TItn50xvoX93nWrdF17axa4pH6Rir4P9cBwfX15K/pogw
	9X4iNxXa52a1hJ2+6cvgtcpEcIRI/txukYM20eu+AqehfD6m0L/5YoU4slPA9sIkvJ2CK1fhG+BtK
	UEFZwwvusHYZd8T72EE7PFdV94GbvQK5OVXcIlM7/plANFe7FkWV6WQVn0niLkCmZ3UTwpFv2SCwt
	r/MPRtFkxaf2dhAducjuZVim9x2r5onJxULa7vCdvjLaiElsybB9uneGagWBvkKqSiFwgkRHOeBIE
	Ar5udxdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSxS-00000004kod-3PBv;
	Mon, 07 Dec 2026 07:16:22 +0000
Received: from mail-northcentralusazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c105::7] helo=CH4PR04CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSxQ-00000004kny-0K5z
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 07:16:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZReckEytPKyRR8Pa+Ls28nKYbFCayAP3pOMSj3OoDbAzxqODaZKfpdkU00VOyqBVtxslXFQax1smSlqiUvw+4v8apR1HE4nehrwqp9sNhcaKlQh1ng27WPNyD7lXWfDea+yDYaormuJtJaSJdZI9ksuVelAuEzehKh+WrgiERx4BxkXysJC+9TpqVEnvrj3KByL9SDzBXUNxqoL8kmlMjQaJ0xakeS61mDueVnsjecUD9iVAVGT0RShlF4kKjkeR1DeQHK58coK8pmjFyGQBzaHp7ogjvO6yUiGgZGidoCmapYNlOz483OZrxWVH5h4iKcMc2Jy1APLkokKTgWf1lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QbHaWOa7dXdsEiIseEdCLSKNeh8YbBHsDjaogTa1MM4=;
 b=Q0eiIm1YxfSBum3+39r7K4JmLZEliOkUJXdxEqOkO6A64Pps3uct24iOFhFPMp/iLksfaJ+MUt7FXTv9eK6Pp72Z0+E+/2KZIj/7wWs53WJ8r0rJguuiOZ1B3dyQL7v05O808QqwOKiAbSK8dOrK0xhRYGXcmuYAJ80hfhCjZsxcEMZXQKw2unG1Tn2VUtSzc3G59d2JC1qVcDNcSWCzpa4uLO1wZ6AP4Q5tjk+tCtXE37JL5gW4sHDMlascnBeVOTcp8hNgJM/hs/p9cnwMDn1CwmGeOZocFt29FI+P9SYA7Xm02w6yISslC3/Q8lPyPt06o0BgDnoKoPIwQogeIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QbHaWOa7dXdsEiIseEdCLSKNeh8YbBHsDjaogTa1MM4=;
 b=ygMSSBu+NJqIYD4I29jDy1HqWbY+kVtBO0VVJuD4LKNX06SF2r4yWnN+oHKEhG++wxgRWYNcRIkRWEn3ODpOFtFo6jrxePNBaWCIDBoM63Vg4G7ZByStcrI0RwoBbAeBS0Ge0qoXXqNxqbNNRr+buZQeEJFiEjbaVbRhPFSId1U=
Received: from CH0PR13CA0034.namprd13.prod.outlook.com (2603:10b6:610:b2::9)
 by CH3PR12MB9431.namprd12.prod.outlook.com (2603:10b6:610:1c1::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 07:16:09 +0000
Received: from BL2PEPF000352D0.namprd02.prod.outlook.com
 (2603:10b6:610:b2:cafe::ad) by CH0PR13CA0034.outlook.office365.com
 (2603:10b6:610:b2::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 07:16:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL2PEPF000352D0.mail.protection.outlook.com (10.167.249.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 07:16:08 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 01:16:07 -0600
Received: from xhdvtandra50x.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 01:16:04 -0600
From: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
Subject: [PATCH 0/3] gpio: zynq: Add Versal Gen 2 GPIO support
Date: Mon, 7 Dec 2026 12:45:57 +0530
Message-ID: <20261207-gpio-versal2-v1-0-6339011e1fc5@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAC1dFmsC/yXMQQ5AMBBA0avIrDXRiWjiKmKh7ZQRQTqIRNxds
 XyL/y8QikwCdXZBpIOFlzlB5xm4oZt7UuyTAQusNBZG9Ssv6qAo3YTKBiy91ZXxXkNK1kiBz2/
 XtL9ltyO57X3AfT9O2dsDcAAAAA==
X-Change-ID: 20261207-gpio-versal2-bf24db167dd1
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Srinivas Neeli
	<srinivas.neeli@amd.com>, Michal Simek <michal.simek@amd.com>, Linus Walleij
	<linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>
CC: <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <git@amd.com>, Vasantha Likitha T
	<vasanthalikitha.tandra@amd.com>
X-Mailer: b4 0.16.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D0:EE_|CH3PR12MB9431:EE_
X-MS-Office365-Filtering-Correlation-Id: 15778c0a-feb4-4eaa-296a-08df5431f72e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: XFuaKFTbQgitzqcAa8El06KQrG3BIB2mBGxuFgzUzCNo/czTHoXUoUEEqbTr0/C6NpBA6CGjKssaaSQMGi5cF9TCg5iDRjkn4omAV0WFhDvsqTuKIJjotWX3OSpQuBFhj7kFXnvyRGqFV8cdHXGXa60/RxVC4lzsCPp5NnEgM8wYdPerl0zC8dByEucSgkJM7qo5ZBMIvHO4kgy5XC8+aVtckT1gfs5bVcTh0ExrMTEsUnhAUgiHreatCq95hpSeZ3HhFdiUyPbJ03B0gYU2c8On+BPnaSNe/++H7iDrkiiRJLmtnCmr7itRrMc0A0eULFnw/As33JL5SVYoh6o1dpVn9+FGMd1Iy3ZNXefcCj1KJB4i5Moxb7X5DfsMwyrutramqKYtQxPF6Fr5qWR7/0Pwz/m6QdCj7kR0noUNoUxbDJthhSDmUhGCNfJXfmChPhAMIMQt6OeG8A/ft1yS9lGeB+bYk4vgVwQ4bnQht6dFTabUSUFe5wrMM0E9y9XA9KzImR7conqfcvIf0v9yD8Pf/q4CjvGSWY7FPkAkl0jHM3gGfA0mVcUTXI7lsLeLUF7P23S4rUdCjocZ2CVkU6GAcn2LbitJuq5AW9473sjsBzHR9rdWe66N+FZS+9hJgrB8U+Cib7RTMDSJZlMa/lioXkDpZ16AB5zEAWQAwX1/nQb7Mka3iFHWHCGGmhWQSt7crxFE+jvbs53hcxZ+Ag==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: API4p5iiE9iI7h57dkvvUrx58mGsMYXYSk19UBdJ+RECtGQyuzcjuY0iIHUPl1a/cYk/w/p0vAGakRqu3/YTzLZK2dBoRZsjnJo0oiygg7Aa8AfHNFZQevKS9b5h+i5ylcygphdcszYs50jsEo1/KJHlHKOErQuQYhyDIqTmlbXDSqVmI/hj9MNGPOp9VVi85OuPOhoscsviQEwexJE1u0hlwAgpNpVoYJiL43y+CsYLeW/tQy3I6apGCchWGnPgqe901b55WQBBGPTgh/ZJU1XFsb2MJzAKbzplhVzHlamA3HN30j02JqJTChFny0qdj05NxsKAMcY916atUDGOaQwdu418hNlZxAcuICR7qC23V5t4Ac6MPIRkOjIrm3XwjHsb83V3xihX2fwjCoT7PdP10Jo6c3BrnaWCFVfr7YgbFXB+rvMA8pJCzsINatIV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:16:08.6601
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 15778c0a-feb4-4eaa-296a-08df5431f72e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352D0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9431
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_231620_120106_6E55DD34 
X-CRM114-Status: UNSURE (   9.16  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.9 (--)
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

Add support for the Versal Gen 2 GPIO controller. It has 90 GPIOs in
three banks: bank 0 (MIO), banks 3 and 4 (EMIO). Banks 1 and 2 are not
implemented.

- Add the amd,versal2-gpio-1.0 compatible to the binding
- Add handling of unimplemented banks in the bank loops
- Add the Versal Gen 2 platform data and compatible to the driver

Signed-off-by: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
---
Vasantha Likitha T (3):
      dt-bindings: gpio: zynq: Add Versal Gen 2 GPIO compatible
      gpio: zynq: Skip register accesses of unused banks
      gpio: zynq: Add Versal Gen 2 support for GPIO

 .../devicetree/bindings/gpio/gpio-zynq.yaml        | 12 ++++++
 drivers/gpio/gpio-zynq.c                           | 46 ++++++++++++++++++++++
 2 files changed, 58 insertions(+)
---
base-commit: 0e320f0c98b38bcea61b4ccda1bb1d929342b8f7
change-id: 20261207-gpio-versal2-bf24db167dd1

Best regards,
--  
Vasantha Likitha T <vasanthalikitha.tandra@amd.com>


