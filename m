Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA51606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fncMymGU;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HuyJA4aJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YyO8P3EYHEm3a26TWLGtZkPjbjqK8Lo24ZAlxRf0jTs=; b=fncMymGU9WkNmA1GE9rsReZpjN
	Sf1FYItAWxP37jVTVzy7gs2qZzH/TkfVrv3pVKK17EB1M7Wl3BaOzl1CjIMRSoifMTv30pVFjJgIx
	ICsFG5LUvWDmL64zC4Z6WVuDkIMeimZFWAMwB11ri7r+xWtfta5eKNLjyTQCDi2V+ZWweuLlWFVd+
	Cxf0Lgs5NNTMwMuY2gqOzMBFFba8qa8hnwIQndhVbDfkQPLM09QxXPDLYUAUns4SAkoK4umQeDwUH
	zXEVBbRMV+y+a05y+zgh2pOoqxb44gY3ZRbmZ1JXrEi0DomQoioIuc2TiGPSmMmgcE1A/aCMmW5bZ
	3o75qEuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0qU-0000000A85D-10z7;
	Tue, 08 Dec 2026 19:27:26 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0qP-0000000A848-3oXI;
	Tue, 08 Dec 2026 19:27:24 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D569E200F7A;
	Tue, 08 Dec 2026 20:27:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796758034;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YyO8P3EYHEm3a26TWLGtZkPjbjqK8Lo24ZAlxRf0jTs=;
	b=HuyJA4aJ1IU0ZjswBWKLgYy91G9gD13X1U6e35isNK05t/GrJIgPcNIQGYCCdFYTu/tTWj
	w1dqidy/IP3hNgGt5sM3uhRBNQfkBa7+Lsg8+ZM/dxw6LgYTGOuSqJkPxuRvQY9GkjUdBc
	YQg3mPIM65etVT/zqv5LZgNg+XaDSkUZGZOgWGHOZcopZm+v43pDKckGavdHsYNzVjDt9S
	lUXDzai+PV039XpqTr+Ok0T2YPpiL0CxyS2fjeWeIpJMiDyEiJEOruMDU6aWL3c9eRl2aG
	cJwfFWVNNbJa4He6yWUcBPwDHPAYh+nR7yX+LUFFfxqL/6YNGa9NDxg+aLx8SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796758034;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YyO8P3EYHEm3a26TWLGtZkPjbjqK8Lo24ZAlxRf0jTs=;
	b=KB7UKLX65y28V4BPaO6FOf4xSzB8Nnwd/X4CuxXFTAQ8S9041cj8SFBG59OUtYY+xVpVbS
	VYjQQOCSX4zfEgdVxU9a+qkhQi2O7NRUK/Ao8VgLsrdsst9RXKOU13MI6cU10KO5B39UZs
	+jxbjj5+0oxC0IHTi6unY764xvES+HTr+ah8YF3FMUwX/y00cOfWpRxWBV5hjptQ2Zjdur
	9A+6G+3qHsIk8sgeAAlffUpN4OOZVdn2nwhYHPs3MIpshVsnYyVElyhy/3uTJxxrcHP80g
	nHZ93eXIullCHMZWtw54Z0FRvhk/3BBR8wNyPSwM4jIr6CWlCe2Fnm9052VlXg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796758034; a=rsa-sha256;
	cv=none;
	b=Ls3QE1HYonvSfR0Bk7GzfRMhneUr4ieDzxlNflPPAIJs0Rr7LMQfxFTnMt6gjIVBACY3C7
	48qjkNFatVjcfgWx9AS8q3l5gHmjrxEMLS5ND4xKjPLdlIdsHu0HX7XP41Wf1sioYxetDo
	bUFHy3ilnx/tDYUoYpUSCA8cDc7B2Y6Tsy6ghgDB8xypsebbh3YugR/Xg2uiUZ1nEqw3G4
	IksRZ5hoSRU/V1ld5QFOhK9cQMSds+a810mcLSGPAqqGSdX952nOsn98dm4iQCkKMgkfY6
	Qak6GO5ygy8CnPuvDrel39tO/fqH9VviAGbdukWvQNAumBauDbui4xGXyfmOlQ==
Date: Tue, 8 Dec 2026 20:27:13 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: zelong dong <zelong.dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vincent Mailhol <mailhol@kernel.org>, linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org
Subject: Re: [PATCH v1 0/3] can: flexcan: add support for Amlogic A9 SoC
Message-ID: <20261208-enlightened-stalwart-trout-9a49e9-mkl@pengutronix.de>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ik5ulhrfhcv5xzdl"
Content-Disposition: inline
In-Reply-To: <20261208064513.857997-1-zelong.dong@amlogic.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_112722_494214_92BB0D89 
X-CRM114-Status: GOOD (  11.50  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--ik5ulhrfhcv5xzdl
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
>
> Changes in v1:
> - update FlexCAN driver rather than a new driver

Please rebase your series on top of

https://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git/log/=
?h=3Dflexcan-spacemit

pr-bot: cr

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--ik5ulhrfhcv5xzdl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxhaDwAKCRDMOmT6rpmt
0vRfAP9rEQzEZslX2SHNfMm4TNJprU07D9iOq04oD1gpaOpPrAD7BckLVX7E8o0T
Wt+T55zfXTp0KNthhYs3p28viulrEAY=
=wzld
-----END PGP SIGNATURE-----

--ik5ulhrfhcv5xzdl--

