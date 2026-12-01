Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1116606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uQKzlosN;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JfAZ0b03
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6GRx1Qgt5RNN24LrAxu/X91zNw7PTD3VJ2Z9OZK1vME=; b=uQKzlosNTQMioJX7psm+gjm6Tq
	3ucgNGRqlHeJbCt8vyd35Vtrs2b8ahFez/PYVub5oxN5+RcoEnm3t7hsH+00vu/O1PyscxgGGt1XT
	2cd+Rb/3YeevrIMyeBZQg5GWRo7Ng7WAobJ3N8jBn8Tmihm9SIiCqzRELtXs1jM7AL+TuLpp1u7JR
	5BQJK9m8+BQrzpTq7HOy1b6vR7G7boy+jzwdOM6rg1M2sJrRRjQvgBg9mKI+xeYb/TeMqawEIPXqG
	LRBmBEKp/rJWk2YkdWpCFQjxa7LpfX4Q5XCLUBTOztgWunGSVy9iE5G5GgxchbwGWzDN2hFINH2Pl
	RYJF94XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTXe-00000009EBD-0tYw;
	Tue, 01 Dec 2026 19:29:30 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTXc-00000009EAI-1jcN
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 19:29:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796153365;
	bh=6GRx1Qgt5RNN24LrAxu/X91zNw7PTD3VJ2Z9OZK1vME=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=JfAZ0b03J+82P8PpwXpQQ1xevxgJIEYox0gJmAmEeqXxK2mm+WmAR/hW/uZTxSWIo
	 iwbPT6GO+azFa2UDthKk0nFMWvg5y2PykgrCxWCp17Tid9o0r5GFuBSWGgX3+ePbWS
	 pZYHa8RZs+BjQbi5tOuBG677NFDW2MOya3dbDh0CoJSAbNiTSjrMR7Yp7v0zejGG/n
	 ReUqvin3XVOMu7G6rWO7w5BL7XY4iK5CXlAHPTUUdG2dBQpq6JBu8a4AaSQOgjZPQG
	 zaipN9e0SugEKAqUd/7h5exZe0G896TausGIOcvgORsNsk20BQNbjBC6VY8dhEObgM
	 j/FRxDMk5OR1w==
Received: from [100.64.0.214] (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4F6CC17E0883;
	Tue, 01 Dec 2026 20:29:24 +0100 (CET)
Message-ID: <e09d4f47a10f9e94b9d01b4afad5336dd57e6316.camel@collabora.com>
Subject: Re: [PATCH 1/3] media: v4l2: Add V4L2_EVENT_BUF_PROGRESS to report
 progress of capture
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Siddharth Vadapalli <s-vadapalli@ti.com>
Cc: mchehab@kernel.org, jai.luthra@linux.dev, detlev.casanova@collabora.com,
 	hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com, 
	richard.leitner@linux.dev, jackson.lee@chipsnmedia.com, 
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	devarsht@ti.com, vigneshr@ti.com, srk@ti.com
Date: Tue, 01 Dec 2026 14:29:22 -0500
In-Reply-To: <265be1d1-317c-4831-b5c5-d59ffdd5630f@ti.com>
References: <20261129132825.4031308-1-s-vadapalli@ti.com>
	 <20261129132825.4031308-2-s-vadapalli@ti.com>
	 <a531bccd7b36304f150d3c25cfc6f4fa74f2ccd9.camel@collabora.com>
	 <265be1d1-317c-4831-b5c5-d59ffdd5630f@ti.com>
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
	protocol="application/pgp-signature"; boundary="=-vX25pJeH2EFUd/jqTLVc"
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_112928_821575_214858AE 
X-CRM114-Status: GOOD (  17.22  )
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

--=-vX25pJeH2EFUd/jqTLVc
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Siddharth,

Le mardi 01 d=C3=A9cembre 2026 =C3=A0 10:56 +0530, Siddharth Vadapalli a =
=C3=A9crit=C2=A0:
> > device caches can spawn a worker that will signal the fence when the me=
mory is
> > actually ready. On top of which, you can deliver the fence once the tra=
nsfer is
> > proven to have started, rather then when its complet. Sub-frame, unless=
 you only
> > care about really slow devices, introduce very tight timing which only =
dma
> > fences will really cover.
> On platforms where sub-frames work without DMA Fences (Hardware-Managed=
=20
> Coherence or ARM64 pgprot_dmacoherent mapping), I assume that the latency=
=20
> advantage is noticeable (as documented in the cover-letter). The usage of=
=20
> DMA Fences will cover other platforms as well, but that would defeat the=
=20
> purpose of sub-frames due to higher latency. Hence, a limited support for=
=20
> sub-frames looks better despite not being supported on all platforms.
>=20
> Kindly let me know what you think regarding this and please correct me in=
=20
> case I have misunderstood your proposition for the usage of DMA Fences. I=
=20
> look forward to your feedback.

I really don't see your logic how DMA fence has **much higher latency**
then polling for a V4L2 event. But let's me describe from a video receiver
point of view what I had in mind:

- HW signals the start frame
- As needed, update the sub-frame signalling (e.g. if it changed)
- Emit one V4L2 event with an array of fences for each sync point

At this point, the buffer is empty, but userspace software can already
start programming the lower half of the ultra-low latency pipeline.

Software component would simply poll on the fence, like they would do for
the V4L2 event. With the benefit that each thread can have its own poll, so
you can wake directly in the thread doing the processing.

For hardware component, ideally they handle fences in the kernel. This is
true for all the GPU and NPU driver today, V4L2 is lagging behind. This
way, driver can go as far as using dma_fence_add_callback(), and trigger
the next block with the smallest possible latency really.

To continue the video reveiver:

- HW signal sync point 0 (irq), fence 0 is signalled
- ...
- HW signal sync point N, fence N is signalled

You cannot really achieve all this with just the V4L2 event alone. Remember
that this is how video games maximize their use of GPU hardware, its really
mean to achieve the best. Another aspect is that fences can be safely
shared accross process, where if you share you v4l2 device, you also give
control over it, its unsafe.

Nicolas

--=-vX25pJeH2EFUd/jqTLVc
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaw8gEgAKCRDZQZRRKWBy
9OP9AQD0dMYY3Ve++zxTygl40OyeDAmYVPeRJ5uuzn5BzfjS6gD/X6M4sk+EbLg8
vcEIDtEHD4j5GcrrM9F7zkZ0KTykfQo=
=Mc0O
-----END PGP SIGNATURE-----

--=-vX25pJeH2EFUd/jqTLVc--

