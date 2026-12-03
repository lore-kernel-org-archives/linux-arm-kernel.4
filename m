Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAE0606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 10:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t9hXJlL1;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=RGg2JWHW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LsI+FxS5bpJ+KBEwSNhaCkPp5cnA8i3HFxihKyNCA8M=; b=t9hXJlL1uWIRg+A7xerze9PPC0
	bJqtd20G+wQ5KtgVcqvjL78FFfEZOV3uo6pFHe6ndySkfauAJycLkp+uBxGnub3KdunwpEcfEHL+C
	uqQQww0yEwaZEuADp5iWy4Ga+cYtf4rvHUPLFiePikuOGdXtsp14V5LBUXO+vLecs4c3Yshv4iNh1
	Nqzq/pZHuy+DJCZL2pbFEbJUz4LEGFLWUK2pyPHi+ATPW5gWyHeA6TcmYVl5Pql2bMQetls7/R5+a
	WoW3hFLLlffA3W/poImOIIclcSBZI9i9laDEhEcC31rP5Egzx/2W7s8gcrb16mt5YIzHXmdLhWB5s
	fqXdcrjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ459-0000000EARl-1C3P;
	Thu, 03 Dec 2026 10:30:31 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ454-0000000EAQ5-2WHz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 10:30:28 +0000
Received: from killaraus.ideasonboard.com (fp7965754b.ap.nuro.jp [121.101.117.75])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 9BAB4BC;
	Thu,  3 Dec 2026 11:27:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796293660;
	bh=WjUdpM2NZXAkTJiDxWOBSqyoz4VIgRvyLNZ48a2cJ+k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=RGg2JWHWmGWIPFHIHEEwZgc25gvdNrJOoJlG1DIXzU5B0IaTg1tnfGUV0sSdVLBgH
	 v90tlH/FIVEWKPescqu4YGV+w+m0v2hMnnE6ZT2EFpwO9kh3jlhPpsbTdP27T0b0Bn
	 g4ptVuMZK5m37a4u/WeHNpKfDJed0ybjUTmvYuiU=
Date: Thu, 3 Dec 2026 19:30:15 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Martin Kepplinger-Novakovic <martink@posteo.de>,
	Rui Miguel Silva <rmfrfs@gmail.com>,
	Purism Kernel Team <kernel@puri.sm>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, guoniu.zhou@oss.nxp.com,
	Frank Li <Frank.Li@nxp.com>, imx@lists.linux.dev,
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, Alice Yuan <alice.yuan@nxp.com>
Subject: Re: [PATCH] media: imx-mipi-csis: add support for
 MEDIA_BUS_FMT_YUYV8_1X16
Message-ID: <20261203103015.GA325850@killaraus.ideasonboard.com>
References: <20261009-csis_sam-v1-1-81f2b0fb76ef@oss.nxp.com>
 <179443170878.3989516.10436477074407728108.b4-ty@b4>
 <20261111213721.GA449775@killaraus.ideasonboard.com>
 <avTkTKerXE1RoLuO@SMW015318>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <avTkTKerXE1RoLuO@SMW015318>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_023026_785097_B4F7CABB 
X-CRM114-Status: GOOD (  17.77  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank,

On Wed, Nov 11, 2026 at 03:55:24PM -0600, Frank Li wrote:
> On Wed, Nov 11, 2026 at 11:37:21PM +0200, Laurent Pinchart wrote:
> > On Wed, Nov 11, 2026 at 04:15:09PM -0500, Frank.Li@oss.nxp.com wrote:
> > > From: Frank Li <Frank.Li@nxp.com>
> > >
> > > On Fri, 09 Oct 2026 18:58:41 +0800, guoniu.zhou@oss.nxp.com wrote:
> > > > Add MEDIA_BUS_FMT_YUYV8_1X16 to the list of supported bus formats.
> > > >
> > > > The format uses the same CSI-2 YUV422 8-bit data type and 16-bit
> > > > parallel bus width as MEDIA_BUS_FMT_UYVY8_1X16, but with a different
> > > > component ordering. Supporting YUYV allows sensors and bridge devices
> > > > that output YUYV formatted YUV422 data to be used with the i.MX MIPI
> > > > CSIS driver without requiring format conversion.
> > > >
> > > > [...]
> > >
> > > Applied, thanks!
> > >
> > > [1/1] media: imx-mipi-csis: add support for MEDIA_BUS_FMT_YUYV8_1X16
> > >       commit: 3fccdc8f246af658716b8b64393253b28838f355
> >
> > I have applied this to my tree already. Please don't handle
> > imx-mipi-csis yourself.
> 
> It is okay, but
> 
> I have not seen you sent out "applied" email and at patchwork, have not
> marked delegate under your names
> https://patchwork.linuxtv.org/project/linux-media/patch/20261009-csis_sam-v1-1-81f2b0fb76ef@oss.nxp.com/
> 
> If you plan take care it, can you mark it patchwork or send out applied
> email to avoid confuse?

I'll send better notifications going forward. Sorry about that.

-- 
Regards,

Laurent Pinchart

