Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B233B606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 09:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2DdXJpwV;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Zkmj4qtK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Cxs/sPmJfiiCYHWX7Y2MWAL4KCI6qIgvBm7e7lYqjho=; b=2DdXJpwVK55bFC
	pqekZKi1i6Ql5TAdAv9Zfd8LW5jSDlwiE1T6WJ9VCRzWw1RtUuSwiHhwZpT/lzHv3m3xI3dYbYQVf
	bOW/XuVzjFx59jCL4a4ujvxeCuzXrVhLYYmKWYDfzfhTzsEg4lllft0+zsWEeKTjQa+aN3TcO0Q0v
	/9Z4bYTEb008483v7XPBIW5UBuTTKzcHStXiWMMYdMGMqIb6tz72YZMlRIULK50dCplOnRQNSCqqB
	LBdP20XyRz6KNaXTxxbcjZYQZVQ0AQivBVfLrBZeN54dBURO7NO37uYZ03JiwwGtRCLBpmN2Lp+lt
	xWNaJJ184LX6GZxVT53w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbEl-00000001l4U-2PPM;
	Sun, 29 Nov 2026 09:30:23 +0000
Received: from mail-southcentralusazon11011019.outbound.protection.outlook.com ([40.93.194.19] helo=SN4PR0501CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbEA-00000001kmC-1L90
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 09:29:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tz2a9y3PGv7EuRqu3Xqr4aBN7nci3d2m1LUfOY1sIZl9dW09UhtfFnRv73O4hLeKtUkZdETWINrFhVJ91zg+4Gvj7XNHK3TJt/AF+wulM1SiEIP8ayHCUSdBRCjWZJ3PSaOFBsgK/+Jok+LJa9McoG+pZMgElYKP1YZT6BEU98Ye08CvU0UEQJaOPHd59eTX0wkXIN/Se5mLxDewOA7bPUq36PLv6f3InnGli16mjDchQ5UIB//4CeF3UaCCBT+tDKDPc7Afb4yLUUI4P1iBdSrd2blLch1mG8tKl9hf1CvvOVslIxp1Qede6C/syx/25KAMRucH/WilexeoBLOFvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cxs/sPmJfiiCYHWX7Y2MWAL4KCI6qIgvBm7e7lYqjho=;
 b=aPOe58OtT43BsOOSp1vF7RCKef5KwtN5410CY09RDghj0udf00WLvD1oaWR0fQMYtkcjWRMMBEx9auBBEttnm2JX68lSsEWW69mp40Qi3MB2uqh1rZiG8kZVnO2KaRnvSCNedormbVH5nrz8XJKwVjkogVO29XliOgOaSF8awwWTWZbAhanXqlzxMaeryT57fnmAOF56f/ziTp5gXUXgm3MboSMVZ7IcDJn52jn56Bcw+EqV1Pt2L1RoqBXhgsQxn+nm3aCAjwXmlFADJ1OiB1G/BHCLunQ9ShmzQxpycebmxO4Pqazx9FE8bwbBrR05OWT/G8N2mn4uMd6YUMiWZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cxs/sPmJfiiCYHWX7Y2MWAL4KCI6qIgvBm7e7lYqjho=;
 b=Zkmj4qtKHWe5X57Z2GuRhGD7/L/FabyaKLzQ0DpneoB3cC8bsN87jDmkBdC6Xy/MFHieufDkeD5JrQ6c0kaQVtJWkP6ZaP0okjZctXhbHs1fCXB9jeIkAGgaYl0y5F+Dit9Ifhwhsq7/0mUPfUcZNFhTPULKy1b8RiKET3pf1kLrqF2BqrFDGEm0lKaIJhwuNofA7r7n4HafYBplB/w1MUaXMPaoGNFeVWFrFq+qUmq5y5sF6R3f4sNScIrPQ3l5OwrFNv8cPqpAHDo7XmvaSuy2HcdcVtWv/ALKiSVCsHx4QMAtYXkql/ZS+S4G9Y/FeN6kkc78K1eQlsZTvFGSYA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5126.namprd12.prod.outlook.com (2603:10b6:208:312::8)
 by DSVPR12MB999262.namprd12.prod.outlook.com (2603:10b6:8:422::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 09:29:40 +0000
Received: from BL1PR12MB5126.namprd12.prod.outlook.com
 ([fe80::c3e7:1bc5:2b91:1cfe]) by BL1PR12MB5126.namprd12.prod.outlook.com
 ([fe80::c3e7:1bc5:2b91:1cfe%3]) with mapi id 15.21.0662.004; Sun, 29 Nov 2026
 09:29:40 +0000
From: Jan Bernloehr <jbernloehr@nvidia.com>
To: James Clark <james.clark@linaro.org>
Cc: Leo Yan <leo.yan@linux.dev>,
	Will Deacon <will@kernel.org>,
	Mike Leach <mike.leach@arm.com>,
	John Garry <john.garry@linux.dev>,
	Namhyung Kim <namhyung@kernel.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Matt Ochs <mochs@nvidia.com>,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH] perf arm-spe: Honor --time ranges when synthesizing samples
Date: Sun, 29 Nov 2026 10:29:36 +0100
Message-ID: <20261129092936.44711-1-jbernloehr@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <f1cd9130-76d3-4828-9cd0-aebb43e51de2@linaro.org>
References: <f1cd9130-76d3-4828-9cd0-aebb43e51de2@linaro.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR0P281CA0120.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a8::10) To BL1PR12MB5126.namprd12.prod.outlook.com
 (2603:10b6:208:312::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5126:EE_|DSVPR12MB999262:EE_
X-MS-Office365-Filtering-Correlation-Id: e36b0d26-addc-45a8-2eb6-08df4dfb4abc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261026121527099003|261021121427099003|261022075727099003|261102123227099003|22082099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: NNuBg04cwNx3gnwcOiq8tDmTWs9EoVvrfYVwyxqSWHmxKPNoRD3GsWhi/zvRbpq860FYjkNfuqND21h/vP5TWtx0LXuyE308fd2cC2rYqYhn1HOD7GCvHr5/OW7URu9dPvrqHDlDD/yzv60H2M5mvikwDkC3GZSJP292mRKbNfPcqYe0T+Jdjyh3u7+UCesHuWgF+4FNchlNTHbWGA81u0U/osRk/H41JaiKA8a/1KPfGSqF9Onq1DF6Acd3UYNi8IV/caAaCybSJwoj8SUO2fVPbKqKddEhw6QpKlb2c7nK6fSPTnqOpG04Gfr5Z1G+ZYTI8QgieJrntbyq+bPaoseh9ijrkNJEiN0UB/7JhA1T4O91MZrijpQQ2LpgwpugW03dHIgvJzjdeU3tSon8/GRu6Fo/InK6z3C7qmrr6BJpmS3EJNTsp3LRIZIuhvOgNN0woz2ed7u2N4ThLQsi2RHjvd1M6vYrVCYljxddigYttYBxzL7SLddliVs4iRtr10iiQn8SWY4eBLEEE6l8KDWCue1zdvC9RmApsFI2g1Op1afW++v0MmBqJ7FE0ogDvXjhpaN2N1+3EAd/qpWnQnJtsjwh8XsKrogoctshpTRS4haT8nrkBFoZLvGHNtRhSjIRpndF/4rD9uwNwSZeBENLrF5XkpVdaXGI4st2ej4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5126.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261022075727099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PPDnMtTa6TlclRjlqPBkCd94X5iODKIb/ENmprQxjZX54cqKslXUTPWFUEJ9?=
 =?us-ascii?Q?n4k13ORa0+GOaF+bdCPCCS4fTb7zngugr2AOmAOMWdTmoZ7KYqzr7WTo71vr?=
 =?us-ascii?Q?UqF9hD8GGpKO7HvOsersXFMaFKzukdEH2LQbWNwbAi2oMma3MAqagU8+lslx?=
 =?us-ascii?Q?51r4cLhGC24xaZ0b1/k8ek5/Gv6oBuBdUgfL2xDmrYRzy7ca2tfA/CP6WI+y?=
 =?us-ascii?Q?kTlGOrbFMWuyQ6Ozjjs3CTDctN7wN8geyr80q398S4eobyvHenZZ0fZEQakc?=
 =?us-ascii?Q?gF5rrsHtvUZU+PemFzxxJ613h8yZ5ktVC4fTuAlJDRWls4p30CSJVuWGg0Bt?=
 =?us-ascii?Q?7H86ziw4f8yG3dqOsoElIBMf+YTGTHh7mV8Vhj+2AMok0Qr+uHb7eKJoD1JS?=
 =?us-ascii?Q?Hy8m30/LkCNgqCEFaROf4QRRqwwj+Jctbr4ILsVdbbSzlkiWFBkOtF3vK9NA?=
 =?us-ascii?Q?1Vfjttn3siCDJon19MR1pVBXYgNgErW6JSjfXqgjk3MdHFdAOJjYIe16KA7p?=
 =?us-ascii?Q?o3GY1EWTjv5mCZBoT48Zjd+jDjYbSDUr7N1WPnHRpbDdJY61wBq3LULwQMv/?=
 =?us-ascii?Q?LyVuFeKpQYy3o79aCDbwK0sD6AEw3j7Li21E9SqtePalcau1G+FjdqKMDDe+?=
 =?us-ascii?Q?+Igf2t4ODHjuyBgpB/kIYgmmegL0cPuZspFPHgG/G4pWoSHBPGesA/inYcBl?=
 =?us-ascii?Q?9eD+jDtVIYz/82aIpi6SpvdzZ2JzlWMqqTG3wMvc1+m540FoiTrhksGI+lsh?=
 =?us-ascii?Q?RM77D7g4+Fz5PedEdkVNPhoqt5IRxSnryn6eaKRJZB93kYuuJViCkIP04N44?=
 =?us-ascii?Q?5Xj4BzgVgXVw4pjJL+ohtIDKrHlfAH106u/5yh0nGnuOM+XEuCPYboG1OHzl?=
 =?us-ascii?Q?U6S1oQvC5idPlpMnUVg7gSFVKy341eEAH6nyh+GmJQphYIAfm2m2dQ2SJvpw?=
 =?us-ascii?Q?LWG5qCMCVO1iD3JBF6liAx/1fIo7dseBkr8pEsMvpkPRj1tuIyRSBcrq6Dnv?=
 =?us-ascii?Q?z27e1vomoqGFit1YH/uqnskqeJ1SAnwsMSg8Iij9XZ1oTjtGS1UYMRc3oT27?=
 =?us-ascii?Q?12CjK4urtM5RwOQ5HXa+iPifqL7FLoEjrBmyoBpWZuwQMkq55UVrazWXvbBx?=
 =?us-ascii?Q?EmcyM7J5HNGzJVOTkOpv4UisoTnyxaGYh4Bu9EmFMExt8HN4zeUXybZG2a90?=
 =?us-ascii?Q?biW/vGxY+H02XXevQV/lBgB6ryvi+CBEy8ttQxAB+u1ewm22Z/5qbYSok+7V?=
 =?us-ascii?Q?OZruQaBDngj32kqJzvEGUrmRHtYFkBX8ja3ppLdQJixpPwifFAjYTd9vkL4H?=
 =?us-ascii?Q?i0eTxXTpUZxeVSucpcBW6dGYwbisfdsusy8lokonhZvgD4O/6Hm5j3xKIbfp?=
 =?us-ascii?Q?VM7rkg/nZHFnnkxVQ1icaDeFE2XH6VZJoyuOhywvqxviRyFwEWXDsBaJS+kv?=
 =?us-ascii?Q?3RqUR9L0i1IYYk+KJdAEsIOEXzMu7yLO1yh6HnmrKK/I7bTtPqcbRnZCreBt?=
 =?us-ascii?Q?GSN9VN7iZ4Xz8Gvlz8TPsPWgrzSMBRRZejVRBmzLugZ38edQKN34sEGssNc3?=
 =?us-ascii?Q?+Daaap6rCn4n8Bgjq1Y4l9zWiUwwP4PDFd43V7v4P4+9CPZY1YITyJXv62GU?=
 =?us-ascii?Q?rfZfMbYu+SjGye9PG3mr7DBwHqBZ5KPfGokxUTj0M3X5eB/TcvvYEd/izLG0?=
 =?us-ascii?Q?O0f7LIcnhB7H6u73trsmBCz6ef5YYoOD7PUC/OiifXD//LvZkrA38N0retKL?=
 =?us-ascii?Q?11g0ni4dzA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e36b0d26-addc-45a8-2eb6-08df4dfb4abc
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5126.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 09:29:39.8883
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BcpZmwl2J6uOtvT455Mq6CVrEVqc1d0L8NmDWkomCfSB2m1+l7u3DQJVPIOgbW/mT8fANlzPcDFaq+nOK8n7pg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB999262
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_012946_362900_3524B273 
X-CRM114-Status: GOOD (  14.67  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27/11/2026 13:07, James Clark wrote:
> Do you care that timestamps don't always increase? Seems like it would
> be acceptable to stop after the first timestamp that you see outside of
> the range, even if there are some edge cases where there may be an
> earlier one later.
>
> Also can you elaborate why they don't always increase? I would have
> thought that they would always generally increase in SPE data, if not
> for some allowance for instruction re-ordering or something like that.
> But that would be tiny and not really relevant for this feature.

Hi James,

Thanks for the review. You're right, real timestamps do increase, and
the commit message is wrong there.

What I actually hit: on some CPUs the first SPE record in the trace
carries a stale timestamp from before the session started (0, or days
old). tsc_to_perf_time() wraps it, so the sample lands about 2^61 ns
in the future. With the early stop, that one record ended the CPU's
whole queue, which cut a fifth of the in-range samples on one trace.

For v2 I'd bring the early stop back, skip records timestamped before
time_cycles, and fix the commit message. Does that sound OK?

Thanks,
Jan

