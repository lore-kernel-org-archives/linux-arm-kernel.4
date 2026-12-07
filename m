Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AB5606A687
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 15:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u4CZO5sy;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LjPgE6Tx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nS4qaer61p2qjYSb6ahhkM60GxdyxvbQe1FDFcZSuqM=; b=u4CZO5syf3Gl8/zQGHPxQSaC+z
	lwGW0E0heToFgYALSFHZXB9NSD5N2POwS2rl8CS9/v3gGqUfO1j89fzD3G2sFyQeJmkjHD0VRcOem
	nH6Ry+d6pt8ulPn0HEX7CfYgGcVEPd1YUcMQIhWa1YWvZSNgSRsMmDFJu1g3aUBtYS3QuA6j52lxF
	Pkw5b2nzDbKO/RpnRJGOVqNGbytv4ltgniMQTVAKzqyCbQ+ris4mkM7WHjoN4/paU7ALvR3YO7BhU
	r/Pnf8fRLZbW3FKs8O/HVVGJj6jJ5kbYiNMcnKuT2GtZkld4VZcvYBwdJNqudTX6s6geyQ4ajQQBn
	Z2zbqQVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaabD-000000069r4-3FQ3;
	Mon, 07 Dec 2026 15:25:55 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaab9-000000069qN-07Qs;
	Mon, 07 Dec 2026 15:25:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796657148;
	bh=L+W+P98kBPyHaSIKGCZUcGVftxgIadwH5YT4oUZkcjc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=LjPgE6TxrXTWieFOxzzcqH2Tx7iaqIFCCYJuM/6RTSr0bIyeZ2I9lH7DaMA/GQxLo
	 yQT3D5nx6wzu3Rvc1i6kWqOZuAYumEvvRe7aESVgViXsERmqGUg2yA/gpun8JRh7oP
	 iIag2yiNV7LNpNsRDnkVjesXyFTXSGX9ZyOF76Z0fWAOTbt765ewmNxE+aZ6jXqVtq
	 Un56lMKbf9thu31L6igFECbdtoAtC4shZNLE6hIWuv3plJY3261AqThZmgqeFyDz8C
	 H6fNlgLxWEZ6yYxtASCjmNXtlPhrdvaVf4BzrMe1W+Q/QDo+5VZfzOWLGeEyIPOYsm
	 4stv9bSVEDqlw==
Received: from [100.64.0.214] (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 35EF817E05BD;
	Mon, 07 Dec 2026 16:25:47 +0100 (CET)
Message-ID: <88648aedc6af867deaf871da0df490fd29954972.camel@collabora.com>
Subject: Re: [PATCH] media: verisilicon: av1: Refuse frames 57 to 64 pixels
 high
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: aiyengar1990@gmail.com, Benjamin Gaignard
 <benjamin.gaignard@collabora.com>,  Philipp Zabel <p.zabel@pengutronix.de>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner	
 <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 10:25:45 -0500
In-Reply-To: <20261205-b4-av1-min-height-v1-1-52f646349e56@gmail.com>
References: <20261205-b4-av1-min-height-v1-1-52f646349e56@gmail.com>
Autocrypt: addr=nicolas.dufresne@collabora.com; prefer-encrypt=mutual;
 keydata=mDMEaCN2ixYJKwYBBAHaRw8BAQdAM0EHepTful3JOIzcPv6ekHOenE1u0vDG1gdHFrChD
 /e0J05pY29sYXMgRHVmcmVzbmUgPG5pY29sYXNAbmR1ZnJlc25lLmNhPoicBBMWCgBEAhsDBQsJCA
 cCAiICBhUKCQgLAgQWAgMBAh4HAheABQkJZfd1FiEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrjo
 CGQEACgkQ2UGUUSlgcvQlQwD/RjpU1SZYcKG6pnfnQ8ivgtTkGDRUJ8gP3fK7+XUjRNIA/iXfhXMN
 abIWxO2oCXKf3TdD7aQ4070KO6zSxIcxgNQFtDFOaWNvbGFzIER1ZnJlc25lIDxuaWNvbGFzLmR1Z
 nJlc25lQGNvbGxhYm9yYS5jb20+iJkEExYKAEECGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4
 AWIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaCyyxgUJCWX3dQAKCRDZQZRRKWBy9ARJAP96pFmLffZ
 smBUpkyVBfFAf+zq6BJt769R0al3kHvUKdgD9G7KAHuioxD2v6SX7idpIazjzx8b8rfzwTWyOQWHC
 AAS0LU5pY29sYXMgRHVmcmVzbmUgPG5pY29sYXMuZHVmcmVzbmVAZ21haWwuY29tPoiZBBMWCgBBF
 iEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrGYCGwMFCQll93UFCwkIBwICIgIGFQoJCAsCBBYCAw
 ECHgcCF4AACgkQ2UGUUSlgcvRObgD/YnQjfi4+L8f4fI7p1pPMTwRTcaRdy6aqkKEmKsCArzQBAK8
 bRLv9QjuqsE6oQZra/RB4widZPvphs78H0P6NmpIJ
Organization: Collabora Canada
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-70BDbbDl7RnBQxMOKRm/"
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_072551_792996_C696BDB2 
X-CRM114-Status: GOOD (  20.29  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--=-70BDbbDl7RnBQxMOKRm/
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Arun,

Le samedi 05 d=C3=A9cembre 2026 =C3=A0 22:52 +0000, Arun Iyengar via B4 Rel=
ay a
=C3=A9crit=C2=A0:
> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> The RK3588 AV1 decoder does not finish a frame that is 8 blocks (57 to 64
> pixels) high: 64 at widths 16 to 256, and 58, 60 and 62 at width 128,
> with 64 and 128 pixel superblocks. Each frame ends in the decoder timeout
> (status 0x00040100) after about 0.7 seconds and its buffer is returned
> with the error flag. Rockchip's MPP computes the height-dependent
> registers the same way and has no special case for these heights.

Just from you commit message you say that MPP works, we fail, and we simply
hack around our own bug. Unless I read this the wrong way.

Nack.

Nicolas

>=20
> Fail these frames before starting the decoder.
>=20
> Fixes: 727a400686a2 ("media: verisilicon: Add Rockchip AV1 decoder")
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
> Tested on an Orange Pi 5 (RK3588S): AV1 frames 128 wide and 57 to 64 high
> are refused without starting the decoder (before: 0.7 s timeout per frame
> at heights 58, 60, 62 and 64); heights 49 to 56 and 65 to 80 decode
> bit-exact with FFmpeg and GStreamer.
>=20
> Developed with Claude (Anthropic), which wrote the code and the commit
> messages. I reviewed every change.
> ---
>  drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c | 7 ++++=
+++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_de=
c.c b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
> index f143df99cdb5..171b4088b49e 100644
> --- a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
> +++ b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
> @@ -1375,6 +1375,7 @@ rockchip_vpu981_av1_dec_set_output_buffer(struct ha=
ntro_ctx *ctx)
> =20
>  int rockchip_vpu981_av1_dec_run(struct hantro_ctx *ctx)
>  {
> +=09struct hantro_av1_dec_ctrls *ctrls =3D &ctx->av1_dec.ctrls;
>  =09struct hantro_dev *vpu =3D ctx->dev;
>  =09struct vb2_v4l2_buffer *vb2_src;
>  =09int ret;
> @@ -1385,6 +1386,12 @@ int rockchip_vpu981_av1_dec_run(struct hantro_ctx =
*ctx)
>  =09if (ret)
>  =09=09goto prepare_error;
> =20
> +=09/* The decoder times out on frames 8 blocks (57 to 64 pixels) high */
> +=09if (DIV_ROUND_UP(ctrls->frame->frame_height_minus_1 + 1, 8) =3D=3D 8)=
 {
> +=09=09ret =3D -EINVAL;
> +=09=09goto prepare_error;
> +=09}
> +
>  =09vb2_src =3D hantro_get_src_buf(ctx);
>  =09if (!vb2_src) {
>  =09=09ret =3D -EINVAL;
>=20
> ---
> base-commit: fd568e1139cc43b39fad1108463d1f7681d82ce2
> change-id: 20261205-b4-av1-min-height-286621097c81
>=20
> Best regards,
> -- =20
> Arun Iyengar <aiyengar1990@gmail.com>
>=20
>=20
>=20
> _______________________________________________
> Linux-rockchip mailing list
> Linux-rockchip@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-rockchip

--=-70BDbbDl7RnBQxMOKRm/
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaxbP+QAKCRDZQZRRKWBy
9GZcAQDwec36bSsNAR3YJfFb/Xp5g74qI5aVTTmt67DZKFIO6QD/T4+KtD5AfaKK
JF7pyO+PMpZ1ST9c+bht8upbRvtGSAQ=
=pY73
-----END PGP SIGNATURE-----

--=-70BDbbDl7RnBQxMOKRm/--

