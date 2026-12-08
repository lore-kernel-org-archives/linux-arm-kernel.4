Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B9E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u2aRU6Xw;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KOsv+Fy6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hmUrjvopInvh0SGwd5ILi1E777J4B1AQ3v6WQmQhxFc=; b=u2aRU6XwBv+4oG7GxCy9IsIM4Z
	Si3S22v8T/xACVgdflj2/BPLTMJ1Z8mnWraVXl/PXouKmwLBO8/BmP0UOLcerPPW4pAW7iefrq323
	gqIcYHHqSO9wRNEUa2wTDGSgwtTF8r4/67v5AAd5/o5qnDGngXXV4BYl/IxfO9gKbhZBNb7LZj2Tr
	xY8qZJ94HmOO4N2dt2UODFBiJg0JSyzwCxKA5OA7WEWX8azqzsUBqYCktredN7ToQBgDffcC9kC+F
	sfiEwIcicvUEkQS8V2GGjoFGeo7NSEqqduEZT3wNvIXw8lNoABCWLQhNQOQTyLWzMun4XjRPCsG75
	OtOzSqiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawmi-00000009LSa-1v94;
	Tue, 08 Dec 2026 15:07:16 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawmg-00000009LRr-15PU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:07:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H3w4gOIJqfKptenzeUlW/pKKOyDt8+aQSmo9W1RFT+pJs4vzQZBy/Zmw1Ee28sllyiUjNsWdeJRqx6mw8gCy8tqJsStNNtSmQNfckc2EMa1semy4luOkZogPEW2rp9MW5qXzqebp0EXs4RrnlXV9KSI2GBva2duQ2YHWfs2uNElO334ZBuCx/k6xfjriRBqcZsJPtxUfb/NdLHmcoQ4UB3jtPcKT1jm6DhfADUDOJNFtPu2si1LBmP5mwQFoOdaKaWQk+m1kFrgXxGvI0cK3FqWpahgfv229+igWRbJALQPIQVgT+49WKW5NOUP7sBd/mzxNsqd+sG9qEkUlL263Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hmUrjvopInvh0SGwd5ILi1E777J4B1AQ3v6WQmQhxFc=;
 b=YPSqjW+sj1mCHBqhO6YcAHUcX7txi1V765mLCTIKq6+dDCO449nbcdV/ZUUJNBFnNz1hI5qTe1tlCthiawogXNlHVuVJOA6p7w8vmaRExo8N6QoTS6SixZa5q2CIunbs9suNlHNc2DG5m6QRjmA3n38q8agCW09xgjoIfQ5Ezu6sIDaX/bDGXJyWnG0WdxLs99jd8FRAPUZGyvydC8izsM3sj34Pow7oV4yXa2hvKIsVtY3cSDW6GH12i8yHXgmtCc6DEJNeB7zodvECTEdsoda7ugRYfaEpI7UmN1BtiDDYNrM8Yyodv3hKxAFn6yTODmWqRfbqKLq2yLMG6sbgBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hmUrjvopInvh0SGwd5ILi1E777J4B1AQ3v6WQmQhxFc=;
 b=KOsv+Fy6TPJbnF4J8PtMcPBGrKbdxDL/4PDBGwDYq6tOdMriAtmGIWlTDwpn4tDA1iK/EdNelDh8V3QyXWzZkxjgN2zeik4xJSRBqsbnc+en09baB+neWibRsP+6Fm+dJ1Qki7DhQxPBBLa1/ylHPf4lkOjqp2hx/KWf1NoH5J7HDaQM5oapDJB5meeFKKp2p/Brym8qJ3bXj6e+ny5bXDLkOS/m3akQd23kgI7LVJekbVrsjKpo/ZQG9kybKTo55pR7RO6cxBd8EoJ8/8cqiLfH3VUxZ/f/0pxwmsuzGRiEt/riAPS1el3AlnSjnIbGEDeOjygJL2R9FRisBfpCrA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PR3PR04MB7306.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 15:07:09 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:07:06 +0000
Date: Tue, 8 Dec 2026 09:06:54 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux@yoavmoshe.com
Subject: Re: [PATCH v2 2/3] timer-imx-gpt: Allow 32K clock to be used as a
 clock source
Message-ID: <axgdDs6cxojUyuM2@SMW015318>
References: <20261126-imx6-idlestop-v2-0-c6987e7a392f@kemnade.info>
 <20261126-imx6-idlestop-v2-2-c6987e7a392f@kemnade.info>
 <awhkwx0O9MPwJxdt@SMW015318>
 <20261208111558.76b93876@kemnade.info>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208111558.76b93876@kemnade.info>
X-ClientProxiedBy: PH8P221CA0025.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:2d8::21) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PR3PR04MB7306:EE_
X-MS-PublicTrafficType: Email
client-request-id: db2c0b34-ed26-4e86-8b2a-ad41a0c71a69
request-id: 2845f1d7-3e1b-41ea-c2bf-08df553cec26
X-MS-Office365-Filtering-Correlation-Id: 2845f1d7-3e1b-41ea-c2bf-08df553cec26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|19092799006|7416014|23010399003|366016|1800799024|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|56012099006|10067099003|261021123027099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: N/SlYaKyUhhebukHk/G9D0HozGI8egtj+BqZ5GyMYIbhxeqk2zAaS0vLu0ej1kqXlg8D/36OiqISjQKRUJRX/R+++c8BuP65GG17HslGEyALGmTV1F+YDyMVY5DWwy2b0PXPz7ikQsesjhoDzwYkL1McROZrMkwXy3YFrIvZDQAvouB+vZLNc6WrRINHIexZ2kWIMUMGwXXof9ltVGW+mIZwR8aK8ID6I7PYPnrRxf/k5r8i00GjU7Ma5f72ByCNZkAcr2gWAoPLs+W1ALghiCNUS01A2Vo1HJUojM0pmFv0sniZCoQpfim/4l4x2iUj0ygE1EOYUUeJ3ASQsk39NNijOJ5wxmhCe89LqjWyKl0wEUGrXnAENrE+11oxFqRfpiMCNxmXV8HJWAgSVjSrQRQngmOgfxSa5zKs26B/cCTCNvjhvENekSd7mp9hZsuqG/1RhI7fFvAjB5gGWfmZvAgQnRZ3yZH9JLQyEevoQpd+Ge8Rknw4astJxNObWxNkm6LZwJtfA1fnlv4UUBgl/SyFiHhH93u0iatSSUI5WXuVMVh03hndJpg7NOp/2CpIexI7/fmulFWQfI3rt8xgEWkkOnZNL2D1JNiou9sEBvdWmd4WtjatjeHewiroPhv+EsRkq6X77d8IkOLby1MywkztLBf4Es8wEoE/6ptn2io=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Gf1ijevszjgkFrVkHF/TFKsYcpHeELCy8jU+JGnE7a0I3+6FMRRROLUvLdKI?=
 =?us-ascii?Q?eUhOaeQolj/naTxhHqyYWmcu2yaRX823Rt/1Wa6vkGspRoWOoeLsvC50vFFs?=
 =?us-ascii?Q?Fh/6MwaB/C7wIEpAOiXHbpfYTTtj/D14ORIT7nskl5Er0WX5qgF2uzHasOxe?=
 =?us-ascii?Q?STaMr0uxmPX9mUMJeXGKWH6RJg7uQj9+SpsawMIN/BH9UvuQqL+dJ7w6Nslq?=
 =?us-ascii?Q?5JwokyIW77UFtBgyDkpBviXHiUsttibdzV4iyT59pyVygxCs2LjK0FyaEaxZ?=
 =?us-ascii?Q?aqZ4tubLG/t7bYD+0hsTJ4D0Y6KWLqB3WW/pVrQuyO7JUGO0gzhQ4icaWgT1?=
 =?us-ascii?Q?bsS/U0a1livNydd9aW3c5yNmwYCF6kTovOTsVlZ89TilSc/O+NU2vfCpkzRV?=
 =?us-ascii?Q?5RSJHahheBZwh4S3PAQdZdlum9CPOnqJS0TW1SidK6cPyFHbSqPRqebFLQNu?=
 =?us-ascii?Q?kdoG6LuEsRdTIyCH+G1OA3sla2Rvgj4BX9zjetTiqLqMozz5JKaSlimFpuqB?=
 =?us-ascii?Q?Ui7gfI0rYqbzBr4x6lZgQqrKifgNxR/zbHIMzph7J3XVJFCWw+pMLIx89KRr?=
 =?us-ascii?Q?cYhiKL/5/sCrf+k7eyAZ0YT6Tgtlzo/nQN6XBatCe+jLH5hzm0uz+E3tk+Td?=
 =?us-ascii?Q?/cVlXkwHyMTH3DfWUD3j44/hSpdyxta7tB4Gr24omz0xlM1aTpgRlnWi4+zz?=
 =?us-ascii?Q?e6wFXTOtptayPGYpyShI06F01fxfAFT2Wr/ftn04kg+X3jVjliP3cfYnZ3DP?=
 =?us-ascii?Q?NHtzt0bh4qKjcuCq7qTQNMm/zFiDtOeSM1WB7PTVoORAB6LrZF2Yqsv6/pA2?=
 =?us-ascii?Q?9iNu6wC9sH4KL3rCIYZKHrfccMEwwcO1Y8uvykw6ZbUavZhKciW4PULWCRZI?=
 =?us-ascii?Q?Gabjhb0oNwXgo+3KadGBhN+gIcRsCMH9+sfU8IaaWCNLrNKTUfBHaPudqhbG?=
 =?us-ascii?Q?tqFQUy+STjK2QZswINC6hMItZU7uxrOT9Vlh9IVQom4g60sF8Mn0IRjijN72?=
 =?us-ascii?Q?9zrvkruB43P/bmaSwynBnydzv7Tg3F6l3Ez4V0hUktE3APpvAClVFd2x87gS?=
 =?us-ascii?Q?mcN9t6pnMeBJRoeeQDHP5agN6jVCG3GxYmvnWDUhN1HozKVHklfr4A3361x6?=
 =?us-ascii?Q?KFmJWN3XDXXjB00WtNx1tnDEXV01C0thhGMovTZk8fLg80jwqSh99SdYCkZH?=
 =?us-ascii?Q?fWEj5rJ1gEIjoOlNPRTXqYgl77M4f0SnrMrEtvypMPKf8YPXNixzIbIOnJcL?=
 =?us-ascii?Q?FJ1Gkt531SJ9RrddyS871cdhB6giHw66BMmlSBURix6JsJde/GL1257sgUUW?=
 =?us-ascii?Q?zsAYxftKu2rmUtcJXRRz/ymstx4DI8hAM2mk0xM4G94TJGL1cEQOcli2bgQa?=
 =?us-ascii?Q?b72vcj2FKQdh2S/A5bgwviKctdiTX3lmjONE24Fwa+05+LiMrMcj7xzN8OKi?=
 =?us-ascii?Q?cLHmiElVUhJ3Tj8lkp49alvWmf32na9iv5oJKdwu/4/xjxJeMguaFm194gVt?=
 =?us-ascii?Q?j6rynGZztWJ88Q8O1O2ZLW0Jon0kws5N4P3ZCDx68DpR1FAhplPJW/gKAuSd?=
 =?us-ascii?Q?xRPbwQa5VSMjlUcCFD2XgdobGSFj3uWf4EtXmwR3ZbwNwJhQ2fIbNMHXaWmV?=
 =?us-ascii?Q?TPQhqAUU/BessZG0Wti+rxTj6cvycm1XxedL9nBzdH6Ds5068XdQVUHc6QGY?=
 =?us-ascii?Q?g4Ttuog0D8TlHZWpnw414TtqwxjytVfs5g83ZsVW5WaELMGmN8oyuB9o77Nt?=
 =?us-ascii?Q?nyuCWnN3qt7j5uwbOosrNmnowKKCe0vRnCPaSS//BCNodx5mF6cp?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2845f1d7-3e1b-41ea-c2bf-08df553cec26
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:07:06.0494
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NRC1G4b8JOYW+8QJrAHBbRDPJhORzT9CqLqM6hH+EA2kqsw1b1miM/IBsM8o0adK00ESHGEHwj25uazqrrbAnTCuJFAtrj6CGnRSgKkwfAQQvsD+r3sBw+paXb8UtLIA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR04MB7306
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_070714_299070_AAB17D98 
X-CRM114-Status: GOOD (  20.13  )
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

On Tue, Dec 08, 2026 at 11:15:58AM +0100, Andreas Kemnade wrote:
> On Thu, 26 Nov 2026 10:56:35 -0600
> Frank Li <Frank.li@oss.nxp.com> wrote:
>
> > On Thu, Nov 26, 2026 at 12:00:55PM +0100, Andreas Kemnade wrote:
> > > To avoid depending on PLL infrastructure for timekeeping, prepare for
> > > using the 32K clock by configuring the clock source accordingly.
> > >
> > > Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> > > ---
> > >  drivers/clocksource/timer-imx-gpt.c | 17 ++++++++++++-----
> > >  1 file changed, 12 insertions(+), 5 deletions(-)
> > >
> > > diff --git a/drivers/clocksource/timer-imx-gpt.c b/drivers/clocksource/timer-imx-gpt.c
> > > index 8335bd7f8c6ce..85fd36fe1c760 100644
> > > --- a/drivers/clocksource/timer-imx-gpt.c
> > > +++ b/drivers/clocksource/timer-imx-gpt.c
> > > @@ -50,8 +50,10 @@ enum imx_gpt_type {
> > >
> > >  /* MX31, MX35, MX25, MX5, MX6 */
> > >  #define V2_TCTL_WAITEN		(1 << 3) /* Wait enable mode */
> > > +#define V2_TCTL_STOPEN		(1 << 5) /* Stop enable mode */
> > >  #define V2_TCTL_CLK_IPG		(1 << 6)
> > >  #define V2_TCTL_CLK_PER		(2 << 6)
> > > +#define V2_TCTL_CLK_32K		(4 << 6)
> > >  #define V2_TCTL_CLK_OSC_DIV8	(5 << 6)
> > >  #define V2_TCTL_FRR		(1 << 9)
> > >  #define V2_TCTL_24MEN		(1 << 10)
> > > @@ -271,6 +273,7 @@ static irqreturn_t mxc_timer_interrupt(int irq, void *dev_id)
> > >  static int __init mxc_clockevent_init(struct imx_timer *imxtm)
> > >  {
> > >  	struct clock_event_device *ced = &imxtm->ced;
> > > +	unsigned long rate = clk_get_rate(imxtm->clk_per);
> > >
> > >  	ced->name = "mxc_timer1";
> > >  	ced->features = CLOCK_EVT_FEAT_ONESHOT | CLOCK_EVT_FEAT_DYNIRQ;
> > > @@ -281,8 +284,7 @@ static int __init mxc_clockevent_init(struct imx_timer *imxtm)
> > >  	ced->rating = 200;
> > >  	ced->cpumask = cpumask_of(0);
> > >  	ced->irq = imxtm->irq;
> > > -	clockevents_config_and_register(ced, clk_get_rate(imxtm->clk_per),
> > > -					0xff, 0xfffffffe);
> > > +	clockevents_config_and_register(ced, rate, rate == 32768 ? 3 : 0xff, 0xfffffffe);
> >
> > Check 32768 is not good enough, in case board use 32000 osc. Add optional
> > clock osc? Or check clk_per is NULL?  OSC clk should always existing.
> >
> set GPT_CR to 0x768. led triggered by timer stops blinking upon
> entering that new deep idle. I will first send a verison using both 32000
> and 1<<15. Probably this DIV8 thing here also needs some brush.

My means it is not good to check if it is osc by frequency. Need other
explicit method, such as clock-names in dts.

Frank

>
> Regards,
> Andreas

