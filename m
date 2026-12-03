Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB37606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 18:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fn1W1aV6;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=HsFT9Xyb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Viapf7Gqdgt1oCQ/0EuinAbhMpEtx3zr0J6RdO/aATg=; b=Fn1W1aV6TBs85n
	0mrFOFXotOm0KCLz64w0uKXdgQamJ6saPYw7LLMojAnnRg7nqmrqppVqeY0O82f3dNWv0pitRLPlM
	XGkrIAT4cuWD22+YazA0Dy6KX/LHVITBN9kUNI9/+R341PNUSTE60xfITjQInnjH6yqE5PneYvQoK
	QIhM1WGmwewPWtRyBmxBMqcWcz70vsyo0D7KBLfb2rNyhp4C2GVD/bcoovg8ayMDKwqGGw9tqzohl
	iooI9B2ztRS1oZTBA28o/4pXhwsAssZjnFznzavAus5oEIHDRbz901GBzPQBWdLv3JiHJGsVnz3f+
	sPGJzuN3fNoVk6J7K9sQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZC1S-0000000FfwB-06zH;
	Thu, 03 Dec 2026 18:59:14 +0000
Received: from mail-westus3azlp170120001.outbound.protection.outlook.com ([2a01:111:f403:c107::1] helo=PH8PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZC1O-0000000FfuF-0Bfo
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 18:59:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l7zp6TecHuGyg3y9fmcVqI5ckrJDmWeUofjVd71u4QmgEaz6bnqe2zDaR6cp4sZXMLBYQiAQceeiTZieP4ba9YUJYvHJyeH/JqExd1sPWSuLh3HzD6f+BSqn82h+2wgqdIqSQrlkFBd1KAl3fUU+aYwLTgnTw+JIiqEWKwY2/XoFZWL0QFP65ux9nlK+TgkFzK8SfVr+5kQGL9QrlndGCTFsRuJjCGYe0IYYVUV1nARMbXmH9RmESZeBufISuBFjhdviL7Ddl8b/5jFVCSarGmB8RJd2XgHS57mw0E3Q6jZqdSGoK0xBfAK5bekakhGeN5i2XLj9g3LIbz/Pc+MDAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Viapf7Gqdgt1oCQ/0EuinAbhMpEtx3zr0J6RdO/aATg=;
 b=kMqj+kBHxuAKVl+2UdzTDlz7FLiGTgV+/Lx7sldBu3RxEAcNA0vuvwmW+uDi+sIa59iPktX8xtjX0uhmMJrPM9z9BekJieAceVnN4Ni5SdEiptobfH3gAiwx9veWud8E5MR7+5Hg/eP7VHxJqZdwqADIp5Ib/ZCr5YuGR+XwnRqfQRk65VjwaCtPl3tu94WxdUXFO9sgclWWqC6N0CZr7wrd1WsC/dGdLdxwGzdTpLgbBtvtLqrBpwBVI7COIR/unKnmt+Q8l76Es5YU4etLmoqYRUwufvL2lKy1P/jP9JQgFuUDY3JhS78IC3kRWdakuXHigII2TSrpQtMc6BDVFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Viapf7Gqdgt1oCQ/0EuinAbhMpEtx3zr0J6RdO/aATg=;
 b=HsFT9Xyb4nrUk88mRBslNW8C80Bhjq/4PGYDX5JoQxF/5/36HIAwRjonI8sF0zfzKBJDsQ9NA9puV34GavsJWpLKuI+ytWAB+Ib22JuIN3elhC3d4Ck+Z+ndd4Jzyt15m/fmj7C5v5+3dEU8cdJpLDRFA6M16a3fnaQnAZUY8dXGPfon0ww2T9oJF6wHIinRIIB7DyeRHxGuRidIol/ZHEd34PaBkngnN0QFJ/Bf1c43oGKZNB9HEkB7+IVpOhOBxM6QPVWypiTJh7KBClPHGVJrIAjAWwFmYIIWXcNiajK9WVS1U+qggRNcx6haOCtvJMD6TIWFxo1AeQ91mpB4yQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
Received: from BN0PR08MB6951.namprd08.prod.outlook.com (2603:10b6:408:128::14)
 by LV0PR08MB11012.namprd08.prod.outlook.com (2603:10b6:408:331::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 18:59:04 +0000
Received: from BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178]) by BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 18:59:04 +0000
From: Anthony Pighin <anthony.pighin@nokia.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: Madalin Bucur <madalin.bucur@nxp.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Camelia Groza <camelia.groza@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: fsl: qbman: flush the private memory before enabling QMan and BMan
Date: Thu,  3 Dec 2026 13:59:01 -0500
Message-ID: <20261203185901.1734264-1-anthony.pighin@nokia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axGb8nky2QhSX8xx@lxl00025.wbi.nxp.com>
References: <axGb8nky2QhSX8xx@lxl00025.wbi.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0P220CA0005.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:610:ef::8) To BN0PR08MB6951.namprd08.prod.outlook.com
 (2603:10b6:408:128::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR08MB6951:EE_|LV0PR08MB11012:EE_
X-MS-Office365-Filtering-Correlation-Id: 5063c66f-c075-43e1-b84c-08df516f7fe3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|261021123027099003|261026140227099003|56012099006|261102123227099003|261028144727099003|261022115727099003|261022075727099003|261022113327099003|261022105027099003|261021121427099003|261021135927099003|261026121527099003|10067099003|5023799004|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: OkpRboNdI+fbXPbb9ah4Onf6gdaWO/4iYeGIUwm243/sBwChpGlg4ubav2tq1wliOJFdatCxF+6+fJeViN16FDzpVcz2Vq9zpxJMrMEgnlxnSmeFLxGVNPuujpZx9P5TyITDRJ8NCRDXCKk7+3DI8bgvCna/n+Fn5Gcp69HdIvobBvajHLxB2z1DYy/5HuLc0hxAWZLydDtpFssRZX5yoiyTI+emjVqhHsv8zS9liKNlZyzXH1m0YB4I4LyxlzaEq1oVKpyfOLhlV/+YMUWUouxOtREv0ZOr7UPaquzq0lr3UrikqpbnNPZGZE625Yuncj7xVvi0kfMEl3CPI2A68sEaOHjQygEb2zjjHgmkJVVD/GjNfuUS5Y8ZyJJ+CN1SPIWV5vL2DeHhdcrf2lu4khLGqFq/501JLvynV6DA8hbAy3dqCy8/il43yfOVzSAdE8PwstYSAh04hOM3Q87IYupgzDt6rhhwclLLiZcKVPChYtkHbLyHbvGEKKyjO2zzS9zl/OWvuJcDDMiTDa8ZovfsJaELo+JqPhiWKOS3cLtlQDcljm9CeWlLx4Pu/6A6gmHW2S/vm1SjC+UKCCexpRxEouzk94XLKwWr3TD0CyzkUx4Mgw6uWYm3KMhg1pyeQDfcYXVBctJOjwW1yN9mhsvBZZi99HbtMOov6F+TjKk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN0PR08MB6951.namprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(261021123027099003)(261026140227099003)(56012099006)(261102123227099003)(261028144727099003)(261022115727099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261021135927099003)(261026121527099003)(10067099003)(5023799004)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qeZOkWETCq7h2wxY4EgRW+FkNItvofTrLiLiSiRs/MYDk2NdN1J1hTMbYzwP?=
 =?us-ascii?Q?S54zzTlvQRF+uhqq52Qce7+pYPAGSe8HERB9Lh8AhhnpDMGPHM4UUetliO+v?=
 =?us-ascii?Q?ShhxQSOySVvj1aHN46hm1vpgBr4uTYk1saTdlcygpd+e+LMxLWT9eW6ZMQJ1?=
 =?us-ascii?Q?/8k/ZaHNNxzHEQupSHGev0IuUAEc7YnQBp9tFVO5smciELVV3nL2fbB/IqHV?=
 =?us-ascii?Q?t5O6nPxXkOrk5mzqS7uGqFmfAkKs+nhZgNO22LsiYSlLqOOcPKigDo5KPcsT?=
 =?us-ascii?Q?tXOurrOrnJoEy0K4dBs5K+0njdD+9LXM2q2XozWfwYumh6zyLUVtk9sxQJZ9?=
 =?us-ascii?Q?JrczogDXv0z9XBXbwqWSTHLER4VCyq1U6X6KyjdlYG6gj1xStEkNF4UxKOfl?=
 =?us-ascii?Q?N2ZoLq5xnHicroYi4vGLa8k6yKB6hVOEqdpHlQk0kpPQicd+DsR07njfiIMM?=
 =?us-ascii?Q?AnzSxOOPeACnfQmvnIJYikoyNpg4DNF0MGZ/wacX3t7Jca8b7rTw2iileURU?=
 =?us-ascii?Q?+f2McJ6wJ7Yj45c/a23HX5AIP6K3iaLlQGuY9mTu2VPmxESojAASHj3brFaI?=
 =?us-ascii?Q?/iKJ+mmfCFzHEEUPa9HWv2vJof6bHkBTSk6JjiGNXhAj3+4JSHKAGyaXjSTe?=
 =?us-ascii?Q?mfF5kXbaEa0mwAwTB5A6dVfrJ2kxtR6NOtMGNiu8Gk6yJKgAdBmPQ15ni2OI?=
 =?us-ascii?Q?B664GzdHWEGiygwaoMFAArbtQcisJ/Eok0Cq7h9hIrvQ6UxCK0MKg7WG2cE0?=
 =?us-ascii?Q?YYI6cfyYzctd2N5y3+QVeOSt03EhYciKxJTamA/WnChdQCOyQBjh+pymcXhe?=
 =?us-ascii?Q?9y0lOEkIW3GgssHse0/CV701JiRiIpFdxqGZi9lKXd0Ip0CawZqkAkVfwv96?=
 =?us-ascii?Q?MEnzpBMdfCCuTYNXyyQKDBXnTRC4xPmufQqBTHhZnCzdLaWnw638+ff2dgsB?=
 =?us-ascii?Q?m6HHtZPfciYTzDsSH5hAQRQVcQdb6m6FVvzyz2Ust/KoDkwgVpqO4NC/RWyX?=
 =?us-ascii?Q?xqgVLzB/ywVVDBRbJbwZITAIudYQcPxAqdR+5aQQn7FsuUNiE3mNC96fa+Ew?=
 =?us-ascii?Q?YFwjZ/itkEXmVy+GPF+yjUiUJ00jyc16BjlkfJRxZELAAd8ZHmJBJDKm/g6W?=
 =?us-ascii?Q?g9TKo/Ha78zfkjn4RhmcR7HdAmMp45Qd2hy/C1twkqs2ya4HjgNLkbxuMzm9?=
 =?us-ascii?Q?PzUhyeWtwrBomrZm8NXLoCeU/memftCd3eybh1HdaQ8I7FTrpKhVxgPTq7Na?=
 =?us-ascii?Q?xlEajguFHYkrft6hXf9xFPFtxx570wCF9v3h5K7161Xdfz7bFbERfsSqWUXO?=
 =?us-ascii?Q?wtEiUr3Juk2D6iFE6S1ZXLuZBNoWsPQXLAHE3h9MjtmEZBAinbzWO+AiytPV?=
 =?us-ascii?Q?mieI80rVeILK2fFGXv0gSkkIOA4xMRF1QghdrkJ8Jfo61NsA2WsF4gEU/Rmk?=
 =?us-ascii?Q?mCbh5KSJGpn482p9drL9aFrvLnjWKACOUHBhz3lNRINhdIcrXl8tuyZwWqUj?=
 =?us-ascii?Q?18ZLrZv9RZIybhtE888mQwiE3xZlv7fPfqwlOp5uzziTMwjFA22MWL6bKQec?=
 =?us-ascii?Q?pQdwrjRMmL2ty9rbwCRjnDKbMK9ruSV5T1CRIIXRkbESnuEfAGFGwY/LeC2u?=
 =?us-ascii?Q?K4n+FPzWEn5hfRq3CgmF2QG2bb7NXPwiOuZdtX3W0GD7PO0f8LHFkeyrWQaB?=
 =?us-ascii?Q?fkAx0ZKCHKWVFqIruD38hPephrvAGicgjRiXldpHz8ijm4kas29EbIRTc3fJ?=
 =?us-ascii?Q?UkU9nA/ER7fbmt4k4gclPgH/E8QUzpk=3D?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5063c66f-c075-43e1-b84c-08df516f7fe3
X-MS-Exchange-CrossTenant-AuthSource: BN0PR08MB6951.namprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:59:04.1901
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 90d4p9zno/tI+DSD2OrchsV4I/gfehE9voSAZO2Tq5yRHxqFDHl7yba26NgooRbj/BoCihVaU65hgicFvJlsrRwD0hV8ppRxl9lCACmVEg4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR08MB11012
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_105911_231732_CB0A0336 
X-CRM114-Status: GOOD (  16.68  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vladimir, Madalin,

Thanks for the quick look.

On Thu, Dec 03, 2026 at 07:01:13PM +0200, Vladimir Oltean wrote:

> Technically here, dcache_clean_poc() is sufficient, correct? Cache flush
> is what we need, not necessarily invalidate (there are no subsequent reads).

Yes. Only a dirty line written back over data the hardware has stored
does harm. Clean lines are never written back, and the CPU does not read
these regions.

> The major difference between QMan and BMan is that bm_set_memory() does
> not do any memset. So what am I missing, who dirties the cache lines for
> FBPR, and why is FBPR even mapped by the CPU?

In Linux it is not mapped at all. The regions are no-map reserved-memory
nodes without a reg property, which early Linux places at the top of
DRAM and keeps out of the linear map. Before that, the boot chain runs
under UEFI with all of DRAM mapped cacheable, and on our LS1043A board
the EFI memory map puts all of FBPR and most of FQD inside a 32 MiB
EfiLoaderCode allocation. Cache lines outlive the mapping that brought
them in, and the arm64 boot protocol only requires the kernel image to
be clean to the PoC, so nothing ensures there is no dirty line over that
memory when BMan is given it.

I have not caught such a line, though. Counting the cached lines of each
region just before its registers are programmed found none over eight
boots, three of them power cycles, while a control of deliberately
cached lines was caught every time it ran. I have not tried kexec, but
we have hit this without it.

What I can show is the consequence. Forcing a dirty line over FBPR to be
written back after BMan is enabled makes BMan hand out zero-address
buffers. The field hits match. With an out-of-tree check that drops Rx
frames whose buffer address is zero, one board logged this burst at
boot:

  rx_default_dqrr(mgmt): NULL buffer! format=0, offset=256, length=97, status=0x4
  rx_default_dqrr(mgmt): NULL buffer! format=0, offset=256, length=342, status=0x4

Only the address is zero. The offset is the usual Rx headroom and the
lengths are real frames, so FMan received into zero-address buffers
taken from the pool. A zeroed PFDR would have cleared the whole frame
descriptor instead.

So the BMan half rests on the same requirement as the QMan half. Memory
handed to hardware that does not snoop must have no dirty line over it.

> Note that out of all 3 DPAA reserved memory regions, only QMan FQD needs
> zero-initialization.

Agreed that only FQD needs zeroing.

Thanks,
Anthony

