Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA523606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dIgLNKXE;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gskIyZDl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FDatZGu3nMfqQevNfteD4ySMf+83KBV4yGFqFNWI/tI=; b=dIgLNKXE87MeWTJ3Ojcwwv0wmc
	aGB6z+CmTpb9O6cIhg47X+15ZK1c6CXhM2c4IYISTARG32vBiwTpdqMLSAiwS92q6Ue7T1zrLrvrZ
	nlO+8pVF+afA45P03SEF68bW6HaR92DpXuV4vq8YHYa7NyUfjJbze2ckUwgl2p61KMehcgbONxps+
	0MMvMkgE6XJXYka9qIBH4uB42krHoXKGIwNuNLKGNfWfrFi87rL+ksDb8E49IY9V7V1Wlr/vkPuBY
	f9Og5i9M5VaE+9UunpQ/KGr40q7DNLDm1z+W6qhqI36gr/y/I0y1mFXJ70jimPDpjb/9IMlY5lP+Q
	zZ47It6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZxp-00000002vmQ-3dRS;
	Fri, 18 Dec 2026 15:33:46 +0000
Received: from mail-francecentralazon11013004.outbound.protection.outlook.com ([40.107.162.4] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZxm-00000002vls-2Gyz
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:33:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oH34SDratTqDzzaxK96W2hDZ3MSkFe40ubY10pTQp+iM0D9qcl1mm3+fqkuNo1wYfBIFjXyclyD7IfbADdNjhAUic3ImjnrvzvE/2lfLrSWNd4KpMAMAo2vsrSQEuPj8snQ2iO320gSxlMzAEJv02IGCWpkE/x4WJ29c06F8rLFFtvfU3UhAKGfXzmWJzYLOKr94CEj111Fa2X8RkLc4AT/kFzzh5Tq+0Ix9w9ykV3kcqaKI2JDHVaFQsv2MPN919zzGZ/T6u4/N20+j8AvR9VqBQN8P5M0QGVxi5k7s/smAAFhoJkc73qMpqDnJuX5fSxULw90RoIs0TpWEYuK1sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FDatZGu3nMfqQevNfteD4ySMf+83KBV4yGFqFNWI/tI=;
 b=x8nZyiRLy4D+j1E0BPOn9AFtNU3soYWschcFssj/qkvmGN3waS//kb0Psd1E2TNwbn6RjjDw9MYFBNFRvrt0FRET+kU3jq4FmXm4acSBunUD/isnLYeGy6N1FyjBFT9MbMwnJS0050fVxvHzJ4offNVN6bEAoeiEdtsoN3wlRoYkZ4wrsOS5pkH2kSJkFBlcBOBCU6/3JtUa/ClgrCcb4JIKBYmbGguhjAYEtnGIEOJCUHd60AI1r4Bp294yjvW1PvAjiby/iS6rnvG8zQjhTXDUR/de81CsQVHI5GTG5AWEXBXTK85aQ4reOUNkeEUsprBB3EJLaiAj/UKil2fPnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FDatZGu3nMfqQevNfteD4ySMf+83KBV4yGFqFNWI/tI=;
 b=gskIyZDlPxYVB3U1j9M1A1a19HEGM7+P1Jz5iT4JTPMoV0nkpG3LChbsgDgrKnVQY2LiPt/lrqZotuohxhUe+wXSAEYyw6Dq3Oa/H/qyE5Ez94JIOWLJcdbMLhlVtPCZ1MY0eUzBs1LqBim382PD2KHluT8hhqDHFmtqdGvzvhCcZeFMFhRZu/HqXnpa0tdONpTIbvxtSgq679D+e1W0x35MHlbEDZOaoPOp4dqLdoNok0Zcj/qBrTnmOm1JrtvDqw7bAy3xh2jcIYb+xNkVGYX25wmsBb7VkdNlp/z6jh1vYBsiq3xEJccgB3pqwwaS3Y9X+2Z/BOLNDxLmGWnd6Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI1PR04MB6976.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 15:33:34 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 15:33:32 +0000
Date: Fri, 18 Dec 2026 09:33:22 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>
Cc: Lee Jones <lee@kernel.org>, Minghuan Lian <minghuan.Lian@nxp.com>,
	Mingkai Hu <mingkai.hu@nxp.com>, Roy Zang <roy.zang@nxp.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?B?V2lsY3p5xIY/c2tp?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Jeff Barnes <jeffbarnes@linux.microsoft.com>,
	Frank Li <Frank.Li@nxp.com>, Krzysztof Kozlowski <krzk@kernel.org>,
	linuxppc-dev@lists.ozlabs.org, linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 07/12] PCI: layerscape: Read populated phandle argument
 instead of uninitialised stack slot
Message-ID: <ayVSQtew8tCf8rGS@SMW015318>
References: <20261211162734.32596-1-lee@kernel.org>
 <20261211162734.32596-8-lee@kernel.org>
 <axw5eu4o-nfuhqfp@SMW015318>
 <bfmuns2vxe3k4iyv7lpvjz2grw3qhouxt2c5eh3wyakz5udeia@zvf4lji4qvmi>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bfmuns2vxe3k4iyv7lpvjz2grw3qhouxt2c5eh3wyakz5udeia@zvf4lji4qvmi>
X-ClientProxiedBy: PH7PR17CA0013.namprd17.prod.outlook.com
 (2603:10b6:510:324::6) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI1PR04MB6976:EE_
X-MS-PublicTrafficType: Email
client-request-id: 26f9fd6d-5f00-400a-9c69-0c8ed91c1f3a
request-id: c2e10068-36f9-4be3-b1f1-08df5d1c45de
X-MS-Office365-Filtering-Correlation-Id: c2e10068-36f9-4be3-b1f1-08df5d1c45de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|19092799006|366016|23010399003|376014|7416014|261102123227099003|261026121527099003|261021121427099003|261009223027099003|10067099003|4143699003|11063799006|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: V/8d+Z8c/rCp4J0Ce6nIWjKl/yCmtHHqlLWPueNITIIuiEoTZSk3Ep2aQFIX/DZ9hWDyStDW2cne1ZRWN7SRi66strChKascl4xOMv1iGEe6QWuGA6+khSFaXRhTXDFms1gxCmXIo75bonirKJEnqFS3Vv4soBMaHmGza17WofXeWM/T4NwK2s2LvgmFanj1kAzSrF2dl1sMi90af5cDUcDb076POQFwzTpj4ypYx+xDkBJi/ZBgM77e8qHq6A0qJdH0CvXXhFbZEqzXfIG+DPdyXyGAGp9eHBLlydL42vhBGTUwGvp5+UwXaK4BmWXkmQuHgYdj/pNM/p+Wrxhgh5VyCSqeol3Zr7QIwcmZOw3mD51GAt+PWWwP8O6Pu3adfGJYmO5Ikbfsd5TZlSMIWN1DYH6vmIebWDVfu5whEoOtNVEpkY8nTBlfCo+kypJUn7rRP5j93wWOfzRsycx84h+dWp2CMArrmMgTgpfLR0JRg+MdlveMK+Ple7Zl/+aQh+LedGrqBBRRAama4ux4+3wAuAaCFN6Fl07CxOUEwkxLkSGG69na95kvOmiB5kU30nz8ksXSRtuwqDZGlrh0x5MxdBm306I9sZs93t7vtP6S9OX13NyQlUUUjLA6pKbq2YA1UdpoHxPOlSMwJeQeiIF1QlXfO/xfI3++R7Gj/9Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(23010399003)(376014)(7416014)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003)(10067099003)(4143699003)(11063799006)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JUqgUzqDib2DCIhPat+8jD6Auvdp3VwXv8E+Gvktud4ZYT3DR5M23K72RGIR?=
 =?us-ascii?Q?y/iS7Rryidb9laGkVsd+VXWbFwrar2Avsfqr0eQbSEIdn5tq+xrYoZ4JgLxL?=
 =?us-ascii?Q?giL/rEx9CYumpk03dDta+eRqWdx0/OyxuJKEth/YDo4qz3Mp5peXGRRHFLhR?=
 =?us-ascii?Q?xnkYVuqtVx3sNu5OtjFIjMoPBR5pU0uYixW3fpaDiieY6/oxheZjjvtpbSHV?=
 =?us-ascii?Q?i5j5Ciz5n6vpGkEfqX744+SXZ3+IoSxSTf5zIS8bqhZGqzWDagJOyah1s1gX?=
 =?us-ascii?Q?//sOd0rgFY04cODAIGAvpO4gWmoZuid7ryhnUpURNg8ZB1bPfB+6y23ZhmDA?=
 =?us-ascii?Q?QHMeL9DHOdpYBwGY224UAS2036EoicOjH26QjXjVIx0HxY873sqrGZED27Lz?=
 =?us-ascii?Q?/mbkU5dRWJ0M0hoh+Ejjb+oktA+KazFTU0ahDC4YamhsQ/RkGJUERq0zrUVQ?=
 =?us-ascii?Q?umgwoD3bd6HK95rcVIYxbMcW8ic0D4RT/x+65/JrVzkh2VNnb3YkT3DEV87c?=
 =?us-ascii?Q?pqnfpr+/WXN5nJWP9j/Vpss368IFMGNsMsML/WBHw5sEZSE2G5QVcHbwaH80?=
 =?us-ascii?Q?CHEIxZUROhK0xSdANiVFUaZkNbBXtnTlUA8jFt4PA48lDJrHruoqKa4ii6fT?=
 =?us-ascii?Q?U1BnT/mGuM2wMM7AperqJKBQXrLj8rZDtapRAnYEbTrAwboTxcdUEhKrZiWa?=
 =?us-ascii?Q?+wSPz97no6vVTR/AZHK+vHmhQxKRQbX6+A8dA/wcdZB3D5SvZgslgrQ2zcmq?=
 =?us-ascii?Q?mPbbRJVULYh+/HFCYccctHDGBMfq6JCsur6IufTpTCGuNMrlBW/CG//goGjc?=
 =?us-ascii?Q?AKNpSKFdIwNpUnC0oVv0F8MabV2+gfPY79lWzRWl0QLokqBQale18oGRa27G?=
 =?us-ascii?Q?xfRAZtIaHOIAlBqAuWVN6RiI+vsUumnUBRoMvUogTg5C50H2CxpP3MNAupSI?=
 =?us-ascii?Q?kuEYxQfS8Juw9+RvjKcUa0oBwYsXt5CTHwYAFvrC8XGfHtTM6SgLbe/jNMGX?=
 =?us-ascii?Q?5D5+f0Grp0WD7Dv7X7Ll2Yi+lP3WoQh4WZ0MdnR+wdmo0maHIE52ZNseHcE+?=
 =?us-ascii?Q?NoDvQUu8++OGkRHXceGqu7xi/PX+bBGbN6l51zDiwOvRlTLhq2IRhIHTXWOe?=
 =?us-ascii?Q?Rb3TypKv101+ZvAbOQNf8sjI1nQVR0nPMNPjELDwWwzDymxb8g9DCxDkZiuJ?=
 =?us-ascii?Q?tnseDqZAdaacVJcO6fD+rrVUIoJdEiCk7cXv8mmEfAtw9nRxZxdDhJr7zutL?=
 =?us-ascii?Q?odRDvlcwt9j1UFvBK8JJu6vCe9MC/jiAztviLE2ywjJvmzxr7AOjUeNSLvzI?=
 =?us-ascii?Q?jpfTuwvhZrdZJhoEREigSv81YXpUS0Z7PtggYQpahKH1TsZ/hrKtl6/RqeMs?=
 =?us-ascii?Q?rTa3IOPA6bULXx4+StLvm13PWSADTwpUGuUR3VLmRUtExSmvusKsxjWmzHHi?=
 =?us-ascii?Q?fcFKWMvW6LXbrxEAFyuHhiPGWbCWw+LTG3YQtuWsCR7LWxCIDWP0dBit/d8b?=
 =?us-ascii?Q?BzIdu4v/ykj7B6rgO4aYvswQrG/5d5P8MQwwO4JNo9BrT8jBl/Fib52nwC+t?=
 =?us-ascii?Q?++V5ExvsDTzFLevMzdx1MQFZ3PzI7DRCDg8x6Q8fE3VPfoA/U7+wH0CbO2KT?=
 =?us-ascii?Q?KuyQEnGvVcdPi8KYaKkzJmi6Bb027dlNrg2lgNkPJxKzav+odEA6Hiv4u+Tw?=
 =?us-ascii?Q?Q98TbUX4nekZnmBigeHYrEYoPKSGNDM6Lm+CflhHEZLNLU+NEz0UPVAq9GIC?=
 =?us-ascii?Q?NZgp+Tm/f6cr15jbqnYAElRmcZhEuhq3MHSREWF3ZCbjCTdk4ItJ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c2e10068-36f9-4be3-b1f1-08df5d1c45de
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:33:32.4859
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4rIKskjSuBc7bFtvFuiXYNoxeI9HtujbjpstQ9FCNN3XT+XQbxZk7w0LxxrfTaPWDRZ2o9uXgqxiZMR1Qf3oY8q7M1k0a0qzUKaQmXLktmvQ99GC3rH3j2YqHXoUG+vf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB6976
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_073342_586009_CD0B8FF5 
X-CRM114-Status: GOOD (  18.29  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 04:50:05PM +0200, Ioana Ciornei wrote:
> On Fri, Dec 11, 2026 at 11:57:14AM -0600, Frank Li wrote:
> > On Fri, Dec 11, 2026 at 04:26:16PM +0000, Lee Jones wrote:
> > > ls_pcie_probe() passes arg_count == 1 to
> > > syscon_regmap_lookup_by_phandle_args(), which populates only index[0],
> > > and then assigns pcie->index from the uninitialised stack element
> > > index[1].
> > >
> > > Replace u32 index[2] with a single u32 index and assign pcie->index
> > > from it.
> >
> > Add Ioana, who do
> >
> > commit 4c8c0ffd41d16cf08ccb0d3626beb54adfe5450a
> > Author: Ioana Ciornei <ioana.ciornei@nxp.com>
> > Date:   Thu Mar 27 17:19:49 2025 +0200
> >
> >     PCI: layerscape: Fix arg_count to syscon_regmap_lookup_by_phandle_args()
> >
> >
> > Ioana:
> > 	Do we lock use random value can work?
> >
>
> Frank, the patch that you are referring to only partially fixed the
> issue, it seems. The problem as I was seeing it was that on LS1043A the
> driver didn't even probe successfully. Unfortunately, I didn't see the
> index issue that this patch is fixing since I didn't run any suspend
> scenarios (the only place it's being used).
>
> And I don't think that there is a way in which a random stack value
> could work.

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
> Ioana

