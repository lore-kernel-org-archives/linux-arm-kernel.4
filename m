Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF546606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 20:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MXz9oPJR;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=PX+P+SFQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vD1L0EJz4DOJjA/9PA2pr1xDGsnEUi71e5LY/spGMg8=; b=MXz9oPJREh0emybFz/B9Jyk8rW
	dMhARO/xG4sNri7Hn2vNKmbR0mTP01o+Eiy+zzlOYJvCGm0DkoTKETm6b82M3t82puf8ZR3mOr9bt
	0uKSLjdjwe27SqNaEseW9VkFUL7zg8NRt2ajvz/vzDffLVOzR2K4dGaPlnc2IIYxirBdiUP+PdEV7
	Ry7LmzbYKOtvGbCiiNuhjmy4f4FVuzc4R31R8LrDfyWAvvTUUPvFVtCbheQ5qvr+VQt2I0k9pp0lI
	Y9i5kmTyQbMSfW7ObihN5kDhkKD28k5XJbXgT8nSqbHCrMyhdxVzHGBylTJ8wdzrHM8hd/O68QiZ3
	Efg7IVuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYquO-0000000CjEw-3s2Y;
	Wed, 02 Dec 2026 20:26:32 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYquL-0000000CjEa-367o
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 20:26:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IcoWK0AHTPJe6di0M93tzXRu+4YT91/qX5Rq7/SvGfJ9UwjBwks7y18wLWwu1mAPOJz+rVzkURAGBDdVVVMcu+zKZmHR7/MzLVxUQgIDLcRmnIbiDj5xyZKbdpotlZC0WQsw098sMMLhEATBB9dZBHuJd70rQEkaulMJTTTTY4kc067nXYy8MgcXvNI9kVVQylm6kzs/ZmM2PCJ3wd8B2MOIq1DbeREkBlI0DBzLMsyYAu0R7AIIKDuc4S8emaoxMO+DLSAxt2kKUFLdK5zD2GAuRop3Rs/qvtL15/JoAbSGB9j1aL1zY5qQwLCAE/o1F4DtLsNfSE9t9MXbGoWx7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vD1L0EJz4DOJjA/9PA2pr1xDGsnEUi71e5LY/spGMg8=;
 b=Hov9lxXWqydvt0I4Gs60e7acBU/g4N/ROrPliVQEs5VJIKCZ3SmXpwuUtOP1hHZqssgVNEQfUZH6PNxPpv9oIJSePVLepjwWc05VBgQ8h/1rIlkdI1TRdgamW1/4MEM0qPPTwrAiDrq3z7OX9f4LcXjmqVt7CDuH8MD7+CDe+gv0j/Sjj1tv2PAJpuWtcjK1MWE9yY742UtHF2mIRX6L4JLdFFR7fZDMNrZa38FNdXQ6XjxMWAV8QAYjYSkVzlV1rP+VMRAUqzifkBf01Uuo1WN3waGsCc+FkvLRzRStbhpVwHvG+/sGT3WoQf3u/LALnjAWxoz6hRBHoIuP5v8AFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vD1L0EJz4DOJjA/9PA2pr1xDGsnEUi71e5LY/spGMg8=;
 b=PX+P+SFQg9/Za+08M/SDs5GP3h8Tl7oykICuP+u4+GHdQTUQOfbe/0KlRoKUp0Lb0yFN4aGCBFiDGtJLd2Kc6jXAhvFtRVfrVI+6cgo+Jqwc0KfqYR2bZqgmYxJSn2zv/M2C0SZg1GzM2oh2dazhrsMy/m8V9XhMwuAH6EdyR6ub8eXQNQX9y3zBPwg1LnfXSLEi6ui6SWJJAUUFiFoAnwLxtB57v334n5IvMGEAsntJkOcaFnbZoDms7cE9G6K7Hd8b3gfINW6CB90eLDE7yZbbQjS/gnT812gJavJBkws7hvAkFfRVU7o2NjGHnxXNpXXNOzfBoARrY6D3JbQ82A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB12199.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 2 Dec
 2026 20:26:24 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:26:24 +0000
Date: Wed, 2 Dec 2026 14:26:14 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Frank.li@nxp.com, will@kernel.org, mark.rutland@arm.com,
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, imx@lists.linux.dev
Subject: Re: [PATCH v2] perf: imx9_perf: correct event IDs for counters 9 and
 10
Message-ID: <axB-5oqOaB8TLwwT@SMW015318>
References: <20261202101309.3362388-1-xu.yang_2@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202101309.3362388-1-xu.yang_2@oss.nxp.com>
X-ClientProxiedBy: PH7PR17CA0064.namprd17.prod.outlook.com
 (2603:10b6:510:325::21) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB12199:EE_
X-MS-PublicTrafficType: Email
client-request-id: caaa5e46-0798-473c-a76c-47869e307954
request-id: 2d304321-2e63-4b89-b1e0-08df50b2890f
X-MS-Office365-Filtering-Correlation-Id: 2d304321-2e63-4b89-b1e0-08df50b2890f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|19092799006|261021121427099003|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261026121527099003|261021123027099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: RG62HaFIryiMVPy30o2h++treV8JQlvv0qPOFE+iHlt6ZAnNpT3SN+AVfTRZAEAZ3n+IQCX9t67vt13tvBJUauxfwLEdNOkbkOpzhFS3N7xqB786EsEHlroVwVPXVgtvzHRMveecid2yp3QYvR8Zrota6CjEkwuBl1il3m7U01k+H7JqNrzh43BpCInDqdzO5rgYMvJb3BIISH1nvZ+ggtJxYYI2yRhnTgolg0xw89DrgDlbAp31YeyIwtHaRqLjt+ha5N+SAOAn+2UKDgMGBj4naeKHYwFLlQ/EZ1mA0/VRJF40RK5+KAPEXnyvRxsEyzcEI/0RKTxXYHyhXN0jspPrqvFcQi0bTSbP48fw8gbDfvKMcc2MucGE49EkzQwJ4Rte3lK/TyqJoo+7+1eWQs4iIPq1lHJGIkAluIplGoQ9rFCHB6R9F0rYtGFe9a5JQlRLyfIHAdls8OqpjTSmJh3sWPK7yoFUHo4SulRujUT+IZGnmksz3plZw5WDzmhgG8uCZR6UDIbxtuki+/nkOy+kk7tkkedU2yK6joQjBv5gRw7kejZDgFWx66Use6Brhs/5pEy/lJlDdJkYr51yTXBZDdRrMgI4ZFd7U+ZzSZAa0QQ2Ki6DRaTuLq6/JVzZ4jIU6/3YV0g0EdVytAcUzy+t4hM2IZuudoeY2Jb8qmY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(19092799006)(261021121427099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?l2ZoZcNcrGLoJs37vJOlkLFX3EoKliG19Q6dAvZV+v8/wzlOuhcbWwQaxpWx?=
 =?us-ascii?Q?dg9eYX3Fuf4fZrNbkAKGZzRk9RxvrXDirO7COtkzhiq6+KH3/56swtMb2nUS?=
 =?us-ascii?Q?7wwhtR+49sciC19JUD4SdFgW5RWO044sxFjVuSfGWoDMDfO3vXCSTofEav/7?=
 =?us-ascii?Q?tONOz5X1y9UDQWAh3gT57lz6aeu2wQ83bRO9VFdAFOy6mFXafnFl9obXSWGa?=
 =?us-ascii?Q?oy7jlTnndFb41EOfZP1cf9SzYmLrlPO8NECke8lvMJNZJVxlRMB1JtFKAHaU?=
 =?us-ascii?Q?8LxpdB+hhimWeb5unGWXaxnmN1c3X0HDHvGk+h3HGgQy7L1SRj2NItIe0b0H?=
 =?us-ascii?Q?x0/KmUziBC2EiMbnYSWyXWBnvW3pfYYMD/8koeYsnErDcTVPKCvLDOBakrzj?=
 =?us-ascii?Q?Iq0RaGI6m0/c02Ocp5YTgC53IVGeD6KYErCx5nki43Se7DLuY9cjA8Lk7ORd?=
 =?us-ascii?Q?18/aYGXz2g8ddA2DO61mWnQF6hNNYng14/I73N6QrGxUupGLHQWx9At6AVwq?=
 =?us-ascii?Q?HYA5wRSs8xPhn2pSUDxrP4SOQVpfkYRGRAidB7FTi/q9vdlH1Hc+o9npcAk4?=
 =?us-ascii?Q?W3sKeB8uaXi7LG/UUFQVR/mUhFlzvQM7xnkYrghMQqFq5ft4cUUQE/DwRy+d?=
 =?us-ascii?Q?yfytRLgZu0HFxT+VHL31hWlDLKbSmWiSC+ZACF8vLT31XA1ajfDLtKGgjNln?=
 =?us-ascii?Q?Hpe1h9dIrZbDpi0BWzwpV7oOm2YBjqqdUFFrNhqoAzAKxy0m3lQmGZNwA6Ie?=
 =?us-ascii?Q?gyWi90EnFk4nbpQ+VwhdjRNauE1kRsMybGJ4yOj1I1wPS5wzAivrU0NqrvSO?=
 =?us-ascii?Q?/Br+6hhZws3rzwLFqwblI3oTrQmeihHv5jb/LCJP1Am6pGX/hOYC+nwaQyu4?=
 =?us-ascii?Q?V5DUSjn9hmdaxLgVO08TSrpzeF1XG+Rlso5nHj2TopmEaEIt6TgBIQtCpIn7?=
 =?us-ascii?Q?ITfIrXWpyXakkE+vKRk3CDZrPcba/xyU6BEmIHaaaMVvpzmKjyXNbVDS4894?=
 =?us-ascii?Q?tSY1NBg6P4Vnxfn8jAeySu57BTt/1EzdSCiK1Eae4kYu9bTsMQqsF7K9/k1d?=
 =?us-ascii?Q?wnsBH2ciyvP+y2biNDYenLz3U+obrm35FJenPeBHXqfty27DGlAYPmOYRsOX?=
 =?us-ascii?Q?dAZuhzMYdvZRF0LcQi/lY2BUvqOg5D3YXVhSKqPHGRv5VUuRMiYijLH/zwQd?=
 =?us-ascii?Q?QRT7lZgAl4GkXiEb/YYUfANSqoAgLxIqigcQvwpuwACQsgJJODua/uup6IIN?=
 =?us-ascii?Q?nkY1v6vr81AWSO9HsaQqhdd+lnZw+qTnko69l7DQ13PLW+iSJ58jE46/tnEa?=
 =?us-ascii?Q?xDQGTTsFqyGByOCWvCEhuHDO9dSb2W3Ae6HMqmg9STLzj6C22cVhru38czoW?=
 =?us-ascii?Q?cf1TTXiwkJPxQOM42857HmQSNHzFAG6DfbC82NB8235DtZejCNTs3ZAa8Wmr?=
 =?us-ascii?Q?pbxKdxdN9E+wbRBaetP01AEgyYp34B462/yA5l8hSN2UMn6FVmW1yPKcOCSB?=
 =?us-ascii?Q?UYYxQs+z6JD830xCnlxBaskiI6noQpzhHNjFUKjVfRsyBwWUi7YS2YzjKag8?=
 =?us-ascii?Q?F6jJ3gep0icA+P+0oO9WsliupENRcSR2+9YozXf09Vr+GejCMbGzeMzeVvsF?=
 =?us-ascii?Q?7DJQzlskpAElxanJoCab8OC3MoEocdYQt7Z8yGlZoXLtdkkXlb2p0DoOpkws?=
 =?us-ascii?Q?8nmvrQh+0+VDBF6samKHWe1x5iIhEwGMbTw4nbmQGyDB67yUn1a7/clavE/k?=
 =?us-ascii?Q?oh+h2Th6meFAkEfuR4NfEjTjt928Hm7EPWFknZ4DIUbb2MZZZgTG?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d304321-2e63-4b89-b1e0-08df50b2890f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:26:24.6038
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ioy8CpHoa2US2MTYQmPrykNRiJS448Qm2S1dlksD6nRaKM2aMAfqCsRdxEg4JHop/4XvD4t+d94XbStJC+xs77ZXPMza0rT09aKrXoe/oj2l0A+F6mA3vNhGCXPuBAXd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB12199
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_122630_089346_CD08CB72 
X-CRM114-Status: GOOD (  16.92  )
X-Spam-Score: 0.0 (/)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 06:13:09PM +0800, Xu Yang wrote:
> From: Xu Yang <xu.yang_2@nxp.com>
>
> The event IDs of several events for counters 9 and 10 were derived from
> an earlier RM revision that contained incorrect values.
>
> Update the driver to use the corrected event IDs from the latest i.MX93

Nit: do you have i.MX93's RM version number?

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> and i.MX95 RM Rev 7.0.
>
> Fixes: 55691f99d417 ("drivers/perf: imx_ddr: Add support for NXP i.MX9 SoC DDRC PMU driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xu Yang <xu.yang_2@nxp.com>
>
> ---
> Changes in v2:
>  - add RM version info
> ---
>  drivers/perf/fsl_imx9_ddr_perf.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/perf/fsl_imx9_ddr_perf.c b/drivers/perf/fsl_imx9_ddr_perf.c
> index a3d9287fc774..fae0e5ca24fa 100644
> --- a/drivers/perf/fsl_imx9_ddr_perf.c
> +++ b/drivers/perf/fsl_imx9_ddr_perf.c
> @@ -313,12 +313,12 @@ static struct attribute *ddr_perf_events_attrs[] = {
>  	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_1_4_full, ID(8, 65)),
>
>  	/* counter9 specific events */
> -	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_ld_wrq1, ID(9, 65)),
> -	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_3_4_full, ID(9, 66)),
> +	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_ld_wrq1, ID(9, 64)),
> +	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_3_4_full, ID(9, 65)),
>
>  	/* counter10 specific events */
> -	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_misc_mrk, ID(10, 65)),
> -	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_ld_rdq0, ID(10, 66)),
> +	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_misc_mrk, ID(10, 64)),
> +	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_ld_rdq0, ID(10, 65)),
>  	NULL,
>  };
>
> --
> 2.34.1
>
>

