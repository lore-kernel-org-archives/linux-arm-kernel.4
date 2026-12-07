Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C731606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 15:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QlheWr5c;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wHEkhy7/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=btYsBZ5Qk3bcc/9Sa+SCAc3eSgOsNGJxzqXtYvbEKfM=; b=QlheWr5cQNMIaPx1AK0i4WWdOU
	pj3TfUOcUze+sPr8cbjHxS2tH6rQYyeLzPkjFMOLWQJxeIaYTi9fX5BNG7xZ4NCC354yp5v5VqUiR
	dJoaGw/dtzxS9ER8CLYCDDvCmnWC/0hshOC8OeAyygwtYfD2Hcf6TlTID/H0BfRJDQG1NdqSPd7z9
	ZGpfWgLrGm6nz28K3Jj4Gpoi7gTScsoAmQrbHf3jUFoKDLD66ihlkszGnATiDHsPENYtt1enPjYCx
	f7d48y1PR/ddIbmc+JaNa43ms8kJ0j0vqWCWQ43Ron3AI0lOJOw8k/hyyTfJRG7KvrAb0Oyae+he2
	J/CCjtBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab64-00000006K2Y-3fQa;
	Mon, 07 Dec 2026 15:57:48 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab62-00000006K1l-3c2h
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 15:57:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yfm00Anu80dPg6nZSyeTUP3q9LbGZ0MXQIgrVukbj6XMGEcbvaehAhhLA3/wAvGjjO55slHcvs/j+Xsgfh+YEzhIb9Y8l4SwpeUuEij9bOKwy9DzXHSzE2wUNmKJNmrgiTRZuIdve1ZFQJdbG55cwwE8v36rhEcvsibhn/HNp+1tLgHtIX9YLNHGEwtXXf8Jts90uhwPyBQ2YbEcOaO8nafXf4Jx7D1im3tKEZOPVu4nwfC0AX9Qgz0KsaZsmvoxjvtuyjsQSy6PsVaxxhY2xOqlScvYIBFvvQrVRdqtzAJrkPkkYqeZXhc+foH4rV0dwXoRz+nsS1EtN4bKbvxM0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=btYsBZ5Qk3bcc/9Sa+SCAc3eSgOsNGJxzqXtYvbEKfM=;
 b=TlD2d4g1oWYFfqpFGQR5iTvYioION7Sw9JrEeHbnpLmvbt6LA8lT3Ln/777t/zRjHdU8WCXdci/aFLzM9a/+t6qicSoiOAM2FZccNtsBVx5vJIRONphopjAp/cneidcdZLKf+nriGBxDe5mYbTuXyRoH0HAu45RDvi3KJzx+PQr/2lKMJ3u4SWgf9UrM3JpD//eppGc2RbwAr1kGuq1fIof8ZYLZZmZVInXZpAft90USwgFyIwIO2i5Z0g+owfnXHHhXAhVQme0VSfLJg6DIYErazGCTNbPcAid7u76qfhvuh0Gw6HXCVvWbskQyLQLGVjB5+lbqIG6Sp4o3Yye2ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=btYsBZ5Qk3bcc/9Sa+SCAc3eSgOsNGJxzqXtYvbEKfM=;
 b=wHEkhy7/1dwpMWoD4Lk52zbuxgxASkTgJwH8j9MM9MX5nOPJAIqtNHDvtbsR54j/PsDJGiDRW0k1M5PBAXOwX7S60WCfTowyCD2vLkr4jaTYV7C/pvPgkcZIql0vqcCLI7MhHx1dF3S3JIMIGgcpMtjkv7nplQK7Rc8qKh2iCbo/I4QuXzgJzfRcly0j0WcgDjzrQMiW8tx4IbQdIDTzmhjWyCT4NQAo3tO3k2IHiWJ+RrAA4qNEf9zSlKvC2yUskN+R0SWxLivutywMcIFAY5c9XaVW65mqVKNh6cktv2OhGEm+tSjVu0eeP9FPpNKztfoVHnato+qfuqnzq24AKg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GVUPR04MB12218.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 15:57:40 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:57:40 +0000
Date: Mon, 7 Dec 2026 09:57:29 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: "Golla, Nagendra" <Nagendra.Golla@amd.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Michael Tretter <m.tretter@pengutronix.de>,
	Harini Katakam <harini.katakam@amd.com>,
	Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Krzysztof Kozlowski <krzk@kernel.org>, dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, git@amd.com
Subject: Re: [PATCH v8 3/3] dmaengine: zynqmp_dma: Add per-channel reset
 support
Message-ID: <axbXaaSj5eQ5Mm9Y@SMW015318>
References: <20261204-v7_reser_series_adma-v8-0-f160586a3b9c@amd.com>
 <20261204-v7_reser_series_adma-v8-3-f160586a3b9c@amd.com>
 <axL3gATGwRqWBBHJ@SMW015318>
 <63ce4624-811e-4dee-a405-68c19f0220e1@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <63ce4624-811e-4dee-a405-68c19f0220e1@amd.com>
X-ClientProxiedBy: PH7PR03CA0005.namprd03.prod.outlook.com
 (2603:10b6:510:339::31) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GVUPR04MB12218:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0512bc29-a338-446f-91b3-7368ded67156
request-id: f2dcf7b1-6168-416c-78a9-08df547ad243
X-MS-Office365-Filtering-Correlation-Id: f2dcf7b1-6168-416c-78a9-08df547ad243
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|7416014|376014|23010399003|366016|1800799024|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: V3ZBRhbR1XpA5ZvbWeIpuVZVqHmTiC2Hotnd8iEDAwwMh3q0vdn6cbRySuD/lCVjd+YBHoAqL6y8KRk677lDxTXwR9QbyZxTEOXw0DJBRcnR3dkNIeXlOnSCxW0foik2Im4fFa3/Aq7U2ee3ZAQ06H307mUbxLaDzRNtd7K7slQJhRNqI1E0Pnbx0mb1t+vKKkLjKuEOJZjunzLYFE/8Via33eIKVr/QIof+OG/weqGAE+/S/lIhAVfPsCwq0oNem5UG0utpp2CMZE826eZzMsS48ED3/drUm+N1GUkHEc+0QAD9pQfEVwshWyv41vFJMq/rzpwEVhUVfgpyEbfvepB2IOFDA77CSTjZKbvoRXOnGiRDSWTUS2TxJKJpXFQeltuNcTfyDATPvqYI5p63tihHMivPRGCWVj3vIBbXLAwu7uNCg7zZDqWOKE3gpyhh6DADrSl3ZZ09WPoARTlDN8ZAm5/wEuZpgBkakjIOcY6+TgTBYqkRTGgwSzEtdpbBYMaKBIXb1z+zh+zvWpsThcQNDFyzNZNYxZswWvHqG4q8vYeSTd/V4FqblsJyzc9OWiDTRMuZlW+5E91yi1AzDmh2+UxEvm5ogzpBSrtc/tMRWUegpOj3TOf/vxi6fUI4io1WvMyeFt/fm3Py4rw8NZgoL5KioV+CiyDJn/dIYu4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WzYZPD3mczsPCKu7hCHRAy/2EFh9M5bvM+55FgXAe2/3HqxjXBXuKTK1jGzf?=
 =?us-ascii?Q?Pg9e8xs5yE6+Whxc7PY/++jejAv23vcNsYbwtKd7+aC3WSSbTuRserymkJvS?=
 =?us-ascii?Q?/2ZF6v2c+ee1LUEWX4Ia9HMhsipfL6e1bc692qZ+cBAyDb1BbBao3wCZrber?=
 =?us-ascii?Q?Tk/Ss1bxIlOK7gsYvVTPSGoENxz4YYdGv1aXho3GQ5i5fbS+t+QZkd5l4YOm?=
 =?us-ascii?Q?S4Z1UqSc7Kg1j5nbunO78FHyeIc1p1ZttmLSmWBtI1Y+nK+E4TwdOoxQxokC?=
 =?us-ascii?Q?wQdmlwTNyZlsktlmSAOi9rB2qyuECGPNbCGcMKkJtz6X+D74QBk80RBEedBm?=
 =?us-ascii?Q?T4wj5LbXu9F9/nqXUpx0IGMo4Cs/zYucJ9W3kowFadNGS/pbqLS3/8MQ83tv?=
 =?us-ascii?Q?y+m5ggQ5lskW0rPPYQ2amUMgViRD0G1mTzbdkXSVlhP/PKS5VJeJbvw/CEw+?=
 =?us-ascii?Q?56uBIRzPipTEwwhEVrfWSt98aEdYEZTSBaUZLmT2+k2XJE9Ni+wiRMh8A/xH?=
 =?us-ascii?Q?Il+Nxy40jvvOJqRsw9LB4hubcOYrWYyyIdHlVKa0W0fAfVryBOcQEh4TaDrW?=
 =?us-ascii?Q?njE23kQyo4ObJWgcp48Q74QtqmZQ/3RzjDRxhrWsEWnNUBfJVHl4Ffi0b0G0?=
 =?us-ascii?Q?swfPuo8ku4qzX998E0ivSmFVigoJhMI4yfpajYQZhI0Yfpvwmf3dnhc5VPjk?=
 =?us-ascii?Q?n7bAWbZnxkTb+IlnJwS785cFHiz9scSaRju0yZ0ucFlSKAoKqWAJVE+JdoUI?=
 =?us-ascii?Q?Xuz2ce+aWJcRtQyXrO3/Wk+dqBD4m722z6Y5ScxGS3wDTIXHnM7Qt5NDNfri?=
 =?us-ascii?Q?e0bWPnnQB4ke2CgnZnebevMw362kHd4V2Dkvw+hQ2EKk4QyexZ5CmpLeS8CD?=
 =?us-ascii?Q?togHYKp04kAVvHYW/9zyvSBZgJWT3GaG892sBSynzsxHPPj6PBdT21jJxj1E?=
 =?us-ascii?Q?O0snvtFsT2bQxg1I1SKK2cOHnWqVrQypMAHdmHv/DP3FMf7I9+TtMNEq2pKt?=
 =?us-ascii?Q?t4oeOZSZwLV4LdmBBGKg7CrOq5HKfDuIiaP4otaTlCKd38EJghX2X6gLCmHi?=
 =?us-ascii?Q?dw0FgsgvSRiv9mneaKkQfIro68E0lmL3WCWoLmnqieHn47CQ4Cmu3udKBKeG?=
 =?us-ascii?Q?/sC5eNWRs/ixzhCwj3E40eX/wAW7XQnB/K3BqW6ghsGHimC7ATA5BgGhFM8s?=
 =?us-ascii?Q?3F05bW1YB8/ntzyma1gqiwPuMS72I7Ubd2rcscaXI448YXHoODZgnB2evUaD?=
 =?us-ascii?Q?R6EPD1UWuqQJ6a7yxEjVyN5LkJbNV/9HSMRyu0gPxqE+14I9AaY9/jMgyYO+?=
 =?us-ascii?Q?tC9ML0M8D4p8aN8O3EeFtOCV3fscTPMZucQYCsLqCU5crwbyds9y6e4Nrdh1?=
 =?us-ascii?Q?X9YHvttTjaErrQ2joANdxvbhWDgO3TUv2XxHP+fYrtpoeU2CRWdbWZotaqk3?=
 =?us-ascii?Q?irxwPWi/PSms9XuYdDWEG8uaQOmnOkNBHyRPq1MXkLPcTWRQ/F+EHuojF+LZ?=
 =?us-ascii?Q?SrbloWM/E31XTskKRupZQ4CV3KOADopBHuzmjapYYughyIJCJ0LDdyZ+3EPS?=
 =?us-ascii?Q?r38QNAmIoEFMeeZlWuqjB3z2Ea5LIVHw9x3/VmQH/VGjQjAZPvKpFKRB02t6?=
 =?us-ascii?Q?vr0xJggf14YLaXRcdXYo2gZABqtAhbJNVv+/fsXa4QzNY+h2on/a5s43yQyl?=
 =?us-ascii?Q?a6J5bpxpFvTMb47pNw/cEAyDWZSwuBa4pH1CMyEXztoK1sXRxIzdcW53E9oI?=
 =?us-ascii?Q?t6qz25aPhFcr5JFSMvSJouvOXShu+7SHtZleH/BqGDt/gucn4tT3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2dcf7b1-6168-416c-78a9-08df547ad243
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:57:40.2380
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YsjLUkGwG85/e/Bf5s+NtYtFoVl/jB7jiFpZaOe7ZKvuH6W10aVz8iHFyOvFncj9cWBfH+ZUJ7eDFFEId+/lrpRbxpNj1VDEQhOSH4JcY1jHgPfyUGzIdYGgtute4yEi
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVUPR04MB12218
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_075746_908786_08183C2F 
X-CRM114-Status: GOOD (  32.15  )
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

On Mon, Dec 07, 2026 at 04:56:23PM +0530, Golla, Nagendra wrote:
> Hi Frank,
>
> On 12/4/2026 10:55 PM, Frank Li wrote:
> > On Fri, Dec 04, 2026 at 02:28:20PM +0530, Golla Nagendra wrote:
> > > Versal Gen2 and Versal Net expose a dedicated reset line per ZDMA
> > > channel. Trigger a reset pulse during probe using
> > > device_reset_optional().
> > >
> > > The binding requires resets for Versal Gen2 and Versal Net and forbids
> > > them for the legacy xlnx,zynqmp-dma-1.0 compatible. Since the same probe
> > > path serves all three, use device_reset_optional() to reset the channel
> > > when a reset is described while allowing legacy devices to continue
> > > probing.
> > >
> > > Remove the generic dev_err_probe() from the zynqmp_dma_probe()
> > > channel-probe failure path to avoid duplicate error reporting and to
> > > preserve the original deferred-probe reason set at the actual failure
> > > site in zynqmp_dma_chan_probe().
>
> Thanks for the review
> >
> > Use new patch to fix this problem, which is not related with reset.
>
> Sure, I will split this logging fix from the reset patch and send it as
> a separate patch.
>
> This is a pre-existing issue in this tree. The failure path in
> zynqmp_dma_probe() has had a generic dev_err_probe() call for channel
> probe errors, while devm_request_irq() failure is already reported
> internally through devm_request_result() -> dev_err_probe(). Because of
> that existing combination, deferred-probe reason text can be overwritten.
>
> I will update the v9 series in this order:
>   1. dt-binding patches
>   2. pre-existing issue fix
>   3. reset-support patch
>
> could you please let me know if you have any concern with this approach.

Do it, make sure one patch only fix one (type) problem.

Frank

>
> Thanks,
> Nagendra
>
> >
> > >
> > > Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
> > > ---
> > >   drivers/dma/xilinx/zynqmp_dma.c | 10 +++++++---
> > >   1 file changed, 7 insertions(+), 3 deletions(-)
> > >
> > > diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
> > > index 3b7dfa53f972..044e853f7724 100644
> > > --- a/drivers/dma/xilinx/zynqmp_dma.c
> > > +++ b/drivers/dma/xilinx/zynqmp_dma.c
> > > @@ -19,6 +19,7 @@
> > >   #include <linux/clk.h>
> > >   #include <linux/io-64-nonatomic-lo-hi.h>
> > >   #include <linux/pm_runtime.h>
> > > +#include <linux/reset.h>
> > >
> > >   #include "../dmaengine.h"
> > >
> > > @@ -930,6 +931,11 @@ static int zynqmp_dma_chan_probe(struct zynqmp_dma_device *zdev,
> > >   	if (IS_ERR(chan->regs))
> > >   		return PTR_ERR(chan->regs);
> > >
> > > +	err = device_reset_optional(&pdev->dev);
> > > +	if (err)
> > > +		return dev_err_probe(&pdev->dev, err,
> > > +					     "failed to reset channel\n");
> >
> >
> > 				     align to previous line &
> >
> > Frank
> >
> >
> > > +
> > >   	chan->bus_width = ZYNQMP_DMA_BUS_WIDTH_64;
> > >   	chan->dst_burst_len = ZYNQMP_DMA_MAX_DST_BURST_LEN;
> > >   	chan->src_burst_len = ZYNQMP_DMA_MAX_SRC_BURST_LEN;
> > > @@ -1140,10 +1146,8 @@ static int zynqmp_dma_probe(struct platform_device *pdev)
> > >   	}
> > >
> > >   	ret = zynqmp_dma_chan_probe(zdev, pdev);
> > > -	if (ret) {
> > > -		dev_err_probe(&pdev->dev, ret, "Probing channel failed\n");
> > > +	if (ret)
> > >   		goto free_chan_resources;
> > > -	}
> > >
> > >   	p->dst_addr_widths = BIT(zdev->chan->bus_width / 8);
> > >   	p->src_addr_widths = BIT(zdev->chan->bus_width / 8);
> > >
> > > --
> > > 2.43.7
> > >
>

