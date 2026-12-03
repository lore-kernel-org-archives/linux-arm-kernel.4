Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA60606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 08:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aE1EZu17;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WlG+HZJR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2F19wiaAfSjFS7PvjmPKqnwUKID4LyPUGpN7XSir5zo=; b=aE1EZu1767HXY0Uh71xKSuxJUj
	J3nIZL9FE/FXedWwWqqiFqtFw0QDVhcJYV3+b63M/PW3IxosTXK4u4euFVTTAX8bJGz24RyUs2ml0
	xWBaHDqzXplL11Xd7NAamdqRk/+0ohgQnDAAlDjQR0QR9nMHnvnxoKSVVw8kN1KwvVlh0cCS1LDlL
	qmRxCkB176UmRtjItTvIP0cjgteWpiJkcXscCgO2p/6gjaz00JnkLiIHNJtz4YknF935QJ/2wMDRN
	G3u7A7AEHi/Ne5KHc/zyck/0CgDVN5pg2ucQvmXnMoeRYgRTS/yTbQfe5ldTq6N4S1Pc4tI+HBmAB
	Zn3PbEBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2M3-0000000Dsxm-1BCR;
	Thu, 03 Dec 2026 08:39:51 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Ly-0000000DswP-2KIR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 08:39:49 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso12564355f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 00:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796287184; x=1796891984; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2F19wiaAfSjFS7PvjmPKqnwUKID4LyPUGpN7XSir5zo=;
        b=WlG+HZJR4pZgwECebjkreDEcdnmY2wu5Ks3dEKgwIo5/jDCq/8QzwyjKXDFxfVJRIv
         PaPn20AHKD0apWokqoDGUFRLPfOHlLLImmLytNiULlGC1Qj5rTBGnBwUat2UEBlXf0U7
         vXFX4DwS9Da6JYn0wQOnD6j5xQ5ezoI1b4wjYyIdt7zxMjFXJXAGlheMA5DcYAEEt7Wi
         Wb6Q8gMZ37S9gJ9T4o5hUaDrLbte5aZWCNWG3xTL4/RLgJg5an329CdY6kZ6piWyqIES
         kG04AX7x99EDyyEFfJOaNQfdJEOdWQ3XJelTZxW0sf3le29g/XLerQMACcWGCCIR16Vf
         rsbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287184; x=1796891984;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2F19wiaAfSjFS7PvjmPKqnwUKID4LyPUGpN7XSir5zo=;
        b=pK4ajpWZT6FOpLUmgladbvGjs6ZHulRObVUu8rKIZnRJ0EN8kEenbsYMk2KiTs9+7F
         QrT9/Hu4wafAY35eyBmN9qwgJ1M2sOElFnCjBFqU8UECRQXWItPDbV8bqYLoCHPlhSVk
         pGlVJIM3eKrDBkv3bmylUeflKxm7nKk6urg9d+Xx92yELAzSboXsMjyAtcutKIvKahy4
         vLorN17QRRmTsra8jTRa1SEnUYe6fttErbH1iiZeQ31Fpj3eWzudAAhL91MB7o4xXXyf
         5tfpFcqfNqdtIkKJowypfg3YOPLnHk34o03QIG9Q6fg+pS/HVhPQPiGp6Q/R2r8E5utM
         A3qw==
X-Forwarded-Encrypted: i=1; AL+hErEsjEX8WqeFvefzMF1IDgwrkm0yQPAd4yE8NxNgxWUuxNMGyEMsAhOFn5AVD/mt6U7G3tLWS/Vgww4OBxzgtU2J@lists.infradead.org
X-Gm-Message-State: APuU4Z+VIgT6czZjajw5pfmuVqGsd3olOINnnso2mzT3W9y9QFDSlU6J
	/VmT+bND0KqoQR3TxHEsfD0AH52jUr6bBl84elKjt+1uDQy9IVdWlUPv2pesK1Bf3Qc=
X-Gm-Gg: AZFdTZeaE8ceGG8Pv/SFuD3XwMPoLd7pPsL0jELIRfQkPe0iljgMhhBs+fDZDGf+RZN
	gymuVxK2QfJnzKM5qHqil3hAaL8ucWOLy7JREZbZUl6G9A8S3PfZWh+qV9ryPnrv6NUFuoF2SSB
	TZDvAIiGpCFI5DiBqqpzNAMFRpuZZiXwzlve6IKR3SdcY+EFAulrKRe8cS6M8Z7M0c9Wr1pNIFd
	fevRkkVDlKMjQwgWYKEtu5iutzOOjjkGoPM9ATUP/4ECBTaRvg+rsBSmW8R2jDPefJ5h800a1nB
	5agtvFVcj/UfqXumzjYfDSTct/3osMgAGp3QyuW84MvZG07zQUzHTOsYeMAhzvhZ5T1oGqofF/G
	vK1maZtCPvG8KPQ5PZ7drYn/hlIIrpc6V/onwlznBjucIHap6rR75WiCz7oCL9UlwxkKg3vuzPP
	ZIw6meoLLGt5zFknRwFIp1G2fwH6mJ7Rt2ZsqqEbl0Yu+QwH2krkg9GJG4q8ik5kDH7WDrdJQmc
	X//LpeuRKPbbd/FFbpx1GKiBPCLS6HUlKlejQXDbBZR7emuE+nXOsPU/oryiygDWJyrIa4zL6AU
	jodYvb0obNprXggY0lQ2YM01lqsdrUOfbRInPAf7n8vNuGG1KgXsMxhQk9pkrtLXj0aw5mpTXzw
	B9OkJC976yHU4Oyc/6+1+F+uXdVZwY9e7ZY8=
X-Received: by 2002:a05:6000:60a:b0:48d:f99d:a0d3 with SMTP id ffacd0b85a97d-4cec7f28e9bmr3290029f8f.46.1796287184324;
        Thu, 03 Dec 2026 00:39:44 -0800 (PST)
Received: from localhost (p200300f65f125a0827810b02e4c0a7c9.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:2781:b02:e4c0:a7c9])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4b70c05b9desm58932608f8f.54.2026.12.03.00.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:39:43 -0800 (PST)
Date: Thu, 3 Dec 2026 09:39:42 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>, 
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Heiko Stuebner <heiko@sntech.de>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
Message-ID: <axEqRBm9EJc4PtVe@monoceros>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com>
 <20261203013324.30650-3-gianfranco.mariotti94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ij7wcdqvnuenaoqc"
Content-Disposition: inline
In-Reply-To: <20261203013324.30650-3-gianfranco.mariotti94@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_003946_604750_1447EA6E 
X-CRM114-Status: GOOD (  11.18  )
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


--ij7wcdqvnuenaoqc
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 02:33:24AM +0100, Gianfranco Mariotti wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> already provides i2c_device_id and of_device_id and does
that more effectively than <linux/mod_devicetable.h> which ships all
*_device_id structs and thus introduces a bunch of unneeded build
dependencies.

Please drop the latter, also because I work on removing that header.

Best regards
Uwe

--ij7wcdqvnuenaoqc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRKsoACgkQj4D7WH0S
/k4h9gf+IlIsuGdyjRYqoEKc+uXCCpEn5llQw3qqecOFV5KmHh07FhkoIZkhwBK8
aMidWIiTEulis6aaOeXTMha2MhNvAFfZoKTJIODpX2Zo/Q9EgZt+7jgjJucTe/qN
iqU7EPXwg12misgANLejFbflGqruqnEr6dBMjNmd8/fGgzH36EZfNYvkxO4kW3yH
ch+23kKULc1lEkY1Js/bZlakvkduTvL15fFt6vf3sNNnzz+VuYHUwIZIL+o5WpsB
lSYqhti1uHtir9JzyYASk1B1DSgw2sgYHABhGwzzdt2ZPMYQrUkT33ys6PKuUGQN
zvgfXuahWmktk86KWL5KSfiXBfjghg==
=RUU7
-----END PGP SIGNATURE-----

--ij7wcdqvnuenaoqc--

