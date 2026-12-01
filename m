Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E5C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xeOlWL+X;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bu38noWp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rv2Tq0SGew2gYh1G1PnFIc657Mxfp0oHuepHm3mJZdI=; b=xeOlWL+XYWRUWEjb5Q3gk2+d+w
	MWzblKdclzPZ0dmlUPefYQw8MaYxWwMK4A/vCwOePmgF1zdHTGyDVhPl7gpea0bO4ILT9NFKkvSY/
	LLPrgJ6+X0qmYJ1w51KzLbyR8hHz6ITIiNZIV4nTv5iFBbfItZGh97zYLi17bsD1AjbfmNfYwRJfb
	GhTI+GtUuDbfNbYtoNU9XuiNaCuP1CiM4pVDKDzISWVZSJBkWfq4WW2vka/Xk1GpEZUoRnW3wa4vl
	iSzqRnovHJFyFuszgHOzd3EQhpUtOE0S9lY/Y+IxgJTIUTB54wBOCUNy31T9C2xk7M3d7eCk51pad
	5wgemUxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL3T-00000007NKb-1cTM;
	Tue, 01 Dec 2026 10:25:47 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL3J-00000007N9l-0PV8
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:25:45 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4CF1220284E;
	Tue, 01 Dec 2026 11:25:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796120735;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rv2Tq0SGew2gYh1G1PnFIc657Mxfp0oHuepHm3mJZdI=;
	b=bu38noWp7zLH0kswKMDsR93VtOs/YMuMRpU3qBfx9olIR0nNQoXRV5V6ylojHt4zOsZgTI
	Z/sMiHrEkycIt2HbiiyCYVUHoWuFnm5GRWRnOKct+RUxQHhKmqv686Si6+HcXNKq5B/U/m
	7hnIAXtIqhKI3DE7t6XxH/nJSKuuw3B1XJAOW5Aq3jt5MeBCLl/AOJJVmqSdvLGu6AbsMx
	CpBl+Gv9cZU7xMPocW6qqTAtcW3edT16E1MWq+79FGYykItIkt/m+PJLwXGi+X+hUORrVN
	0Df3UKY0uzCTp7oZj4XPbPBRKW3erBFFXreIaqUXDQIpUqQo0o3HjtoXWS+tSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796120735;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rv2Tq0SGew2gYh1G1PnFIc657Mxfp0oHuepHm3mJZdI=;
	b=fezKAwgNY7FFPUPCXd8R6Wyt3yqqzQaPyAQKVsYBhswKI2slTAdZnt2k3RG120sN1K2+bv
	6Ac4JRPb1XW1q0IW3Iazm5vFLC0Gi1XtVy9Duo6pGa0I8FAGiA9xFhkwQJo69YT/mxt3ex
	7Y4h9dX/643ZS8TEwPggJxvw/WqB83TUdCRK2+seTXKPi6EEnVWa1Gbar1YUh3xtD93UkZ
	GVdksXd5GVVcBp0tQ0XBEvwFF5AJvg7eBX6cx0pqtmjg4Vumuw1yT/Ic9CDtTbTh66u0LI
	coYdJNPSnp5eXnHhfmcGg5nQmPkwZ7Qva5a59Nz7ES5p+sGz7EfXqmbhRIVPrA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796120735; a=rsa-sha256;
	cv=none;
	b=CA6jPkasuNf0Zqgd0IlAe52XKAxkbqiSYO3nYkJ/qnXsMlfues89C/oC6RjeTLjpah0Hjk
	8uXnpa3bK3qqAD8nBIdTeC7CCRmEwh/04yzXBzyr8rR893YaA+AW1IuMiyJPjRnQTP0rVf
	llvWRoUk6NG43HCQl8xFkEx7Wct2A7dL9fEhY73IYFI/cNm8H6EqODKweYFamJ3iOoTyBA
	JQAtR6dlwInBnowgqYL05KVZAYnbI3aSKJUUHJUa2N+N+odN1T6oIh2BBl0G7a4oJM/vPT
	UYnz1QKa7ZKauFH+Ihl/lnnaHGJPnhEBS3+woSDIWx/i0pnH/ojjj4FkbPVWcA==
Message-ID: <bfa45b377cccdff79c4d739319c756dcf4b41a31.camel@pengutronix.de>
Subject: Re: [PATCH RESEND v12 2/3] i2c: ma35d1: Add Nuvoton MA35D1 I2C
 driver support
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Zi-Yu Chen <zychennvt@gmail.com>, Andi Shyti <andi.shyti@kernel.org>, 
	linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
  Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,  Andrew Jeffery
 <andrew@codeconstruct.com.au>
Date: Tue, 01 Dec 2026 11:25:35 +0100
In-Reply-To: <20261130032346.1720769-3-zychennvt@gmail.com>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
	 <20261130032346.1720769-3-zychennvt@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_022541_867479_C1227ECB 
X-CRM114-Status: GOOD (  14.42  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mo, 2026-11-30 at 11:23 +0800, Zi-Yu Chen wrote:
> Add I2C support for Nuvoton MA35D1 SoC.
> The controller supports standard, fast and fast-plus modes,
> and provides controller/target functionality.
>=20
> Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
> ---
>  drivers/i2c/busses/Kconfig      |  13 +
>  drivers/i2c/busses/Makefile     |   1 +
>  drivers/i2c/busses/i2c-ma35d1.c | 800 ++++++++++++++++++++++++++++++++
>  3 files changed, 814 insertions(+)
>  create mode 100644 drivers/i2c/busses/i2c-ma35d1.c
>=20
[...]
> diff --git a/drivers/i2c/busses/i2c-ma35d1.c b/drivers/i2c/busses/i2c-ma3=
5d1.c
> new file mode 100644
> index 000000000000..29bed9eb28f6
> --- /dev/null
> +++ b/drivers/i2c/busses/i2c-ma35d1.c
> @@ -0,0 +1,800 @@
[...]
> +static int ma35d1_i2c_probe(struct platform_device *pdev)
> +{
[...]
> +	i2c->rst =3D devm_reset_control_get_exclusive(&pdev->dev, NULL);
> +	if (IS_ERR(i2c->rst))
> +		return dev_err_probe(dev, PTR_ERR(i2c->rst),
> +				     "failed to get reset control\n");
> +
> +	ret =3D reset_control_deassert(i2c->rst);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to deassert reset line\n");

No reset_control_assert() probe errors after this, or in remove().
Is this on purpose?

regards
Philipp

