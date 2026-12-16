Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E7C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pGHBZ6Vd;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rstI3msG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QOKDKIj40oZANkn8HyNTSZyWVypGq65NOuzl/r93fzQ=; b=pGHBZ6VdwiGQRCWVRJ991/saTA
	TXUWo6DGY7lHHdp8VpXqcQTNXdPVNrzvs9PcPCg2GJlWqW1mLIPbY31MHpyWs87DURFkXRfxTn9S3
	P2l+7KY/xXU2a4uz3JXPG4TDBj7Qq4pyKd0KZZ+GUcnBgBp1n8YOD44oldPvJ1EntODRs6ZtI3Gsn
	96J9hoTRsnHCzQjYnFBPUSk1WT/16r8S5YqKHpaJxFII2keIX/vHVjRVaIRB+lbDR1e7T2DC5Yrl/
	wexudH3mOROm+K//d1Xo+Rs4AvWYpcbtwS9H8nNYco0lhPJd7Yja1MzVGwsaDcJ32HOvNoIy6pWeV
	jzkH7Jxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlLv-0000000D9Qn-3YE9;
	Wed, 16 Dec 2026 09:31:16 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlLt-0000000D9QA-0idl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:31:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ArEBI30Yq+yQppnM4XDy+6UB0AYVw8W7HVWEHC3YrwqtbhoPrm3IJcY1CkEa2fYq52DMIPpvULD1RG2KQXCX3qvwoFwoiL22fFyT2u+NCWCBUzLu0ZPkNeRiT/JKX0zwG7idRbwxDhMVlwDrnljxyqMzJ8kEmrIKsxuGHPz90r9BHB4mzW8I3r+U38EjAn9XYYZLBmBvwXYGCU7w/78O4tjkUNx/mzGUSe+wtcC40dLlDJZ+IEES/0mld9hB7AE4Os8Zzr2Pu//azZSHSCgFa0Pat6p+o80cFuDhVjc+jUX+Vy6J2Muz//Zn53lxSwHVVeixOe/ZcAz++FgdUJN0+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QOKDKIj40oZANkn8HyNTSZyWVypGq65NOuzl/r93fzQ=;
 b=DNOPEdFBO/sr1WcwZ8aS0JLsQzSu/El501HsUF0kyLONlktXOjM54yWs1iHK+WKooVCvjBwOTB4JQN9lsm7jiC+DDXPQRDLnG/66NRVw2amQFQE/RC+/t8ykdE4Kr5rYFMTAoMzpNsD0hrWO9FqJ/eLOK418enyOLSuJ0UBIPljIk7rdWOQj8uB7L4d282d+wW00iLvlkmVbdfya+qsWkkdMflkOSv7rZpN4nWX0Zpque8mj8Tsmi5XJKgBkrNvDpecDUk55tIpQ4kBDS29nzhlaHkJOyAKb5RAy6lVmcTXqjRe2RMbqnjp+vWuoQM9ANrDkuY/AolAXKcvEK4Ja7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QOKDKIj40oZANkn8HyNTSZyWVypGq65NOuzl/r93fzQ=;
 b=rstI3msGoNEpo2HgDEwyVpCnXXN5yF0oTDP7OF4F0aW9PHLlNKKOBGbzXLHy/w/0drEW3IRNkWXx8RWiSskLa7v6bUyCV4J2Zj2+fIQO9L4btL87sn8Teh0tMousSaEqpAcqtPRHfB0y5cFgWltyjMKXFBmobFJlQfVhw6hq2kQ7U6xD40F0zwfufKeauowxjfyHOKebWEyGSxMlBmGhPteAyrTb8s7o5yF0UdZavSWbqWs5H2iEM61x39WKdmNNqrKU+r5sXG6TbryrwZv4Y/pow8HkA04dQLZS/OzRgfPTipDgGeHBbX/2yAQkDUaXHiGhIgFEI7zuKKpeACbTlw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by PA1PR04MB10627.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 09:31:08 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 09:31:07 +0000
Date: Wed, 16 Dec 2026 17:27:50 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org, 
	Frank.Li@nxp.com, s.hauer@pengutronix.de, kernel@pengutronix.de, 
	festevam@gmail.com, linux-usb@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, jun.li@nxp.com
Subject: Re: [PATCH v2 1/2] usb: dwc3: wait for the port to leave RxDetect
 before xHCI reset
Message-ID: <qbplb6i244gbo5qgzgyrcsn5tj7wlhpemzorgiv5b4u3vxnmhm@e47jvnpsuj4l>
References: <20261215111009.3748103-1-xu.yang_2@oss.nxp.com>
 <20261215111009.3748103-2-xu.yang_2@oss.nxp.com>
 <ayFXFS91caAzI0kk@SMW015318>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayFXFS91caAzI0kk@SMW015318>
X-ClientProxiedBy: AS4P189CA0037.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dd::8) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|PA1PR04MB10627:EE_
X-MS-PublicTrafficType: Email
client-request-id: 01c86a91-5f41-4b91-9a9c-20412de6367c
request-id: cc36972e-3bf7-4cc9-da79-08df5b574ff3
X-MS-Office365-Filtering-Correlation-Id: cc36972e-3bf7-4cc9-da79-08df5b574ff3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|19092799006|366016|376014|1800799024|11063799006|56012099006|4143699003|18002099003|22082099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: zzu75P9cPRZootqsH5EGN8Y4YwzbZOEJekkuCh1VSK+qP8n27miVNNpyyTrN2wBuu1HX18kezTHZKwsveuHT7C86Q4bLVoCkHDFJLv5RnlPYAgf2DZJlrTJWoxECwH/vaW7tLn/cAGWb1m5dEkF9/EKrpA/skZdX7RPUhljeKhgIPkQ1o3VWLeH4OjO1wz0G/gb0khdrXUZ1+1vpicYMKJkaEmDCrySX61S2EJQGOJtuTJbUK61gKDhX+LlwkgKzxltP0NjSgn2HyhFQbbJJKoBLZNTWdU7OFtp01HuxjM9svi7n0+eSBKxgy3j+Pa1xdi1noCP/VjuI51GHlTM/2Kn7oKTJIYSeG+1krKTF9f0DB7CzTX4qLoBMCYpsXo6cJAPkRnFNKH0p5idq1tB6ITqGRWaBcPhCB0ZwP7D99s8L4G8g2c0rdgbJZvW2iyI2ThIdMzelCScAThkYn6YnyiDwnqajspFNM21mSC2oKSWkDB5jQxTf5jPnutPcYWCskuwx4msOXrpMdC4CEhBt4c2/K3KadfjHgIKejy+BSrJhhl9sE3RNcMWuTcoG/OtCsy2PrVfUO6yfHLh7rDpc9gnXyOBqyUywjGWqKYDlyCdxWb1lUsVTBidsn84Kl1hPnfhOxDilLYuw0nBYsaytmBTwI6A56dGldr5td17Fid8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vOche7HnrP0//kSFHXAsyst0a6S1dfyCRuvTTVL7k3wRjGaR4tr1hXGUKdQW?=
 =?us-ascii?Q?oFnkLiWaeLBmKl5pXThOCowwlF8A84nxk08YbDIlfKPC6gB6F4cAhDI+i40D?=
 =?us-ascii?Q?dm/yhY7Dzl5Oc3ZzCO7s4UHqo9AomZjh1N/PsfmkkYw8xAcVy1Z3nL4c+Zu3?=
 =?us-ascii?Q?kiC2fxwCMDPmR4NZAMKQw1hKWOM69YeYjiG3O861mNdw/MJglHscIcBPL6FX?=
 =?us-ascii?Q?K2UC3mm1mnaOTnMVeSATEINvVzLdf8S+xdUfSoTibKGK21Lr5N6isUCuFqGf?=
 =?us-ascii?Q?KlBoKWFR3ZB+7Kkglf8O1NnNwJE1gFys49ItMKxXluLH6vEYJtLqbcm0/LQC?=
 =?us-ascii?Q?e1uBpobPSlYqdvNlMUB4/pGUQpJAYaqHHyjHCTzk8uYoZi/ghzoovBr8VDlc?=
 =?us-ascii?Q?kVQpEhf2OhoLsFFgfKozA38W6bbgzLZOW/SkjG+U/lG9Xoq+3fl3umMeSenr?=
 =?us-ascii?Q?o5KU+eFB2W01l365HOVW8LK+El1GwzsVPlZkIch/+wzmZqVrajBSKbkPdajm?=
 =?us-ascii?Q?SbeMWTbQ4Rt1e/8yo3NdmHcu2b3LHlyJSxL885cCd357qECLLh9WxdBE3paW?=
 =?us-ascii?Q?HsqMo+Zp88FlRiBpl6ofWjOCunjkT3DyTJ9gysxvYgASzja/caeI4peUko1C?=
 =?us-ascii?Q?hGpxeJw7/nVMCCLH01pHsCJMSe1p+65zePM0MxFgwta6cUWOFaLMxtb3cNU3?=
 =?us-ascii?Q?o34V0klxCMkSlhm7Pl4UhwaP2v9zXlQ+xlL/p14eB1W73HcRgBMMcBtDn4GL?=
 =?us-ascii?Q?Y6TObJoVGbn0j3rE47Y5A2q0kP5qN19mTZTcAGbl2ToSrmCB1ZfBwoD2RrF3?=
 =?us-ascii?Q?ct7ocOC5BskwRViNyDUyz80KLrC4gqAdFNFGPXLc+xjSfer4+HP6D8QPCsMA?=
 =?us-ascii?Q?vmoA2/Q2FWd2wxerD1CtXnQ2enbWf1nDXBWBonLXujqgC7R0+gfDYZ9omMrh?=
 =?us-ascii?Q?fsh5Vn5R4CoBkLKNsU8qIzE3z2Q6M2ObMJqDqSADUDuOnPigxxR0PIS4gMdh?=
 =?us-ascii?Q?Vy1B/x30tNMixZonIHGvDgaZ1acxG7OMkAsebgkN/tbz7l+GUkfY7cVmu4Ju?=
 =?us-ascii?Q?qJmM1lFGluUKomqsdL5vt84kvk/c+Tn23Qn2Dgvfh8Jnsc0BQKgzQaT1Xbra?=
 =?us-ascii?Q?SwiYGvprr5qZCOejwzelPbK4q9PnNBpLxkXYe8/ZbuNmzsBFvsD848wO0vWe?=
 =?us-ascii?Q?OzbWXzqt/qoZ45YgyEiQKFXbcmZVFx9mRoEkvmIeAuj192FwUOTaIeK0OU4l?=
 =?us-ascii?Q?EDC0g/kjkP17qB4T1F3rOblFzZJ3TtFL4joqx5zUaJPWoE4HoDpTwdLaTdaL?=
 =?us-ascii?Q?AKOG7UlAn1+dC8xzclRzkTrj4Zv4LhTCIos2kIaQGUZHNw2UX4SyDusKDvaq?=
 =?us-ascii?Q?4RBkXaSX5l3Qs+z3VWLqKCXMvjrd4NCz9MAqzr4n6pO0uNFu/29nvXShargA?=
 =?us-ascii?Q?Os9bnykWy9axUo9CvJXZnFapvSpnix5eRiz5Q2S4/y8HCd6RgiFu2IWt9/Kx?=
 =?us-ascii?Q?Wf/z0p0oZZIjj/zKT2n2NNtEs3DfzLMgoCF3DmoPZ/LMInLMKTW2CutdX7Mt?=
 =?us-ascii?Q?A3EvxVwQXLBMk0nOnY6fjdsC7+HwqJ5E8VO0+USjLt6FvSAzWq38AIELuBHY?=
 =?us-ascii?Q?sGcFrtKjoDzYfe1wAIx4E+43mM+PAxYwDfBhNHHkbB25yEbj9u7Yhr7Gqm9e?=
 =?us-ascii?Q?oJTZKZDliww3TOn3Wjy63l4JfU+h9Tnds7XFmNOwno1YTXz326JpvG2FiDgs?=
 =?us-ascii?Q?wnFE+X6PCFRjdM/cNAotdYK/WcuXq9K49h+XV/tXEWVspAB+yPyN?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc36972e-3bf7-4cc9-da79-08df5b574ff3
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:31:07.4002
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yDsqpTE90h6YXaou3EtMgGQI0Xh7obfcaBGRBeOL70Q7flJ5b34Ao1RL8skBKltEB+irUelwRt7idhOdpL/O5HpzlXA56BOPFpftjkamKurGb0I24/9YcNKKrwQgiJeo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10627
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_013113_215663_DB44E6B0 
X-CRM114-Status: GOOD (  32.66  )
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

On Tue, Dec 15, 2026 at 09:04:53AM -0600, Frank Li wrote:
> On Tue, Dec 15, 2026 at 07:10:08PM +0800, Xu Yang wrote:
> > From: Xu Yang <xu.yang_2@nxp.com>
> >
> > When the host controller loses power during system suspend, the port
> > state is not retained. After power is restored, the port starts in the
> > Disconnected (RxDetect) state instead of its previous Enabled (U3)
> > state.
> >
> > After the controller is switched back to host mode, testing on an i.MX8/9
> > SoC shows that it takes about 2 ms for the port to leave RxDetect and
> > enter Polling. If xHCI is reset while the port is still in RxDetect, the
> > port does not issue a Warm Reset.
> >
> > This prevents the link from recovering because the USB3 device may
> > still be in U3. Once the port enters Polling, it sends LFPS.Polling, but
> > the device does not respond as expected. After three Polling attempts,
> > each taking about 360 ms (tPollingLFPSTimeout), the controller reports
> > the device as disconnected.
> >
> > If xHCI is reset after the port has entered Polling, the port issues a
> > Warm Reset and the link recovers quickly after the device responds.
> >
> > Add a 2 ms delay through the xHCI resume quirk before resetting xHCI.
> > This allows the port to leave RxDetect so that a Warm Reset can be
> > issued, avoiding an unnecessary device disconnect during system
> > resume.
> >
> > Signed-off-by: Xu Yang <xu.yang_2@nxp.com>
> >
> > ---
> > Changes in v2:
> >  - rebase to latest usb-testing branch
> >  - Add it to newly added dwc3_xhci_resume_quirk()
> > ---
> >  drivers/usb/dwc3/host.c | 10 ++++++++++
> >  1 file changed, 10 insertions(+)
> >
> > diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
> > index 8c38b1119198..4e9278364ee6 100644
> > --- a/drivers/usb/dwc3/host.c
> > +++ b/drivers/usb/dwc3/host.c
> > @@ -83,6 +83,16 @@ static int dwc3_xhci_resume_quirk(struct usb_hcd *hcd)
> >  	hcd_to_xhci_priv(hcd)->power_lost = dwc->xhci_power_lost;
> >  	dwc->xhci_power_lost = 0;
> >
> > +	if (!device_may_wakeup(dwc->dev) || dwc->needs_full_reinit) {
> > +		/*
> > +		 * The port needs some time to leave RxDetect after host mode
> > +		 * is restored. Delay the xHCI reset until the port can enter
> > +		 * Polling, allowing a Warm Reset to recover the USB3 link.
> > +		 * The following value is tested with i.MX8/9 Soc.
> > +		 */
> > +		usleep_range(2000, 2500);
> 
> fsleep(), any register read to check RxDetect?

Thanks for your suggestion. Will use fsleep().

Check RxDetect will complicate the logic, because there may or not a device
being attached to the port and may be more than 1 port on the roothub.
For me, it's a improvement and not required to capture the exact moment when
the link leaves RxDetect.

Thanks,
Xu Yang

> 
> Frank
> 
> > +	}
> > +
> >  	return 0;
> >  }
> >
> > --
> > 2.34.1
> >
> >

