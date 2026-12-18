Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5B9606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 05:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2ydgImk4;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ltiQ5PKn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KNJ0IxnybmDiausfcSUUzQkrerooDEwEDNfPPK9fTGM=; b=2ydgImk4qnf3H5OM4Lng5G6FNz
	FqwmDHj+tB7WlUC9FMDUudNipnGTcwMOg3z0RfBpAnnF2tm1J9emLNWWNTuCLUPKR7M8FMVqb2vOu
	l/VPvHKdT170Qk+cGVCJGzUdojkhdyQCGVs7HYjsCTgv0Y+WzHoJMqES4e9RykUVDSIyiNFDzwwt3
	ENTd/ygGAeflnqyPMhItbi3FfZRsUOSyU+/idB9rss2XZlgn5wkXeLEiD9Ql4W47+4XlZ2tBiVzBS
	jttyEX/JMl5CDMbkSoXSbqtg5vM+h9IqKzMvGiRpKWJCLo6LjzlC4i9ObuMDnA1RcWcUlVPYitp/w
	tvoZwCFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQXa-00000001EPd-3GPS;
	Fri, 18 Dec 2026 05:30:02 +0000
Received: from mail-westeuropeazon11011012.outbound.protection.outlook.com ([52.101.70.12] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQXX-00000001EOc-1JZ7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 05:30:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=owE/A6vCAogbMJLbtNeDIYtzaR7kau9txk+5CYHbZFcLJog8TRfkkIuk/FlULiG9Ox4lwp+mnx2uVxjoqTcU9NybRFpN3tkr3qDZW/1ga3+AYcblx532ltoeUUS7IygVJYjwiuqVTjqr/2Qjd2glRdVJCi1UVeRyPXJyW0VpxHtlwZGsgL+N2INQWiF3qve4QfMf4dtVV8gcaNRq+r/w5UIPC4sGL1BjS1JPWaM7+H5dN86xAZdMDW9RbNs8bTq40ZDTYhK5yB/lhdTK+wcge2HGEfaJbMdfIssFl+bcVQT8h08Q+yRP9QvkevQyf9y0JJpmxPN7wt2z02uuPZHQBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KNJ0IxnybmDiausfcSUUzQkrerooDEwEDNfPPK9fTGM=;
 b=BHV2mMR2CEhh0xd6w66jxb0AYlSnOoXVBZ9AYV6mBNVFC78vW1PkApMYqHvuo+9yjZI5adAh65fLRLH0o0GAyDs4OcKC19WSexHCkrJHsVlSEThjIeY/g/GdGogsBM+Y5nbaR+QDpYUSrI8Kqzu+goc/JRKQyrZaQKq+l8rHgIf6eTSp6I7lR5tuT+5MmDwbNk/GuAyLuq4QC8xXRzKea0LsGyoMliP5Dm/P7sZyS0j6IwqxI3Hu7UEpjNaQ5JG9/h0GbWMa+GX124LWDsY42EHoQTp8+4iDAw/hlwxS29mi++v6EITfZED8/e5glNQuJzagi8CtNVZJ+PNWUOCUEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KNJ0IxnybmDiausfcSUUzQkrerooDEwEDNfPPK9fTGM=;
 b=ltiQ5PKn2XnYof6CFDb5VWxBF8ghohop+q6NbpSQJo7GUKZD46iAzny0wDdbqSLJ9YzkCpGSaXhA1mzaRaGvKmebseMVQEVRsnSHl0eXUvB6Ulssn5XDK/WOXyRmcPZGKBOU1BBDfbKfgbblFwYWlD3TzChfA2fmEe6BLXuz/bJNxIvHIPquUolDDgDiGe67o2NEPuByZCJ/pVNE8PRxUvl7p90GiqcLjyA+GJ85Y2PcMT8lIe/AoiJRYuX3J2ekj/zy3KK60PeOLumA9dQw4IIKeSe/Q1NHrgTieIcFjl/DPHicEtjwFTog1/KWKA64Hs/FfrJVbSxTnzdnUKeVcw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by VI0PR04MB10591.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 05:29:54 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 05:29:53 +0000
Date: Fri, 18 Dec 2026 13:26:34 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Peter Chen <peter.chen@oss.qualcomm.com>
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>, "Frank.Li@nxp.com" <Frank.Li@nxp.com>, 
	"s.hauer@pengutronix.de" <s.hauer@pengutronix.de>, "kernel@pengutronix.de" <kernel@pengutronix.de>, 
	"festevam@gmail.com" <festevam@gmail.com>, "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, 
	"imx@lists.linux.dev" <imx@lists.linux.dev>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"jun.li@nxp.com" <jun.li@nxp.com>, "advaitd@mechasystems.com" <advaitd@mechasystems.com>
Subject: Re: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <hror6dprmssoxjiqwzri377cxxl4t2ghkvqwyzjzd4ee6wxjen@be2xaztlcvgm>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
 <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
 <5ttyqb7m7d4d6k5dlqodyyfyyfc5wf2xxa6obz3656ctjqajgp@kmojzuiojitr>
 <aySWMp653s5Pm9Kh@hu-petche-lv.qualcomm.com>
 <aySaHgoSU8lkr-cz@vbox>
 <ayS4hLRyk2pFNQ-s@hu-petche-lv.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayS4hLRyk2pFNQ-s@hu-petche-lv.qualcomm.com>
X-ClientProxiedBy: FR4P281CA0447.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c6::13) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|VI0PR04MB10591:EE_
X-MS-PublicTrafficType: Email
client-request-id: b2dcc3fa-01b8-4fe3-80bb-4aa13a853a2c
request-id: b14b94b2-24ed-4a5c-295c-08df5cc7f1ba
X-MS-Office365-Filtering-Correlation-Id: b14b94b2-24ed-4a5c-295c-08df5cc7f1ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|19092799006|7416014|22082099003|18002099003|10067099003|261028144727099003|261022075727099003|261102123227099003|261022105027099003|261021123027099003|261026140227099003|261009223027099003|261026121527099003|261021121427099003|6133799003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: WGI9l+zCaumZ5NOaKETA1+tLYp8IEtuG2In5jJ4KSW+kMgloNRR9nLZTTIGbR/NtnTtytRoys5gUqhR2B6lXpYjzIBkWdVve+1K4imfIfbCJpFwfKswDocZ55gwOh2i19E2pnn0CDatMnHltScz2I65f1/gu1frYmudnt1K0F+5htj3o6zpgyWv88jWCFwlP6sO+nOlqTB+uOQRnYpc9Uqa12HQei8EzpxYV2/H9Rn/Z4YzOaPhZnRBboSPKxKlYgkwzF17cbdW3r0SsR7danQgJ1rm0zpqwMFHG51K7HgJEFjzS8dkUsFyrP9KMifPCKcRoc+hoSrscD63dX094Tl7wnUbB9j/CseoM11WSjnTscq68tDBsqIT4upSScvCTaK8UAZ2w0icmj4hGJOosh6SdPxBNwP+6koL1F4GNnKEMO5oqz5YD4SyIiW/Cht4bo2EqN8LyyxiwxkJwH18VoNNKWEYNZlBGdJHtxd6nS3gP0VbczR0EGvBNRvqFCuFPo+UVp61CPq4E4/J5y0rdBUsqj1ygyhGzJKnq7KhDDKVzQivpLKQhUPQ9OJ7wWPAhoUI8CCy2PfQ2KeRwI0h/oiGR7ZEedxDKw/MN+QGqjWIwNBbFzDMChpnsL67gvFVG4bFeANHjcKgrdABGPN+dUYyKwo4hC9EzazG4Go9BZso=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(19092799006)(7416014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261026140227099003)(261009223027099003)(261026121527099003)(261021121427099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1O75wBmM59I9BuBgumH7F7IADfYUgoAPfhGrdZsKmwdYcKtfm2kKMMrmj3/Y?=
 =?us-ascii?Q?gfYnETR9V0+ajcUfGhdpZpEkjNYP9SFDV6otnrn/h0nOd4q5BJwK/c3z5hwJ?=
 =?us-ascii?Q?W6T5Tq8dqxmlTpNdx6wYcA+zRaWHFMeWenBAE62dWv/DFVONl8s24QC5u5Hl?=
 =?us-ascii?Q?VkaPvCQa8KtmwjMHpG8mcmgbwSxU+qxqo3WAelvaL28pqkvVqBcXG+4HTttK?=
 =?us-ascii?Q?nJ0RJlyTZBz3jcReHnr+QZ/jV4xX5WfR1BMmoWeqiu7DTWUWf7TXqvEDM1jl?=
 =?us-ascii?Q?jcTTmbT+LB9kjEP31aai3Yh6TOM2U2xqUCNFtkNVIT7tAWoyzVIqR+Yj9hps?=
 =?us-ascii?Q?1/Bt06UXNl4R6ugSITwBRPHHGxkogBpK91hExsmhvXDmsTVQsciTxQuo3QDB?=
 =?us-ascii?Q?GG+nlCZl1Kk9um/gGauQMn8+PEB2JOj/6ORMIedZvgtxumz+vOaDYcAzorUG?=
 =?us-ascii?Q?16BYCztBdyQoO07i8GPEegYmc7JGOlEWok1moxDUE0NvDZYVZvi1gvqPsDb/?=
 =?us-ascii?Q?1gy+43zMp8o1aYnHqzeTxFremGDGQdxig0mwnCZ+8UiOTulSafOTcWZt/EHj?=
 =?us-ascii?Q?/RIFLetj9K1uK7FhLV02TnJ5YV3kDcrhtxbeDJ914cwoYsGthQpVcUswwjiY?=
 =?us-ascii?Q?W1GGHtoxHGnWAk4NTuo0LHdXUIUcwSXooQo5HZ9o54BrhQBBT7KsvVtf3GDS?=
 =?us-ascii?Q?V/P+5GWU0y9QtzANEwuyDZB86aMpwDO9HPLb7P6UNvVeIib9qDijHWChBdkr?=
 =?us-ascii?Q?Fyf5+h6jZSBCeFUsymKu4m5+IrrBp6WlcIwQ9Q2gocO+Wdx0WtNMkIdvtlMx?=
 =?us-ascii?Q?JSSO0oECXj1MeR/TAYA1sFBoENnbCDtmDlrvqZ3myEblUe4HLqBb2uNt51tn?=
 =?us-ascii?Q?yiMuRQ3sPHVp46mL0sd4EvaCWmMoTXe1hNJF8j5JVL94tCtLzm7p38eMAFm5?=
 =?us-ascii?Q?eozG+juf6fA8q651dI/wq6KAKyOPB0T/YL0wfyKJZGpiK/quW0vMp16wnIdg?=
 =?us-ascii?Q?d9Im4xJogvNt5IZCn9a95t8F2zBukcJhVvlEgQpM72rQPxmrNjFAAREJZs00?=
 =?us-ascii?Q?MnyRCAVEu57FReKaWNaivrdHAZxV8VcgIeqHm8n7CMaPtX2x+mG9mVIQ76v+?=
 =?us-ascii?Q?/IIFOs0WgiuXrgQGB+GlcTiTyrkq/sk2q8L9m/2RkwY6Vy6D+lIqOjrdVFMv?=
 =?us-ascii?Q?CeXUGcp2fRVugLg/C9ZV9ofie/IkmtCkXUr69Vx5+a3b5io0iudthdrxgIAv?=
 =?us-ascii?Q?DAh+Yxsfsvr6puu/cICgNZwbGYeN/mfpV16QivTJs9V0MhYysFHqw1x1uIkC?=
 =?us-ascii?Q?dkkZRCnT4DliZO6DsWgTHdymZo12gi7R2hjUlap/8Yi5+lKwNIHmu6+FA77p?=
 =?us-ascii?Q?fqx9oRxh6kaUNte35H7VbF+7ehbG+ucWMgnts5B6B6pV+mMpVr9XuQlWGsX0?=
 =?us-ascii?Q?1gOokygl60bsEgdg5GFYpQMCZjam99I9aSmcWE32yy8o1ATcyhYRgZDSxqth?=
 =?us-ascii?Q?EfCMJxXQn1aAV7YJokWRUHHwjq24TFCvqJ5KyRvzIbWe52TdXYmY4UsMQR6F?=
 =?us-ascii?Q?xKSy8k4QYQiR+XTY0Gg2kQCxLx4fKtYJIrgtulcAE3sUIs+1NgfP5c0YdAM0?=
 =?us-ascii?Q?zQvLiXvPjUkof2upzqTxZNTCumZqwd+fSEmsEulp612xjSw8Y9HmJMsKwKcf?=
 =?us-ascii?Q?YWOqfn8t41YS2aG89B+/BJs620LVa0TJPALxvZsCpH+ZrfEJWRjvuskAySKq?=
 =?us-ascii?Q?BKoPmgLvVGBpOIMwpCK9SzB+kr2AE2lqf7GGVQ/DPzqLzvcgpXJE?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b14b94b2-24ed-4a5c-295c-08df5cc7f1ba
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 05:29:53.6633
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lMUF1SrDSnZs854ehXi6QwV6+jX2YgarnK+KSUVsa3ThrN8qZJKq+phz1Jrd04w3fOXo1lCctdliPcFqhR83ueWqWRps+LcFFkh9YSHzhEpEobvvyhfsJE/t3/eOqLlz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10591
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_212959_367604_BDB43DA6 
X-CRM114-Status: GOOD (  38.21  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 08:37:24PM -0800, Peter Chen wrote:
> On 26-12-18 02:37:57, Thinh Nguyen wrote:
> > > > 
> > > > After restoring PRTCAPDIR to host mode, I observed that the port remained
> > > > in the Disconnected (RxDetect) state instead of transitioning to Polling
> > > > within 2 ms, even though HCRST and RUN_STOP had been set to 1.
> > > 
> > > It is strange that the xHCI register bits HCRST & RUN_STOP are 1 without
> > > software intervention, especially it is from power loss. I dumped the
> > > related registers at qcom platform for power loss situation:
> > > 
> > > [before fsleep] USBCMD=0x00000004 HCRST=0 RUN_STOP=0 USBSTS=0x00000011 HCH=1 CNR=0
> > 
> > The xhci_resume() sets them. The problem is that it does so while the
> > port is still in RxDetect.
> 
> Yang, after you add 2ms delay, when you see the PLS changes to polling?
> Just after 2ms delay before xhci_resume() or after set RUN_STOP=1 at xhci_resume()?
> I had thought before xhci_resume is called, so was I wrong?

The PLS transitions from RxDetect to Polling during fsleep(). Then xhci_resume() starts
to run.

> 
> > > > If HCRST and RUN_STOP are set to 1 during this period, the USB3 device
> > > > will not exit the suspended state because it expects either a GoToU0 or
> > > > a Warm Reset.
> > > 
> > > I suspect imx8/imx9's controller and phy's power are not really lost,
> > > otherwise the link should be at disconnection state during system suspend.
> > 
> > The device stays powered by vbus and remains in U3 either way. If HCRST
> > lands while the host port is still in RxDetect, no Warm Reset is issued,
> > so the device stays stuck.
> > 
> 
> If both of controller and phy are powered off, who powers rx/tx, how could link
> is at U3?

On i.MX8/9 SoCs, the PHY analog circuitry remains powered during system suspend,
while the controller and PHY digital circuitry are powered down. An isolation
module between the controller and PHY preserves certain signal states before they
are powered down.

> 
> > > > Yes, it will apply to all. The issue is timing-dependent and not always reproducible
> > > > due to the relatively short ~2 ms window. It is easily reproducible on i.MX8MP, but
> > > > on i.MX95, I can only reproduce it by deliberately adjusting the timing.
> > > > 
> > > > Based on my discussion with Synopsys support, it seems that the same behavior applies
> > > > to other DWC3 controllers. However, I'm fine with limiting the change to i.MX SoCs if
> > > > needed.
> > > > 
> > 
> > I don't think the window is platform specific. After a reset, the
> > controller only starts Rx detection once the phy clock is stable. That
> > time depends on the phy, so other platforms may just not hit it.
> > 
> 
> Do we need such delay at initialization?

I think it's not required. 

> 
> > > 
> > > Like above, I still suspect it is i.mx USB specific power state requires
> > > this timing, besides, if there is no device on the port, you may not need
> > > this delay.
> > 
> > We can't know whether a device is attached until Rx detection has run.
> > 
> > I'm fine with keeping this generic. But we should move the delay to
> > dwc3_resume_common() right after PRTCAPDIR is restored to host, since
> > that's where the window starts. Also skip it if there's no usb3 port.
> 
> If the delay is for waiting PHY stable, we may need it after PHY is active,
> after below code at dwc3_resume_common().
> 
> 		/* Restore GUSB2PHYCFG bits that were modified in suspend */
> 		for (i = 0; i < dwc->num_usb2_ports; i++) {
> 			reg = dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i));
> 			if (dwc->dis_u2_susphy_quirk)
> 				reg &= ~DWC3_GUSB2PHYCFG_SUSPHY;
> 
> 			if (dwc->dis_enblslpm_quirk)
> 				reg &= ~DWC3_GUSB2PHYCFG_ENBLSLPM;
> 
> 			dwc3_writel(dwc, DWC3_GUSB2PHYCFG(i), reg);
> 		}
> 
> 		for (i = 0; i < dwc->num_usb2_ports; i++)
> 			phy_pm_runtime_get_sync(dwc->usb2_generic_phy[i]);
> 		for (i = 0; i < dwc->num_usb3_ports; i++)
> 			phy_pm_runtime_get_sync(dwc->usb3_generic_phy[i]);
> 		break;

In power lost case, the dwc3_resume_common() won't go to above code.
And dwc3_core_init_for_resume() has already completed necessary PHY setup before
restore PRTCAPDIR to host.

Thanks,
Xu Yang

