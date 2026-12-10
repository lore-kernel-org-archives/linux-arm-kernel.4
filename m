Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B5C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OUP4cMf/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJDpf7Nv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/n8C/ebra5jPo9H/bCj2gMVyM2OeQ+Xi7LPSrXe68VA=; b=OUP4cMf/7Uf44ViRnCG8gZuSol
	w6foZE2ETcMlp6iaYMxTZD89TbtcCisnFcNW1h/xDsKj/IT89w3NA9DqyxqtMRVCKLLUcxHJ44gm3
	8Z7pFz+Tkrk2rw/uPlp44kr5FsdaHEK3k2ERXg6yLeIgnVTVxMY8sHk1JpS5Buw++cWUhADQxhSXF
	mxm5RC0x8rufi3JzyH7fEM1Sty4C7Cug5T6iB0fuAnohomTO8mcqRR5R1Ol5lN3Qmj2FQH2x71gYr
	AlLNm8CoQio4nDykptm0lG+f4LpIbG0IKtD/fcIIX4pdbi3FG5Qd9h0CrKhVl6QwXR2gQDnzUBIIM
	oRx9oybA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZKu-0000000E7Co-2hJi;
	Thu, 10 Dec 2026 08:17:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZKt-0000000E7CG-3Vjf;
	Thu, 10 Dec 2026 08:17:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DF04F61906;
	Thu, 10 Dec 2026 08:17:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 184551F00A07;
	Thu, 10 Dec 2026 08:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890626;
	bh=/n8C/ebra5jPo9H/bCj2gMVyM2OeQ+Xi7LPSrXe68VA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lJDpf7Nvi0rneXndmhlsvIB8fPdIuqL/gblTbobffnZ+tRp3W9gFfqTxFdDDJN3PT
	 qgjKmR1NqFAtKudsROenvpaxytg7Ezsck69wlFebIFYXD5S2Fba8HIyDr9bJ2q9oa7
	 ldkCeAxf4qQwh0wEY8o4iT2eTROPoJhmD3Hu3YOtVR9ZpF/AXPmE35vTeB2rHUOVRG
	 HrOxqX8AJHwzLIYXgclWuGNsOvaCYOXWEvMBajU5EZOzQfHGssVo4E6gFo7tYsXUgU
	 G1KgtbI+YgLm3jv62kpStm/8wcFNMy//wAEAtUrMyfcs/R+A3dsY+sLCSgYMfVoOBE
	 rNoS+SfZ59m+Q==
Date: Thu, 10 Dec 2026 09:17:04 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH mt76-fixes v1 7/9] wifi: mt76: mt76x2u: don't calibrate
 the channel being scanned
Message-ID: <axpgAHlSpA9yld2O@lore-desk>
References: <20261210001619.110708-1-rosenp@gmail.com>
 <20261210001619.110708-8-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="naTSiO8xlwabGJ7t"
Content-Disposition: inline
In-Reply-To: <20261210001619.110708-8-rosenp@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--naTSiO8xlwabGJ7t
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> mt76x2u_phy_set_channel() clears channel_cal_done and skips the channel
> calibration while scanning. The calibration work runs every second
> regardless, finds channel_cal_done clear and calibrates the scan
> channel: it stops the MAC with mt76x2u_mac_stop() and runs the MCU
> calibrations, about 1.15 s on an MT7612U, on a channel that the scan
> leaves again shortly after. A single-channel off-channel scan took 2.8 s
> instead of 1.5 s because of it.
>=20
> Skip the calibration work while scanning. mt76x02_sw_scan_complete()
> queues it again once the scan is done.
>=20
> Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c b/driver=
s/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
> index b63dd7f3ee80..b11a11f817d1 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
> @@ -47,9 +47,15 @@ void mt76x2u_phy_calibrate(struct work_struct *work)
> =20
>  	mutex_lock(&dev->mt76.mutex);
> =20
> -	mt76x2u_phy_channel_calibrate(dev, false);
> -	mt76x2_phy_tssi_compensate(dev);
> -	mt76x2_phy_update_channel_gain(dev);
> +	/* Don't calibrate the channel being scanned: it is left again
> +	 * shortly, and the calibration stops the MAC for over a second.
> +	 * mt76x02_sw_scan_complete() queues this work again.
> +	 */
> +	if (!test_bit(MT76_SCANNING, &dev->mphy.state)) {
> +		mt76x2u_phy_channel_calibrate(dev, false);
> +		mt76x2_phy_tssi_compensate(dev);
> +		mt76x2_phy_update_channel_gain(dev);
> +	}
> =20
>  	mutex_unlock(&dev->mt76.mutex);
> =20
> --=20
> 2.56.1
>=20

--naTSiO8xlwabGJ7t
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxpgAAAKCRA6cBh0uS2t
rB8rAQCiRPDPtXIf9vS9n/ukczbGCeEGiyxCmL04tUKp441p3QD+IhsJkciTYKPy
aj22xnpGVr8PjnAChFbNmH+Go34OtgY=
=evKv
-----END PGP SIGNATURE-----

--naTSiO8xlwabGJ7t--

