Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB55F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3zdUzT2C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=BvXEUEPn;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=czodFEmD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K7n+o2twxQ7MWAoTPIN69cQtT650veFA+8pOO6PX1Fk=; b=3zdUzT2CGhFjhYnPbekmp9bWT0
	mH/TyVeRvlmgLdicAiMHlhuY0oqrWhibb8KT5IomY4sDibr/vZNTPupVku6Pp7/oy/Z4bXgYwTEGR
	nhlt9sfZ0d5pAihgDfaA1B1fM8YFY+8DZQSotz+6slH9ZJZY6YoHlVdJ4G7E6mHa8RbXchKAG9VZx
	8l1sm92/Cce2YCU/v13pXyjTX64k44V0+6KlOsdxAtAOVndeB+z3SmAEf2HtMLeumhpp7osMLNazF
	ZabLLSodC9BvvsIfTdjoQ4mQD5EgTkBX5HFJD8mAhcEY6GibpYX9z53+O19ZWQqetotJN1efekWHS
	WJrnitdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOo1-0000000HBsg-1yiY;
	Fri, 04 Dec 2026 08:38:13 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOmt-0000000HAYM-28At
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 08:37:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=K7n+o2twxQ7MWAoTPIN69cQtT650veFA+8pOO6PX1Fk=; b=BvXEUEPn7JLqu/Kenzb+6KVECc
	Rad2yG03UKnOUnyhPJeXKKXDcSb7A1K8MWla3lDCnFsk0QaZrrsHiWdX83d3oyL8N34T4ggoCFPTl
	EsQTCO2BKXyNHbjWn3Ll342IGeubsNgGi7NYl3pY3wIkl8WXgbYp9NFei3yElmqvPMyBcv9iVCl1N
	eNT3uUJz+Xb8peHb2JJ1mcJ3bKu51Vi9EuYx3Ja3t0DA+GuW8SaziSQhR/cmgK/QFxuxm4O/u+vwI
	L50ZV3bBE8DCz0zWb7ymKBWJcw81WAZrv559VZJ6yZ/rTUhFzD0GEIav3A9a6yOQtB0IC8491mey6
	bLV2zTkg==;
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOmq-0000000EAkN-3FXT
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:37:02 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso4785375e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796373419; x=1796978219; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K7n+o2twxQ7MWAoTPIN69cQtT650veFA+8pOO6PX1Fk=;
        b=czodFEmDi1G78SXQ2XGRZtYNYmv7n05poGqD29v2kYvXF7eof6NZLx7zXorqcWsOIc
         Tq7PqN+qXLuAHNQJeWo2UMGvsCQ4d/vvFTudU5TLovZeM5Ol9tjtmsrH2e3a75SRdGuw
         zQxtZFidO/Ny2sdSU+iSBeRrJg773vNLgrluWrOeNvgAv8c5q/3BfCp1rqQGoXmfEJZ0
         GqZoXganYxHNNcCZU8vB6aH+fUm3rbs85ul5cORNW/gyqWVxN7U/mseIcCpPgvXVe+k3
         k56YNF6jJffAaFpZvTbO5soAVzPZBcAW7/hAv2bolsmEA4vMVrKhjkTHC5KJ57XZkSG7
         X2ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373419; x=1796978219;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K7n+o2twxQ7MWAoTPIN69cQtT650veFA+8pOO6PX1Fk=;
        b=IeXJ38BvNMd+DxcZOyrwz2TN1MBfPD0xgt/QOCD+5Ig9YSd+kzwk4M6S9486Adz7vN
         m0X7B9vXN5Ks+c23BbXtBoDu8JmLLyyECXPmJedCaQcpmLmq0ovSIyeIo5sPij+99gJs
         TY/v63LJD5ku/qcXD5qy/N82XaZlFWUwLVOKKxevQu0Q4MHShGwfCO5BMnyJ+qaiq2yL
         ZqAhE3ZwWVsZTOZegYMuQB3+vcEPZ/XXnhLdLmB4pxx8D2eSbgG1LCDR0MK5zZi+tFx3
         2EZOB4nnhJShXBLpRYiPqWkvtFOLXdqoRUQpxz82cTqnSeUzy17vPjodmUMFwD3OWnT1
         1xQw==
X-Forwarded-Encrypted: i=1; AL+hErFgkR1Kd/cSj5rdaJVsWdOcyl8fFhH9bAZHR7ngOkGZwDjJatCVIrkB+REZCByVJyxn3+N4LbYkKzdinDeYuO46@lists.infradead.org
X-Gm-Message-State: APuU4Z8H9OrTM5+16wWCoy1p+OiUhjvVcdd2aQ+AyGw2K7By4zU0YFWa
	Kd+Xej+3d8YFJtk7IzMTni3OIVUgkhtq2esxRUr0ATOzYst78DG3Syf7n/9LQKYwaGsimNaefrb
	AtLgt
X-Gm-Gg: AZFdTZfig3xAEZLHcNkshRkZ9otuA+VtE+HZRO7d2v6W4ShbBmZapqbJORz+Gttu0e0
	Dfr8dpZM5KZKVjskppveMl84qMSc520TW6JQ0jy0iKYls1mxbRpv5+Gd9pVsOq9vK3ayHYvU6wV
	ifZmj0LVNfNrWcLc8pL5sfOwoa8YSVbcXsm+ACL6A2xDaX5sqhwoL5lYoQaisenzvNQ1JNV9MR2
	9bGgV4v2FCIFD5xDJkHqaXstbpBTqO5rMipIA6BwVKryUb+X1Wju6JI7p6IVlMCGl7nRj9rUWlp
	VtvzAydei5E+IGTdqD8kADTYB72iCJglJnppTYXzTpCVSfiLzN6QQbVG+v2AvZkv8rWo2xYUSTB
	9Q8MpOyUKHln6tYGiIhge6hmpL4O3TrcNOE8bOD2U+XyXvDQWgChu4x1zcdI2w2fOoDUpZ8kn03
	/YECz9gqD5Lm5uqkr0t8PUCLwck6/LDJ2N8fjrbaP6YKA8F4FEHickpTBg57KWZT7gM+rklDjHc
	Y1tGoCW087OSSSCeG744wKLEVRaLerWrNkxW9RWWpi1JWzjF6VOgSpLs+TMlQFbkq0tnc1c0bbx
	LrJ6+gA0JqgFBQ1z1cj0aBF4Bll9ifgK8rlt7CDZbn3ZKsJRzaev/Fmcs1m39l3Ha0Nf6Ql0XUs
	ragVpHMQh3mjSWmeCEk/pGtQEp4pwsLNRA04e
X-Received: by 2002:a05:600d:6504:10b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bbeb8f5c3amr14296405e9.31.1796373418874;
        Fri, 04 Dec 2026 00:36:58 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe008d0c8sm148663235e9.6.2026.12.04.00.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:36:58 -0800 (PST)
Date: Fri, 4 Dec 2026 09:36:57 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jeroen Trappers <jeroen.trappers@gmail.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, sven@kernel.org, 
	j@jannau.net, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	rui.zhang@intel.com, lukasz.luba@arm.com, neal@gompa.dev, towinchenmi@gmail.com, 
	konradybcio@kernel.org, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
Message-ID: <axJ6qLFJPySgt3mT@monoceros>
References: <20261204074328.3741080-1-jeroen.trappers@gmail.com>
 <20261204074328.3741080-3-jeroen.trappers@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="uemn5qygu43v35ps"
Content-Disposition: inline
In-Reply-To: <20261204074328.3741080-3-jeroen.trappers@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_083700_686088_543965FF 
X-CRM114-Status: GOOD (  11.93  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--uemn5qygu43v35ps
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
MIME-Version: 1.0

Hello,

just after replying to (implicit) v1, I found this v2. So I'm repeating
my feedback here to make it easy not to miss it.

On Fri, Dec 04, 2026 at 08:43:27AM +0100, Jeroen Trappers wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>

Please drop <linux/mod_devicetable.h>. It's not needed here as both
<linux/of.h> and <linux/platform_device.h> already provide of_device_id
in a more effective way (that is without introducing many unneeded
*_device_id and thus useless build dependencies).

I plan to drop <linux/mod_devicetable.h> soon.

Best regards
Uwe

--uemn5qygu43v35ps
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSe6UACgkQj4D7WH0S
/k5awQf/fKLZI1rQNt0/iQfSA18Nz83w3xdUGv9PSVONfAOGqri6De9g7RM15LHe
tJGsBd4ovAxL9NURvR2Crc2T3LMQKxEp/jovKMhhZyEZf9sNJRPatz8AnaR+WIRI
wDV0MFg8IkwwH4N61Ky9YzQPmu0z0sqok7RpnyillP9OUPs48STbUNAO/gVjppxm
bWSVpZvXDZzJtRNrEh1+pxb6VC75FPpynZlSG5LOZsDKJt5moJIA9FcMpgEiEOL3
NVH1zdP7uFfXM3npb/hoNzy2mdOD159re6SpoZS2IMMXMVIPXUrG/hFv/urIv5yE
CGJBdupq9x5qJ46NbYcWJk2q5135CQ==
=BwE5
-----END PGP SIGNATURE-----

--uemn5qygu43v35ps--

