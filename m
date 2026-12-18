Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990E5606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1sP5nn7D;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgHhcRUv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V2EJMeFiDcNNRuZ5A9ieVpCcm+Y9kan7AUf66JcQwZk=; b=1sP5nn7DwRh5FjBdarTwD9Y93l
	PeBNupllMx//p+a8C1iL/zT7/JBXuecv208cHXzXfDkzE00pGbekUOeQPUvwS5qJS5aV6VQZUFaML
	A8oRET7Bj2j0jXDfvXbscpMluJatKPpT7JpXZnDUfd5PWC3GIoFtanXRFxUFxPFIjjaYiCexx3NYj
	4Nc/D/PH9WwU/fdMXwq+0P78l/teMev3TURn8OgO8FP2YQGkey3Rltmba0jELYEbE/DfLdFQg3uxZ
	SSvcjZeX3D73KYzt+pTLoUPDlz1NNwSDh1aPRllbXYJ3CwP49CN9t7iKWgfF6owF3xILtbUpmtA5e
	YJwkaekQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVXC-0000000257k-24IK;
	Fri, 18 Dec 2026 10:49:58 +0000
Received: from mail-lf1-x12a.google.com ([2a00:1450:4864:20::12a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVXA-0000000257P-1Iyk
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:49:57 +0000
Received: by mail-lf1-x12a.google.com with SMTP id 2adb3069b0e04-5c51a145899so506634e87.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590994; x=1798195794; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V2EJMeFiDcNNRuZ5A9ieVpCcm+Y9kan7AUf66JcQwZk=;
        b=LgHhcRUv9Tf6jLJ3Yy6YL0VWLjPMVQXzwRF8VGCKMCEfqMIV6R+CXjHgv/36bJkZZZ
         MnmvJ3n1FwogkNgrggTvX5kGCit5HE3brXdMJqvx2NdufF1QO5aLtB92k/YgIZ11Kd7B
         T8EcdAgFFr4QzDuuTNxSW1jwZnWC7zqVa+zoO3mkK9a4gBBVtiaEej6deRgnOtp7SC3L
         7eSC7fAR4PTiNSDHjGW+P9ZhUlEWLqLMqaiVaoRnq3CN6Trr306y69SiXp1Yd6BJpeqV
         XNEQD/VA3IhvaIW3VkeG6ViFQfOYl07x/IT2e+LeUsX6rHb+y8sYw5bxK6pzRp3xmUpV
         tNRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590994; x=1798195794;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2EJMeFiDcNNRuZ5A9ieVpCcm+Y9kan7AUf66JcQwZk=;
        b=FEQtX5I+rkPyExkC/Kh+izngnhAVxafTkExil48qn47R9vhhWd5l0nC8p+/AuOi6Eo
         p1RyzA5o1gjcymXCZrLgz8DLdRgyMBndxZb7KZmf9RaqoCvI4UZ7u9hmsCu03O0dVAww
         wtajzzDc4Eo9yP3890ByQSR/bq5tukyj2/AB5iy/y0PyDdjw7TFdCVEu+IifBUe4bmxG
         zNnC9zs50CmaTKvkH1aJEcV6PjPB6wIDAFSMqDk16M0iEHU3UJpG5ESeQIva4NQx+crc
         V1FjaXWT6Tm/oem2aCMkwl1sLHZmm4yZGJ5zzeyUL+Lr+NSoZeVbZKcTw8zDRiv4I5Le
         28xw==
X-Forwarded-Encrypted: i=1; AL+hErEhpP/9p8rpMfVtB9/fkWJuXYam18Y6HKaL9l/UxpJa6L+aS6MEcwNbIXTWO8zqTOolcN/y1zMOTzjMNHiNGqh7@lists.infradead.org
X-Gm-Message-State: AB4q+uFaYKUjNosbbNOJ3K2uKJzkPUpw4JuqpjyRMOLNAq2KqdBPMkfK
	FPhDDdaHu66oj/dTz1rj6HM8OUd5BehUH7QGSh9RANELOBG+bT5t+/Ph
X-Gm-Gg: AZFdTZcMmE/u7N8Afrj7r2TvG/5QZF1yycRSjDVa0B9Ub00p4EEOv6P3CfP8MdQz2UG
	o7XyAFKdO8kJI9oCcE4GeTU2V/QuoRxXLfl/QiNxMPl4S60WES1bGy3WLIRT12xBpwJuieqEv87
	mNqjl0AqQmxB/DdLvaEpXZUnfTcmEEptM0lfF4cM7AocFxY09AGm0SZmoYYp2LABFycwwuhqKur
	P4V1lI/uIp2uqv67w5oOOJGjQB28mXqmPKh3kx4pW2cDPmKF8XBPxf5n77RK3l+IPEubdjT/8fq
	zucHadoU8IgxJ0Zte4FB4nisppkRvFWMzCmPq79hMBre5kydvQrtOGKRndp1SaJJ2S+VQJyotFQ
	BzgwF7GnM0N7Qgjg4LDUuPb7+mAl4SLFuXvRIPHxcQnK2627LBvZV1NinjkRz3A/bjfx5uWOdk/
	vuwOrsDle+2pzrIdz3LrF7cS6MytQpLKFvJ/Muk5gF+F7UIF+7PYXiYrqbejPnz0qwbTOfy+blG
	m2m6Enmd2rJfQG+pC9C6LprKrZbluEG5QEkqVEjVs7GPWOWjz9aqshjWcpgNWK5rSifj1UOaiaa
	XePZUnDeGPF9ZzOq0g43lm0ViNpfMaELD0fHugiWsUs6n/hShfxjo0PuG9vx8yZHm13K2+n7mUX
	nXToPldw3WsymzuMMym4=
X-Received: by 2002:a05:6512:12c6:b0:5c5:4fe7:f470 with SMTP id 2adb3069b0e04-5c55ac3bdaamr1111819e87.2.1797590993886;
        Fri, 18 Dec 2026 02:49:53 -0800 (PST)
Received: from gmail.com (78-71-189-157-no2450.tbcn.telia.com. [78.71.189.157])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2085sm2388543e87.16.2026.12.18.02.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:49:53 -0800 (PST)
Date: Fri, 18 Dec 2026 11:49:51 +0100
From: Marcus Folkesson <marcus.folkesson@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 1/8] i2c: core: add callback to change bus frequency
Message-ID: <ayUPzwC-HyvIcDFu@gmail.com>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-1-778a12cfe93b@gmail.com>
 <ayGwnoIZA94appxy@shikoro>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="W4Ej2PT8noXFfLCq"
Content-Disposition: inline
In-Reply-To: <ayGwnoIZA94appxy@shikoro>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_024956_396944_102C664C 
X-CRM114-Status: GOOD (  17.24  )
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=0.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--W4Ej2PT8noXFfLCq
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:26:54PM +0100, Wolfram Sang wrote:
> > +	u32 clock_Hz;			/* bus clock speed */
>=20
> If the comment needs to explain the variable, then the variable name can
> probably be improved. I think this is the case here. 'clock' can mean a
> lot of things, what about 'bus_speed_hz'? I know that DT uses
> 'clock-frequency' but I was never happy with that name. It sadly was
> already defined back then. I also understand that this rename will be
> quite intrusive to your patches because some local variables later are
> also named "clock". But I think it will make maintenance in the future
> easier.

Just to be sure before I start with the renaming;
Is bus_speed_Hz with capital H is okay for this subsystem or do you prefer
_hz?

Previous feedback from Andy [1]:

"While at it, I would dare to suggest _Hz as we started doing in IIO (id est
we start following more closely the SI units in the suffixes of constant
definitions and variables to be case sensitive)."


[1] https://lore.kernel.org/all/ak6lWKWDM8XwqLgw@ashevche-desk.local/


Thanks,
Marcus

--W4Ej2PT8noXFfLCq
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEBVGi6LZstU1kwSxliIBOb1ldUjIFAmslD8kACgkQiIBOb1ld
UjJfBhAApKFbu6EM37awgrNMINJBqdV1KB+fI3qufMxW4OkJINT0Z7QQN3rgLG4g
tPXHHqmG+r3cUwdhr+EIdyVd2nSBhQvBgEJWZu54xNHqFRHOJbNlVGdgJ+mvvS28
2TxPARNcASDb0hPa5Ao4Yhre9yBWtE13UjGAyskd5DelfQ9V/KvgXJpSPpu1vKxG
ln6GnTXxxPNekcTxr0IgU/bZgKRnzgLdTfuRawfnVOZ4M2Q9tD65brc55wrx6rVc
fNgtqOuXIrRjQYx8KK8GDGPTNpzxvcjIfvnvx4rMW1A0AhklA2yyGrsD6oIEAFc4
YySTI09HShVBPcihX0tqQik/j/vKsvzXWCKVQ0c049bSxnC2vih4kZk4FdEd2gcr
c/0Mm4jpT3KTM/BeO3tKooRU9xBWEyj1qWTK1jr4QMIbuOV3Die6V4M5TVPdjmsi
PBiyP6gSiulGQiaYjF3HZuRR31lyGS07PDgTXgdzb/7CD73BHsJcjs1p7cuSPNN8
JQjS5jtKTciYVMmkzWEV8jZVz9vK/HoBxDppLWlgdczeqdD37ADumCvZ4I7TU2TT
TOd+hBCqbL31lU0K7T6bUkShSN/YOKv4oMEKvbKNAtwQbXMbDJ0uDlTI7DJQ20hI
wfFT76qwis5Ar3BFJKtapPdYuuDIcPWCn4+lcZm8X0QLDgaIEsc=
=E4DG
-----END PGP SIGNATURE-----

--W4Ej2PT8noXFfLCq--

