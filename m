Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91897606A684
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jxyA1o2v;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JaFr5sDA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uLwkAfN4RREdrknCiZ93D48D1lMNUJbFSocx99DZ65s=; b=jxyA1o2v21pzrI4Yjtqjgtp4NJ
	NWDzcgF6jEdYkMpO05iWVMRVwdCFCPxnHSOloGwipDGC3bhSU+6LuNPhU1J8xC/wufc2QiVRvkn9P
	hiuWE2Net0b0aXZrG9mF47uPrXFTtkoEl2UW3DWMPI7q1bHfvAcXHYBeuGOpiyHQC0BcK4lHGzaSe
	89XXaJVXI/10qb6lI1E7klZTWmv3MVA+zBJOdQyOne23ZfjWLkmrA48xk0+IVJGMki6KOmdhKNHV5
	xpnndz82kq4ZU7n6MyY05SS2p7X/E7LhSWG9cjQMTq97tJwY9qlBHokHbRH+kb5V7MtFrkRKlUf2S
	rSIWy22g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazcw-00000009vcl-03vP;
	Tue, 08 Dec 2026 18:09:22 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazcp-00000009vbB-0wIP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:09:18 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4aa5833c263so105707f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796753351; x=1797358151; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uLwkAfN4RREdrknCiZ93D48D1lMNUJbFSocx99DZ65s=;
        b=JaFr5sDA+ppCIp5IaFBmj81KhkEm6yj1ZmmyPVxOXFSuJKd9699jBU9gSacof5QFzc
         sY/Mo8tIfiKhj/IGB9z6AcgGSIZsXasbYbksET2zSdH73WP1wJH3uCvu2snGuffHx12x
         KNlyAcUKqFm1H72KukxqjgGQCdB3ZCG2WwnzymmUi1dDHG72RD9V6kOGwrhHm79T1wuO
         P531dQ5zrZMHAbPeKIL7aF7aI2XNV23+vuBXDO9J0EOngbK0PJzJzQohSm9DRaiL6Qrd
         xma2+Xbb8TwNoyi88JPtKUf4DX2kXZAAArvfb23p5uJF3KdKPRgvAVYhdxlhuo3iexE8
         p7Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753351; x=1797358151;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uLwkAfN4RREdrknCiZ93D48D1lMNUJbFSocx99DZ65s=;
        b=iz3wCRZOVBtwLhcuwhly02ke7ryJJm02FfAb+bdMIb7e0TXidKV0+Ez31kob//zkZK
         ZsEZWNRqJUC6BjmtY/PwYhb5+/PWpldznjjBbjivcyrxqH2unv7chiTIJnYj2p4yQYG0
         WIZURWf5+Cz0JdiSW0AFjFuKBVCDhyBtUssG15U6wVqaRdJVZqTO+1Ho0D+l+x1rNctk
         FMLtI9m+LU/s9kiWE2DK87uP5iKx+gXkak3zOhxr/jQ+tQBF/e3+a3cWmzY9KJKkFOeK
         25utdzHBNuDKQ/tvJ7btoXxN/pWi5p8fSCMNw036RsQmEMsxbXVKcXjCrw1LF+WUtnJ4
         hjPg==
X-Forwarded-Encrypted: i=1; AL+hErFOcWWEZezNBlDiHMVMvNom2lyGOuNE44ZigyvbGXqP82aj5qoPAJ8CVjPgft8i+eY/YYKABHdgm1QVsPIaX0nG@lists.infradead.org
X-Gm-Message-State: APuU4Z/YIlXohVh6tw8LPM6C6ZdN0bLMpbpTa45dTCFgHcJdhs/2LOLi
	W3ZODCwRUDQTK+FXCtslylJBu3WsRuAeQvK+Jh1W1GNZ09cjoWdADiZqjaC2p822dc4=
X-Gm-Gg: AZFdTZc+sa9tvcA9Oizaln4+CCgxHue7QI9N/6PcVohwrOIlio6IuZGTQpCcwbfzRrL
	Ry+nhmruUfTTwYkduvO6DKlhWsbMgqgtTrrhnh59kACPn8SKIw4JLFzrUaaBNNDH4SUcjN2Ip/M
	0UHzPxHTGjJ9b1fey3w1drnSDKIBV+0ouDczGQgLpXnQVlxV4ywHxkKjxpQnB4uqEp11kLks+no
	ObXRpfxMt7DwHP8dLz5ki0IvQAZA/T8VIzpolvt1DxcrlFdI+CS5tk3aMeH83rQu3ly/aaWAECC
	tQYs+5uTtBzCowmrUnMpfFpHq2IvyCWv9KWF5azH4hqg6Bz25gaQxhKWHYqXUmUzpNfZiIj6U7e
	ue5wxGeZgW+MUWLN2NtQcJey+XzOqugb9L1YVcEagS+TNcG9BAAPBEgeP0+rpDLh0kiRTk7rCkq
	xiXAZNgqfYkFk40GxMHqZGuW2a2Kxiqs7jLl1XNEZoM5ckgre7WKrc6BEr5V1Lql0P8fBT0wlO4
	TR9JS9g1gAfkQSFQ7yFB/jjeQsDevSXRyOh7P8spNaUqaMQlrXk0frIEgRCr6P0A0x/mXAYXBmJ
	47aJ02tTIGGZvCdl6gvejkHUfLUm2cQa5lvLSy9EnFjpIdGKOvQOlNI=
X-Received: by 2002:a05:600c:3f0d:b0:4bb:76f6:d23a with SMTP id 5b1f17b1804b1-4bc0ed3d1b5mr2615025e9.21.1796753351096;
        Tue, 08 Dec 2026 10:09:11 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc0eca7d13sm3110875e9.8.2026.12.08.10.09.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:09:10 -0800 (PST)
Date: Tue, 8 Dec 2026 19:09:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Douglas Anderson <dianders@chromium.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Lucas Wei <lucaswei@google.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Joonwon Kang <joonwonkang@google.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Subhash Jadavani <sjadavani@google.com>, 
	Peter Griffin <peter.griffin@linaro.org>, =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, Conor Dooley <conor+dt@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Kees Cook <kees@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v3 0/4] mailbox: Improve the mbox core then introduce the
 goog-mba driver
Message-ID: <axhGlm0Ju-qFYsfm@monoceros>
References: <20261207221902.1761867-1-dianders@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="u373kyqiogp3jmtj"
Content-Disposition: inline
In-Reply-To: <20261207221902.1761867-1-dianders@chromium.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_100915_278304_A7B0F4FD 
X-CRM114-Status: GOOD (  10.43  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--u373kyqiogp3jmtj
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 0/4] mailbox: Improve the mbox core then introduce the
 goog-mba driver
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 02:17:55PM -0800, Douglas Anderson wrote:
> - Remove unused headers/macros, add direct includes, drop double blank
>   line, use unsigned loop counters, and rename platform_driver to
>   goog_mba_driver (Jassi).

I guess due to "add direct includes" the driver grew an include of
<linux/mod_devicetable.h> in patch #4. That is wrong, please drop that
again. If you want full IWYU only include <linux/device-id/of.h>
instead. But IMHO better rely on <linux/platform_device.h> to provide
of_device_id and just drop <linux/mod_devicetable.h>.

<linux/mod_devicetable.h> is a dependency hog and I work on deleting
it.

Best regards
Uwe

--u373kyqiogp3jmtj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsYR8AACgkQj4D7WH0S
/k7s3AgAt81JPq8V7E5VAX6lKmUxK9/UWJZHhq2d5+JgVgxfjP8gHtkopF7epleh
qzJ4ODeyuRqv5NLBbAXSRQ6Lu7EPHFRGvBw53RTexqvpSNkecoQG9OSa5tnklIHW
YoXs+KhtBUt5Z/bFGSfwiURj8ASPA53MW6fAZYX3qjTHH2AWbyQ3AQZwLV4vch9Q
KYuPqKRyfpvDCvnw8mQiM2sgvgH7ML270RyPMXj8uyuAEM3f/gKz0fDh+33kiGRk
udc9YAfHcJc/chvQ/cVqnBjp/FlSKifzJeQGHtHRpnCxC9KMsANgfBpQF4xpT1UW
BotxuTTh6P/ih2egJgQF43iXZ5UWqw==
=ZVAE
-----END PGP SIGNATURE-----

--u373kyqiogp3jmtj--

