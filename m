Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD31606A6B8
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=msWlWKP3;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NF/h3KMH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=; b=msWlWKP3+YvGU74VcJBuX69Sjn
	gDr2NQIeez7nIXdkdPhMS3oQHLQ8Svr6t2H51BGCE9h4T/jAsqWmxSMW9ijMnAGirb5oJIDcFuQVu
	307VvwyeqhNi9Thbc40BMkX/Udq7Sm4LITn4s4SYYp8Ax622gvn4JLUgEyBaDeUpMtJ1NUxjjYITY
	OxK9SRhOL3gVOpk+zt1HKU90nL3ztjBWn5AtDh3O1heIEkJ6ho1IXtoBeQcvghyrw6SA5hHyVfyZr
	DiL7Pva504NTpo6wLvnRM7mfNNpWjPNf18o3cRkeUI1YLBybjCa/aD8i0njXstqCyeKuKxuDM4DnG
	T0XeXitg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYdD-00000007RwX-1Kq0;
	Mon, 21 Dec 2026 08:20:31 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYd7-00000007RvK-47BC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:20:30 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso39127095e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 00:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797841224; x=1798446024; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
        b=NF/h3KMHuw0knKXglETEKmf3It6tyhud3xWnMn1y51iSpfo6fhGPpQrZecQeGg6SJN
         W7p+QDWxp7xHyv0TPBR7Q5Yo5yA18nR1YMxhdUUQyJvP3EfVcowYIJCWvV6edEoGjza8
         RZP/77dnTtgQxWAWYPxlcgUpM4DecDZsfKzH9TESWtz83IM7nEw4VCxXLozLso35/EZX
         U5eZdElY3AcAzSiUPhJZEZnEbGV/dvT6OqI6kvTpf/Dw5JgV2525hhnEW22uBziE689/
         /vIxRB3YRUHpZfAa6CvweXSwiHLv7hUs1GI0h36YxXiHAyIYhnpTj+nHHXjqHRdNQhC8
         CLKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841224; x=1798446024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
        b=fWA/6dGt1zoU5a8Yr7VHYv52WSoJ/NZ/jZpGMsKMFTpZn+fRmOEQb6zgxFZ5BLSWP4
         tw8jr1rVWEA6zZE8ThU+xF9pHbTtzE1bqR7ZE1xu08pBosw2I+6oUSo1PbLmXdMLi0wd
         foIG2vsOi7nB7/F/iCrG/AGm3du9NypB1Xv0nMit9x2uiyHIwttPyvKew5YrNrvhjylK
         VImLwVxQ7Vqo4UINppwuxYVr3tIe9zVNbis2zuJIQL/CEC1MQ931VnblarBIQaNs4CTe
         4THxSoTiFbD4dKPDLEgqLsCHZs2J0Zof8cPrim6Un3wFS5S68O2yVDcaUNHchcjCaMy4
         KoMQ==
X-Forwarded-Encrypted: i=1; AL+hErH3/lZiIqiEonBPhWGUZ4VtBiWOsOoQxW/tWr4yA5rffZSgRYwSPXp//o04RQ07nv0jHD2MRGMvKWF0THdtz3QY@lists.infradead.org
X-Gm-Message-State: AB4q+uFWcczsP2cpP6lQIhTBDwqerZkaZ1AMUQbezk7/2s1bqS/+gWnW
	wA+UKy2bH7ECPa2xrZrUwh2p/+BfcuB9oLntEbdPJ+KCw4ButKvdoiqmbbOhBpPQNWY=
X-Gm-Gg: AZFdTZfFNB2egB54tutl89L0o38MzxH6ttk91T+7WgNphKiEirQe2YVBgf6ghdzs7jZ
	GBrVjdlubVklQlzzomPEdqT1zO6hettlW/p/giBObbrN/LGFLu36gh7G+ruS8cv2XMdBxAh2XCz
	gD2mX3ChPvp0fI65aWqMRFWzfMWypMkjNWCzPkitmwsgG5PErjbFvufMlba2Zt6oxFy1TCYUR8G
	irxHTlJeyXE+JHuRtNIQ50XLCqmYb2IoJV0SYfVTgeMt11YQbFTSjqF6lC0/QiEfZt9L6k2m1XD
	+v18KilDu68qIX4jesidcbsWOui+phnwrXIFmSGYxHw/LtRWEWCZ40CsfM9EJlJvpB/UvY2a0WD
	9i77/qA8aSd8TJDaV+r7uISbA1+yoiTgpYN+gfkXxbmR2xSBxPlHHjJ54XObb3mb8gVBPcwfmFM
	MVJFkRpvqJFHqcLJHtbOUe4XMDhbjWkYVi1IkMejtD2O0UE4tPsyp/12o9lPWCOStI5BZkMQNp8
	kRSE5m9JwaTyvBtD0/YlONQ3SHpWOe55hP+UMTW7Jq3Bew8x1fAC9SfLgJFiBnWQ30+gVg8ApKk
	x9IxNGCl8IIYId3hlOMh55PEvJIgtYC2T8qxeNkP5jMnNa48hGukVoaBrF/WRqXdaDVPlBpcWIh
	MKC6/73tmART4C/Nrz9Q/SMMhErp9ICT4WN1D2w==
X-Received: by 2002:a05:600c:e551:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdb2590182mr79316745e9.27.1797841223733;
        Mon, 21 Dec 2026 00:20:23 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm161615845e9.4.2026.12.21.00.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:20:23 -0800 (PST)
Date: Mon, 21 Dec 2026 09:20:21 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Stephen Boyd <sboyd@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev, linux-clk@vger.kernel.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
Message-ID: <ayjgGTXc-0aznhDa@monoceros>
References: <20261220222937.3460442-1-alastair@d-silva.org>
 <20261220222937.3460442-4-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vwg3urcuurkxt35l"
Content-Disposition: inline
In-Reply-To: <20261220222937.3460442-4-alastair@d-silva.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_002028_511757_BB7A61AC 
X-CRM114-Status: GOOD (  15.81  )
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--vwg3urcuurkxt35l
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
MIME-Version: 1.0

Hello,

On Mon, Dec 21, 2026 at 09:29:36AM +1100, Alastair D'Silva wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> as that introduces many
definitions (and thus build dependencies) that you don't need in this
driver. <linux/platform_device.h> already provides of_device_id, so you
can just drop <linux/mod_devicetable.h>.

> [...]
> +static const struct of_device_id sun60i_msi_lite_of_match[] = {
> +	{ .compatible = "allwinner,sun60i-a733-msi-lite" },
> +	{}

Most of these structs use { } instead of {}.

> +};
> +
> +static struct platform_driver sun60i_msi_lite_driver = {
> +	.probe = sun60i_msi_lite_probe,
> +	.driver = {
> +		.name = "sun60i-msi-lite",
> +		.of_match_table = sun60i_msi_lite_of_match,
> +		/* Power domains cannot be removed if in use. */

Is that something that the subsystem should enforce without every driver
having to set this flag? Is this a good enough excuse not to have a
.remove() callback?

> +		.suppress_bind_attrs = true,
> +	},
> +};
> +builtin_platform_driver(sun60i_msi_lite_driver);

--vwg3urcuurkxt35l
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso4UEACgkQj4D7WH0S
/k4ouwf+NCNTlsNUekQJK0XNHRYgAQMR+37mQ578y3n6hcNA8pvK0iX2//dzATzY
86bD+jKlCwJ6a/oNamm1qbUiXPoFDBOSe7344T8F9Ciak0X9xSVJsbIHrxiTM99U
6mDOwYINhf2EbpLbq0fXrDT9mwmoqIsn8MmJoIP48tqHSMi6YyOT+n+Nr/VPJtaU
3s7lzoTqsBoiHMfzQdi5s8k609gRJif5EjYQd1wSltWuBnZ+h62z25OtAL0178JU
Wx2xVTKaLwfVwo7Wsbg/1nSBzzJDuvgjVzs/BbhoJVqwtZbv1iS+3K5vvUjDa7EI
KOzJnYYEE7aAGeL+bVxzfOaML7dOKw==
=3obn
-----END PGP SIGNATURE-----

--vwg3urcuurkxt35l--

