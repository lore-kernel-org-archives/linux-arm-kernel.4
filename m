Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C588A606A686
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sBzL2zyg;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=MWOLXQGx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HCW/fgRoocW6cLfomx0ru4pcojS0lsrNs40xUPUz1Hs=; b=sBzL2zygob9Hq6FZx/Qx015L34
	J6lyRt/mqVf6jpUCnAZC4KccAK0gW1MzP7qKrCujh8/hnkwfJxAGodjEjAucw/SZycEwFlNB/6GuY
	owvqd/Oc4QqMZa8mWI1bxfVRKUn3ComqcFLHEKp542GKpe7zNCyPi12SbOMWsLOcvhepCEpdMwZka
	0eycPhv9SDaRrqYe27cCJhAZQwCSHAILdvuhiRQteiJduG56CXrofSf8uBbLcJtlRVVDLbZ2ukiS7
	3wbxz8qkokXHKBJ7ZcdUFKk7BtA8G3cYzCBl8/B9B30oLiWzK3AB5c78gtn/Lra5gF9YLPWoWgwc/
	P6aAj1iA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZEV-00000005tCR-3v1J;
	Mon, 07 Dec 2026 13:58:24 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZES-00000005tBO-3kVJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:58:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796651898;
	bh=HCW/fgRoocW6cLfomx0ru4pcojS0lsrNs40xUPUz1Hs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=MWOLXQGx/gdmcAc6JCA0lovGeeR7Ok0sDBaGpmNtpYAMKbKInY2R5rkA8ngGNfEVa
	 67Cxfovlk/pWjTsSkN3vJJvmCXtBWoUewAI4dLBwJ8DzbFY8XK/KL3IheYsZPYEN3r
	 b+3qOKPO6T2bX/1q2mvZI9FtbphTtJTR4ESbBRL+XGU/y8dyiP09X6Yfz3g9Ngm9GD
	 pMFvlOm99nYyYSjxe4RMtnRDWsrIhs8sS7YX1n0imRN2jbDagFLBxlZN2jh6VYkbOQ
	 +YMWWJs6Wu4kj1H1SiNiv9zSukK0R7xq5P3lXDrbUdgELn51sO+DlP/SOHtCo6PngY
	 NUTsq8RxDy5AA==
Received: from [100.64.0.214] (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9A8A217E0048;
	Mon, 07 Dec 2026 14:58:16 +0100 (CET)
Message-ID: <12e6ef742b2095192e53340d7c3d378af196e31b.camel@collabora.com>
Subject: Re: [PATCH 1/3] media: v4l2: Add V4L2_EVENT_BUF_PROGRESS to report
 progress of capture
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Siddharth Vadapalli <s-vadapalli@ti.com>
Cc: mchehab@kernel.org, jai.luthra@linux.dev, detlev.casanova@collabora.com,
 	hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com, 
	richard.leitner@linux.dev, jackson.lee@chipsnmedia.com, 
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	devarsht@ti.com, vigneshr@ti.com, srk@ti.com
Date: Mon, 07 Dec 2026 08:58:14 -0500
In-Reply-To: <ba9211c3-3e7f-4d24-b058-fc7a856e65d0@ti.com>
References: <20261129132825.4031308-1-s-vadapalli@ti.com>
	 <20261129132825.4031308-2-s-vadapalli@ti.com>
	 <a531bccd7b36304f150d3c25cfc6f4fa74f2ccd9.camel@collabora.com>
	 <265be1d1-317c-4831-b5c5-d59ffdd5630f@ti.com>
	 <e09d4f47a10f9e94b9d01b4afad5336dd57e6316.camel@collabora.com>
	 <d075c74a-a16e-4eac-8079-a9ffbfb7e613@ti.com>
	 <b9c3da26f4875cb7c06a0ba31f56b8099cf654b3.camel@collabora.com>
	 <af06ce60-e260-424f-b1b3-ead92210d2a6@ti.com>
	 <ba9211c3-3e7f-4d24-b058-fc7a856e65d0@ti.com>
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
	protocol="application/pgp-signature"; boundary="=-5IHe1PxsoiH8xh7llcJl"
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_055821_093343_2FCEA770 
X-CRM114-Status: GOOD (  15.73  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--=-5IHe1PxsoiH8xh7llcJl
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Siddharth,

Le lundi 07 d=C3=A9cembre 2026 =C3=A0 18:27 +0530, Siddharth Vadapalli a =
=C3=A9crit=C2=A0:
> > I will spend time thinking about this approach and its suitability to t=
he=20
> > use-case being targeted. I shall get back once I have an implementation=
 in=20
> > mind. Thank you once again for your feedback.
>=20
> Is it acceptable to have a new IOCTL that allows userspace applications t=
o=20
> query the 'progress' of a capture? The driver shall still continue=20
> servicing DMA interrupts for full-frame completions as it already does, b=
ut=20
> it shall additionally allow userspace applications to check 'how much' of=
=20
> the current buffer has been filled. With this, we no longer have a hrtime=
r=20
> overhead and leave it to the applications as to how frequently they wish =
to=20
> query and process the completed sub-frames. Please let me know your=20
> thoughts on this approach.

In your feedback, you mention the kernel uses timer. Application have
access to the same level of accuracy when using RT thread. So having the
kernel do timer, and then the application poll on a counter driven by a
timer seems inefficient when the application can just use timers directly.

Perhaps you want to extend a bit what this new design involves under the
hood?

Nicolas

--=-5IHe1PxsoiH8xh7llcJl
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaxa7dgAKCRDZQZRRKWBy
9A/4AQCHGriYy0ehH8sXuvDRPrakJzP+hVkTZC2wth6Kw049twD/b8XS6iGfqjL7
/cDXH0L2td7satsrrmQI5JIkzDfdjQg=
=RFP0
-----END PGP SIGNATURE-----

--=-5IHe1PxsoiH8xh7llcJl--

