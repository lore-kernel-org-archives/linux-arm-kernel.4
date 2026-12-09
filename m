Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B562606A6B8
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cW2TjXFI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isw9Vhya
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cTtaThjWsd4Gp9JE/dtk8urRKHsHEzhjqSE6ghXn78Y=; b=cW2TjXFIyrHku965Ue1EEIvYho
	oGOG190qvAcS92wFVCGgPr+obkSW4E5tllx9EJW23ZPegBnlgW49USj0MhjWn9dumHgiQJywy3pdO
	Po2JRglYI7DeSBtatBCm102fG2tjZfMEVW2YU/L0eBQpqi3X0aVk2UixSaVRVGxMhuwwiuUlhYVzf
	INZ24bU1VM3jeA9kd+Lie6yLYub/CrIdAbDu7r8fOVNiv2eOlLS6DAWuxyqeoy/jTB4vwnVNWsnsI
	oNP1qb657Hvz4cfBjqYeB7U6DEugHG53tHUO5nE6+d8WX1egHUGfqUqiO1LD5hnTdBwK+RcJ8hLSc
	hXcGY2qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJWs-0000000CQa5-3npY;
	Wed, 09 Dec 2026 15:24:27 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJWr-0000000CQZK-2ESD
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:24:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EC35B446E9;
	Wed,  9 Dec 2026 15:24:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D7CE1F00A07;
	Wed,  9 Dec 2026 15:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829864;
	bh=cTtaThjWsd4Gp9JE/dtk8urRKHsHEzhjqSE6ghXn78Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=isw9VhyaMEf28x9tijkxojKF0gLHBNCjkPHF6pogGGICDnY+ug3rVLTAYE9HiHADb
	 QyrMOC1lTr7d9yt7lM7ZuETV1v4mhM5HTGK1piyw5F2GptqQrK+9wEP4PNDDMomhyw
	 kBAMhFYyZXRALRDQHGSk69Qz4/sHIM3qOUGM/YgVeEHq8xr7SbisjU+FJBeH+kfxbs
	 kUTpUhZj0siEzoxxKVfnrVyBE+TZXQivQb0GioWD/uKaQ/6JRq3rYC2UpRw2iXg1V2
	 b5N9lm0hss7NGxtju4Ey/hc6vJCvhut4XDqHxVrr/jCbG/T/v0U3HOt7mG4/3tUaEj
	 XxmdsPGT+6BCQ==
Date: Wed, 9 Dec 2026 16:24:21 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com, 
	michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
	Leonhard Hesse <leonhard.hesse@bshg.com>, =?utf-8?B?TcOgeGlt?= Pedraza Padilla <maximpedraza@gmail.com>, 
	David Airlie <airlied@gmail.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Marek Vasut <marex@denx.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Simona Vetter <simona@ffwll.ch>, Stefan Agner <stefan@agner.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 4/6] drm/mxsfb: Implement hw state readout
Message-ID: <axlyHTzqvNwrLoRA@houat>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
 <20261202103901.577431-5-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
	protocol="application/pgp-signature"; boundary="u4txyiyydruauiuk"
Content-Disposition: inline
In-Reply-To: <20261202103901.577431-5-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--u4txyiyydruauiuk
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [RFC PATCH v2 4/6] drm/mxsfb: Implement hw state readout
MIME-Version: 1.0

Hi,

On Wed, Dec 02, 2026 at 11:38:52AM +0100, Dario Binacchi wrote:
> +	/* The clock rate is rounded and may not match the one of the mode */
> +	if (!drm_atomic_helper_sro_find_refresh_from_clk(mxsfb->drm, mxsfb->clk,
> +							 mode->htotal,
> +							 mode->vtotal,
> +							 &pixel_clock))
> +		return -EINVAL;
> +
> +	mode->clock = DIV_ROUND_CLOSEST(pixel_clock, 1000);
> +

Why do you need to round things down here? the helper above should make
that unnecessary?

Maxime

--u4txyiyydruauiuk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCaxlypQAKCRAnX84Zoj2+
dlnDAX44XO8WQWh+XpRlawEXaTVp/ESx7E2wTEixpYxJflk5kxw79DJfDIAlgN2E
4MaHit8Bfj8It2pjnkVpkU+eyNtg/OIEgCsV24ElFmXHH55uo6HWtOS41CJKjO2i
z09v8DTz2w==
=03mp
-----END PGP SIGNATURE-----

--u4txyiyydruauiuk--

