Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAEDD606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j9DUYDtk;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=V+pHbzKN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kmFR/154FRp2pmDiHTNR0QdANZ17dVr7ylMGotklx30=; b=j9DUYDtk1gUvvieEZTaKStV5Az
	b+h6XqyIwS5pi3FPRInMHeYhxgujKWYdh8UJT5kWdj9b11tKsqHD+eeDjZeiVtMohuOgqGuGKZ3u/
	hTw++otnPXvmjXwgTDnEO1W0nuEoPXCz4dvSPWN2lHpgbsvoqeATpHLop9XWEWt45wSjT/GtFDeeh
	bAbJvUl28NE05NTFR4hx7oO8dLceVG28Zt8dRjl1tOOGpEIriw/qWl0jiWROwmRThCVj9xR3hNSC2
	WVzdVp0Uy2t5J9xQWTVarcSJMF1p0K21sOZOXYn7ojtp0rr89GUfgleM1wLX+mKgEADxgVYJf7f7H
	ie7NvMng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadxW-00000006yol-13LV;
	Mon, 07 Dec 2026 19:01:10 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadxR-00000006ynG-1lZz;
	Mon, 07 Dec 2026 19:01:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796670063;
	bh=MJbMLQ9dp+N83WbQY0KyhIAz9ipVDTSYh8NBKoqUGHQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=V+pHbzKNqbV+AUHNvz6ZL24nalKTTkltEZkHywzPC5UcRG4lvx/B2i1FffW+foSej
	 J/VIF3TZtfA00li1i2UrDYjF+4SuJXumFRe+3thEaAkVIst3LNmemEtaYVUI3TTonA
	 nJegvUE0UtqZOeiAtQ6ZSG9yhexVWGOAL9IgEO6IQVfJz9zLHzpxxrb47qnifhDcdt
	 IfGT7FQFr/HYKH7gWBhdUzk2yCSilz4STDIw36iwKLF9txRmaYgRviMgLfFDdMb/Ms
	 qM78zVtksTaxD4Ex+pQZSaQtNod8iKGZwdMre07TLDiPr3nhd1z6GwghyWFt2m6ZB5
	 eyME/UBW7Bplg==
Received: from [100.64.0.214] (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id D0D6917E010E;
	Mon, 07 Dec 2026 20:01:01 +0100 (CET)
Message-ID: <f8608d9ed9920d8f0162742614e0922a6a47897b.camel@collabora.com>
Subject: Re: [PATCH 2/2] media: verisilicon: av1: Lower the VPU981 minimum
 size to 16x16
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: aiyengar1990@gmail.com, Benjamin Gaignard
 <benjamin.gaignard@collabora.com>,  Philipp Zabel <p.zabel@pengutronix.de>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner	
 <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	stable@vger.kernel.org
Date: Mon, 07 Dec 2026 14:01:01 -0500
In-Reply-To: <20261204-av1-ref-stride-v1-2-5d86fb6d6858@gmail.com>
References: <20261204-av1-ref-stride-v1-0-5d86fb6d6858@gmail.com>
	 <20261204-av1-ref-stride-v1-2-5d86fb6d6858@gmail.com>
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
	protocol="application/pgp-signature"; boundary="=-KwCp4xUcBCJX8ZPVgb+M"
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_110105_638147_CC173495 
X-CRM114-Status: GOOD (  13.70  )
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

--=-KwCp4xUcBCJX8ZPVgb+M
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le vendredi 04 d=C3=A9cembre 2026 =C3=A0 07:12 +0000, Arun Iyengar via B4 R=
elay a
=C3=A9crit=C2=A0:
> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> Frames below the 64x64 format minimum are decoded today, with the line
> stride of their own width. For frames narrower than 49 pixels the stride
> of the 64 pixel wide format does not match that.
>=20
> Fixes: 003afda97c65 ("media: verisilicon: Enable AV1 decoder on rk3588")
> Cc: stable@vger.kernel.org # 7.2+
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>

> ---
>  drivers/media/platform/verisilicon/rockchip_vpu_hw.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c b/drive=
rs/media/platform/verisilicon/rockchip_vpu_hw.c
> index 1248f9086ff1..f3e7c881d85b 100644
> --- a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
> +++ b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
> @@ -19,7 +19,7 @@
>  #define RK3066_ACLK_MAX_FREQ (300 * 1000 * 1000)
>  #define RK3288_ACLK_MAX_FREQ (400 * 1000 * 1000)
> =20
> -#define ROCKCHIP_VPU981_MIN_SIZE 64
> +#define ROCKCHIP_VPU981_MIN_SIZE 16
> =20
>  /*
>   * Supported formats.

--=-KwCp4xUcBCJX8ZPVgb+M
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaxcCbQAKCRDZQZRRKWBy
9GKUAP99WCuxY0GdfAXKiTugj9lvhOXoQR7DwynrOLRunDdTiAEApebEjiyBnSe3
fRAFApNzPPw4Gzo0Ct2c+A0a69n6sgM=
=VIjf
-----END PGP SIGNATURE-----

--=-KwCp4xUcBCJX8ZPVgb+M--

