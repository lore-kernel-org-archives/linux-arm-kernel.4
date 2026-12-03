Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A98E606A335
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 01:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kKo/kh46;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tUq018zn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7KgxW5uCRKl5drtBAT5Sy5hKwL+poIy8wcw03VPggr8=; b=kKo/kh467ggxAm64qmrIS5STOh
	u1z+FXfXa3ZweiLkYr8jw1Zo3PVEorV3APZ0cuQW6PS0OBZPLCqTHwywhbXkuH4/tSP7jH6p1MR8B
	057mIFCGLm1vkZeZsr2jB6wjOE3CRBIGvagoz2QlEnM6cFzXFSNcT6oUZxw9nu/REP27Bx8zZlO4N
	zdA5JXbZWFOApwJOUxgSHsayJYSVdXGN5TdTgMeveHLo3SAWmJL8RTR0M2Y8vdGrMucFGnR8n0zlz
	uR6BJVnfOqyaAOIagoY2zBDvOKW8o6nMCoTLuuINtrAQuqffHmXNF8OAWBCqm4kv+xRxS1EdaAVDp
	Ffs4mVEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYw33-0000000DAgI-3yHa;
	Thu, 03 Dec 2026 01:55:51 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYw30-0000000DAfW-3b5w
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 01:55:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eAbgBy/09fpKT76lp+Bz4jX0DPocjRBkY3Lv36ZL0Bfg1EczLyfxzB8FiQpTfXp2Dx2eDrwJ/wfM8H2o1CVljkmsBmvHivWl8AZfNG9qer+pK80ixwQKrmVk2wvk7MhoXMOC+kyBPUVy/hynLMCulTc0Zs6qYPwTLtygmH/jhxx4x2R5RhtyfPBuI/OiPKfDSEiROMLfK3orivX5MCwGtYDs4dDwajU1pX2Sn3sbtK6kWDWT9jnVIpDrN7XzsyJvkUQBBwU8thHRhyI0Qko5KaHtIxc41s88pAsnMSrM2nsj/miCss66wu73HXiF+MdGaGBGVvbt0MJJ8LBz+d3A3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7KgxW5uCRKl5drtBAT5Sy5hKwL+poIy8wcw03VPggr8=;
 b=BGmZDVq6RwzgjSPBRedJztRXSKWs4wX8T0i0XHM5OjY1mw/dAG3nmBjwi2bc0TktgzMByTjFsDwVBTu6Ys3uyj9ENqU/Z/mt03N6EDPUEgCDagfQowXWm8kA43QiP28kf0nLPdtvm8a7llUxhXlt3bK2hCAG8da4iL56Dx0MpHq8hy/HwyXc6htjj6n/a5o3lEKor4Ht+dei6o0LmKP7Q+gD2+R1EsgfKBomOxvppeisPWU+NOCgJMXPsCe+CS2zRLOC6wz8Gl/ya3rLTwNyjzQOTzG5q0myJZVycRk3hYNzOF1UfzlFEFSd+SD2ABOv9vdrGbNxOl18dNHrj1o6Mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7KgxW5uCRKl5drtBAT5Sy5hKwL+poIy8wcw03VPggr8=;
 b=tUq018znUFyXUDJn6pZeEbxyoTfYvJFrLCWKMOMRc7dmxW0wxVguGTl+apRph8XrpmV9ch67Qid6dOgIU+VrXfnKcF/VlxtbJusWwJ9EmNuQ8N7uym1tL9UtBX4iYIFtXYQywU1acy4UCjoa1DIrxp2F2XjJbaALvxRm9UF76jlSnJ6o0Oai3KXFG+fOR9CcAtalbgalzi9yWcPv2XveaOBj97QytmvKxuFkh+nD8Lw7/sk160/a7209t2WAjf7MyytuH9d78lGDlLLHpQlK19VCFlFfn8sz9l6UfKsjkOdwhEnEO61198K4IVuWdPbVaEhdhMebXaQi1YxVA4bhfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by MA6PR04MB854626.eurprd04.prod.outlook.com (2603:10a6:250:52::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 01:55:41 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0662.012; Thu, 3 Dec 2026
 01:55:41 +0000
Date: Thu, 3 Dec 2026 09:52:28 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Frank.li@nxp.com, will@kernel.org, mark.rutland@arm.com, 
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, imx@lists.linux.dev
Subject: Re: [PATCH v2] perf: imx9_perf: correct event IDs for counters 9 and
 10
Message-ID: <rymg3odafvxepibsfczyww3ybb6ba5p77bugkiixjrmur64s7w@fc4w4jniwt6t>
References: <20261202101309.3362388-1-xu.yang_2@oss.nxp.com>
 <axB-5oqOaB8TLwwT@SMW015318>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axB-5oqOaB8TLwwT@SMW015318>
X-ClientProxiedBy: SIAPR04CA0001.apcprd04.prod.outlook.com
 (2603:1096:4:28a::30) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|MA6PR04MB854626:EE_
X-MS-Office365-Filtering-Correlation-Id: be35c0f5-068e-4eae-37e9-08df50e08905
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|1800799024|376014|23010399003|366016|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: X/E/k8D91c9gCgZKUhtf1cAMOUt0m0j6MPdUqtXOfZPIR31VRP0FTH20Dce5sJfe5wIaLJGMZxTGwlq0SMBA6QNfVh3p16+JI6mxEI+nPn1j1+WVD404B/j1uVrpQmNcpY/A6kjE+TD05r1iQfiyFMHFB7Gl4jqqQ5MLTkE1g92qICxwUAHXayfu++wV5ChDKie/7XfnP2j8NIq8b+Wj3Cc71QiT1+uUHtlUEH+c56kTvdGpSjTIf6Q1fgUHKCwZ8NLONVBl1o6H9FovAQed3k1LYGl3s5PGXIZpEpzP4NwaPqkNoDc+BC4rpIqXqyO8BUFRfi+Vxnu5z/lLbY2AlroNcu1KP/Whs0OO4gIXqL8kias1fxobKZueRLr4V2lIPBUbV46q4WvNzNtf4gEr5wfuYGp2wuZUVI6x0UczVAkSvemp2EADOVjywFUAQ3YoL+hb8F+cgfpgXcCCCTKkOjZnd2R7Jvo+hRcIceKCyp/MYDoKzc3H2YC27VzetE6QBzx8OxL4hjZZQHZEz8ZBVgUIAErF8lv/LUEpGGcyYcEeUQuRZ6TT70gq7IDDyQF+GPNiEIpPrKnmGc2OyMYIDqe1iBm2PbVUkKOJEBonMRmRY1//Hbn8/AW5uM2V706jHb7qFAbPJTaaX/WXCpaGZONMlSvgtoALpGu8vM/K3mY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PAXPR04MB9422.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(376014)(23010399003)(366016)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9OVOwKg0e4n9E3Id0sYTH1K/UZZyujSG6xtPoYehhBGRy/S5KXhnEPVF+eWm?=
 =?us-ascii?Q?yYMsh8fT2GTKqBPoOPVtXCdIVIpuMCcsEcCy9sDc4wfkD9cSiOsDpyXBbqi2?=
 =?us-ascii?Q?GDZpsTki8mKQr5rDRdw8yhgmoQnb1Ula8IXN506dfDVtCIECZTpwrOM7Kl05?=
 =?us-ascii?Q?+pmv5F6TrGcVPsixZZjMunpV2sZSHzfqPqnzbvnTHQUrYKwoYWJ8c1h/zx8T?=
 =?us-ascii?Q?eoK8sFsJGH+vnchjPSAfAS861ETvdGe1yXhHx0krM0JFZ8q6j0W4vUbdfZXx?=
 =?us-ascii?Q?m7WbBJgpRwQ3nRez2wcR3rgPrFEsWNJmFfaBabAqa2ewe6vLYVJsP+3yD117?=
 =?us-ascii?Q?Q2zh9yPF4Vfz+zxkm3xCy/1S9UXsaOGz8Ymgs2/pPEHJGVvXd///jMsRBtry?=
 =?us-ascii?Q?E3PMD4TpmtzOndJQ6G4oxPOoMSebAZIwTw3uKMScDGm/QdUaVMeJqLh7ECEb?=
 =?us-ascii?Q?H9eL30pE4wTgY/mSJSNFrg9IytNKtun6FHz0fPKfN2f7D22bS41KUE5zK+FO?=
 =?us-ascii?Q?piOoRcxKp5aa56xX4g9nxBKU5+TjsCD356mE+ptDKYurnVK0792azQ92hMIE?=
 =?us-ascii?Q?I+TKKakj8qmvfZRQIKs+KZOlibvA84Ax4CcGtRNcwEKIQRbeFDEA+IIWvBQQ?=
 =?us-ascii?Q?Ce3yd1QZ2V29HzBaj7MMu63TVr6AYEUYJH48ZuqB/5zhE83+slARWzIL4fPW?=
 =?us-ascii?Q?X4dO7meSHwLbGFV1N/q3AcMekmlxgVwpMmyvRDrJNZlszp1Aq/NvgLWvsMVW?=
 =?us-ascii?Q?2YmU5j+66sqPOjbPGv3X9h7heTunqV8UV2YkdM2juYc6HRSiD3FXVJPHfdLf?=
 =?us-ascii?Q?rpqSD/GCOTRYvN6XBiAX+V7S4oyPUbAepa27+7gf6/U/uwRoukHS6KTc6xcH?=
 =?us-ascii?Q?yrso9Z5DHrsXny5oH7z8GKUi8jk67ELQyFQsdSsnAPnVntbFiy2T1NuKNNtF?=
 =?us-ascii?Q?Q54On11Wby/CvfgoHaHEDSsz+hUyl8Yxs/DmEpDfBQT5sm1aURaJmlKcFWmH?=
 =?us-ascii?Q?mvFn+kgef+zibUDB8i1s5zGWVeVW9NeMM1DDGPZAsO0Yl6qCSuwHT5sYfOnC?=
 =?us-ascii?Q?WmAWloJRpVXFhvIo+/g7VorDv+5q0YOJ3bXQjl2YBI/DFWyVazt8oOMPx+Ko?=
 =?us-ascii?Q?Lf7xm6FH+3I3chScZ+eqJtmwDgL7s7KrS4UdYwm0ttuA4jxgN/jTvKl5bchV?=
 =?us-ascii?Q?uibHI4t4xlPn1JbVgzneAxzfD/vO3sC+M+lETpu5ZSV8gLzuy/ntsmqkJYR5?=
 =?us-ascii?Q?/tETol1kIXLziGLnlr4UefFcd5tp7vHrYjGb6IfvXtvw6SaMblvqYFWQ6wkr?=
 =?us-ascii?Q?FZuAOjyQ04Tg2XYNRqogYIQzaxXvTIUPljYr624p66hQ/FuSrCERBo21zEKc?=
 =?us-ascii?Q?Uqrm67+t7Vc0Impi4LSzIZCZwrQvDmFi4c3U6r9slHywmZn5nYaJpO1OaiT4?=
 =?us-ascii?Q?d2IfZTZH3J8xLVyCq8NKsD31xsQ05o2VeU7tR/gt2cg/23ExMTZh3A9x8ryV?=
 =?us-ascii?Q?/K2paHNLDGCEBOYEHsT3O6Lc2ajAsYTrGm0HTiHOvvLcWRjwodpaAuF8SWLR?=
 =?us-ascii?Q?oOB8AtwQcrmh8YBwTUSwpvTHXAUIjL3cicHYKafguuus8aFBv2WBC1rh++xR?=
 =?us-ascii?Q?jF7Fjdd6f+irwukUcCjPaGC7To7b2W31gznIXDpT7g1G9Id9L8LpjLDUB14r?=
 =?us-ascii?Q?M6kfqRo2uF1Bmz3fBgHPkiv/b0N2bcTBFfj7ZezKy2EeUjpO/y7TGkNQa1Xh?=
 =?us-ascii?Q?jmYVzm3CQjmDcImfwkSp94q3DgS21+3yfTGif4QFHdShQfT8i+rV?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be35c0f5-068e-4eae-37e9-08df50e08905
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 01:55:41.3595
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J5y97QJnHjKpFeGd8u0R1mlSGVuY4XFebrh0bA7BfzRtHty0qix1NXrDh4d3R+dfJx0TuE7duOGhKi2CkzNIxxJgLn6IF2mhE8wikxtonn5SJ+1HR9lC+EEU+yj9N3Zn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA6PR04MB854626
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_175546_901611_6C15F82E 
X-CRM114-Status: GOOD (  11.13  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank,

On Wed, Dec 02, 2026 at 02:26:14PM -0600, Frank Li wrote:
> On Wed, Dec 02, 2026 at 06:13:09PM +0800, Xu Yang wrote:
> > From: Xu Yang <xu.yang_2@nxp.com>
> >
> > The event IDs of several events for counters 9 and 10 were derived from
> > an earlier RM revision that contained incorrect values.
> >
> > Update the driver to use the corrected event IDs from the latest i.MX93
> 
> Nit: do you have i.MX93's RM version number?

Both of i.MX93 and i.MX95 latest RM version are Rev 7.0.

Thanks,
Xu Yang

