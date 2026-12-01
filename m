Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38996606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cfAsTAFq;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KTkUIpnA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6yFu67IirRKfk0gLplvlWu1BeSasdxEiR1G4y2Pcubk=; b=cfAsTAFqAxNvybaZ8Z2MlQICUY
	qMQiuiwOvXCjt4GCVsSW4mOWXyd2CIqT4XEIEu7KRT1+b5FjnPYLq1lGJLxgiA5sUzPOBiO+ChkeL
	fkIKmh+ytx2rOLzPrAKDhxSXe9Mqirgo/LcO7jWFOLwce6WON8Xgq31fihHbKZP4rcrVH6bYb5Qs9
	6nEkIW35DVXnyYrpBD9ys+ILmG4dRWHZvR5PY3IQzEzLvXrL3wJR0Wzy9BmTMYU3RprSzmZFiS5+I
	1ZQoacTImEL0scJHsFe4bN/0ndtfENxt1UDo24SIgnZ7qX8BYfp2LjH8B/4aLVFCPJ4Qaft2OL0bH
	lQ4ubuRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKS7-00000007Fed-0H62;
	Tue, 01 Dec 2026 09:47:11 +0000
Received: from mail-eastusazlp170120007.outbound.protection.outlook.com ([2a01:111:f403:c101::7] helo=BL0PR03CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKS4-00000007Fdb-2Cyp
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:47:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xt973efj3OrJJoB4ko01fmgziFjjVYxqd5Ur0ie3/OgRO0lN/rrYbfdcbdWsSiR+FcPBo7jqlWNflidL7tywKFSxOUD4xCPRlDK2XQjAdxg9BXlJQS+884fyrjrL6RVi+7QbTTrV/ifqwsxW3Mws5Q3DuwmdlaMQ1jnrzIT9LID+PJfzOmTymdr/D4+TREmb2pD91fZpy6NZ2RRbPJWdlmBsTxObxBDmiYcRkmx+pX6ZN9aefM81g1qB0Rk3yUwxFEDkIwzbAWFHi4GXls4USZRaI28D12ydR4e/2K7x6+ujGSU3q09xcoRHCj+crlj3l4ULiuL12xSSeDsbaZdHSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6yFu67IirRKfk0gLplvlWu1BeSasdxEiR1G4y2Pcubk=;
 b=YXtRzsxZYX5xpquzqHxhc1tJ2fJ+ArojL3wyqE6t6/tSyJzBkSguQq8w+wrNl8nH4IFJYeaoePb+0p5ONyxbsZrhruNN3C8q+hIg66VpQ7kvqie4xytfr7O51ltsOt9e1Z1ZJ0/k6XB5MbCkqX4QLema/nlRg4NDZ3rrYTHWfSgdEer7a5cMn9noTjwXb30Q/zQ+Lh07E+mY3UFxSmebSUyIQe3eARCdJys88alMnns6Pygj1XBn1ggZ8A9QNj2V/GhhUoA442+efT/8rQLl7aVuZF80NuFfOtEyBjS6MWG4QPkW6u5zxhBx0MiLJEj2TImGiZp1EOPXxSLye77piQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6yFu67IirRKfk0gLplvlWu1BeSasdxEiR1G4y2Pcubk=;
 b=KTkUIpnACo2z1E5rhHlZdJUTvHBOp8Sa5iHEwBmzIY00Ijs+6jWrLq2RMK8us1GKfmI15l721uRIqrg17IryY1wC70LYVkcJdTLY2Vg3dJUM3eRLz+9BM7+HeDFEOqy5bDOvpUsyLVPtKQaH3MUa8JM+citqWtifvxU+MNzH4AQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS7PR12MB9549.namprd12.prod.outlook.com (2603:10b6:8:24e::7) by
 LV3PR12MB9437.namprd12.prod.outlook.com (2603:10b6:408:21d::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Tue, 1 Dec 2026 09:47:00 +0000
Received: from DS7PR12MB9549.namprd12.prod.outlook.com
 ([fe80::bace:1330:9ab2:acc6]) by DS7PR12MB9549.namprd12.prod.outlook.com
 ([fe80::bace:1330:9ab2:acc6%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 09:47:00 +0000
Message-ID: <0063ed0a-7edc-453c-a536-c86f657723a9@amd.com>
Date: Tue, 1 Dec 2026 15:16:53 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] drivers: firmware: xilinx: Relocate NVM library APIs
 to new file
To: Jay Buddhabhatti <jay.buddhabhatti@amd.com>,
 Michal Simek <michal.simek@amd.com>
Cc: Ronak Jain <ronak.jain@amd.com>, Aravind Thokala
 <Aravind.Thokala@amd.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, git@amd.com
References: <20261127114839.1428778-1-jay.buddhabhatti@amd.com>
 <20261127114839.1428778-4-jay.buddhabhatti@amd.com>
Content-Language: en-US
From: "Jain, Harsh (AECG-SSW)" <h.jain@amd.com>
In-Reply-To: <20261127114839.1428778-4-jay.buddhabhatti@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0301.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21e::15) To DS7PR12MB9549.namprd12.prod.outlook.com
 (2603:10b6:8:24e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB9549:EE_|LV3PR12MB9437:EE_
X-MS-Office365-Filtering-Correlation-Id: 72715b21-3fb8-47fd-6416-08df4f900b86
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|5023799004|261009223027099003|22082099003|18002099003|6133799003|3023799007|10067099003|56012099006|261102130727099003|261028144727099003|261021135927099003|261026121527099003|261026130827099003|261026140227099003|261022115727099003|261022105027099003|261022075727099003|261102123227099003|261021130227099003|261021121427099003|261022113327099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 2PrKQ3VROgO9vgF4qYNuV4hPdXHRSerWjitRSVVIEZgGG+oefuz3n4gZxCjSRUrmEH8Z0x+pXYwAyLQBXktI7rU3Mt9cZRDKKiLYQYKFh9bzI+ayLu6VwaWO3MAsdGuZARStNq4Jyzgh1WkcmM+GMPKok10oQRGc+movPh6c10w7E4+sFVmW9HyDQZqivXnCAQkWWq47qEmgSV8tPljODI8aOUsPFFfdjCZ/AXdD1cLp8/MYimCC1G4xs9Y2mCwyhrlyBbrVcqrawt+u7/9cpEoQJUq/w4bNmyn9qzhAHfk13WkZySK6ZQk4ijvF+/Tmo7pEdgntX0NDYSYemBipPl7OTrqliqFEjD55SDUaaKJ5MGWB1BiswoRpuSrz8WaOKqjMbMqpwjyfc75432sXqcNWQFXMiAK9fMGEWk24zyE/VZdKOdOnp4lHj5dlYMh43JHYLk3B4jCzksp35s81D1fd2wtofm3/A/HsRaPm9RNr3B3cDm2XXDKLEQtztyhZbbiwcs4u5zHUTqedyvvfrBF8EnoRQherrlMYsbskvCNyf0/fb+uzv8s3ZowcFHtUJuuVjMszataoH6BdD6+Bc0h7l9mBGY61Xx91prKJIa5cBif/mtOFLEFsnDlM+TIMTNAuc7hZ+vl+hcHFFlxSTf5tx1/g22UsSLv/oIsaLjY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9549.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(5023799004)(261009223027099003)(22082099003)(18002099003)(6133799003)(3023799007)(10067099003)(56012099006)(261102130727099003)(261028144727099003)(261021135927099003)(261026121527099003)(261026130827099003)(261026140227099003)(261022115727099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021130227099003)(261021121427099003)(261022113327099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VGdNM2QxZGVMR1NtL0lOOUlzVldxa2N3ZllTSDAvZHVFNnJhNFV3N0g5RzJU?=
 =?utf-8?B?S3lVL1N1SkNKcnFYRjN3NTBaS012UEF6ZVplT0htOVc2L2JHZG5lSUwxQitG?=
 =?utf-8?B?SDBrZG9JenZ2OEJlQk5ndGRhOXNBMXhxT010TEZLM1o3ZHNIR2Zkcy9GVXRw?=
 =?utf-8?B?TlY3RVduLy9QZnZFYXM4WllaMjdyRU1TdHcyTmRUcHJXVTdrOVg3bEFqR0xW?=
 =?utf-8?B?TTNMTlk5bVdyYjhuSUx4ZXhLbjRWUWNscnA4TGRkajlFaE5qMFc4clBPSE1U?=
 =?utf-8?B?bXYyenJlRDczc0dlSnlCbi9hSjdNWjlYUU5vcmh6NngrT3kxVDgveC84dTlU?=
 =?utf-8?B?WjlSM3R1SGFPVk9wMUY5WWNZSEE1cVBNS1J2d2dtbkpJT1BzM1F6ejgybWl6?=
 =?utf-8?B?TzFQK2NPVk9NSVZBQ2NhZkI4aEUxZnJJMVRBSndyUVRvWTJpeHMzMlpMZldF?=
 =?utf-8?B?ZEZFb1hHTFB5L282MjhFa3VGdW9kZE9FT3I5SGhrRU5WQTVLa2RoL2NCbUVG?=
 =?utf-8?B?N2l2dWE2OW9mT2JlaC90ZGR2WjYwcGhGeldBanZKVVBaaSs1ZkpNMUxPUVRn?=
 =?utf-8?B?YlpseDZyTnJSTnRVWmZObFBJV0tKNHBHUzBTNk04bXd4UEVHelZFbGdINVpw?=
 =?utf-8?B?YmdHeWZ6c0hOQmh1MVVtY0liZlZxdGc0WFV5VWRFSldkeTFuYkg0TEpZMS9n?=
 =?utf-8?B?bjIxUTZOd0l1OXRHdk5WYVRaWElTRnNaKzUzcENTL3RVT1pEalB5azVnOHow?=
 =?utf-8?B?RUhmRVhZc0RnK0JSZy9IMGFlOTlJMnhqL1NET1BaM0dtTkZuSHRac2FzQmJq?=
 =?utf-8?B?alQreHpyL0dCZEQ2K1Q5WExIZStqM2VCdnA5L2M4VHNjN1JOVmN1cHdsZnJB?=
 =?utf-8?B?TE9KT3N5aWlzUXJuM0dKL1k3QzNTVGVzZjB1a1NkYk5Mek92Z0FudXY0N3VC?=
 =?utf-8?B?ODA5R0ZIQU5OaTl2UGpuT00xanhucGtyTDM0VGZ2VC83TnBKMDJIRTRNTVdV?=
 =?utf-8?B?U2t2d1hkQTczODRvVDROVHBwMnFOVnhKNUlocElMa294SUJDT0hyeXBJcUw5?=
 =?utf-8?B?THVPbml5a2NOdjBKcnJ6M29vdHdYRXIyaFA2VmFIUzJvSDhvblg3TFdJSGha?=
 =?utf-8?B?Q0JXQ1FDdHROTTc2eG44dVhQVUhVc3lsNGp1RGhNUjJ6YTFxRmdFVDZBY29w?=
 =?utf-8?B?aVdUWnNrK2lFdm9KV1B3ZWZXb3Awa0ZVT0JpZFprZzJnNFBLNDh6Z3ZpUzd0?=
 =?utf-8?B?WmhVUzlSVVk1V0NXdHhwRmRRdUJ1eWUwODA3OFNxeWNIUFphTWJlREx4M3po?=
 =?utf-8?B?TWQxSm9aUlhGQzI2aGI2eGpqTmt4N1JRWmF3eExhSFk4VWY4UXNzOVhNZmc1?=
 =?utf-8?B?dkRCSk9LaW1DeWhsWlEyaFZvc1ZCdmRpbGR4TWtqRTlXblhtbXFUbXRCdEZz?=
 =?utf-8?B?V1FpWTg4VXdrcHg2K2JuVVg4a1U2RENXdyswSFEyRElyNHlVNE4wQjA4bFhr?=
 =?utf-8?B?dS83VmtlME52ZFhVeHFPVHlOSUFDbUFlS3JlWWJvbmxpV28vYStkVjVxV0J0?=
 =?utf-8?B?QWhrMHRON01oY0xPeXROWG1GcE1EZVRGNTRsYzZoQXArWmFodXZPR0Y1Wkcx?=
 =?utf-8?B?NnFqU05aNWdWRC9LTmFDRVJOOTYxUFNxMlNmZExJNFFOTWtjcCtxNjllcEI1?=
 =?utf-8?B?UTM1b09KYmd3L2M4UWpWRDJWc3VtSU1jcnh3K3FybnNhTU11b1Vwa3BQSEdM?=
 =?utf-8?B?aEZhMFA2UW5pQUlpU3d4cm05ZWJBQjhOckhsR0tCcEZnSTkwbStWU28rN3RE?=
 =?utf-8?B?ZGNkM0cxdk9VUHBic1pRZVNJc0wxNHRKdTdndEttQ0VJL09vVHAvc3M1aGtK?=
 =?utf-8?B?d3lKOVByR3dtYVhuTjI0Y1h6SFVhbDMvaWowZnZ2NXlvaVQ2UGphcVdQSDlj?=
 =?utf-8?B?SVZxR3ZTbGJYRks4VmJBSHZxcWk5eEM3Sml0cGJZK2Y5WWdrbnBtR0tZRDJ2?=
 =?utf-8?B?dXA0dmlXSWdWK0IwU3NZUksyMDBnYlhJU3VtRFowZVBCVGlXNFZXT3g5eXpS?=
 =?utf-8?B?WVJEQ0g2dXBDbDgwN05RSG5nS24rZ2RZTkVNS2tLRUd2WlVSa285cnFCcVhK?=
 =?utf-8?B?RkpmUVZ5dVVJT3ZDZEpLbmRlRWtTdUFIOTlvV1pTTjNGWEVMd09BMkVxdTk1?=
 =?utf-8?B?TlJXeEFJQlpIaFY5ZEwwU0tnaVlZNnduRUVFeUZKWm92bjk0NzJMZExiaU1j?=
 =?utf-8?B?K1JKaldFYTNHanpJbGlrdDFia2o3dEhvdERJcVRnRGV0RS9McDBRUk03V2w5?=
 =?utf-8?Q?SJi5IdQLJnzj8kiiPE?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72715b21-3fb8-47fd-6416-08df4f900b86
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9549.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:47:00.0291
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UNiKiWqSYWOb7ceLpnCEEAIHgDyHmHbXsBm88KBYY/ge6fEI/I4vYG5cG9eCL/om
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9437
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_014708_662246_EA9FDB8B 
X-CRM114-Status: GOOD (  23.42  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/2026 5:18 PM, Jay Buddhabhatti wrote:
> From: Ronak Jain <ronak.jain@amd.com>
> 
> Move the NVM library APIs into a dedicated file and header to improve
> maintainability and reduce complexity in the firmware driver. Keep the
> existing behavior unchanged.
> 
> Add a MAINTAINERS entry for the crypto and NVM firmware files. Include
> the new NVM files and the existing crypto files in that entry.
> 
> Signed-off-by: Ronak Jain <ronak.jain@amd.com>
> Co-developed-by: Jay Buddhabhatti <jay.buddhabhatti@amd.com>
> Signed-off-by: Jay Buddhabhatti <jay.buddhabhatti@amd.com>

Acked-by: Harsh Jain <h.jain@amd.com>

> ---
>   MAINTAINERS                              |  9 ++++++
>   drivers/firmware/xilinx/Makefile         |  2 +-
>   drivers/firmware/xilinx/zynqmp-nvm.c     | 35 ++++++++++++++++++++++++
>   drivers/firmware/xilinx/zynqmp.c         | 24 ----------------
>   include/linux/firmware/xlnx-zynqmp-nvm.h | 28 +++++++++++++++++++
>   include/linux/firmware/xlnx-zynqmp.h     |  7 +----
>   6 files changed, 74 insertions(+), 31 deletions(-)
>   create mode 100644 drivers/firmware/xilinx/zynqmp-nvm.c
>   create mode 100644 include/linux/firmware/xlnx-zynqmp-nvm.h
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 8caad731367b..e010589c13e5 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -30660,6 +30660,15 @@ S:	Maintained
>   F:	Documentation/devicetree/bindings/net/can/xilinx,can.yaml
>   F:	drivers/net/can/xilinx_can.c
>   
> +XILINX CRYPTO AND NVM FIRMWARE DRIVER
> +M:	Harsh Jain <h.jain@amd.com>
> +L:	git@amd.com
> +S:	Maintained
> +F:	drivers/firmware/xilinx/zynqmp-crypto.c
> +F:	drivers/firmware/xilinx/zynqmp-nvm.c
> +F:	include/linux/firmware/xlnx-zynqmp-crypto.h
> +F:	include/linux/firmware/xlnx-zynqmp-nvm.h
> +
>   XILINX EVENT MANAGEMENT DRIVER
>   M:	Michal Simek <michal.simek@amd.com>
>   S:	Maintained
> diff --git a/drivers/firmware/xilinx/Makefile b/drivers/firmware/xilinx/Makefile
> index edfba4110a7c..d23d41c6a8ac 100644
> --- a/drivers/firmware/xilinx/Makefile
> +++ b/drivers/firmware/xilinx/Makefile
> @@ -2,5 +2,5 @@
>   # Makefile for Xilinx firmwares
>   
>   obj-$(CONFIG_ZYNQMP_FIRMWARE) += zynqmp-crypto.o zynqmp-fpga.o \
> -				 zynqmp-pdi.o zynqmp-ufs.o zynqmp.o
> +				 zynqmp-nvm.o zynqmp-pdi.o zynqmp-ufs.o zynqmp.o
>   obj-$(CONFIG_ZYNQMP_FIRMWARE_DEBUG) += zynqmp-debug.o
> diff --git a/drivers/firmware/xilinx/zynqmp-nvm.c b/drivers/firmware/xilinx/zynqmp-nvm.c
> new file mode 100644
> index 000000000000..15c646273aee
> --- /dev/null
> +++ b/drivers/firmware/xilinx/zynqmp-nvm.c
> @@ -0,0 +1,35 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Firmware layer for XilNVM APIs.
> + *
> + *  Copyright (C) 2014 - 2022 Xilinx, Inc.
> + *  Copyright (C) 2022 - 2026 Advanced Micro Devices, Inc.
> + */
> +
> +#include <linux/export.h>
> +#include <linux/firmware/xlnx-zynqmp.h>
> +#include <linux/kernel.h>
> +
> +/**
> + * zynqmp_pm_efuse_access - Provides access to efuse memory.
> + * @address:	Address of the efuse params structure
> + * @out:	Returned output value
> + *
> + * Return:	Returns status, either success or error code.
> + */
> +int zynqmp_pm_efuse_access(const u64 address, u32 *out)
> +{
> +	u32 ret_payload[PAYLOAD_ARG_CNT];
> +	int ret;
> +
> +	if (!out)
> +		return -EINVAL;
> +
> +	ret = zynqmp_pm_invoke_fn(PM_EFUSE_ACCESS, ret_payload, 2,
> +				  upper_32_bits(address),
> +				  lower_32_bits(address));
> +	*out = ret_payload[1];
> +
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(zynqmp_pm_efuse_access);
> diff --git a/drivers/firmware/xilinx/zynqmp.c b/drivers/firmware/xilinx/zynqmp.c
> index fe887d5e9354..619ead2069c5 100644
> --- a/drivers/firmware/xilinx/zynqmp.c
> +++ b/drivers/firmware/xilinx/zynqmp.c
> @@ -1597,30 +1597,6 @@ int zynqmp_pm_set_requirement(const u32 node, const u32 capabilities,
>   }
>   EXPORT_SYMBOL_GPL(zynqmp_pm_set_requirement);
>   
> -/**
> - * zynqmp_pm_efuse_access - Provides access to efuse memory.
> - * @address:	Address of the efuse params structure
> - * @out:		Returned output value
> - *
> - * Return:	Returns status, either success or error code.
> - */
> -int zynqmp_pm_efuse_access(const u64 address, u32 *out)
> -{
> -	u32 ret_payload[PAYLOAD_ARG_CNT];
> -	int ret;
> -
> -	if (!out)
> -		return -EINVAL;
> -
> -	ret = zynqmp_pm_invoke_fn(PM_EFUSE_ACCESS, ret_payload, 2,
> -				  upper_32_bits(address),
> -				  lower_32_bits(address));
> -	*out = ret_payload[1];
> -
> -	return ret;
> -}
> -EXPORT_SYMBOL_GPL(zynqmp_pm_efuse_access);
> -
>   /**
>    * zynqmp_pm_register_notifier() - PM API for register a subsystem
>    *                                to be notified about specific
> diff --git a/include/linux/firmware/xlnx-zynqmp-nvm.h b/include/linux/firmware/xlnx-zynqmp-nvm.h
> new file mode 100644
> index 000000000000..65dda350b66f
> --- /dev/null
> +++ b/include/linux/firmware/xlnx-zynqmp-nvm.h
> @@ -0,0 +1,28 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Firmware layer for XilNVM APIs.
> + *
> + *  Copyright (C) 2014 - 2021 Xilinx, Inc.
> + *  Copyright (C) 2022 - 2026 Advanced Micro Devices, Inc.
> + */
> +
> +#ifndef __FIRMWARE_ZYNQMP_NVM_H__
> +#define __FIRMWARE_ZYNQMP_NVM_H__
> +
> +#ifndef __FIRMWARE_ZYNQMP_H__
> +# error "Do not include this file directly, use <linux/firmware/xlnx-zynqmp.h>"
> +#endif
> +
> +#include <linux/errno.h>
> +#include <linux/types.h>
> +
> +#if IS_REACHABLE(CONFIG_ZYNQMP_FIRMWARE)
> +int zynqmp_pm_efuse_access(const u64 address, u32 *out);
> +#else
> +static inline int zynqmp_pm_efuse_access(const u64 address, u32 *out)
> +{
> +	return -ENODEV;
> +}
> +#endif
> +
> +#endif /* __FIRMWARE_ZYNQMP_NVM_H__ */
> diff --git a/include/linux/firmware/xlnx-zynqmp.h b/include/linux/firmware/xlnx-zynqmp.h
> index 5038c9051dca..852e952fc8e5 100644
> --- a/include/linux/firmware/xlnx-zynqmp.h
> +++ b/include/linux/firmware/xlnx-zynqmp.h
> @@ -18,6 +18,7 @@
>   #include <linux/err.h>
>   #include <linux/firmware/xlnx-zynqmp-crypto.h>
>   #include <linux/firmware/xlnx-zynqmp-fpga.h>
> +#include <linux/firmware/xlnx-zynqmp-nvm.h>
>   #include <linux/firmware/xlnx-zynqmp-pdi.h>
>   #include <linux/firmware/xlnx-zynqmp-ufs.h>
>   
> @@ -594,7 +595,6 @@ int zynqmp_pm_release_node(const u32 node);
>   int zynqmp_pm_set_requirement(const u32 node, const u32 capabilities,
>   			      const u32 qos,
>   			      const enum zynqmp_pm_request_ack ack);
> -int zynqmp_pm_efuse_access(const u64 address, u32 *out);
>   int zynqmp_pm_write_ggs(u32 index, u32 value);
>   int zynqmp_pm_read_ggs(u32 index, u32 *value);
>   int zynqmp_pm_write_pggs(u32 index, u32 value);
> @@ -775,11 +775,6 @@ static inline int zynqmp_pm_set_requirement(const u32 node,
>   	return -ENODEV;
>   }
>   
> -static inline int zynqmp_pm_efuse_access(const u64 address, u32 *out)
> -{
> -	return -ENODEV;
> -}
> -
>   static inline int zynqmp_pm_write_ggs(u32 index, u32 value)
>   {
>   	return -ENODEV;


