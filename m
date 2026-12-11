Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF53C606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F3lku3OC;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aDAVZOeZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dR3gS4LzQ9G4O0hViVW0qhznaUdvG5cCgDtIDSf8neY=; b=F3lku3OCJztqd57rFLcEf6wyG4
	YQSrS/J1LEFHQ9c/5ayFl5Fq8bietKWBK/kMb+FsTtTxNXAH0QsKeYTnp5NB/eadJpZkpml924LOc
	8XmaWK8kSYBFXfOClgGCIhAs2p19rea0jWaEAEC6K8ePQ8l3DXLXVi4hxOJngJYJvYJ0+IGrpxYR3
	vfsvlIhBKH3Ent+v7g9qB/EKWATC+7OuTn00vnbJIod+Q48lXiQwMGzHxtjHxw5+byaAkdtei8cNc
	xUlDYaKkcqiGXAXr3Yxzza8EG0SaoL0Dg2WVmQdVGMdDfMEJ8BMfDWr55D7pcF7Y+7DITi5tMuCNe
	8SCMF5ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1yK-0000000130g-0Ek9;
	Fri, 11 Dec 2026 14:51:44 +0000
Received: from mail-northeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c200::3] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1yI-0000000130B-0gla
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:51:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f50T8hLEXdGA4Qk/9C2JFAtNrLSa1ZE3V7NkvpBnOJ8VJDnvye+N11UkoLDeQqbHGGC5XJXeMelPAp3SMFbstZokiSZ2BjOZBSN3bJ9AXy5Zaq1Dj37fJx8fB6LnCNBpcIOUifLtci8WjKEHOwacdDyfVcv7WUw2t9MtpK0izDTjkD0Jqk31ITyCk1dUpHitUjazyhJ7zae/nqrThVA52IjDRyPA/0Csz0zDdDXYfoW/7HNJgPPmTbExvpSvDsrHa+A0vG0oRFCXFDz0ABKMnnpeT23voWAeL7MWHeD3AG/97F+EKlGTcU9VVP1oNx1UU7uLN4Lo2Zey0TtmQk6W9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dR3gS4LzQ9G4O0hViVW0qhznaUdvG5cCgDtIDSf8neY=;
 b=jj6T9CBj++wufWLcR8uQUEl+yGGEVfARU6+fR3Kyl/pBV0qEKTI7ydongf4S/5zLreBJ3skb0NPKz5rYHCP6dQVCyLhyTvAqjKH6k+awM3npFqbF943b8/vgPdZIQFXa2N3QlmglMhNaiGjRBuqcZ4s1UlXBFadg3vXMFY1xLgZncrKnOa4JXRyvLvQ0H0rOb2WTNM+/16+2nF8ACoLS+nmUksStLjqlK0h4AshXVpL6WxiXstEE9cDVbrw6ZMd5hOMwV62BT10vUv6tKj3mE3K92EFW76JqKnpW9NgDg6AaYrMFRt9jJ/kN8iFVSdAGO/m9KATHlRhXTHN9W+25vA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dR3gS4LzQ9G4O0hViVW0qhznaUdvG5cCgDtIDSf8neY=;
 b=aDAVZOeZkNTZUO4YTLNNG/G8SXLyA/iIykJMJd9YvChJ5F2xBrMT99rS3lmd8/DwZWchBtdl+VVxgeOHjU+Vs8qNPgM1QR6JO6FrtF3irDsmpeCSGlvx1B+zYSybNiFsyK0JpKuD74g0a/t8Hy48NSkA4vl76EysJcxFerNwUPSLR565IxT/2l1NFVZNdJv8c6HnFHrsw9d4bp8WNNW2pZ1497K/PlDp08i7SB9ae1StoRse0OIa69OxZMiHG5m0YPKyuys95GBHJ9oRdyzfbDCgqWlzzdwc8zPuAj77teFZg7X87gschMSTqBF7/5Oe4kRdfVaekwWwCZ1YcxIh5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBBPR04MB7740.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 14:51:37 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 14:51:37 +0000
Date: Fri, 11 Dec 2026 08:51:26 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Mirela Rabulea <mirela.rabulea@nxp.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, imx@lists.linux.dev,
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: imx-jpeg: free the IRQ before releasing m2m_dev
Message-ID: <axwN7lMS5LpxJk0d@SMW015318>
References: <20261211090753.2073660-1-haojiang@stu.pku.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211090753.2073660-1-haojiang@stu.pku.edu.cn>
X-ClientProxiedBy: PH0PR13CA0002.namprd13.prod.outlook.com
 (2603:10b6:510:343::25) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBBPR04MB7740:EE_
X-MS-PublicTrafficType: Email
client-request-id: 29c9ffa7-3e32-442f-9b4b-5eda8864d8ea
request-id: 5b7fb395-b108-4b08-ad6c-08df579641a5
X-MS-Office365-Filtering-Correlation-Id: 5b7fb395-b108-4b08-ad6c-08df579641a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|19092799006|366016|1800799024|376014|7416014|11063799006|56012099006|18002099003|261021123027099003|10067099003|261022075727099003|261026140227099003|261028144727099003|261009223027099003|261021121427099003|261102123227099003|261026121527099003|261022105027099003|22082099003;
X-Microsoft-Antispam-Message-Info: +B9KZWYFyWMhYIH8iXtlviF474pTaefsYsU7hKUduJpUKANtVaOux/Ylf8x2OxOwk8wncoYhwauk5WrpZ6yX8oPtiZwkO5aFaPKt6kFuR/uiYCdDU6HV9Au4eD4UlHdYZxtQNW0L8pKpdOIijHyQrSGpdVJ4WfqP2YwK/eT1YKp8wEP2pRtHlVr09paEyD5egZIaWcVNm1Kax0OeMJyD8viEQGFKt1BxkGa2XQLSwz2O2IGG2h3el1aASfZaAEjvT6KC2u3/h5auzP//VHnR80MBYsSHSmi7jvHSq9f+YKsYfsGDvLwsjtpdAVtWhCLGZ6zX+aKmDitMkG02IqXnR63us23VfrxaCzu8+qJD3RKkLT6yhtbkRcUd8TeciF5GdUKXdpdVsTIxjTsOyfLCr03IXlv9pQmxsEQ0HDKDBXGFau6E9s+ADbrcvozd2K9Md5VOrab88ndkWLK0DXxV2VpCpJDjddzDcECt3tnap2DdahXcPG5gWmyFPvr2LS8ogY9OYycGkMSoDQTK6SzGwrigQwlpO8ym6x7PVcmdD3ydFwFSESyxNtq2sZTetkh565SVmVA7ghVd0Ahy5yc2f+ly+FVDZK3axlxx4X66cWuMTqbhA8ZwMm6uRdQF7nDzcy/Bp5WcwgKarxf38EIwp7P6Q18l5wPFa7ukcxv3Op8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(1800799024)(376014)(7416014)(11063799006)(56012099006)(18002099003)(261021123027099003)(10067099003)(261022075727099003)(261026140227099003)(261028144727099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022105027099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?czvdyBXgl2CELKtsrDLS+5r02VhS0BDLalu3BJqVdFFwKymxve5+RSSe03yC?=
 =?us-ascii?Q?USo0/b8lzhsaLe8xiIKGhJf6WKG0M2Hf6i3E7MH8Iiv0j+Sq2jYrj8LBCV2+?=
 =?us-ascii?Q?fXaALIyVPSlvTZSnYYYt+nVIkbDlYF5jsMy2JFVATb6Lp45GGNEzcnW9+q1+?=
 =?us-ascii?Q?SWi9+8sxwUrSrIueot7N2td3bOWROI51Cv/V/nWCLhS4NJ95JUMJ6qWRZjD9?=
 =?us-ascii?Q?/MywFn4bQHaKsnBN7ZC/LUZrBZu3jzGFBp1Wpjv7CvEw4AoTVxv/17oDZULX?=
 =?us-ascii?Q?Iu7DbKDk9gKqWKFfnf0PIT3Jdt8f0bxuJ64CoPH2mHxp6bFIPPrjlEVToqgY?=
 =?us-ascii?Q?0LHk0i1ViceJPKspdqtp+eYQwCgxWZbjag2hQXfUdAYr/my9KoCOKNOok7kG?=
 =?us-ascii?Q?wf6eA0FOISCncGJVi48rPHLfX4wIRSzKb59mQ6MmyFAljUIb3az8SW2upIAl?=
 =?us-ascii?Q?cZTZxmxzNNyYT9BLFUnua/vqxDkqXliebhqamjGLpc0MmkHLt6YLVGyfTYyI?=
 =?us-ascii?Q?UqmKLmcYYFl3489RNpRmBobIZaOQ2oYHLHh4W/vKNO+JcT49nc3weCyksyu1?=
 =?us-ascii?Q?XIPm1qCUFwPECZ4Eiv55em7P7WEpQAFaeJytO4WYY27aoTvppyKhRP3mknfA?=
 =?us-ascii?Q?opDplJhUAxvWDRES30rz8vtKIqnTTbARHZbNWgbNzvTdDqCbI5ZiyblNssnM?=
 =?us-ascii?Q?5vKjeTG1K720JXbVVgTWRJGojRy1SWiMIcE2HoIJemY4htWW2bN0qP5FdOje?=
 =?us-ascii?Q?u+wSN2uxPcbPPZyzd2dqxvacAnfxrq4ThdOF0ANVmBqwja8Ek3Biv21HDz7B?=
 =?us-ascii?Q?y0kVibQ3Dk1OMnbPYfHKABHRrQEmuA/Jte2XnyuJljLML/x/cjukpH/Chrca?=
 =?us-ascii?Q?DjxpzmikiONSi9URxttCLVOC8K4FQ1K8IAKFkzmb0l7jR+gVDZI7DLOxRCqM?=
 =?us-ascii?Q?cmi069T4BoxxENdgjuFZIj4lm5KGzEE3UB776xOXbgksnxlVF0vctFzPYErH?=
 =?us-ascii?Q?XwYm4kOa6R/ufhyoNcEbYuMDpE4wIeY5FRfXnwi5KosMLRtVJ4q1/DqPF4gH?=
 =?us-ascii?Q?TsMJiGkjpyTAsQG6d33zgQ+eQuhGOwuxG7bedKcdn5ppT1q3zkq3n9dKXSak?=
 =?us-ascii?Q?85RofvBDeo1SFi2cZkfAh0bcZ4sLtkk/qPNuCkWl7j5uLyM8BMvx5DuEGIKs?=
 =?us-ascii?Q?csvLHP/AQXVE+u/006YOO/QlRIV+2esvqqQkF2aW3qUQsjbkICNU/kM1g7Cu?=
 =?us-ascii?Q?GVyKTd+3oB46+eOq349jzILTo1/xTrhf15V1pRZC4tO8UnK9xXwEUx6HW9ow?=
 =?us-ascii?Q?9xeOUde3P7W3IRiakHGniuoI0RkgOQzoTP05eIZ1DZKVTOyGKi7NgCGp7jA/?=
 =?us-ascii?Q?S4KgBFYRIRO8G6zK3ykqYEPO4Tue8HZCDZfFrxYVSmcakSNFIJo7SkMhwQ2D?=
 =?us-ascii?Q?pjauB5kOXGPb0+fuNJmVxWdyD89fM77+dBLi3jDUivfn+N6DJnWBbMyVk9SY?=
 =?us-ascii?Q?ZT1+en22knkPHLe0AUm2qBNaDzmczXjA7oa6JrylPW+xNbQJJcAY3sgWb6Q4?=
 =?us-ascii?Q?neYLCKQq5Ubgf6JadgafmInJ70IT2JPoLMRbvzsBofF2xUqY93egMPNwIGMA?=
 =?us-ascii?Q?MJEGFeqaj/26PZCGgGuV5v6Dzj7qd2Yzz+Z46pkMb1yAhPRlNmpGbEjPpJZu?=
 =?us-ascii?Q?iiSyTWS1Op+J/POl3i/G959bpMLT9wIIwAZhvAnnLbv1x5H0S96IRGqef/UO?=
 =?us-ascii?Q?4FZ0tB6aogeZmJaZdf6BXx/z4LOAsBAAsdxA7tcCFHY3IdmnuPbN?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b7fb395-b108-4b08-ad6c-08df579641a5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:51:37.0222
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RBsDH6Mjxxiza4mUod+pkn91EPp42nZwpKp/OxRPtfBEu1lNJ07+IbdCBOrUb+m7c1ozB+qQTccHPxWYn/GAcQa+t6i+KujGUyajZr3at3hYLG/PZrbJNpsPUh/cyAI3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7740
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_065142_227899_46331F84 
X-CRM114-Status: GOOD (  25.08  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 05:07:53PM +0800, Hao Jiang wrote:
> [You don't often get email from haojiang@stu.pku.edu.cn. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> mxc_jpeg_remove() frees jpeg->m2m_dev with v4l2_m2m_release() while the
> interrupt handler registered by mxc_jpeg_probe() is still installed.
> Probe requests the IRQ with devm_request_irq(), so the action is only
> removed by devres_release_all() after mxc_jpeg_remove() returns; the
> remove path never calls devm_free_irq().  An interrupt delivered in that
> window enters mxc_jpeg_dec_irq(), which calls v4l2_m2m_get_curr_priv() and
> takes job_spinlock in the m2m_dev that v4l2_m2m_release() has already
> freed.  The window is short in normal operation, which is why it has not
> been seen without widening it in the test environment.
>
> On 7.4-rc6 (292ac9b693fa) and on current mainline (07aa4b02beee) with the
> unmodified mxc-jpeg module, unbinding the driver while an interrupt is
> pending gives the KASAN report below: slab-use-after-free in
> _raw_spin_lock_irqsave(), reading job_spinlock of the m2m_dev that
> v4l2_m2m_init() allocated in mxc_jpeg_probe() and v4l2_m2m_release() freed
> in mxc_jpeg_remove().  An excerpt is included below the --- line.
>
> Free the interrupt before the object it uses: call devm_free_irq() after
> video_unregister_device(), before v4l2_m2m_release().  devm_free_irq()
> matches the same device, irq and dev_id that devm_request_irq() installed,
> and free_irq() waits for a running handler to finish, so mxc_jpeg_dec_irq()
> cannot run or be delivered after it returns.  It also drops the devres
> entry, so the later devres_release_all() does not free the IRQ a second
> time.  The change is one call in the remove path and takes no lock that
> the driver holds at this point.
>
> Fixes: 2db16c6ed72c ("media: imx-jpeg: Add V4L2 driver for i.MX8 JPEG Encoder/Decoder")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y) with the
> unmodified mxc-jpeg module and a stub platform device that supplies MMIO, a
> fake virq and a fake OF node; only the test environment was modified.  The
> remove() window was widened with a kretprobe in the test environment only;
> the driver source and the module under test were not changed.  Unbinding the
> driver produces the report below in 3 of 3 boots without this patch.  With
> the patch applied the same unbind gives no KASAN report and no warning in
> 1 of 1 boot, while the window was still widened and 4 interrupts were still
> injected.  A reproducer is available privately on request.
>
> [   11.191454] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [   11.191474] Read of size 1 at addr ffff88800bd7f230 by task mxc_poc_kick/83
> [   11.191497] CPU: 1 UID: 0 PID: 83 Comm: mxc_poc_kick Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
> [   11.191530] Call Trace:
> [   11.191536]  <IRQ>
> [   11.191713]  _raw_spin_lock_irqsave+0x3b/0x60
> [   11.191770]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
> [   11.191815]  mxc_jpeg_dec_irq+0x6e/0x5f0 [mxc_jpeg_encdec]
> [   11.192024]  </IRQ>
> [   11.192444] Allocated by task 82:
> [   11.192498]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [   11.192540]  mxc_jpeg_probe+0x57c/0xb40 [mxc_jpeg_encdec]
> [   11.192801] Freed by task 95:
> [   11.192852]  kfree+0x31f/0x500
> [   11.192863]  mxc_jpeg_remove+0x53/0x70 [mxc_jpeg_encdec]
> [   11.192975]  which belongs to the cache kmalloc-1k of size 1024
> [   11.192985]  freed 1024-byte region [ffff88800bd7f000, ffff88800bd7f400)
>
>  drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c b/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
> --- a/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
> +++ b/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
> @@ -3145,6 +3145,7 @@
>         mxc_jpeg_free_slot_data(jpeg);
>
>         video_unregister_device(jpeg->dec_vdev);
> +       devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), jpeg);

This should not happen at real hardware. So disable imx-jpeg irq and sync
irq before mxc_jpeg_free_slot_data().

Ideally should provide devm version video_unregister_device() and  other
function to simple tear down.

Frank

>         v4l2_m2m_release(jpeg->m2m_dev);
>         v4l2_device_unregister(&jpeg->v4l2_dev);
>         mxc_jpeg_detach_pm_domains(jpeg);
> --
> 2.34.1
>

