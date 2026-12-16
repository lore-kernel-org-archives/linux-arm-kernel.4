Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1367B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 07:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BVU9RkRV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUUMpebT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RQNjK+MulIpirsR2AI3tofHCANq/Q7cfitUOKwZC8vY=; b=BVU9RkRV2jmUriV7zlmFE65t3n
	HgarJtATZEktvKrSyBZujzABofFQ4ODPJ6dkZ3pu6dD3T18bQfr1Cd+a+f2JcNt4mYwILLQ2ZqwF7
	pyDwTVxODIyHwSQ6HhqaQevz1CdE7TZWsMvEGuHeZb0MZ3xTdGQrEuvn75D6aWYYWVe3UkIrtx2oq
	58f0FKZE9XCekU68prf99BXLPELOeUkqrFdY4KawdDhz5hoaRcVZ8v1wK9pY38jqfyVd+RnQVoSUj
	w4YGu/IqFFZqPV4D40CucPQ5Xp/hID7o2mr1NdVYlrwtxS1IwxBVmAMJRncpsfV8BXF/vRuaIha3m
	fVryUtYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjfQ-0000000CqjG-07f3;
	Wed, 16 Dec 2026 07:43:16 +0000
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjfN-0000000CqiS-2YGK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 07:43:14 +0000
Received: by mail-lf1-x12e.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so1500383e87.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 23:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797406991; x=1798011791; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RQNjK+MulIpirsR2AI3tofHCANq/Q7cfitUOKwZC8vY=;
        b=aUUMpebTVNir652ufvzCivr/xKzTI0PHwq4yaKUgMN423DonCRhmfqKGEdEqpmi71S
         fKt95cPpm0NnGL5jLpZ1JiY+mgetYiodSPtSyQU+MsHpHKhUFxoKGY5VJq2cqAmbMNMZ
         LPLDhn53zOTmK1jQIqDo7Yknx71d0pj4DUegfLwzbKRz80JRpBUYFyz3MgRcq9MLndJK
         LywDOqrgR2m/JpPcE8DJWf2GmXPBV+Q1OPGZXVtFy2Dm1xl34nII8mOj/7Xu917/lk33
         lgKYgO+kvTCZqrVBFdrHg6mDu3f1RmrHVV4YRdfUg7uJRfIcVJsFDlBBhXE88W3dh5HV
         z6eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406991; x=1798011791;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQNjK+MulIpirsR2AI3tofHCANq/Q7cfitUOKwZC8vY=;
        b=cAKZyGDNr0ZLTI1z7aRVnHQBdEidkYi5j3fy24AFpaVPv3GbuPZ62usmOnONUgRlfT
         ptBZF1MqmcHWAOWdg703vCcMyfDRkLXjBiydZWVYoKviMOpkVc9v8AtYpjN6x9CuZehR
         1n4pNDnHn7Ca4RUF7oAMvsGAl4rYqFiHJdAOENu0427we7H0h/3cpU9ob6xNDy8oKOn7
         9i8cRvTjmaEQ7ASa8TEJ8IbtKhDcGYwKSL+KxiIMcJG/6u6ay7/7YQPiwspOz9ERCN96
         +7qSHnB8UbccuGvKrjcCll7BnbhzNTcB6cxmy8DQ6LbNclTl3iBFDOArqD/DMsncMHpx
         y5VA==
X-Forwarded-Encrypted: i=1; AL+hErGazjsGcn6RsUvhMxDk2yDDHrKj5qoEFN+Gq1sZCHCXXHhTjL0ClLcq7jHGcGdN1+wwHfOJRYDDI5opnMWJ6+78@lists.infradead.org
X-Gm-Message-State: AB4q+uFIpz9pFwgvp5ZqfSuhU60LhutMLBerniixxg7MNpr1i0/eeRD/
	JXzyspo6/moP1dcFj1CXcE91JPdfOYG1JgjtkXPxchHl23/Ha5IakS1o
X-Gm-Gg: AZFdTZdNb4WZAXFT4/ZWrIrNg/oCOgm2FAgXVRgI7Dy0SAW2Ofmk4HH6huxE2TuGAhX
	QTfsLoxKgRGb9Fs+0ASFR3qwfCoW84ooqwZz7u3kBLIn/E1W1DDE7Xwo5LUQjvUgJwA6OUhPjnW
	C/1bMWVgzzksEnc/vVsSHQ8Wd5oXvZLW1oTCfBDmydk/osHbnxx4W+rp2vw8ZI2mGJExuDDc2JU
	5cXFYFq9zWpHq3Wd+45hdnozb7YPUAtZf8bRzkf4L9qLsJZZNXxXAGJjfqnbEdKpf5N7o6FBrkD
	03AOKaejhfXAn16ENWjNs0fQqM6fReQSebrRC85cyZxrlOJ1QEt8V7e5eclWU8229/rAsb61LzZ
	pGx7nVla1uV/jF9B0y1TGVk2OProonqWgHGe1QH2vZadp3fvrz9U1UAtt+6I1U4dDpxx5grKmqi
	irTsQ8YfnrQDtZvy4+itI7k5t4Jj4iMpoWGUnGbD+HV3Q7PXC6X9ZrDprboK/CGG6Xrvmy2K8SN
	maWEgP7R6WRDkj2Qj3oNetolCz31YQgYuu8/Y0xh6PDEVIj39j4arHtMs7gvOUEQ0JFak+RcXP/
	qm9La3nPOwJkP91wrutB3zIFKFJ57GgIjqA8bAtzxl5s7AMAuAkLF1PHHjMxzwDixPbGLfCiXDv
	ZFZN9bTuiS+i9OaZYevk=
X-Received: by 2002:a05:6512:2511:b0:5c0:46a:af07 with SMTP id 2adb3069b0e04-5c54bede1d0mr524365e87.24.1797406990865;
        Tue, 15 Dec 2026 23:43:10 -0800 (PST)
Received: from gmail.com (78-71-189-157-no2450.tbcn.telia.com. [78.71.189.157])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272337sm1037950e87.12.2026.12.15.23.43.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:43:09 -0800 (PST)
Date: Wed, 16 Dec 2026 08:43:06 +0100
From: Marcus Folkesson <marcus.folkesson@gmail.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 2/8] i2c: mux: add idle_state property to i2c_mux_core
Message-ID: <ayJBCq0d8AGd9F_I@gmail.com>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-2-778a12cfe93b@gmail.com>
 <ayGx2ThOTEi75Ubq@shikoro>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vTvL36KTTDXmj6Zi"
Content-Disposition: inline
In-Reply-To: <ayGx2ThOTEi75Ubq@shikoro>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_234313_703494_CB0CB6E8 
X-CRM114-Status: GOOD (  15.18  )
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


--vTvL36KTTDXmj6Zi
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:32:09PM +0100, Wolfram Sang wrote:
>=20
> > +#define I2C_MUX_IDLE_AS_IS      (-1)
> > +#define I2C_MUX_IDLE_DISCONNECT (-2)
> > +#define I2C_MUX_IDLE_UNKNOWN	(-3)
>=20
> Very minor: my gut feeling tells me that I2C_MUX_IDLE_UNKNOWN should be
> -1 to ease debugging. If the default value is -1 / 0xffffffff, then we
> can see easier when states move away from the default value. Also, if we
> add more items in the future, the default value is not somewhere in the
> middle then.
>=20

I understand exactly what you mean; I believe I used (or at least considere=
d using) -1 for UNKNOWN in a previous version.

The reason for this choice is to remain reasonably consistent with MUX_IDLE=
_* in include/dt-bindings/mux/mux.h.

/Marcus

--vTvL36KTTDXmj6Zi
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEBVGi6LZstU1kwSxliIBOb1ldUjIFAmsiQQUACgkQiIBOb1ld
UjLsOw/+K/PhOKGX1Xa/dzJIXoSQAeHz1kbxhguu/QIvqlyZKUz5EYGtSkPHde4X
ZBMGZp8qRK3N2H0rMbOtVo6Su2WVkJrAxJmgNhC3NUret9NgMQFl/hiBvUe0AFh/
CT0ue1htXVX54Mni13eWsRyG6qXsOykcLd/KHfSMpRMutczm3PQG9qNdrME8P+XK
WbVCKEsgXjakwrqHmyh3kkfQEmo4RRxl0R7hS+OAMFkpeaJdpoSn8hBU7L1eixrB
MV27+ePV1TKeaB6lcdTQ3+PXYSaBUmQc+XLJTFnEz+IwVlZE11LBAp5N5S8f+fjS
QaqzH9yy/P1l/IU85OLxsrQbWPutKhlvjHNg/mfSYcKEerSClbwaJFr1QXP7ZIFi
//MFqs9lFs7JCc9sS8YJW3SaCGHFE0/ExDeQtrUz/3oC85EpPz6DFzkoEZ5V+sp2
9FhLbMJX1CdBixye/p6cjzLUQKvCtkNOKDqweg9MpLysUbnxVPAKo5OPkES93c4N
hrZzK7D46aAsemo27OAYJ+ZBHC+T05s3pOviwXRL+0YLJog6JCNudkuVm4E2q4zt
M5dFsZKznoK/c1ZwRApLm/NAULJGy9EnB+3NxFzVMGFLKG0UfcEsXsHIpkUVwQCa
kAFOLiDpleX4W6Lz1I2q3dSIkR2nSEYqNmGmiT0wfsvoUlddy30=
=gw4A
-----END PGP SIGNATURE-----

--vTvL36KTTDXmj6Zi--

