Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3360F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 18:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n5Pw6KAe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JksSTCmm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=21oj5hvXmo2Y05ulGx4XuVBHgMNp1c5UBsCDR/Nk6LE=; b=n5Pw6KAeUiKDCwzV+RwtptvjCd
	th522QbAON6UboXVgCET1cx2mHczMhFceZ/cuoVGaHBc+/71j+2DRePTFXQIFt6sQOSfxGIIBPBs8
	1Q+Z/P/Wnxm0FngutDwujt8athbQEubz8j9m7L6X9BMutnH+oiwuhwSkcDqRljeOgu/VgDHKupTEs
	1Fs96VylkeNCKIl0vxS1iRcvUTWDluGZlgazsQmTvxo4MLAMeNZe9NSxaSf7SLRy9pELrncK603oM
	1kWL/itS2Bn6zULuDrevpbm9racGlD26zODq4IPpdTkTvqvvwB/1yl8Rf3rdk8XaVaWRiZzQg4wKm
	r01zmzwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYS9E-000000090Xm-1SW7;
	Tue, 01 Dec 2026 18:00:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYS9C-000000090Xd-42k7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 18:00:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B6E73443D2;
	Tue,  1 Dec 2026 18:00:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5D81F00897;
	Tue,  1 Dec 2026 18:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148010;
	bh=21oj5hvXmo2Y05ulGx4XuVBHgMNp1c5UBsCDR/Nk6LE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JksSTCmmcEzOALMoA8ckGE5XRrKho0dw2fTG3aZQENyPT6bRGpxa/v3Lg0eSwQGi8
	 JaL+ymwkPDXe2miGJYHCyPcrQ2FVXy1qjFCwuVDSLvO83e0xh2HZCYNHObLa+CeklR
	 XTzRZbv442+VpDcUKJEDdw3JxVuPHykbwi2+llmE+jM3TrdJdHY6og40zsdZYG0z19
	 w4ydNuKjEXddldsLel6cQYV/UmnJELnoYjNQloo/twx9f2yufYfE4yCI669Ftjkryh
	 5BkNqANj+3pQwBepU96FL4UbUcIdFnN53JRkYw4ALU4JJmEHR+4YwrS0GzhwiHv0tP
	 mxFy0Ue6rpFuA==
Date: Tue, 1 Dec 2026 18:00:05 +0000
From: Mark Brown <broonie@kernel.org>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
	will@kernel.org, mark.rutland@arm.com, lpieralisi@kernel.org,
	ruanjinjie@huawei.com, liaochang1@huawei.com,
	ashok.raj@oss.qualcomm.com, maz@kernel.org, kas@kernel.org
Subject: Re: [PATCH v3 23/44] arm64: booting: Document boot requirements for
 FEAT_NMI
Message-ID: <35b2345e-9012-4ba5-a23f-dc822988cecd@sirena.org.uk>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-24-vladimir.murzin@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="WyunngZ5xcM2yBMH"
Content-Disposition: inline
In-Reply-To: <20261130155506.118408-24-vladimir.murzin@arm.com>
X-Cookie: Teutonic:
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


--WyunngZ5xcM2yBMH
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 03:54:45PM +0000, Vladimir Murzin wrote:
> From: Mark Brown <broonie@kernel.org>
>=20
> In order to use FEAT_NMI we must be able to use ALLINT, require that
> it behave as though not trapped when it is present.

Something I missed when I wrote this is that we should update the CPU
mode description to specify what to do with superpriority interrupts as
well as DAIF.

--WyunngZ5xcM2yBMH
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsPCyUACgkQJNaLcl1U
h9Dixgf9FdOti9/Q9m5QIRLVY694aT+Zm0Fqh2uMcCuNym5oKj4L2BHqt5qVObA3
557oJP0bvA1ZDuhI2sHrQKYPuiQHlb7Y4faQxJUe1CHPFSyeyNlo/5aZ0AwRhNNE
cuveRBHG8Fay/7wC9hxOGBHwsNe5lN+2EL4buApoMxHzhVwubCt+xYNQMyIn5pnp
4w8fWT2/49anWWDMFAJNOoTzDd/uOYbrmexi+iRegUUJPBEMr79HatLBOp9y3DxD
5Hn3hYOilQNqz7ExkCcMVAArmguv+GASAsNBnyiGcMjMATEGy4PTWAUneO3XAZyd
QVezSY5h5Eb9W0jX2FgJp3hqXKMmDw==
=F0Tk
-----END PGP SIGNATURE-----

--WyunngZ5xcM2yBMH--

