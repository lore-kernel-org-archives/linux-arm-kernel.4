Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02BE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VNIOUKv9;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RhXhJkun
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UFA+KUcXJHCx7P4FVmEe6sZ/bYBxwzNnX0Xd+nsoHwc=; b=VNIOUKv93+k0FV+Zsv2mWMZlvL
	b0zbRJzF1VlcZOyy/q0XzH7sImOI84vL/4/BYazfEDwbM7KZvOGUt4ZA4TxRVkpOVzRSltkjVKe3x
	pO7VV62pWzN/CQ2VFRK40HvHRXdb4Ati0kS5Y6gpDTXBGZZ9UvK69nRjn+5dS/3ghM0D0INhTUyZh
	GgijNrRyuHtxPMmetsg528f1G8beukONIIGJk/WuSRDfcG0oMdPE923fRlAfw5qAMTwKtimmfld50
	Mtqe/Mv1DthNOMZ7uyxYfVl/ARa6mINkuOZ+cxQdYWstK4NuLKSVxJohe1O/zq/P4cwbFM8mkOmLc
	DJYt1fMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQzm-00000008ltn-0HNq;
	Tue, 01 Dec 2026 16:46:22 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQzk-00000008lri-0PqJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 16:46:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E/Y7IU6Bv8KzDqOtKy2v+W5DHxa1KYV5VVxkqc4GudMDuN1IVH7fsvikwmawfae/lORrWz7U6fz5PrxdV3GvroSzHzkj6ic6FvqXr79nkrb5EuVxsW7dlUaSoFfS9UTsMjVAJb2UFvqylXc2ACtY1fsT9F9/tY/5sbVUZpEy9bUOX+k/SOXAgjCQXUQO6ehow19ja8kEvaYQsy4Hkb+vBO/zmKlSYRkxQ3aZl840XnMIFlrUWL6ZmcMxl/mWXSj3zh+kWpJwjgn2MU4EwasuxTRapdeDeWXTbBXiUCFy4qdNCjNA/+QSTGT2/cRjP5fbcZxAb8mMCG7vMEq86F7/SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UFA+KUcXJHCx7P4FVmEe6sZ/bYBxwzNnX0Xd+nsoHwc=;
 b=vPvB0zjvivHRoTl6olTi436ixwmlALvP7drq9AslzMRq7yk8YYdEuLabTmCkoX6z39MUWTT3xvYEQGfrq3FK8J8TUwTa9GLD3hRl1CoEDj89ugPbDu1CfUO4S2VHgKv81O/5iIBtqKiJLl5mHZ0Xdy1dDwO6WcQExBLOciGqk5HAVEAiZL7UK6ICZ23Q5acgZIyAaQDfXqZcpCLNH/oIiuYlj1O0ivAO3Tx9YfQ6MnQhjkgWE2hk5EFJNB/BH9OP9G6Zs60r6e1s+QcShkrJDeJN6eiNa+s80LLccOwOfxZsc5KJDmzP8CbGuU7EcbBgh7e9b3QJ+eeyH2GZpALoUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UFA+KUcXJHCx7P4FVmEe6sZ/bYBxwzNnX0Xd+nsoHwc=;
 b=RhXhJkuntZ/t8tL2ncXrjJIv3ydKNOX5VNiFIK3WaZDxLq/gZG3YZXpSfPmbuuNYZpw3Pn3Z4XE0A7+gHD0F8uPDQQ4lgsO9QB1E5AVloRpbzeybwebVExmHtHSXZBoLsOWXUQo93jnpyfVuajn9jkrVIPd00RkLEFKnjEsIP0Eprxq+Y/XRs5I7ArLPdyKBgKyZQqHuotQxbC0mhhbxrD8MrM7xYY0j4S3+D0mwWE/3anoxWy/AyiQeTz2TD+wjaZccWLIhWCVYWCG0Pfzgi2qHGGKqtIJnYOrJR1drIZDBNAeX2jpjC9hWwpBfduTmXyUfowmZ3kEvLTqep32okA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by ZR6PR04MB681538.eurprd04.prod.outlook.com (2603:10a6:910:dc::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 16:46:15 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:46:15 +0000
Date: Tue, 1 Dec 2026 10:46:06 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Frank.li@nxp.com, will@kernel.org, mark.rutland@arm.com,
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, imx@lists.linux.dev
Subject: Re: [PATCH] perf: imx9_perf: correct event IDs for counters 9 and 10
Message-ID: <aw75zlHfkrw75uW1@SMW015318>
References: <20261201060723.1610435-1-xu.yang_2@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201060723.1610435-1-xu.yang_2@oss.nxp.com>
X-ClientProxiedBy: PH7PR10CA0021.namprd10.prod.outlook.com
 (2603:10b6:510:23d::20) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|ZR6PR04MB681538:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d6d2f13-a58e-43f7-e542-08df4fca9d8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|376014|366016|1800799024|23010399003|11063799006|18002099003|22082099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: j6DYfu6hgQDRvr2Z5YYLAyR9VIqAvbQeN+0Xa3wHpGnoVuQH+6rHhYz8Z8BXpkXTqIGwe69Br+0b48vh1vAxulKCKK7+wv4T9cddzpsnNcWGHvkAT0h5tA5oUxOW2tLclPRou1elpqHP3ceFOVuuZD6NEcGxBCUQ+alj08MNQhsiejeXIDbAIDZsIJDbdA4jmtdyAVoKSaxqqEoc/eQh1J+esA8KXtvn1FH8xtt7xGhpQuzrORffTTQ0dqOyN+0tNUaYV23Nd1pENHOZ3gAtg0+beinZQW/Z5TlkYeD6vcvS2i18bxwVpfZFS3ud7Nm39POt7tYOF7vXuu6+vZ5q9IkKnfwHz8xolvsfkqqBc027et+jH0KaEti6e80mS9XKZaaurmDZlB1+tqgpxXWi4OHzKD2lMmmsMrQplYhuAUyf4iRWqdxjEtVPYWNZwqy1cO7lBiVuod9vEVhENjFQMEjjV63z4ZQoKLYyHRcwYEXcAxBlLkqeb1snKo2AokbVFf9myN/gKViTcmqfPLgwSIqsY74r0XsxIx8T6hPo2QEUmbXGi9vl+0VvYb7B2yHEyW7evqpexxPjA8rSgCPH92NXYFK9/8250iSCsjOIDuYUGbAe9638kjUvEhtnTRyLW/gyMX8QeTEQklT6EA3h/HLTks/CEQpcwsdKBW15a4I=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(366016)(1800799024)(23010399003)(11063799006)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VQWLUpkLU3QYg8KfQwR8PZ+wDAUflYeGrqhrE2GAAbNCVX3mrt5kA3CiAlNj?=
 =?us-ascii?Q?4otTIpZ0R0QPChzK/MuId792LUwMzNTHJnxqm8Mb7le3ApGZ/KZXztnvW70z?=
 =?us-ascii?Q?4iGHgAODQ8RbkjtIUTBI4vi7Hb0EKcBihAF8adUdDC+9DzVdvUxxLSafMA+7?=
 =?us-ascii?Q?dpIcsjFz4wTMctaPTzrbofVbShg+8fgEcaMh6k1EuclMYjw1IE7ptDrnu1YJ?=
 =?us-ascii?Q?WWoDTy3BrS0c7p008YZW7wCd4Gd98vzJnBYY3n3Lw3lt0T5Qw2NGxNdQfBtQ?=
 =?us-ascii?Q?qGLoI6EA2me99e+VHU/desxm1yl0hrGEGeOYEvFXZPvmEacKoYIjEE/7oKCS?=
 =?us-ascii?Q?Gm2aPDLRRdIa/YOeE99gF6JAAlvqIcUkwoPz4W5UBYxrZi7TQeITuGxIPzmC?=
 =?us-ascii?Q?xZMpw96JVXv8DUJc7JQ50muhBPZo2JpzOA4BTSMrUvuaksD4TwkFR4O6XK9z?=
 =?us-ascii?Q?JLQ8sqZx+xA+6AO++x6BXYgc/kNuV0/fnqWN2ov5iM4WUxncX0VkAzb9MdIP?=
 =?us-ascii?Q?awKtWDk2DwDM4dpIvn33efmn8mwn/UMug2nVzMW+1emDtKY/1g/dnbmcE8gh?=
 =?us-ascii?Q?eGlNwyi+USSgslOYiBJSGgdbitrXl7ktsaN1NBqbpgDJBlWsEbyHykrdbiUs?=
 =?us-ascii?Q?rFmXWuDT8yfTk0JARck4rkRdW+wDRrIQx+T+L4WQqLDxKxRo72uL1eBU6cjd?=
 =?us-ascii?Q?8BpOsPI4QOkLVG+vAps8VAXTjGNXnauZVGh5lOgmD16cdZXszFmWNLL6TeA8?=
 =?us-ascii?Q?8vQ6qluCwVQ9UK9W70pnAccoWZPzErdN95Ig1hNdJ8BCMfYrT0CxFnyJ14xj?=
 =?us-ascii?Q?UPwoLJJxfVWh5UHlD5E7FAat9M/nbxqWQGzSvbbeSiMV3j84f8APymefLMED?=
 =?us-ascii?Q?CYQ1QUtsaX4mlMZC4astUo9ToG/zX8hBCdEOc67FTBhcaERWM8BpexLkqCUm?=
 =?us-ascii?Q?kqz/1oszVAzIuYoNp9IjuraL0/Rha6CY6DWeBgfEyjAeiUYy1B2URKYwSCin?=
 =?us-ascii?Q?KuSZ+nFTExNZYplTS2bTqmcdgD4kBHf+nA+BY98bKwrcGxlJpmSg/rV2GrKz?=
 =?us-ascii?Q?W/+XupWlxx3tJwY6zobirnW8vyMwlCoaudx+IZT6oYRPzW2wLFoapJblvKUo?=
 =?us-ascii?Q?+KgaX1J7uK9KMpwfKJ+gQYMl+ezen+u7sGQqRZm8G88IxsIKGu7D7Q+GZDRs?=
 =?us-ascii?Q?um43VVUfIECntRArtCVKFETbjLRMFNvZSEEl+Cz73bwaTr1qfRekAXbKgIci?=
 =?us-ascii?Q?me+Y3hSXjdS4JD7ALuNIDR6MNp8IKfOjEfvfHqHNy5/753I5Q1eDb7eFQHv3?=
 =?us-ascii?Q?lZ6bsHSXPTeXwmGdzOfyuLHPn0E5M24WE9MIYz2TRJmFAaN0bICgW6EFsaTb?=
 =?us-ascii?Q?Lqkukvnxa9jWhsVLwOhfhV/fv3W3uINRxaB5E6278Y/qjHdfVpTDwR7iVQtT?=
 =?us-ascii?Q?sFNgZuaigsFVy6ZvUweVUyKjqazq8zpcAszbYohw3+5hbXjSGCNAh13B3nBY?=
 =?us-ascii?Q?RfdVSj2bARrv1QAMK5195I0LUri+zj0Uq8vmITRQ0gk8V0ZqpmNh7eiWuBHp?=
 =?us-ascii?Q?qSHd2wB7iOE0ZmbMMVrN3wNMnPxQ9FlWkYqy93xFq3P+VMtjfnqaOlxa962t?=
 =?us-ascii?Q?qLcXgcVjm/i0ZOS9gCVjEVvJqqzvTVjxfyKRXjtDA9uNVeNRwNBzgde+GCfc?=
 =?us-ascii?Q?nL1HcXJPmt6v64T260JD7C9bamgfjosN1P1e+iPzR4dS3/+znq6dja/2qD3j?=
 =?us-ascii?Q?I/9S+VFPXeotwYvQzAY9ST0wtojQ5AlQ2ZzIK1/hITe73++P0OrU?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d6d2f13-a58e-43f7-e542-08df4fca9d8c
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:46:15.6155
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HE97RvzK66T5fNb0IkuuWdQ4tBabRupidmUz4egltEaKRyHykgK6TcvxExro3oyCr88NU5bNFi/M8Pz6ZAeeiHO2RupYX5GP5EJLwAuM+Z5skTKDvILDPZ8lXrt4zA9I
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR04MB681538
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_084620_339808_BB50AAD6 
X-CRM114-Status: UNSURE (   8.66  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 02:07:23PM +0800, Xu Yang wrote:
> From: Xu Yang <xu.yang_2@nxp.com>
>
> The event IDs of several events for counters 9 and 10 were derived from
> an earlier RM revision that contained incorrect values.
>
> Update the driver to use the corrected event IDs from the latest RM.

Please provide version number for latest RM.

Frank

