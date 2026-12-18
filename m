Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525A5606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W9Xx+hfQ;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=WkjZgK36
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OJySb7XtOlf6h9vfH9kDRAlARIH620d47PPG856/hVI=; b=W9Xx+hfQ4Jw3mtss8y05cKuMtv
	PV9aOFLzZZHF/xe3ASvG/CuT4iG9Gp8+YmQeLziH86N638lqklI8sxe9OBShPlJYYaYPpO0J9f87s
	zleaXmHIiSwjBC5gShgZ1Rr1cmakM11RV4LTXhHpB+MRJGyJPeaV5x8q1698XlNmhNbcRVOzyLoHf
	rvFGQJ5V1bH1pq3TmJ62qsP0F6bqgU5T2y3sKQfLtz4hFSBEI7TONvVWWYEckKHl2vi9vHPbYV0hD
	QKRFfrTB7ArKLjf2s62552eIcYufK9FBIZ5BqJ/iTgqsC8M31hCDiHmCvUwM/QhxFbjLYO+lDNdUh
	r3xGJseQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZHn-00000002ozS-1R3G;
	Fri, 18 Dec 2026 14:50:19 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZHl-00000002oyY-2RlQ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:50:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ywiYLO42dfBzjKHfHhhuieZasrA8/lJY9ih7K/s5HnkjAZ/KVxFD0mr9sKGbkgmacY1xjPxBMGpT8UOEpkluoe4WDDxaFLr74VtKsZ8WaQl9E29WudpHkQTVqer6iiMchNmdPUNkPmfKi3eMsXy2tKEGz3P/aQTvAam0WJZtmjFdWxkYj6nxjiEuB7nb4Avuhyj2qfqD2O2L7p45VQUZMxXHz+BSkapjwy6sij5GDSwDgWf0IfblalFTYTcgiKJvC8oZ611sfsk5V4KBzo/T+RIrF/HpAFuwGmz4dvnedunimg1td4oUjJfLOHRz1yOhw62ELKk06xXSQUmmSjX/aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OJySb7XtOlf6h9vfH9kDRAlARIH620d47PPG856/hVI=;
 b=YEP/U8jYgMW+Zn4DDg/CYbr9yYo7XtGEOvczIEXBQS7fnQufz9fMj4fAU7qiwedwIhUC5CByt70Ev0qJsptVTbbezUoxn/ihNw+dq+QUjN1P9k/IvYzu1zuD67WfmEX79wAw2bBxrLdMaOtHKh4Dr408+sOZ3Z3ePC135y2jr+k4f+SwS2nmb8CCYO6AGBRrwLuV7vuG8sizPMoCmVjD44sma2sEg5jS8twkbTmSLZFxjdwgdRDEQtP3adMjgcbJ+BTcKSwxTLgD9ZZebLdFZIcPIdRHCS08QeqDIuC/J9I+TQl+lIct3dH8FPTbeyG7ZLMMpZFn+cSvCdKIPGERHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OJySb7XtOlf6h9vfH9kDRAlARIH620d47PPG856/hVI=;
 b=WkjZgK36eDh8XLM3019YnE7ICjv14SiPBXkO/shCDBV0YI0oKa4FTnZFp4EhckQ4tFCUyiFtz1MwouvGvlNIbdFkPvePgNvwHyY7zE1epb6i4KNpEyH/DlW2GRDHpekXVdyqyqeJYs9BK8IR1ZjvfuZdjuAFetbHiwjdpz9Hj8E6a1jDFig8CvRLJuINRg3EvhxW0Vkjp2VSBtVnUZ4kJVZX65XcW679UKHlCdyj0zLmrQPHGuBbZPBBDRjL2PEbDoymYdWsGLgDXV4G+UvKjaH6IQjh/ifzD5wbX3RAS92JfwltcOHOOp6NLZ4tC5N3m+wdLciTJlH7Eu2AZt7b7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB019273.eurprd04.prod.outlook.com
 (2603:10a6:290:d3::17) by OSKPR04MB11365.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 18 Dec 2026 14:50:10 +0000
Received: from MI9PR04MB019273.eurprd04.prod.outlook.com
 ([fe80::263c:943a:dcb0:29d8]) by MI9PR04MB019273.eurprd04.prod.outlook.com
 ([fe80::263c:943a:dcb0:29d8%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 14:50:10 +0000
Date: Fri, 18 Dec 2026 16:50:05 +0200
From: Ioana Ciornei <ioana.ciornei@nxp.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Lee Jones <lee@kernel.org>, Minghuan Lian <minghuan.Lian@nxp.com>, 
	Mingkai Hu <mingkai.hu@nxp.com>, Roy Zang <roy.zang@nxp.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Krzysztof =?utf-8?B?V2lsY3p5xIbChHNraQ==?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Jeff Barnes <jeffbarnes@linux.microsoft.com>, 
	Frank Li <Frank.Li@nxp.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	linuxppc-dev@lists.ozlabs.org, linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	imx@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 07/12] PCI: layerscape: Read populated phandle argument
 instead of uninitialised stack slot
Message-ID: <bfmuns2vxe3k4iyv7lpvjz2grw3qhouxt2c5eh3wyakz5udeia@zvf4lji4qvmi>
References: <20261211162734.32596-1-lee@kernel.org>
 <20261211162734.32596-8-lee@kernel.org>
 <axw5eu4o-nfuhqfp@SMW015318>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axw5eu4o-nfuhqfp@SMW015318>
X-ClientProxiedBy: FR2P281CA0106.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9c::18) To MI9PR04MB019273.eurprd04.prod.outlook.com
 (2603:10a6:290:d3::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI9PR04MB019273:EE_|OSKPR04MB11365:EE_
X-MS-PublicTrafficType: Email
client-request-id: b9eae040-0651-4c5d-adfc-5310d4ec7abd
request-id: eb6249bd-21f0-4935-2ef8-08df5d1636e8
X-MS-Office365-Filtering-Correlation-Id: eb6249bd-21f0-4935-2ef8-08df5d1636e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|7416014|1800799024|366016|19092799006|18002099003|22082099003|10067099003|261026121527099003|261009223027099003|261021121427099003|261102123227099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: iuqdqYBGJ48+760pNVidd9AJgT5Tg0dxv7xIdCIv5OaW6BdAWQxMFtdstMTtIU3DhqiDfwOiFXUSI3bgSWaCOGgrAeotcbE6uYf4U6yjRwq66L7hnb+GSncnYC4jKCSbinQVULsNiBSoN8R6G4Tb2V5lYHE0n8ufLFbCKvkdrOwjxzBlMrGCESEzLpX0hAvzLHWuyCEVsnmJKwmgu/b3I6ghTvHnAEesBWOixVu8ucQJa4d/5xkRJ5rO7eXJ2UF7gj6rfBcsg4yExrMCZ7gGT9gzFUpSN28joxVKeqFLDz5/rh/x3FuiJmR1eqc8UpNqm5TFpPv7BP88RpAvPtRnuWBN6xKkjF3lU5UzjTguOrAP9T5SxIxBtquLbmcCipyabINjfJjAsGs8Jg0pbMMTB1Zzo7VLq8JXLDdg+z1/FbgjXyQv1Sq2kJkXM53owzIYNYF8vbw7hpsVEw6Y93Hl9YNSiWzrj4DA0nV5OJXoLcoeb8ObWLKQdsVDQh04NDIDadAybgidaH8l9TJ0k9RaQVisUamd51Vz1azobDY97q74B/5Lxm8TRIRYMxOWd/2/O4O+J78JrPQX80i/KXRB3kQ13GBhuvUON4sXMLo3X4sfrd4oD0/eoND9j51dLX6w1y4uCGK00zsyRXE3ExokBThtwYTdtheQyehK/q04F5U=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(1800799024)(366016)(19092799006)(18002099003)(22082099003)(10067099003)(261026121527099003)(261009223027099003)(261021121427099003)(261102123227099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rRt2MiiiXGamyMW33zp7vD50YRtlnfsJKT1BbhubZCtqzFHGi+LdzDLTGW74?=
 =?us-ascii?Q?kXIBJ+o+/DBJLDMool0OVcl0HR0hLrMLOelKoFYf+2UIt2114l1rh37qyXTv?=
 =?us-ascii?Q?tH9pAioibBsLYBx/N40TJLnnbZsoPFyJgyCMJAWd5ldnhpOksgcPVTRM7OK2?=
 =?us-ascii?Q?KGhULszqhMPCnhCu4EFqW3/g1fKBKWTRZMtqqP5Ml0JI3gJWcnEc9MjfIKrr?=
 =?us-ascii?Q?AKjUENXqjx5p+sNqTo2dhYdoTJfXZKQmWWvprwtky72B9JO3DAJOgMJwhF5u?=
 =?us-ascii?Q?IFO3MzB2kYfkJjObKMSzejpE6Gyr8s8AwKqd54WtMEm5l/W2Wt+a7ACEFkYr?=
 =?us-ascii?Q?Z3FNaMxa8zpxNUtidhqsNoh709kd4XDqlEnH9cNSmrY80qLZkKOpwyqvkhCc?=
 =?us-ascii?Q?3FF02HxovRc107l94eEx+fzOEXtOwCRbckrd1VfKL3yUt16POnQUpkDbQaXb?=
 =?us-ascii?Q?5qp8pj06xuYzIw4DxP7IHbcz2vNg96JlNKy1Ux3unqATt7hhH7g2CBZKbuza?=
 =?us-ascii?Q?fd6vItU5Lsah0U5Z5Z/9uZHoOCEv8FE8GpnqFYm/2cHMvmhlI8AVRWXuieRW?=
 =?us-ascii?Q?QThis+98xZCdxugGJp4Sk2dE9Zs0Y/RQE2GL6PtyuEdMA7LySSe5fwgpX6KJ?=
 =?us-ascii?Q?ZLLXGmHdnajJRpru1OLj2WiLlVc4VTeug6urrHXFavyHDpgyfocDYmCp//IF?=
 =?us-ascii?Q?UvzDSWcNd+StyAiqMgq1gMfbckFG2DWo/v2WAzhGn2FREShmS1pVuiCmGCzc?=
 =?us-ascii?Q?hkipenFGURx5K13aJZgP3p9hrBRqctTgP98P9akD0LXD/i54DoMaDZuqDdNI?=
 =?us-ascii?Q?75Vtn6gyiH78DbVMOGr+McppWcTdNP1jx57OKkynMD8NtjN6pandHGi37URc?=
 =?us-ascii?Q?DUKMcQN17eDkPtEFU5z0vQIltGpV34Fv5p2rIOMVm2hNkDyGirT/h6PUS4Yr?=
 =?us-ascii?Q?O18cSwS5TOk/2qSmKr71I/IfkXWykDHs63rIGm2rs+GU5s0Sb/6ns4or3Gel?=
 =?us-ascii?Q?/VwmffUjIJNLj5m+R65JhCe0QaBGUHxzyjc5q/eK9bfiZxZ4HzmeUK0dLMdN?=
 =?us-ascii?Q?sdT0/47WcrAOa4ljDbFKlWO+h/4X6z328821rPADawMu+V1zC5o+rQFL3m4R?=
 =?us-ascii?Q?CUTFfoYXvp9EqkL9PEqbvMgMiBKpwBfbu4KrkV3530h1Ox3zpMN5Ny6Ymav/?=
 =?us-ascii?Q?w5W8dXCEV5dMNYhOrqaho1xkc/w6KK2do8dg1CyrK0kLgbOFe5Z/pL3HUvTG?=
 =?us-ascii?Q?1VSnfxdWGU6Jd5ILtr4wEWNQHJNVVW3qYCje/AeYb6UnrtjjrTWoHguILv/z?=
 =?us-ascii?Q?EZJ1ywfLHARmOL6PbfiN2cyITNKT3GZAm6752Elj5HE9W1x0sFmxjA2mcEeD?=
 =?us-ascii?Q?sjkh/ZTdQ0dbhjVhBDvTEqgMJT7w8SbzYinU45sp3wHk5MXvlWtnNPAlS9Ug?=
 =?us-ascii?Q?feaq1AaJSOEm4myvhZd5m0iLNkur13J9bMAKkR4SpuF7VdRBmHAj3QPyrCjQ?=
 =?us-ascii?Q?a/TtgItIS4koZIgktZvtBgO1fKiUyk8wGZl5wONmeK/4OZuN7IAs38J1ZWQq?=
 =?us-ascii?Q?1zDFXlJPDBkh5f8DGu11x6LEqpIr9eK/ENXPc+j17B5Mx520odRf5xGQWwI1?=
 =?us-ascii?Q?vO//R3XnSUuYDhr+bzZEzcEEOb9j5s/2WNo2FMimIIK7xaT3FIxWi8SsS464?=
 =?us-ascii?Q?ZjhEXW4ynPpBw5pGlF+OLkxhwWlIi3TwMJYnVl8pC0JM2HEmmlKcpyOzgUD1?=
 =?us-ascii?Q?aCmpektEtg=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb6249bd-21f0-4935-2ef8-08df5d1636e8
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB019273.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:50:10.2486
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WQJdJt+xXhMbPKnvXvDftcuuk/aiMpmwKVZnRFG2cBx1tON2261GYaEgTdhOfS5f3PDMFlvf7OMJIkvkeEopYA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSKPR04MB11365
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_065017_643700_DB1E6722 
X-CRM114-Status: GOOD (  15.34  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:57:14AM -0600, Frank Li wrote:
> On Fri, Dec 11, 2026 at 04:26:16PM +0000, Lee Jones wrote:
> > ls_pcie_probe() passes arg_count == 1 to
> > syscon_regmap_lookup_by_phandle_args(), which populates only index[0],
> > and then assigns pcie->index from the uninitialised stack element
> > index[1].
> >
> > Replace u32 index[2] with a single u32 index and assign pcie->index
> > from it.
> 
> Add Ioana, who do
> 
> commit 4c8c0ffd41d16cf08ccb0d3626beb54adfe5450a
> Author: Ioana Ciornei <ioana.ciornei@nxp.com>
> Date:   Thu Mar 27 17:19:49 2025 +0200
> 
>     PCI: layerscape: Fix arg_count to syscon_regmap_lookup_by_phandle_args()
> 
> 
> Ioana:
> 	Do we lock use random value can work?
> 

Frank, the patch that you are referring to only partially fixed the
issue, it seems. The problem as I was seeing it was that on LS1043A the
driver didn't even probe successfully. Unfortunately, I didn't see the
index issue that this patch is fixing since I didn't run any suspend
scenarios (the only place it's being used).

And I don't think that there is a way in which a random stack value
could work.

Ioana

