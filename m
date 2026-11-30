Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA820606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 15:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=273+VZnN;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jelXyTYX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j8ilqqHZZdK435F0KkGs5q34LrMu9+pw3240XfQoCFw=; b=273+VZnNcQjoRphnLZRvuba1Uk
	2zmyv9eSIN4p7tvHfyqN0uQQ/CtJLPbSglwL3EyFMRrTL3MVDoQIqhYGQSRZtCVJRU214SgPGG9Xt
	Bl17Zq+qHoWer8LE8dlqbRlpSr3mKRRcNlABnd6b16+d1vG0oLw5Q04gEt7UnLjmiCW7quBlST3ax
	w38xuFzyKYGOzhfRdyqC9Lizova9P1y7edQ4I9ojcfZbxH6PSJK2BpQCesrlZbr43BImSqKydXBbE
	eEYl5krQ84Dts1P/0reUMIilmBqgFd/TMUpKQfrtSEvyfpsfkDJhc6/IOeJ+ekV+Evj20CSd/MVTH
	TgyHBzOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3Ca-0000000514A-0arL;
	Mon, 30 Nov 2026 15:22:00 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3CX-0000000511w-2MVV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:21:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796052113;
	bh=j8ilqqHZZdK435F0KkGs5q34LrMu9+pw3240XfQoCFw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=jelXyTYXOoQcPCsGs2JTNHloYd5DCjS3dnO9bE5/PEoJpNCCD03kNWgpBvEYg4CtT
	 uCZgGXoaNjalv/cMZBkP9hhJ4SodZj/zO6Cdcig74veXSwaNgSzn1CLDUyF9SQLiQV
	 /+AIP3Pov5L1qXol+7fN3Zq2rrj23qGe+7e6fSBFM0N6l2VGs2qoM6Y4t5krgfECdt
	 QD4EfyGGUgc87YihH5BH0H25rLn3CP0mn6iVvKn3x1Zw0idNySg2rN+jMk/VbXPcM/
	 cxs1fHHJUkLkZuveLRPK2wcki3u0uBl22Q55pREjCUJU+VMXjm8yucSLaD9MBfDDki
	 ojAAjyGISD9Dg==
Received: from [100.64.0.214] (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4247B17E03F1;
	Mon, 30 Nov 2026 16:21:51 +0100 (CET)
Message-ID: <a531bccd7b36304f150d3c25cfc6f4fa74f2ccd9.camel@collabora.com>
Subject: Re: [PATCH 1/3] media: v4l2: Add V4L2_EVENT_BUF_PROGRESS to report
 progress of capture
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Siddharth Vadapalli <s-vadapalli@ti.com>, mchehab@kernel.org, 
	jai.luthra@linux.dev, detlev.casanova@collabora.com,
 hverkuil+cisco@kernel.org, 	sakari.ailus@linux.intel.com,
 richard.leitner@linux.dev, 	jackson.lee@chipsnmedia.com
Cc: linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	devarsht@ti.com, vigneshr@ti.com, srk@ti.com
Date: Mon, 30 Nov 2026 10:21:49 -0500
In-Reply-To: <20261129132825.4031308-2-s-vadapalli@ti.com>
References: <20261129132825.4031308-1-s-vadapalli@ti.com>
	 <20261129132825.4031308-2-s-vadapalli@ti.com>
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
	protocol="application/pgp-signature"; boundary="=-U+z3gm4UHpVTI43ndFsw"
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_072157_820202_498A43E3 
X-CRM114-Status: GOOD (  14.20  )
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

--=-U+z3gm4UHpVTI43ndFsw
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Le dimanche 29 novembre 2026 =C3=A0 18:58 +0530, Siddharth Vadapalli a =C3=
=A9crit=C2=A0:
> +=09The buffer remains owned by the driver until it is dequeued, and the
> +=09driver does not perform any cache maintenance on the part of the
> +=09buffer that was reported. An application that reads that part before
> +=09the buffer is dequeued must make sure that its mapping is coherent
> +=09with DMA, which is not the case for memory allocated with
> +=09``V4L2_MEMORY_FLAG_NON_COHERENT``. For buffers with memory type
> +=09``V4L2_MEMORY_DMABUF``, cache management is the responsibility of
> +=09the exporter of the buffer.


I think outside of write-combine, which you likely use, this is completely
unusable. Its not possible to do device cache management properly without t=
he
context the driver has.

May I propose for the event to deliver a dma fence. Then the driver that do=
 use
device caches can spawn a worker that will signal the fence when the memory=
 is
actually ready. On top of which, you can deliver the fence once the transfe=
r is
proven to have started, rather then when its complet. Sub-frame, unless you=
 only
care about really slow devices, introduce very tight timing which only dma
fences will really cover.

Nicolas

--=-U+z3gm4UHpVTI43ndFsw
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaw2UjQAKCRDZQZRRKWBy
9Az9AQDk54YFLr/1YyXBwLvbhPM5CbD454m//BIaIHetuSQqYAEA7p6mB7wdjnTK
WTTPH4gJKLjXaE5D3qWK3abfqJxlRQg=
=mfSG
-----END PGP SIGNATURE-----

--=-U+z3gm4UHpVTI43ndFsw--

