Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B05606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xUOD5XIH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=F0S3CpWZ;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lWoI+mK8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kD6Rz9Gos/E+Kz5nJUljOrPtKzKHSgBaZ7ucSHKnf1o=; b=xUOD5XIHbVAiP3q3+stdgmG+PC
	Bf9RCDnZw1XgUwfEbIaHSMo05aTozdZ5MHmCrN4MyA2Znaq5ePRO0cfW9G+xQt3WCDTetrqvcxv0B
	+jQKlp36yv0oQfh3/gqMTo9OJjbT9EegueBeRQTHYKup7SVpuUfv3xlWGMZOtlNgtVkrlF/X+FGot
	yUZB5rWYDIHEWLGW/ZB98sCr+5xpTVsli10d38N2TaKeAUd/Ba/3H94UGjolTV+V8ZAYGFS+3cnh6
	9EJXvmVIRdo86AvWpendfhTkYera8/fSaUyliXAFvGY9P/qOsaZ0LQ/OuYOXhhvtBqGkr90EflsOn
	dhoIT32A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7au-00000007xjG-2nsb;
	Mon, 14 Dec 2026 15:04:04 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7at-00000007xiP-0SDX
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 14 Dec 2026 15:04:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=MIME-Version:In-Reply-To:Content-Type:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=kD6Rz9Gos/E+Kz5nJUljOrPtKzKHSgBaZ7ucSHKnf1o=; b=F0S3CpWZleqFuVvWQE9lNd9y0D
	fdZMubXNnZbqCQ0LOljGE53mABREAGP4GTyVgu+fnGuNklIWF81jue0TADkUtUN4i1ymlO1giirSh
	kreL3Tshd0sgz+wWgiJMuKH1kzzU8gbyDa6anRazxxkw2a8NqvYed0QXe+BDAyYtd4ygj6Kxf1rWw
	0p5kfDN/uq6XEkMbG49tWwDLmzonZ+3Mw028A9AYBvQLr9dbWHEpC9it5e3p/mMecmZAFgnWK5c2J
	EhFTSwN/bWFfJ1KF2D3jAT2Lsanrqw+wYh3mqeZt770X4eAQn5SsNxhyoc6Z33U5DodyxRt+xT5ZT
	FqGgnHHw==;
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7aq-00000004lLL-1z2e
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:04:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e/h0Px5gn2iKbcUg4n5A0foa3SQphIi7Wie+JRGrrnZ02TjP6e53cg7d2HSU6iaivJy/Le5RA/pT3wXIzh0MbubZtyU+9sUuYsH7psFm3lr/EZ7lv3Lu6jYj/F6M1lPz8iKjlmiV1NLKgnTD5JJqrD0W60FcRK8tWc91cYmF9sw/3F7GiK7yuW0zCS72J/XieUUEdMkX3L/aOyJv7icLErKrXw7Wsl1T4/wuPLISWhiiDIqosUn3135b7ZRnLxTUnd0lvEqsUHfvL/iY1InCDv1aprjSSwqiUEjZgMX/E2umrVnoXtpzgSCQH1/dEHkHls4LFW6JSiq4XsGYcXfM+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kD6Rz9Gos/E+Kz5nJUljOrPtKzKHSgBaZ7ucSHKnf1o=;
 b=JD0bxWBR5mejlkVYZskVc2pj4U9C9G0RsRs00J9clgfX5XlAORGisnim2u3BEzf0G+Pc1hAvjdG+CWTD486UoH3ELvIxsVOf1Za1gniHQOFBoS6oS84B+hkLyUrkSRbGh3pRd8zdwX0tqyEqM3YcekzEpLbuBmMi4acWEW/5jWc9UtPE2jgznqQBjF/IfFzRhH0ORiv+HQHIiTmLVHczxbOsN65Trt2UrQEGWtblpAXt7RrxRI6ZqoS0WbDMNKhBvXK6iCfTsBVkj6jApumoxQtqRgfo5Tx3afKqtduOENHFa2AmzUQjj6QqseXR53OSWVjSOsmZSdIxFvDjiyU6Ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kD6Rz9Gos/E+Kz5nJUljOrPtKzKHSgBaZ7ucSHKnf1o=;
 b=lWoI+mK87Lf4aUPbgMtzcU8lwoNIKb+fY2rftEqANZSvtdWRhEpvPu/Ljm5lpFyXzRoD1sM2IBBmZA2rzZNn7FHysZFmPZF0gEQOqIj36hpAzLMz0gX2aXtVpuSqB1Jx/3mHdNwJbTFH1sbKbEka8/iW//KLJuJdW7jXrzLcyIEeTVB08/dBv3dtOj4J2R5Iel6sIYFrVew+mXuwngAjXqf3GKttz3DUlkV5eqHb5bqm9ANB/IUUwyvffyPvmNvhSVdGRT5kzKsSiklmY/LfMWEiICorYCS1nQ+krfEeXzb564oris06wWv4fWf5fPwkwgHf0kASegAMObbanvI5fQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB8988.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:03:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:03:54 +0000
Date: Mon, 14 Dec 2026 09:03:46 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, stable@vger.kernel.org,
	linux-clk@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] clk: imx95-blk-ctl: Fix runtime PM and APB clock
 handling on probe errors
Message-ID: <ayAFUulRJIt4VAib@SMW015318>
References: <20261214-imx95-blk-ctl-fixes-v1-0-7470d3fd7879@oss.nxp.com>
 <20261214-imx95-blk-ctl-fixes-v1-1-7470d3fd7879@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-imx95-blk-ctl-fixes-v1-1-7470d3fd7879@oss.nxp.com>
X-ClientProxiedBy: CPH2EPF00000139.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::615) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB8988:EE_
X-MS-PublicTrafficType: Email
client-request-id: 396f3f3c-49fc-412e-8001-57edb43cea1f
request-id: 9640d1dc-1cfb-40f9-9448-08df59f37880
X-MS-Office365-Filtering-Correlation-Id: 9640d1dc-1cfb-40f9-9448-08df59f37880
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|7416014|18002099003|22082099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: EL+pBNcGonup1HKxpOXS3t/oxlYAtbw3Aw+PETZNZ19Nnk7D9kEfjGoJ3QuLagwQ7YNyyFR0FhECsM5ypwcAWa0H3y69QG7PcB7T6E/D1FpfKWqzfuQ1k8tC5IJNrSTipUc/dUdJTXi4N/9y3s+oZI/T0iLbndY5Ulj8ulyi0PM6gUOB48lQf2dwps+/pI2ePSlmA2sx+OJ9OuLGg3K8ZpNE7OyrgY/DLQ3gVeUQptVzyHJGWfO+yxvwpn91Ej8LhAy1uLA5dPk8OAQ3IAYlrO2AAQjmmsdPBn5w6aUt1xT7WbJRDcX1T6/yDdMdZeHbLsRRFRDqzi7X0OHIHDA93QOtLBoIjIEv2M2h1OaPY0hftsRh9jOULxdjB5CET1UqDgZg/wVj6Eiz6xFiT8htsZRPz7bursanehz/9j8acyFRBdLFQFIqdl+dtyZBtwNmWYLIlaOHmGBjaQQIe3qbZxcNP2tHLvtbShkcRWcYarW23l/cz6uHx1gJjBUVx207qPnTTidYACA3yUQvKQbeE3ToJLoKNm2yRc/YqbvhUr+7T/9R1vr3Vv2CZVSoKHPOH/s9bv0sUlL6xitTXW0Unkj9iybn1cfYqokfSymxb70cRNf0OCUgGnxE+ToiODfZz6Zpf/4FecZ3klF1zGKigxZTPqOWpEbbq+JZGzfq7M8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(7416014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Xr2fjefkxdSUq8gq2iGMdqBn0Rl4KnenLn6JBxkolqH2DbIQMSep7gKGT/6g?=
 =?us-ascii?Q?nqBjFFLRePcQ1Ihvy3kmye8cc4OSJwCZHCcVysKlxYIg5eYXjHxWGxWiDYO3?=
 =?us-ascii?Q?aD5AO5ywPlEIydp9BQFG66q3F7fXJCL36uBkUNIyvX0k95x6hF3z8gdTVyoh?=
 =?us-ascii?Q?SQ3xbsP3c4mI6oOReje6n4+lswYBz0Fi50NTnfiZC3tKHHrJ1Uu80VVdXgkV?=
 =?us-ascii?Q?wwl3ZrZhZoC1MfH9WYtEnM+eDfklI2ScwhIaC4LhX33vgOPvj0O4Jcns/G+D?=
 =?us-ascii?Q?ODJSG03d7PtydOnICN1HK4FUcoxHGdlq4gqfHy7deHx1NnzzCOBsqKSlsQ1m?=
 =?us-ascii?Q?o+tMg7mvZHoBMJ8gcEsday+tBfB6xg2SaU/T8Ol8xA0LVTbIER27hTQvqT3R?=
 =?us-ascii?Q?cAptaInc9YBrUK+CFPAnftQwQOkYAK3vFRa4Z+rjlUy6CnC59It20u0w7T0o?=
 =?us-ascii?Q?Hls39M6RrV05LIMFvkVApcP1IfhhtOHyC7cYj69QPMY9vcxbeleFeGSLSg4u?=
 =?us-ascii?Q?jqzExmGbKYoP34s6hYS87RGP+Qd70mq91+bzo64EQF1+lXdWWsvfDC8PxMwT?=
 =?us-ascii?Q?mZwxh3GlBdl/n9yPj6zXPWlJVwhxCxtEk/JkIMrUWJQAO+6UVPCQf+jmTzyg?=
 =?us-ascii?Q?b1k9jJFl3wujUMPhrhHBkKhzdlptyAwU7HVKObF/NOlUtnY0/NZEro+Pogkf?=
 =?us-ascii?Q?RappkdTnKV1cUmPR1rHkQDKoyJcxkUpprY6OZTvsPn5/NBuumIccMXWZ0tlb?=
 =?us-ascii?Q?NASNqX0Vi3MbgtMmj/cgUOo3qsPICKeSo9a/sFLsN5nOfyBfSK/AWfW7s+sF?=
 =?us-ascii?Q?KQdLAFv7ytoDOCK51fskhgqJV18Mg8klZfER+/9GB+z3scoO7AulSW4E60TO?=
 =?us-ascii?Q?kJ9P2GZYPhlJZRez2EJzCHavl94mEbaqojCyKoh4LHELWirxMuc+x0BTVZaH?=
 =?us-ascii?Q?oYXd8Dxd5zXAGLA+6UrMBSfd2gRH8Eoff35/bdK+JGh3IkkLPRdTe2FsSF2T?=
 =?us-ascii?Q?15W0ICtcpu2EB6K5BOEFIeNUBaiEy2g8uMXk+ioxEvLJw8MbsDSfQAyT+Qct?=
 =?us-ascii?Q?m3TpMoYciUgBB1/JNpyp1sumTcGDnmaiRfNTx9MsqMGEeMt/ocDWIjyzlERQ?=
 =?us-ascii?Q?e/UnXkS/S2qWkLI2awg16GWyxrSZB3xOHUFH+Y3xJk4sRpUIRlSgbfh+jaMv?=
 =?us-ascii?Q?jozSagX5x4J9QGCndebyH2BRK8nToBiFmnyLzMZxyuycpmkC8K+iDMO0g2gh?=
 =?us-ascii?Q?KZd+xR5hj2DXE6oLECgrSDiPVkFbDrP/03tcLGv/sK8rahCUDBbsKyabFE5L?=
 =?us-ascii?Q?RW8007tINFUu/476AsZOpFQqUykRz5GBkMQHRtamW5PpotANtmYWOMMjCeuP?=
 =?us-ascii?Q?73slTu0SQBjkGbCJNn+AXrILyNQSu8wMM3BKBNpoeAFyvc+0hgGGlaICpWyq?=
 =?us-ascii?Q?2aqw9mS8fFF0+/tQ+e3XIgvpEumkjWIiC6qzacI8Q9kzlB9z3rSOzsJP9Rg8?=
 =?us-ascii?Q?lMChrhR2+cu0yhem8KtPOG2lfsG4MMVtbpUOctHsDC+fszvW6sTh6cTh2T9H?=
 =?us-ascii?Q?pP/HBpl8RgRn4BQHJ3+BgBONiBx0XwitmUh6NqcbJ83wQhh7rUwtSUqFUoNL?=
 =?us-ascii?Q?eOlVc9+Ulg9rCF3CY3Jz1uTF0niRAlOB1FcuYQCSfpylHF1vrIT0Po/NNIXa?=
 =?us-ascii?Q?El3nhntzMVQzSuUhxpfzaHE8WHaLdADhWd3Umx04hp66BT94kqXaNezanlsp?=
 =?us-ascii?Q?RxfgPTFvMnrSvYGyP8M690kSWrahqePtgPsUXCr89zrMSKDFfjUA?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9640d1dc-1cfb-40f9-9448-08df59f37880
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:03:54.6018
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EjCCjmKGxPY+iTQtty+eqbbZBv7wkScsZDtwM6ZIUUDe63FpQT8AqQOmHMVOYlkwntKl4p1N4bwp/Vg5fy4Q3hUzPDz9vCqQJj9/rhbmS3XOUWPzdS4ycPuRK+kKxx1o
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8988
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_150400_436023_19835EC3 
X-CRM114-Status: GOOD (  22.10  )
X-Spam-Score: 0.9 (/)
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

On Mon, Dec 14, 2026 at 02:49:26PM +0000, Laurentiu Palcu wrote:
> imx95_bc_probe() prepares and enables the APB clock first, but none of
> its error paths release it: a failed devm_kzalloc_flex(), a failed
> devm_of_platform_populate() for instances without match data, and every
> path to the cleanup label return with the clock still prepared and
> enabled. The cleanup path also leaks the runtime PM usage count taken by
> pm_runtime_resume_and_get().
>
> The return values of devm_pm_runtime_enable() and
> pm_runtime_resume_and_get() are ignored as well. If the latter fails, it
> has already dropped the usage count, so the pm_runtime_put_sync() at the
> end of probe triggers a "Runtime PM usage count underflow!" warning. If
> devm_pm_runtime_enable() fails to add its devres action, runtime PM is
> disabled again and the device silently probes without it.
>
> Check both return values, drop the runtime PM reference in the cleanup
> path and disable and unprepare the APB clock on all error paths.
>
> Fixes: 5224b189462f ("clk: imx: add i.MX95 BLK CTL clk driver")
> Fixes: b08217a25721 ("clk: imx95-blk-ctl: Fix synchronous abort")
> Cc: stable@vger.kernel.org
> Signed-off-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
> ---
>  drivers/clk/imx/clk-imx95-blk-ctl.c | 28 ++++++++++++++++++++++------
>  1 file changed, 22 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/clk/imx/clk-imx95-blk-ctl.c b/drivers/clk/imx/clk-imx95-blk-ctl.c
> index 84b6609343b15..d377273f2b6d2 100644
> --- a/drivers/clk/imx/clk-imx95-blk-ctl.c
> +++ b/drivers/clk/imx/clk-imx95-blk-ctl.c
> @@ -394,17 +394,28 @@ static int imx95_bc_probe(struct platform_device *pdev)
>  	}
>
>  	bc->pdata = of_device_get_match_data(dev);
> -	if (!bc->pdata)
> -		return devm_of_platform_populate(dev);
> +	if (!bc->pdata) {
> +		ret = devm_of_platform_populate(dev);
> +		if (ret)
> +			clk_disable_unprepare(bc->clk_apb)i;

You already use goto

goto disable_apb

Frank
> +		return ret;
> +	}
>
>  	clk_hw_data = devm_kzalloc_flex(dev, *clk_hw_data, hws,
>  					bc->pdata->num_clks);
> -	if (!clk_hw_data)
> -		return -ENOMEM;
> +	if (!clk_hw_data) {
> +		ret = -ENOMEM;
> +		goto disable_apb;
> +	}
>
>  	if (bc->pdata->rpm_enabled) {
> -		devm_pm_runtime_enable(&pdev->dev);
> -		pm_runtime_resume_and_get(&pdev->dev);
> +		ret = devm_pm_runtime_enable(&pdev->dev);
> +		if (ret)
> +			goto disable_apb;
> +
> +		ret = pm_runtime_resume_and_get(&pdev->dev);
> +		if (ret)
> +			goto disable_apb;
>  	}
>
>  	clk_hw_data->num = bc->pdata->num_clks;
> @@ -462,6 +473,11 @@ static int imx95_bc_probe(struct platform_device *pdev)
>  		clk_hw_unregister(hws[i]);
>  	}
>
> +	if (pm_runtime_enabled(bc->dev))
> +		pm_runtime_put_sync(&pdev->dev);
> +disable_apb:
> +	clk_disable_unprepare(bc->clk_apb);
> +
>  	return ret;
>  }
>
>
> --
> 2.53.0
>

