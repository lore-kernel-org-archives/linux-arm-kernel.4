Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F75C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 16:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qh+dSgyY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yIgGOzhUTfM+F/w7cevYCtsfU5SvdMxchQA1lEo3lw4=; b=Qh+dSgyY4QrylEVrr8rxoVfDZL
	53Lyk2Eu0d8w/8WvWKa2CVNZuhphHmvg2pCzGT9cNBLJQaf/2Lmv8BDY1F7270TPna8YuvZ5uk7xA
	YwLI6DitmPYidCDLp3qDNCSbV5NiKY5wIEyTI34lbTG9YW/gGyrir60xSX28IfA48pejZ7bzQFjIQ
	ot8LCCBUYTO47cR2fOpQ4nnct4DGIIovw4PqzunQ2mCYUanDje2iGBq3FH40WkDJjFU33wwqG/1br
	UJa76Vi/IAsUXFT1+J9FGAj4UZnk9fFH2M4lPynIHMfnqhQBXZ8E42YIT9upa4ImMoGQmfZhd1zZz
	00BJnGlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPZ1-00000003IRr-1MAr;
	Sat, 12 Dec 2026 16:03:11 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPYz-00000003IRA-0ugE;
	Sat, 12 Dec 2026 16:03:10 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xcNxt-000000005Mk-2FCT;
	Sat, 12 Dec 2026 16:03:01 +0000
Date: Sat, 12 Dec 2026 16:02:55 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Michael Riesch <michael.riesch@collabora.com>
Cc: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/6] media: rockchip: rkcif: mask MIPI interrupts when
 powered
Message-ID: <ax1wL4ZoFYDl99yg@makrotopia.org>
References: <cover.1793702189.git.daniel@makrotopia.org>
 <24332831989fde000959b3d3037333f511b95ece.1793702189.git.daniel@makrotopia.org>
 <2e3ca852-03c1-4825-87ea-0a3decad8d6c@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2e3ca852-03c1-4825-87ea-0a3decad8d6c@collabora.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_080309_535133_1883E094 
X-CRM114-Status: GOOD (  21.75  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

On Tue, Nov 03, 2026 at 02:04:34PM +0100, Michael Riesch wrote:
> On 11/3/26 11:45, Daniel Golle wrote:
> > The MIPI interrupt enable register comes out of every reset with all
> > 27 sources enabled. Of those only the frame end bits are handled, so
>
> That seems highly unusual. How did you analyze this behavior? Feel free
> to throw any patch over the fence that reproduces/displays it.

I read the register back on the RV1126 at two places where nothing has
written it yet: right after reset_control_deassert() in
rkcif_runtime_suspend(), and right after the clocks are enabled in
rkcif_runtime_resume(). Both read INTEN 0x07ffffff with INTSTAT 0,
the resume one also when the VI power domain had been off before. In
the vendor's naming that is frame start 0-7, frame end 8-15, the
FIFO/bandwidth errors 16-20, the line counter interrupts 21-24 and the
LVDS FIFO overflows 25-26.

On mainline the simplest way to see it is the print below: nothing
touches INTEN between the runtime resume and the first stream start,
so it shows the reset value there.

With the enable register left like that and one stream at 30 fps, the
board took 10827 interrupts in 10 seconds, 10526 of them returning
IRQ_NONE. The ID0 line counter interrupt (bit 21, every 64 lines with
the reset LINE_INT_NUM) alone accounted for 10226 of them. That stays
below what note_interrupt() needs to give up on the line, but when I
first ran into it write FIFO overflow interrupts (bit 16) came on top
under memory load and the kernel disabled the interrupt ("nobody
cared"); frames then only completed from the spurious interrupt poll.

> > the line stays asserted at about a thousand interrupts per second
> > while the block is powered. The kernel then reports the interrupt as
> > unhandled and disables it, after which frame completion only happens
> > from the spurious interrupt poll. The poll can also call the handler
> > while the block is clock gated.
> >
> > Clear the enable register and the status bits after the block has been
> > reset and clocked, and after the reset in runtime suspend. Treat any
> > status bit that the handler has read and cleared as handled.
>
> Can we configure the interrupt in rkcif_mipi_start_streaming instead?
> This feels a bit more natural IMHO.

Yes. In v2 the interface keeps the sources its streams have enabled in
a mask, and rkcif_mipi_start_streaming() and
rkcif_mipi_stop_streaming() write INTEN from it under the register
lock, so the runtime PM callbacks are left alone (which also keeps
clear of Mehdi's patch that drops the reset from
rkcif_runtime_suspend()).

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index 4e172366f258c..e9c30d6f0e55d 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -924,6 +924,8 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	int_mask |= RKCIF_MIPI_INT_FRAME1_END(stream->id);
 
 	int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTEN);
+	dev_info(stream->rkcif->dev, "%s: INTEN 0x%08x before stream start\n",
+		 interface->sd.name, int_temp);
 	int_temp |= int_mask;
 	rkcif_mipi_write(interface, RKCIF_MIPI_INTEN, int_temp);
 

