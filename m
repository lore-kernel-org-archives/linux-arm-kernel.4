Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BECC0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 18:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lBdRWjP5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fzk8fUrW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6rrAdopvCVFiE9GAt9ETxBfmPsIyNHMLFXgtuhydT60=; b=lBdRWjP5sj9TyxrQX6uUpxB6V7
	2bzUYIpaWD6H8dCQ6XMJdBqYXoiwnELYRHdY0CLNaEcq51M7QixDCvYY/Rpto+i2VHcxZ4ButvgD1
	aZed2y8XhHX3xPWOnF2wIsPDTvE6jaQJa9pXtCXRGrnkoBKMfzRkXbQx+1plB31WIG/e258eAeySg
	Ru+/twU/BNzC65yoAq1P6/o3eneNTXqZ1WC+fVhjvkTBuOFknY4PpDNgP5hlsuojyydZyAwAlrC6G
	f9X32fu/HRXrpNVyfVCUqgFqP+m/ypHs83Jw7V3VmaH/C2D3JtmjglXKylCGXGK1bY0nNt7UTLtph
	UyxALBkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMDQ-0000000Cx0W-0geN;
	Wed, 09 Dec 2026 18:16:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMDO-0000000Cx0E-0ajW
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 18:16:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3C002605DE;
	Wed,  9 Dec 2026 18:16:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F33541F0092B;
	Wed,  9 Dec 2026 18:16:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840189;
	bh=6rrAdopvCVFiE9GAt9ETxBfmPsIyNHMLFXgtuhydT60=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Fzk8fUrWxEae+/RK0rJ0fxaoHgxYqDWV0viN+jrRt1wEBlmQ6jStZpsYxDbHDKq4n
	 D9bRk0XKhDpngxDqV9grNB2uKFdDBKU9gG2zFYKPHdsG+lJDPFoT2+8M2TmxdZgE9t
	 MWUlOVwpwZiLbGMktV+e4GLbVWI+CIspK3VOdR/J1N2xUmdofEV6QFi5jrGDJ92zJZ
	 3Jpeo+Iey2RUDie+OzsGDLMPOFYe1TaZUfZqEf2o2/5dsaXtpoGJMPXjr9G9FdCy6N
	 4NoPIbSkw21PPY/0uXSSMcPhuzG/IYDMlvZwcszo8rnr8rNL5v39l2jCITCIG+xSkZ
	 6YQYCKC0QpBcQ==
Date: Wed, 9 Dec 2026 18:16:24 +0000
From: Conor Dooley <conor@kernel.org>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
	Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>, Jassi Brar <jassisinghbrar@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Subject: Re: [PATCH v6 3/8] dt-bindings: input: apple: Add DockChannel HID
 transport
Message-ID: <20261209-overcrowd-chance-056314b11c7d@spud>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com>
 <20261207-untrimmed-justice-525cc8fe8bed@spud>
 <CANpmGNsQdrXprW226x5-kJAuZV-GwvrCaeuZD2fy1ZCB5LdXmg@mail.gmail.com>
 <20261208-endorse-bazooka-046a83f79a0b@spud>
 <CANpmGNtb9ycM3v+K2-ZYQCw04bB0VUrcSbJX0TnryypQ5ovAZw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="50IXf3yVjUzXwQh/"
Content-Disposition: inline
In-Reply-To: <CANpmGNtb9ycM3v+K2-ZYQCw04bB0VUrcSbJX0TnryypQ5ovAZw@mail.gmail.com>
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

--50IXf3yVjUzXwQh/
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 11:50:14PM +1100, Michael Reeves wrote:
> Hi Conor, Krzysztof and Rob,
>=20
> On Wed, Dec 9, 2026 at 7:28=E2=80=AFAM Conor Dooley <conor@kernel.org> wr=
ote:
> > > Their current lineup pairs less performant SoCs with the "cheap"
> > > (non-STM) trackpad and more performant SoCs with the haptic (STM)
> > > trackpad for business reasons, but this is just a heuristic and not
> > > reliable enough, as a discussed by me with Krzysztof [1] and Yureka
> > > with Rob [2].
> >
> > Yeah, I figured it was going to be something like that.
> >
> > This patch seems fine, but I would like the country code default moved
> > in here I think.
>=20
> In v5 and all previous versions, it used to be in here. It was then
> moved because a "HID country code" could apply to any device, not just
> this.

I was just commenting on the default, not the property itself.

>=20
> As I noted in my reply on Patch 1 [1], Rob and Krzysztof previously
> indicated to me that the country code may be better suited to a
> generic schema.  Could you please discuss amongst yourselves and let
> me know which is preferred for v7?
>=20
> [1] https://lore.kernel.org/asahi/20261207-b4-apple-mtp-keyboard-v6-0-598=
1a5a9700d@gmail.com/T/#mb42ee4fc79beaa9aa176248407d4418929212402
>=20
> Thanks,
> Michael

--50IXf3yVjUzXwQh/
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxma9wAKCRB4tDGHoIJi
0rjjAQCQ2yzKECF6jTDsJyEYCETwCcX7mziR22RKWLtoky00dQD/f24qlVEtycXp
bB5gaYlwtqA1Kv0GmhO5fgMs+fsQcA0=
=V49l
-----END PGP SIGNATURE-----

--50IXf3yVjUzXwQh/--

