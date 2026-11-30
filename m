Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF05606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 03:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xwQTNtIq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=40ymAHpYLnTBn6ng8ImezszqahH2ijm3glJoXGKSbyM=; b=xwQTNtIq4Cge3g53EODaU69xwa
	nYChLFhi8WZRV6xMCr5lnAu76GK3kC6QAfPPlZieLTlO3qQRRv//2l9BFJgQQN/hPXIm0Omnv5bf3
	d872yor3hgXtoWNkl2LZIVGMIMym2JFZsC3pICrjET8Q1cspuQawjGdIqqgl1tvfh3YvJ1K4daLNu
	DIgqii0u25bwuHQo3OqHJZ2kEEhZ1vCMB8WHrSA529eq5HZNfY8vw66hknDRqxREy7lA5u+ABWQeN
	HSx119SKlw9lAuqBhX9S7qV3j0FvFulmxs1t8xKdw+8GpSzWWO6pbpdwdOzVD6YpI3fyb3HnaYIO+
	9sFhe1YA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXruG-000000034IL-1qal;
	Mon, 30 Nov 2026 03:18:20 +0000
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXru4-000000034FK-0vjg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 03:18:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vgIwXEPjpk7j5HnBvRYe/Yes9ADxe+gGHSMjHxVOypdU7bwPQWsAszf3qe1C2bp4ahEhDersCDJNYAPHNqFPCRk2cRIbjrqXYzBkNkhX3NYMw5IB5oFCWtXKbOZhM5Kdju/uWVUkIkOCUIx+AOhJaRs4VHrIXTwCl8ShyzMOxUIMDuZGmFGdHTJTp9OMoGcf04ixtt6jgc/SYFDPbgZS9DucR8v1BM8iGbAVmD61YrvwwwGp+bUpU4mqSchBXREq7NEed4qeN+sNOmmy/uZ9Zr8IUwsYlV6Kwz80ABpjL40pn0vLpcjaKIdD1N/qZPHot2y6qschNW4HQaF94hIRGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=40ymAHpYLnTBn6ng8ImezszqahH2ijm3glJoXGKSbyM=;
 b=iHTXrKUtxmsrKg9iXlZtPEEg3JGF+92cJPN1ZQcHe3Wf6Wj4CktlVNF0b/WdnoteUfnUQhb2rtztiihTeCHa7OCZqWGv3A6f8gdPdfbaqtV1VTp9/bq9VXh6sy9sawoULikXbuDq8c87NRd0fBjIV6p2CFpMMG/drYQ0OyXa5DZacUZpJMajgtjBiL2FkMjFnd6ErBekeZyd9xrQDxKdVkR7+9SWeYrv4Dj+p6nZN1dv6+mwSEmL0cG7NmHeNbu5SHq8MJ7aJa9PY/LktFbRstfMlqBr27MvQmfUxIIMD7YFYGNg+ZksPVMmdOwcoduPcgEuuo6/VyZ45g3jAYXl3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=arm.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SGAP274CA0012.SGPP274.PROD.OUTLOOK.COM (2603:1096:4:b6::24) by
 SEZPR06MB6762.apcprd06.prod.outlook.com (2603:1096:101:17a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Mon, 30 Nov
 2026 03:18:04 +0000
Received: from SG1PEPF000082E2.apcprd02.prod.outlook.com
 (2603:1096:4:b6:cafe::2a) by SGAP274CA0012.outlook.office365.com
 (2603:1096:4:b6::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 03:18:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG1PEPF000082E2.mail.protection.outlook.com (10.167.240.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 03:18:04 +0000
Received: from ubuntu (unknown [172.20.64.99])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 8898940920E2;
	Mon, 30 Nov 2026 11:18:02 +0800 (CST)
Date: Mon, 30 Nov 2026 11:18:01 +0800
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com
Cc: devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 00/10] dmaengine: arm-dma350: Add slave support and
 Sky1 integration
Message-ID: <awzq6WmY2Kx4ppHD@ubuntu>
References: <20261117094335.1393735-1-Jelly.Jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117094335.1393735-1-Jelly.Jia@cixtech.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG1PEPF000082E2:EE_|SEZPR06MB6762:EE_
X-MS-Office365-Filtering-Correlation-Id: cd6ddbba-619d-471c-2041-08df4e908c23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|7416014|376014|23010399003|1800799024|82310400026|10067099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: kILCqGn6zpLYN1uOS9QPr1I+kLdl+iegZlOH2PpDCcVJMO0E9AsBBAa5cDfBug5w2iEN67MIIlDlRJSshyOSH6figXlvUw6/vxqazmTR44WQpxMuVH9NpLlvGOpl3DJyjbPILmO4YThBYZS2KgBek6ujypw22IKgKNz39tX2NnK6bwEo1eitnyZCBgol3hBms/yWskbOiK4jH9r7uEOHDlqOojHgX6VTjNz6gCrWcpFnpfd9GRRRNukzmSFi8ATbey8+Y9QFAXh4RSa1brx2K0Auys62bP+nAdfDDz05SZzFUmjOZn1sdLFpelLI28BeQp2iNhN/+i8Tvqw80G6J0hpBpw0iKiDG/61k8xvwXbGpREICB5WrRr+F86WKfLlEOKWivOI2okC88MNnrK0R3gelnBKBCXzYYGuL7pWRM+D4qQ6WK5LUf4TqOwIJqLzsMm2GDz7uR1rb0CKXIU6QVCu5j1SjwqNeFmUw7jSXvJ1sKrbDaIfCD6bMF57haVkYZm4GbLrh4hVJgEO8HJiu/0FKi3Ev9kiYWho3KycUYhpCMAJ9xE3wpeFYWKkLyJQeWvupFTfE5xIqfOb0MZFlMFDrtfkc2tbzEqZk69CTNxMDwPVQdD2o9kS5nMsa6Vfrfd0MOR01SFaQp7H+4PRL6mZ4344pSDsKgIZjcWRs0iuzDY/dyEX4XIbgPVjzkdSzgVcs2e2B6KEKeSEzl4piQQ==
X-Forefront-Antispam-Report: CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VMi6cN09qOUrDli2Ibwk9my07n8jo/AjQZoyHooTeQlfZTMUXPpblJ0gSJ3JO04xOMlIst5J2JufU/64IukvCOJHtahOKsel9X0oENGk3qXDetr7E00XSPhc+vm4acAuHVX3VOsdxNlQAN0HIgmzMJ+KDeo79fYDg+uzrlnxAmeZZs0jgn9wlX3G0YrKsNRnjt1F3gs6moGXSnPMjW1CCS2Ay738AzRfHnM55AK9nEch6fEwOeTs9MgV+1ef+U/Jqy8lLwyHc+fmp3HlqlZzEzTBiKWBf+WLDhhPDrOn7I2F6VVAqS9gLpsacjDL48cQO4Tu1DcYJint967u8inE8uVCZOtySqkWs1E4fLR8nciDiMM7kSazBH4qUm1RfkscBqAyyyBcB1muha9/pHwakXAWJ2jN7HTyX0uxbUdyYYuRGhIMsUlMbVW6TmIsf+sa
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 03:18:04.1005
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cd6ddbba-619d-471c-2041-08df4e908c23
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: SG1PEPF000082E2.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB6762
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_191808_259831_557ED9A7 
X-CRM114-Status: UNSURE (   6.03  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Gentle ping on this series.

Thanks,
Jelly

