Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AE4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bH3qmDPX;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=9YIEYkm4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PWjm1aTaZy+ryK4x2cwRQ7SWrBU7ECUvhbCprTXAEGs=; b=bH3qmDPX3w7x8A
	c+VSBODvWh18mN3M6UsgfBl7Hv6KkYuIwQxqpQFQ68OdLb7lX5NG7ABn5FV0669OYE7kaHlnew4Yj
	Sb7VdOf6pelXk7d87x3+LE5+kPHBkAgHy84T9Kz3CrpqmxlYE9Zix6gPInIeHX6KV39hCdDqL8RYa
	pdG7LEdpEQOtfsn3wKGDx3uaaPDG9uIJ4y2KQRwyaauvM4GC8aJSP9Ujw6VQPvZGDFyjen1Q2jWe5
	mtC2o4rtE7D5IIZe4ZCIXDDMNZyt2fNONO0ZPNjsTrJipljBfs5Ln39VR96lNKFNIVWBDSesLZIe0
	UzNBpPse6d44YlRcEh8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasFL-00000008k1n-22sG;
	Tue, 08 Dec 2026 10:16:34 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasFG-00000008k0K-2Mpq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:16:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=PWjm1aTaZy+ryK4x2cwRQ7SWrBU7ECUvhbCprTXAEGs=; t=1796724986; x=1797934586; 
	b=9YIEYkm4/S/Wa3562NjIqBiUxOYHlnf/oKuNRjSrfJuDAiSbc5sCZmt9gfv2DxW19RoW//bJXur
	hwx9SdLCmk8zz4wrGJdI3iAsZa+yJ/iidDzMH8xUK1VaNvwzv7e6fYVPdlcyxcg2dQVO7Kk1Oiccf
	Tc62FmIZWl1rTBS7FZ3wxbHyv2+mfHU2X25lmj8yatDjLAblRW9afAYWY3GB73nyarnIdHS3WGmxt
	3ARo6LEledvbHD1e0tY2DF0p3dzxPh6Pup8c0kaOFS2mm4BLjn9QbXbvoBXfRuBVg6irP7IAL2ZFl
	seDcd+VCCBpr/n4/4HdtC7mz4nuyNAO/wnUw==;
Date: Tue, 8 Dec 2026 11:15:58 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team
 <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org,
 imx@lists.linux.dev, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux@yoavmoshe.com
Subject: Re: [PATCH v2 2/3] timer-imx-gpt: Allow 32K clock to be used as a
 clock source
Message-ID: <20261208111558.76b93876@kemnade.info>
In-Reply-To: <awhkwx0O9MPwJxdt@SMW015318>
References: <20261126-imx6-idlestop-v2-0-c6987e7a392f@kemnade.info>
	<20261126-imx6-idlestop-v2-2-c6987e7a392f@kemnade.info>
	<awhkwx0O9MPwJxdt@SMW015318>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_021628_772182_D70605D6 
X-CRM114-Status: GOOD (  18.25  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 10:56:35 -0600
Frank Li <Frank.li@oss.nxp.com> wrote:

> On Thu, Nov 26, 2026 at 12:00:55PM +0100, Andreas Kemnade wrote:
> > To avoid depending on PLL infrastructure for timekeeping, prepare for
> > using the 32K clock by configuring the clock source accordingly.
> >
> > Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> > ---
> >  drivers/clocksource/timer-imx-gpt.c | 17 ++++++++++++-----
> >  1 file changed, 12 insertions(+), 5 deletions(-)
> >
> > diff --git a/drivers/clocksource/timer-imx-gpt.c b/drivers/clocksource/timer-imx-gpt.c
> > index 8335bd7f8c6ce..85fd36fe1c760 100644
> > --- a/drivers/clocksource/timer-imx-gpt.c
> > +++ b/drivers/clocksource/timer-imx-gpt.c
> > @@ -50,8 +50,10 @@ enum imx_gpt_type {
> >
> >  /* MX31, MX35, MX25, MX5, MX6 */
> >  #define V2_TCTL_WAITEN		(1 << 3) /* Wait enable mode */
> > +#define V2_TCTL_STOPEN		(1 << 5) /* Stop enable mode */
> >  #define V2_TCTL_CLK_IPG		(1 << 6)
> >  #define V2_TCTL_CLK_PER		(2 << 6)
> > +#define V2_TCTL_CLK_32K		(4 << 6)
> >  #define V2_TCTL_CLK_OSC_DIV8	(5 << 6)
> >  #define V2_TCTL_FRR		(1 << 9)
> >  #define V2_TCTL_24MEN		(1 << 10)
> > @@ -271,6 +273,7 @@ static irqreturn_t mxc_timer_interrupt(int irq, void *dev_id)
> >  static int __init mxc_clockevent_init(struct imx_timer *imxtm)
> >  {
> >  	struct clock_event_device *ced = &imxtm->ced;
> > +	unsigned long rate = clk_get_rate(imxtm->clk_per);
> >
> >  	ced->name = "mxc_timer1";
> >  	ced->features = CLOCK_EVT_FEAT_ONESHOT | CLOCK_EVT_FEAT_DYNIRQ;
> > @@ -281,8 +284,7 @@ static int __init mxc_clockevent_init(struct imx_timer *imxtm)
> >  	ced->rating = 200;
> >  	ced->cpumask = cpumask_of(0);
> >  	ced->irq = imxtm->irq;
> > -	clockevents_config_and_register(ced, clk_get_rate(imxtm->clk_per),
> > -					0xff, 0xfffffffe);
> > +	clockevents_config_and_register(ced, rate, rate == 32768 ? 3 : 0xff, 0xfffffffe);  
> 
> Check 32768 is not good enough, in case board use 32000 osc. Add optional
> clock osc? Or check clk_per is NULL?  OSC clk should always existing.
> 
set GPT_CR to 0x768. led triggered by timer stops blinking upon
entering that new deep idle. I will first send a verison using both 32000
and 1<<15. Probably this DIV8 thing here also needs some brush.

Regards,
Andreas

