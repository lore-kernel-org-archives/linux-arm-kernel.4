Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB12606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3dUgMPpG;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sVqW443y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7WbhaQ+zztYx9Sqd6hgmERyi8TE5E+7y/W1qC0+oxIw=; b=3dUgMPpGLqp0uGzdsftpsQWnuE
	0Xe6IAndabtqF6kxXpUl41C2g/IJ/6JkOXW6Av9u+NvGfswDuqRVmPnQuUZPElZjG2jOw5N4YcIhr
	NP/kmqkj+FeUTGNcJwftNAUVZ1HbZLm4anzyuAryzxcBWqT1O8/PKIkmrySqpZE6QBIsmANvslOEn
	JQp9sRV1GAAkScyDJBf8/cXhz1jDbhJla0wE/+Bua1UGiWs07GqHRmvcHYuMBdl83pElFfLlk9W6w
	ptDE5u2u1kgTCX4AB+HzZuAQWGELg7OibdQ/oghJbqvwQM4Ir/YgyxJUkYdiH+ctEMFatA1n3D8PE
	3ox81sfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Yi-0000000GXsM-0xiO;
	Thu, 17 Dec 2026 11:22:04 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Ye-0000000GXrD-3z4X
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:22:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K7i/jcqzE42bCl931v+9h9CpqpzTbX239q2LZTZqbXd9ZFa74yD2aFhslHfyaQ+w/MKOCe7DMJsp4Dfm/lfJMlpfDHZBWuoOov1W2f+7J6BtM9SYLJKOAJyJaf8Cok8CXlD3JsbuSlqgnb+ve4IZFEmtver81mEfdiIOmuqoeX8WZ41V6/9OlW/HKPSY9bKlWdyXPl+66erQgvXny6JxTm00wg/uJVAZbkHOM2ReKx0fCrXT48Y4YapoOda0UFbhEbvQaYHJ03LB/YBo+o0dFNW5fyj+/8XAjRdH1VN6N0lFkkyKZa1kFRTsSrTKmNEHmp1j9Lsjesko2M9t5HhEmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7WbhaQ+zztYx9Sqd6hgmERyi8TE5E+7y/W1qC0+oxIw=;
 b=KLnMopgbGLgvQtCkQ9GV7FsbGfaYPhCnzHWYzkjvhn7/07KNChfEI7YPHb92aEfMeqTz4xKdyvW06xNjf/pT8E1wyRCl6FKjlR4Gq9ETvOsg0QJJ9FS8prvZhYfD4Y1PZ8PMHQ7ZtGQ8C9lS2cbRmZhfGBJsVhxDoesuZL8Ba/+SoRIzJtNAhDWCplgI935YSUlDAcTud5Vhr3o/ONk6V/lMoU9MgtPiYnJ3sRttYK/H4egMZwbCpqsNaIcxzjjl4PvntYiAL2NW9FnAWNENGXNt5c4Q0A0QJKuaXRNPZQ9+IEKPBm98vNf6tPq1okc0Q6XoWp6G/08evHBuPtY7Vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7WbhaQ+zztYx9Sqd6hgmERyi8TE5E+7y/W1qC0+oxIw=;
 b=sVqW443y6Vc7fmgkaUFeD4I9l5ppoCgH71lB1Vcszot6x3ZUj1i1NbBlEqenod58kZDS+ZxQLd5pXUG2B9bsuEcLC6aKMiKMbk2tyvUSTOM1l2g1RdXMKqM8eQtvdrfGa0AcAUQxFnjX8uXkdpwDnGscnhjOBFrW7aIPpiKTj5ZUQ65lZyMatCPth5XWhQ//ob0DP/fCglB6bKPV2sBGcYnLU32npitcvSgt8/SmCT+iX4TSvijzVL28R2SsPmOEZk2WIjSZKWvHd4bnQTAoxZDzvk2G6/Z9GWvFazI5K6pf9e2NkpzFNjhWyQdbaXBCX7rVQ/RZ85HavTw79NAGUQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by PR3PR04MB7356.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 11:21:52 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 11:21:52 +0000
Date: Thu, 17 Dec 2026 19:18:33 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Peter Chen <peter.chen@oss.qualcomm.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org, 
	Frank.Li@nxp.com, s.hauer@pengutronix.de, kernel@pengutronix.de, 
	festevam@gmail.com, linux-usb@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, jun.li@nxp.com, 
	advaitd@mechasystems.com
Subject: Re: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <5ttyqb7m7d4d6k5dlqodyyfyyfc5wf2xxa6obz3656ctjqajgp@kmojzuiojitr>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
 <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
X-ClientProxiedBy: AM6P192CA0052.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:209:8d::40) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|PR3PR04MB7356:EE_
X-MS-PublicTrafficType: Email
client-request-id: 82a5dc77-a89a-4d39-b6b4-f07521267c85
request-id: 295717e0-46d1-4690-5dd7-08df5c2ff315
X-MS-Office365-Filtering-Correlation-Id: 295717e0-46d1-4690-5dd7-08df5c2ff315
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|19092799006|376014|1800799024|23010399003|366016|11063799006|56012099006|4143699003|6133799003|22082099003|18002099003|261022105027099003|261102123227099003|261021123027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|10067099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: wTLheZehwMsnogp2MmovU52MUWwenxaFIfvKp24NqlI4Rs4IiuFxtUA5uvnURSa3fMWD6rpNxvUB/7s7OAJ3013m8MHwD5rgKrVsVMf3ABQvdOE8yGKweS+jT6yzFMs5RwXnoq7d5vi+5M1bNVXR6AuHE8n6UnqKNi2sf3ytYgHr/ITfzFHfmhGEk33l0DH01UxQL1bUq4RgsiZ70mdw1d1o3U5U73hlTsFQXTKW0QB8naIjk6BHuz1l1ITMKaHUJfRJCSA/tb78cBncd/QwcOnviZYreTC/sJEyaCfc8gbmM/+Kj3UCuo6MV+VAWTtpM7OuYWFnrdgbJZjK23FBHt2qXCh9lQaDw70NzPAUH3z+dtKe2n+ai7qXBrR3YI7b8sqWlKvykvtCVlFsXtY5mckaRI8aXtlX2kUSFdpMdaTo0wfhZzedk/d2NU+fREFT4+rR4txvpJ1GUrBu26KVTMZ3uxIO01Bs/939/7ud5XIm/W21RaIwEFtXgvDQWS+471esHrX9AnMVqqtlKAgcuIKtXXuzikGF9g4Kk8j2CO3JyV/kXFRdcqpTw/8njrca/u1e4lOrhspX/YcLrmLBrM1MDKE8LChttwVKoNpkWntYh5ckGpmjUjdR0agiCSospXq9PsdLVd8wD4EYb8MlunUhDbMsKHEzZAr95XtdUf8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(19092799006)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261021123027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(10067099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?SgbLzsJbwpGTMcFRh3frgRyWlLUGjb5c58+nHqTCd685ZirTchqJztKl+uuB?=
 =?us-ascii?Q?e/V6h6FW6vxVaCXPSV3rJmOtK8mFicO55lzqm0A2C65gIrFy3QIwTYFEWfkW?=
 =?us-ascii?Q?ktpRs1uwUYOI4A1CltmOdpBSeMdTfqI99xKsD4wC7MlbKL3kGiFB9kLYpEes?=
 =?us-ascii?Q?JagLGbmOLZYgXbjC60vfgbTj9GH/CS/tGcjD3YvJxkmaAjGQ2qFHTN+r3s1Q?=
 =?us-ascii?Q?9uiPE8F2IWMVPN4iMZazz0EccJfye0DT36zlJoy18MvAW1LH/B+wdCWCmsYd?=
 =?us-ascii?Q?D6dybYobha+eXCGS8uHlxZkvMPoYDXROkT5CdjI+B7qj0S4pJPdxSRo/dbeO?=
 =?us-ascii?Q?vuI5E+GAvdHWRkyD6YYX7l7ovN9VeCDdW+XVbt6TRhCA5WaUHDW4aSk6JFv8?=
 =?us-ascii?Q?Ve/68OQrAy1E369rw68ZPY0vbDR1ANtDKqsOxkTtFCxLbeUhRecQyGUkXre+?=
 =?us-ascii?Q?la/pIHjJGMaW+Jsn4V5dwZOLyTrPY1q8LcC5lSBzUBPYgW9dL80yh+Bax608?=
 =?us-ascii?Q?p6QFaEW0NJSo/4H1zHiz7YUFEjzKh95bnWMPD6XPDoLfgZoMW0eJ6s11kMKu?=
 =?us-ascii?Q?cE5uLgRmpyTQEX5x7zyCp3f29EHS62T+18xMebfbiJwYbmbXstaUO88ZWoST?=
 =?us-ascii?Q?Zm+X1Rnga+M2wa590Z9Mz0CX0bYzttd4saApvwiwOt1CaWNKSltCZSucADfR?=
 =?us-ascii?Q?l4qsMcVh17mVFMU3seBR3UJINvzYEPzWnKWx9/Umhfnz76lwS5DLTV/JIrsB?=
 =?us-ascii?Q?VqOMRy138gDCkJrlRA1hX8xJtW3uDWbmpG56DMJ0Bi03rgC5qIEDi6INoucn?=
 =?us-ascii?Q?6S2b9rf50+iRmW+MPC7JWFKNTSxJnAJFXGXecYwH/pAXvhV/eeOlf7XQsL5T?=
 =?us-ascii?Q?fJyZe6pAkv/0VPH/U4lFPD83J9FgGFxvGpNrWux+IXe/xktA4lPJ+zZKf3PV?=
 =?us-ascii?Q?y+tAFnlHWLjLW3mz0yA/mjloQ3sXMtxVouO5GhZcM/K42JgWjEPvYuhKL8i8?=
 =?us-ascii?Q?XOKHuYG2Kmz/aSl21is5Z2HPfQ2LeqcbvGpkR0pNjeKFFX/ZkH+FacmslP+j?=
 =?us-ascii?Q?PtJBarLcv8JxsRXJk4GPdNnQK4JiMRtjKOcoeZeIKUOz5R7Q1ynyYcQN0YnP?=
 =?us-ascii?Q?yFt05wE5uir9lgUiEcpngLepBUIdqDtGuEzDgzqLOaheqpEW30+HIl9Hx1Ed?=
 =?us-ascii?Q?+TlaCVRFznuFikOymPCLlOEpmbrPyPKGhDBEeWBtq3GsIZac5JL4yiAcTRhS?=
 =?us-ascii?Q?nJXboAPVT3t2idafKUEYKspAhoMVeq50zYChgzdnRo/NUMP85VKQ3TKwGuH4?=
 =?us-ascii?Q?rhaMe44OIhj8mdUWJHrM+ZiL97+7SKqd2T48UHA9Ktf2p/4s+Xj7t6XsC34+?=
 =?us-ascii?Q?2Hp08niLrnobPdgH3maSiGIC/vgPuo6KmZLjmSdbViAWGM4rWcYIfRc8vlxb?=
 =?us-ascii?Q?GIZnIcQEVYbN/CHf3gAU98cyYj2xG++PfNPgP01VS4da3gw7YA6Qmuu0/2FE?=
 =?us-ascii?Q?pdHU1s/Z2aivKhloznVuqew+O9bdgHNX2Nj/fbdCkbipfvzCJaDYCnZL/gsn?=
 =?us-ascii?Q?pMpu9cq9Xh+ucQQJzaBRbVpttKr9gzOyPO4lBydnN0VuceCXC870quweUlau?=
 =?us-ascii?Q?ZL2Ly79fkb7Jts3p3qXDuOvDy+3X6t/itiIS9uQ+8nOPG6SypdPptR0X3tNc?=
 =?us-ascii?Q?1ZcXIIRdo8wku3+NN62qovIysKYenYCWRhH8LrElukKI8GymJDP3BRb54Im4?=
 =?us-ascii?Q?Bo5/YW9h/Tp7hxZYstNxKaYaNsA+MCN7ganjvIfJvbMfqEWtjV7D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 295717e0-46d1-4690-5dd7-08df5c2ff315
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:21:52.4431
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PhNGGIQQOdCzipe8TQdzohRLmSWrAvFZqmQ3NMZHzt/eGxGEyCzoutwr8vGXfqpxn/JLjYVUDgCOLCRqWUF9xqcedJWSPkXQuHM7yotYcT9CzOOHc+Q0IpqaRrJdYzRC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR04MB7356
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_032200_998177_7612F734 
X-CRM114-Status: GOOD (  37.19  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peter,

On Wed, Dec 16, 2026 at 11:01:16PM -0800, Peter Chen wrote:
> On 26-12-16 17:57:03, Xu Yang wrote:
> > From: Xu Yang <xu.yang_2@nxp.com>
> > 
> > When the host controller loses power during system suspend, the port
> > state is not retained. After power is restored, the port starts in the
> > Disconnected (RxDetect) state instead of its previous Enabled (U3)
> > state.
> > 
> > After the controller is switched back to host mode, testing on an i.MX8/9
> > SoC shows that it takes about 2 ms for the port to leave RxDetect and
> > enter Polling.
> 
> It may depends on controller's status. I think the state machine is at
> Polling after it has run (RUN_STOP = 1) and there is a USB3 device on
> the port.

After restoring PRTCAPDIR to host mode, I observed that the port remained
in the Disconnected (RxDetect) state instead of transitioning to Polling
within 2 ms, even though HCRST and RUN_STOP had been set to 1.

I confirmed with Synopsys support that this approximately 2 ms delay is
caused by negotiation between the USB controller and PHY, potentially
involving power and clock initialization.

If HCRST and RUN_STOP are set to 1 during this period, the USB3 device
will not exit the suspended state because it expects either a GoToU0 or
a Warm Reset. As a result, the host port fails to detect a valid connection,
and wait_for_connected() times out after approximately 2 seconds. Eventually,
the controller reports a logical disconnect and attempts to reset the port
again.

However, I would expect HCRST to initiate a Warm Reset on the device.
According to Section 5.4.1 of the xHCI specification, a Hot or Warm Reset
shall be initiated on USB3 root hub downstream ports when HCRST is set.
However, Section 4.19.1.2.5 (Reset) does not require a reset to be performed
when the port is in the Disconnected state.

Therefore, waiting for the port to transition to the Polling state before
issuing HCRST should ensure that a Warm Reset is properly initiated on the device.

> 
> > If xHCI is reset while the port is still in RxDetect, the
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
> > @@ -80,6 +80,16 @@ static int dwc3_xhci_resume_quirk(struct usb_hcd *hcd)
> >  {
> >  	struct dwc3 *dwc = dev_get_drvdata(hcd->self.controller->parent);
> >  
> > +	if (dwc->xhci_power_lost) {
> > +		/*
> > +		 * The port needs some time to leave RxDetect after host mode
> > +		 * is restored. Delay the xHCI reset until the port can enter
> > +		 * Polling, allowing a Warm Reset to recover the USB3 link.
> > +		 * The following value is tested with i.MX8/9 Soc.
> > +		 */
> > +		fsleep(2000);
> > +	}
> 
> It makes all vendor's dwc3 controllers wait 2ms after power loss, and the xhci_resume()
> will do full reset later, the reason for waiting port status to leave from
> RxDetect may not convince me. Thinh, what's your opinion?

Yes, it will apply to all. The issue is timing-dependent and not always reproducible
due to the relatively short ~2 ms window. It is easily reproducible on i.MX8MP, but
on i.MX95, I can only reproduce it by deliberately adjusting the timing.

Based on my discussion with Synopsys support, it seems that the same behavior applies
to other DWC3 controllers. However, I'm fine with limiting the change to i.MX SoCs if
needed.

Thanks,
Xu Yang

> 
> -- 
> 
> Thanks,
> Peter Chen

