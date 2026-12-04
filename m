Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F0D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 03:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qjv5SyLn;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lLJyqwxh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	Message-Id:Content-Transfer-Encoding:Content-Type:Subject:Date:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tOaN/AbcEogMgECa8XLZXpe1WszO8l0Q2n8Lrsl+rN8=; b=qjv5SyLn8sGbWbelBvjom27Noa
	RVvhB7ZkLE3iexijCCIm3Bdu9ol3QL9VFlyNktmAeNr3GXYSIYPbow0TNbVZpTg2v7XyAAdbws67e
	n7dIyemhpvCdxinxSYvJZbM1TOpsI4ZWgYfVFmWY6MgAU3u6Vx5vizEbEyp7G06nrZcs9HP2fhMfE
	fvnZWxNQJoGsA+J+sXQCXk78ExC+5YuWrGdINrA0TqUwIrQSjCxBD1iopU1YtCTWEbpTQpMf3C8KF
	nDqPuOCwNQjES5kMFjDJfyItt5NnSNLETBDFtMm6Caz87yVJKmSBYb0RDIfbhteT2Uo/gUrTJ5ilx
	mlwVBXEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJiJ-0000000GTbi-09vY;
	Fri, 04 Dec 2026 03:12:08 +0000
Received: from mail-westusazlp170120002.outbound.protection.outlook.com ([2a01:111:f403:c001::2] helo=SJ2PR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJiG-0000000GTbO-3SPW
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 03:11:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mRURzwLYqT75f5uHqBLULf6X9rwmBp0saKCw0KWHu+Opre39HASYKGbu50DnOGQyxmzaOXerJVItciwlfU3U0rz7NcikgIBYnp36kDcfFwImE5FwharOow9L8KYd8f9NTUhhZslcXq7M9AyCz1SpHkROwCn0jeK/vurlaTN0PPAxTpJmfOty8wXKpXaNdH41AgjUf0t/Y1AfTErIbPrF5L4P3xMYQvHthV2aNL4PCB0re6AAWP2XIeiQaCJsrb9YVtX4BRR/49QmT9Y7Mf7LRxj93ootOEyDVNML/PSYbdYHFP2UV7hoidEELV4Li/hVHINK+FkOKEWj9w+1R6YMtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tOaN/AbcEogMgECa8XLZXpe1WszO8l0Q2n8Lrsl+rN8=;
 b=iCLqXNUzSMghjc4LxuuQ5fkXnXDtWmTGXBpB+HKCJPJRtcMwh/GYv+chFkSoVBjEtcR+TarCfB6oHOduNg3Ig/v6E95b7aJKsMgLSsJNdxUKQwGUGgtVkFpoQerDmoa/A34hmx6lb8PPC2y+sVBaSs2zlCS979aFTDf2RRx7/Yrov5C6LzF6fL+wW5qGFP9festnypvrNs6prqpRxFVqVtrkC5h3iiNZ/zaPoDv3UKdU2ZHtgvzfb9QY0JSvhErGF4Mw9AJiaNyOJ1MbuDRWwaRrfeHOSVgjAI0SjxIlHdL+umbV/jmPdWqZbOceSfp35rz7lH8W5RhyhJSaeghxBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tOaN/AbcEogMgECa8XLZXpe1WszO8l0Q2n8Lrsl+rN8=;
 b=lLJyqwxhDI8AZF0j+a7GRMOhz8TidEklS53BZ5ilNUre07WDC38GSq63X05kkSgFtM1F+DaQnj2nlEOcLl42vGLqhsvozAL3d3uEUzLhuHN/ngPz1vRgm15LMP0ENJ/T7sajVmNQsPy6tHLMhYK1IxqCVpW0uS7lW3+wN/MRgSqgX74FLg4L0vix7cUp1OhfgZcVkUxKpp+F5G29cw5aHiFYUFzRNg4z3329MlDSVFDM2QZDQFtMaEcB3icEtcyAmn7dJyLy1lMvy6eHamW5usvdrDLFNqeuJ5pnhklbaB/2oKNpb8xUvX8E27JTles3l0EGiV9NBL14aOqSbKbpOQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by MW6PR12MB7070.namprd12.prod.outlook.com (2603:10b6:303:238::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 03:11:50 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Fri, 4 Dec 2026
 03:11:49 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Fri, 04 Dec 2026 12:11:46 +0900
Subject: [PATCH] dt-bindings: PCI: host-generic-pci: Drop ats-supported
 definition
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-pci-ats-schema-cleanup-v1-1-027430617314@nvidia.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCQAxG4auUrA20oRT1KuJiJv61ER2HSStC6
 d0ddfkt3lvJUQxOx2algpe5PVNFt2tIp5CuYLtUk7QydNL2HHvOahxmZ9cJj8B6R0hL5r1AAg7
 DqBKp9rlgtPfvfTr/7Uu8QefvkLbtA1qcdkl9AAAA
X-Change-ID: 20261204-b4-pci-ats-schema-cleanup-82e2ae96fc2b
To: Will Deacon <will@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, Mikko Perttunen <mperttunen@nvidia.com>
X-Mailer: b4 0.16-dev
X-ClientProxiedBy: TY4PR01CA0075.jpnprd01.prod.outlook.com
 (2603:1096:405:36c::17) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|MW6PR12MB7070:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d7fe7d3-a7af-4a40-301d-08df51b45678
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|10070799003|1800799024|366016|376014|7416014|11063799006|261009223027099003|3023799007|18002099003|56012099006|261021123027099003|10067099003|261102123227099003|261021121427099003|261022075727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: f68zN3tfKiGjR0bcPRwi86sgq4GWkVTnzjSEVDsYCKHIRzvDFhVWLPPB8X3jK+WXV0P/hC/R3TtQY9U3Zchnkhh/iwuqD2NnoSwC0xrsjt0FEXUKXuRwjkaHw+/hUZ/RQnoC5kYOnt5yrI5SnXiF1miTh3/jH7kvZA1XhNR401+8ChN1WnMpSnwlQvqCmjB5nh3pi0yQaCnIa5/nGxR213nYKAH6Kh3PGDwpi3B6ZnmXAuTF3hOVszQyYE3qEDRSzT4PlA5TNKkeUg56LszlIjPZlUPBOShqOOAji3qiD61ubWIgDtDonJt4DKNgOrXgk42ShKxXX6PgPexzLFxPIvER7G+zf9HayraKw9n2EsYvOQLd8J492dYAfsm/AJUWDs/Apla+LNKnd7tNuk2waPIMf6iuhXEcYfOVv/pyna1GflamCMr+qRdynBEM9rzMUnjz4kKLm1L30IK6BRfhF0+mO1kYD13vsWu/gXvGZiBAkQDxeWso/RiqQNRZsg+PnDv1VxNhus45tW5/1aFpbM0Afg+MzBH1PYGkUULaI00taURwqY0j7iOzgajzhbDsMlQ+GE2Yl+wwUGP0Dt23erKKqjnUfmd+QD8fIvstZyi0snD5CxRnJEIlA1YbAYcsT6VkE/OzRhspI1ipZmZpru3//jZnwBmZLBCN+ovnhd8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR12MB9161.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(1800799024)(366016)(376014)(7416014)(11063799006)(261009223027099003)(3023799007)(18002099003)(56012099006)(261021123027099003)(10067099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aTBwYkFud0FGOFBvOGk3bElJYTVSK1FGaHp2dFNCNkx4N012c0pxeGdoSy9S?=
 =?utf-8?B?Q2NRb2QzTEdjQzlwU0JCS1JOUnQzVGd5S1ZPdkFXNUVlWm1pM2N1VDRtQzY4?=
 =?utf-8?B?UWgrUVJDbEY2Y3RHMXZHdTJnV0NBa2JZUXl3a2lzZ2RKOThMOXRrblFuZFVY?=
 =?utf-8?B?T3pES1RGdHcvTHFkWmp6Z2FGQ2xxQ3YrNi9jaG5SbUV3TE1HZ3JZdXZVd2lo?=
 =?utf-8?B?OE5kS3R6MlV3bUYraCtZL2s2VWxvR09MWEtuRnZ0U2NucVVlTDdueW1ITkc2?=
 =?utf-8?B?RXk1Mzl2SmMyR3lPL01GQkFURk16TXlEUjlUV0NHbzJ1K3hBRUUyT2x3UG9o?=
 =?utf-8?B?TEJCbTdIWFlKcTRzOHdub0R6anFZdDJTamRGMXhtY1lWcnQ4dWYvTFFZRzl2?=
 =?utf-8?B?bnVwQW8zV3k1UjN2SCtLVXI3RjFmZ3B1eStFVVRKdnlnWHBYMk1MVDk3VndN?=
 =?utf-8?B?TWVtVGxRaDEzeXhoWHJDSnJ1bmVoUkhUSmlXeWYvdk84bHduOUVtWll5cUtC?=
 =?utf-8?B?bTdHbmhMbEVoeWxPQm5lVWZ4UEVyRHlUSjI1dWJOajZjR1NzWFBFYXNKQlBF?=
 =?utf-8?B?d25qVGlLRkNTaWVmT3JHYkxDcG50Uk9CelVpeUxRcFcvYjdpNmJJUlJhak5Z?=
 =?utf-8?B?OGhQNTJZKzUwSWoyazR0eWEwTmtjaWlDalRKSXhSZnZZL0F0MnFYM3JNWjJt?=
 =?utf-8?B?UTl4MnIzWVpibHh1SGJOMXlocjAxTGQ2ZWZscmszeE1CQnZTRXBHdHAxZ2lM?=
 =?utf-8?B?TGdZSFhlcWZmUFErNU5xU2JwSEtsRjVScHdFL3JCZk5CaW9SQmpXN05ReDJJ?=
 =?utf-8?B?cmtWUHliLzBzaEZBeHF4bXpiZE5YSTlzZllLWVBDcGxMS2VEdXB0SnlOSkRl?=
 =?utf-8?B?TUdRTmYxR1BwSi9rY1dSaVVYS2hOVWRjRURvMWQzUk1scUxLdTR2UnBMc3Mz?=
 =?utf-8?B?YmFNcFp6MW9MTEVDMHZzU1lXRHIvbEVwdzlMUitOT0JxR1VwZE9sTnBIcXRX?=
 =?utf-8?B?VTlwZ05QWjErYWZBb1czRklnRVVIZml3RmMzZW9LVHY2ek9XbFBCS2xTTjhh?=
 =?utf-8?B?QjVYcDNBcHdHbnQweHFNYnNVbWhTMnpjTUQvUWNwSHRGbVIxQ3k1dEMrazJ1?=
 =?utf-8?B?TTdtRDJhUG96ZHBUTkRBR1Z4MUtZL0RFd1pzUXV2S0wyZ2hOSVdzeUhJVmpy?=
 =?utf-8?B?NXlTZ1d1WUV3ZGNtbUVQMnRrWXpxNVRjczJvSVVkZXh1Z05vVFMyR2ZKL2gz?=
 =?utf-8?B?a2pOR3BuTkt1cHdKck5oSXUwT0lyamxxS1dVSmFMTHk4Q3JENmlKVEVsdWho?=
 =?utf-8?B?c2hmcHZMdWZUL05XOU5xTGZFZDNKOVpuanVmc0o2NWU2OEgvdGxieDUwSysz?=
 =?utf-8?B?RFFoeTYybjZ4MHRwbkUxbk02MjNNNXFZMmxkWENITmNldVBHRS9CcG9keS9m?=
 =?utf-8?B?RGM4QmNwdjBJVGF3Y3dmL1R2VmlsK2t6TjgwK0I0QTJzcGlWTElHdGZNTnpO?=
 =?utf-8?B?MEwxZllrazZ5ZnNsU0RralZHL3F2U3h6R3RhQjJ0ZUlmRmlTd0lQSUxjalJt?=
 =?utf-8?B?L3UrMTJFVDlaT3E1bTF3a1ZxWlIyVkNLL0dHbjROTXB5WXJxeGhBL085aE9Z?=
 =?utf-8?B?WkFTRUY0NUMrTGpQVHFvMG53d1RKczZEMDNuZXFLVWpGZ3lCSCtYOHFUREUr?=
 =?utf-8?B?YzZiKzZ5MGNsckV4SmdWeElvb2xZY3UvZ0Fyb1ZHbG1oY1UxQVpHS2drMGN6?=
 =?utf-8?B?ZmNpVG5aeE9RekVXYTdTS2xzQ0VldU84M05BN1psNS9VYStaWDBDZzhpWFhG?=
 =?utf-8?B?WVN3VTcyZWhsTGZjL0dMOGhrQTBnblo4c2dSdUNHVjdESEIzQkZUU0pEMHlP?=
 =?utf-8?B?TWhSTWl1WU5leitqVitiTnRGdWNiUXE5NndXY2ROeStJZ2JSbCsybkd5Mi9y?=
 =?utf-8?B?M0wrZWtscUpBWjdVNnlqNXFBM21jaURxNmxBeFBpVUJKM3V2WjV6aVlJY0Zo?=
 =?utf-8?B?ZDdoeW43U0ZVQ2N0SHdGS3dUU2RlR0pTZXozMkhFdWhyYTh5QnFNMDZiTjNE?=
 =?utf-8?B?SEw4TDMvdXRFWU83T0pHWkN2Y0dGV08vOExDQkNJalhNMXpEVEIyM1prNmNz?=
 =?utf-8?B?QVNYLzBUQzRUc0xFYXI2NmhzYVNiN3RvanovbTRKd1BkWXFtZlNFalJVQ3J3?=
 =?utf-8?B?TWV0SmYvM0g2TlNIemloRFlnelBkMmtYNWZCdVlnclVmNGtQVURteUZveHdV?=
 =?utf-8?B?T2p0dkNnSzZobFZaNVp0QUxZRHlJSnJpVUJrZFUyZWcyZkNoOUFvMTZYbEh3?=
 =?utf-8?B?Y2k5cDRyazBJOC94dXdKUkp3Y3JEWEpIK3J2ZndzakxDMjZ5OW03ZWpRcmpn?=
 =?utf-8?Q?7n55G9uIXj0FsKfqzS0ypM5QQ1WTu6zfnpd9nB1zPWzE2?=
X-MS-Exchange-AntiSpam-MessageData-1: m79nYJs7K+/JAA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d7fe7d3-a7af-4a40-301d-08df51b45678
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 03:11:49.7739
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oHaLPKggb3CxviUcLME5PspQfm7wu8gzq6M3cfWsWUMQMX5Zdlvwe17YWP3JP0SBLcRFApa1u5fabQVC1sJotQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB7070
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191156_876182_D4F85D94 
X-CRM114-Status: UNSURE (   7.31  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.3 (--)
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ats-supported property is now defined in pci-host-bridge.yaml in
dt-schema. Drop the duplicate definition.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 Documentation/devicetree/bindings/pci/host-generic-pci.yaml | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/Documentation/devicetree/bindings/pci/host-generic-pci.yaml b/Documentation/devicetree/bindings/pci/host-generic-pci.yaml
index 420d551e9af9..3be1fff411f8 100644
--- a/Documentation/devicetree/bindings/pci/host-generic-pci.yaml
+++ b/Documentation/devicetree/bindings/pci/host-generic-pci.yaml
@@ -108,12 +108,6 @@ properties:
   iommu-map-mask: true
   msi-parent: true
 
-  ats-supported:
-    description:
-      Indicates that a PCIe host controller supports ATS, and can handle Memory
-      Requests with Address Type (AT).
-    type: boolean
-
 required:
   - compatible
   - reg

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261204-b4-pci-ats-schema-cleanup-82e2ae96fc2b


