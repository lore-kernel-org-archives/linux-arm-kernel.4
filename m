Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B30606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 03:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cAo39l3w;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=HIuQ9VPs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/m40OnPdayPndpvQoJcLPjGcIfqc3d7MuKGowFt+iz0=; b=cAo39l3wgaZZeJlMrS2dyXW4m2
	B2q8zFwbh/fYuIEazrHUkPen/xi8kcTrHoDkKifVxzQVPIwdHrMw9M/d1M6tVpoRnHbOxWrez4Geo
	oCy17StQMllwa5xn1S0r4Yp/X4DLOjJWSpIFUWJNkHtMEL4YVTr1itXWMie+rhKBAloyoPDZtEbtO
	abX6jpAbGoWS/RoWFrHlAa+7i0KGD/SbU6T5GoIAx5Z3g8ZUQ+7YJutGxBDAYWLAeb6Qi/dRm3ulq
	wBP1tY5MlCT1Fcq7qd8c5q1vFtuoJ4+TwCZO9VN2gn0TNLUtirO9zRLEi/tatEcC3ecAzUaaVp0SS
	mfl1TH5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2jh-00000003BC2-3reg;
	Sun, 06 Dec 2026 03:16:25 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2je-00000003BBZ-0DHv
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 03:16:24 +0000
Received: from killaraus.ideasonboard.com (fp7965754b.ap.nuro.jp [121.101.117.75])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E492AC43;
	Sun,  6 Dec 2026 04:13:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796526814;
	bh=GWQfUo+uo5tAmWKsH6t/Rqd9VEFB/Q0YK7bbyXth1uA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=HIuQ9VPsPTQoVcC4gtwtxAuwGk8fr3Zom8q5efLD+d/mlFVLmnoqk/S1CnH9rWUsl
	 CIMMp1HGnl+qUzoeJh1wdjeHNkXQWjAan5NEt+AdraGU7Ub66Vf8+ZyC4DCn5OWP5H
	 d28eVhMrYzeTf7xPTinQ3ldNiowNl1oTqeGPCuHo=
Date: Sun, 6 Dec 2026 12:16:08 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Ihor Matushchak <ihor.matushchak@foobox.net>
Cc: mchehab@kernel.org, linux-media@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, Frank.Li@nxp.com,
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com
Subject: Re: [PATCH] media: nxp: imx8-isi: avoid duplicate media device on
 rebind
Message-ID: <20261206031608.GA933703@killaraus.ideasonboard.com>
References: <20261204224502.16170-1-ihor.matushchak@foobox.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204224502.16170-1-ihor.matushchak@foobox.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_191622_544768_12A414B3 
X-CRM114-Status: GOOD (  15.37  )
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 11:45:02PM +0100, Ihor Matushchak wrote:
> The async notifier completes every time when a remote subdev is unbound and
> bound back.

That's not something we support in the media subsystem at the moment.
There are plenty of object lifetime management issues, workarounds in
drivers is not the way to go.

> Skip media device registration if it's already registered to
> avoid creating an additional /dev/media* node on each rebind.
> 
> Signed-off-by: Ihor Matushchak <ihor.matushchak@foobox.net>
> ---
>  drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
> index 2005584a1215..7c22413b1be7 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
> @@ -90,6 +90,9 @@ static int mxc_isi_async_notifier_complete(struct v4l2_async_notifier *notifier)
>  		return ret;
>  	}
>  
> +	if (media_devnode_is_registered(isi->media_dev.devnode))
> +		return 0;
> +
>  	return media_device_register(&isi->media_dev);
>  }
>  

-- 
Regards,

Laurent Pinchart

