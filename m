Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B72606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 07:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4GKoRFQd;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=I1WbGQ+B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oCPVyrxk7kseKgmCocOsJvDDypLDBIINZ5t8anHnuB4=; b=4GKoRFQdmfsN7JWwtHl0Hr/0NY
	FYGbJaAGloMJUrmlbzNzo3R0eofpymAcHTvNefSnVHUDoZtQyjwKGZwmDe4n/jPFpGzy+gevakgR5
	EMdB3FshVnPXKuNsCDny3XMt0I+C21tzOCOSTh+JQ5b5pW7I83fdNQYr9vp5frl5SS2/8pIk+LUXD
	poAtXyl7DQh9yIyFaNi2QMlZ7AQEriYDqzzPPmr0m/L9VTz4qPC8k1oYIwXl6hSJncaJ2dS3PuUQi
	rtqa9qf2EUP8mZFUdan/dKECmNnRWBsIwxNdC2WFCESdgpSGN5I5NGbWYzsDa63AeCx6pzj6OG9kB
	5s3RtNBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapSG-00000008Nfm-18N4;
	Tue, 08 Dec 2026 07:17:40 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapSC-00000008NfK-2uQ0;
	Tue, 08 Dec 2026 07:17:39 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6A76D205BD6;
	Tue, 08 Dec 2026 08:17:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796714252;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oCPVyrxk7kseKgmCocOsJvDDypLDBIINZ5t8anHnuB4=;
	b=I1WbGQ+BhveOhPx99XNNUZc1dXZi/URaEN9xhTcqSilKqPHHKGravwkvqGaSetCfidOh9S
	zXpnv8s9Vcf2PK3A5izWMJI9xmWMtUUn0M0ylQLAenYPmcVkGI1AzAkqXp8XZV99Kldj1g
	vqB61Mmb3R0k7JtfikAFOCfkXfCVUlq9jcDL4pc3gJJc58gzIqR4MQiR64Dn7f5YTOK+c9
	zW5zfbwBT6Jv3Np/WVqhBjRYyY391P+PyJZBPIbEsNc7Be0xUFQxHonVgh0c0w/9a34Rhr
	Q6kYDZn6bWt3l7Oeg5mSnNPomfBFk5V93jWiOlYC8vW/KuQgzz632YxUFvtMrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796714252;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oCPVyrxk7kseKgmCocOsJvDDypLDBIINZ5t8anHnuB4=;
	b=O7AwGSINdww08rPzn2HhKqMSrfPSkysBFm/1B/7mLBhv8DdTjunLeEcsUda1sRIn8Vcz34
	78ATQZDG9CvpHYX4n4JcH5f1RQrKjfZzl0adKFdKLcbGiBDN79YheoIQv7lRWdHdon7ZAf
	klY3JD6abONQXg99CKWIqcj9IDVbn+oVMmE9FsWLVWW8UyNJFejSVRf1W/JVJTX4/vctQB
	3REaOC4GG83Fsk7sEpzkRCkX/TqIRPCP99c1xuLtUkHKpHmOPEQ5F+oQh4Tyg1trG8v6+0
	bcSaRIOuBrmBjFXwUPqO1Loptk/YSsd1qe8k6Jn+dS1l58TPtZ6CA5eyZXWGLw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796714252; a=rsa-sha256;
	cv=none;
	b=c+D88kmeOAq8oeRvbr80bxNP5Snnkju6SwI0smyzEumr1WdiUKlMW/3u6ct46NyADMsi9J
	xhSfIyuiUiX7Jc+zqjsSeWlBQxx09NLfGb425qeNQfdnHYMDaROnEj/1uI8HNSEcsuj91q
	OjtK/Juu11YjE6ZQTfYeLUrLPI5S0v2LERg21T9Y/I2K8K+c63rw6P4emvvdcmr3MLJ/yQ
	QWP3McWd5vqZ6fxJH2U89EWcZB/xqwDDyWMzP2QmbhKr0+TWCo+8zUGOKx9LK2u1h9xpwa
	Cv+/qGT/7XNVy3fhpXbdViqIGrzipE5cGXC4tm9a4WdjYGjDTyU7adoO+me0/Q==
Date: Tue, 8 Dec 2026 08:17:32 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: zelong dong <zelong.dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vincent Mailhol <mailhol@kernel.org>, linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org
Subject: Re: [PATCH v1 0/3] can: flexcan: add support for Amlogic A9 SoC
Message-ID: <20261208-solid-adamant-panda-13e51f-mkl@pengutronix.de>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ya4j6r3mrnx5ms3a"
Content-Disposition: inline
In-Reply-To: <20261208064513.857997-1-zelong.dong@amlogic.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_231736_888727_6B0C52F3 
X-CRM114-Status: GOOD (  10.40  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--ya4j6r3mrnx5ms3a
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 0/3] can: flexcan: add support for Amlogic A9 SoC
MIME-Version: 1.0

On 08.12.2026 14:45:10, zelong dong wrote:
> From: Zelong Dong <zelong.dong@amlogic.com>
>
> The Amlogic A9 SoC integrates a FlexCAN controller. Besides the standard
> FlexCAN register set it has a second register block holding the top-level
> controls (version, DMA configuration, timestamp and glitch filter), and it
> needs a dedicated "core" clock in addition to the "ipg" and "per" clocks.

Thanks for the patches! They look quite good. Please fix the sashiko
feedback.

pw-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--ya4j6r3mrnx5ms3a
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxevCQAKCRDMOmT6rpmt
0v95AQDlz724qOHQg9wRx0cbyu9gQY1sGUbZZPGm2oy8Z8S9agD+LXlDQosEOQee
9go2qHoKtW24I8A+qW9uhdGNqGznXQ4=
=LHVq
-----END PGP SIGNATURE-----

--ya4j6r3mrnx5ms3a--

