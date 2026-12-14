Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E96F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O4LkW6rh;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LOOndUg+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=; b=O4LkW6rh5DptwHAa/RmSwc0QKe
	sXI/G29JXmfubH8O3dyc+Ks5mM3reLJzk1qZkJovjjv7qYNrH4N16glvym00Sfv2rzjkiXQg/JDbP
	QJmFLDUPl3vGLJkqVOroHefzD4amjbxS28djRIu8Dpf5aKl39E4/FWnO0EMqraA5G7yJnlU3PURpZ
	cD0PRof1DFyrMF2dASUny84f7HokNuZZvYeH9sHKIjoNv52QRQUM3GndLDH023uJNI17yovTqbJSu
	VKVS2cIiqdd2/Es8a651iTUMNNwSe+Qij+6GTIDAORILTBpUGQWHJEIQwGwbFABPZFGifaCm9ee1J
	5HQIIKDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0o1-00000006Yvp-0bCn;
	Mon, 14 Dec 2026 07:49:09 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0ny-00000006YtN-1FlO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:49:07 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo2025187f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 23:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797234544; x=1797839344; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=;
        b=LOOndUg+xXK47rsEwO05ddmpFugycQ4QTUu8fVTKdxUcG+XW9QgrFg5jYMlCl+hNDl
         7rbh/dlYgz2OTTLIZ4DMLaDiGpYE+IzrTC+9qLPwXgU4ixX2fjdXKhN3IrjXQGDh4qyC
         OZmEtF80qjpa1zIhQcGeqWgeo4MyzNTPXVTfC6mGGouyUUcDUqt48eNxDKuP9/HJ5UEu
         ag6pQ+SGxW+oBs556YhSWD1Iytvfd7AxxXYH8qTUcVJ5Ey4Pn/BkvenBz/FlLO9D1Fa9
         Yrh1k+00VQxDqTjLJyaFxiAF/uk0yBBPAt3K5fTjBTLoe5TnAejcRxa4yYlP2I86tQs1
         SExg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234544; x=1797839344;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=;
        b=PA2pOZfNZRDfy8jxraPD9eBorbcM67MuQ1tJx41dklPFWkKVTQ+KVQ4YxEizjYcB7G
         iYckCZfQhzPNwD+HCM2lDBy/sJ7apbWpFqsT8Pvf+YutYIiSj1xEJ/Eb0d7ld148516G
         jJMlIW7RnapsmcftICMs5DF0gvdRochAMlVo+dxrJj2DkKSbzKgKlirpFXpqiP/zRcLW
         k58dEBraMMRlBQwcjGpXQFpoQrpWHA0QxBRFd5NRfQnrbok0qzILIkp1irkm1eCYKY+4
         mA0lMJRctWE7UgYhV140Z1qyyqMxze573FlFn1nCC2t1S0KYD+DRx8RHxIVX/KUoXBQP
         8yCQ==
X-Forwarded-Encrypted: i=1; AL+hErEaV3OKUS0v7rOVi8vI3xuvpRWMOYxYh7vP6zldDHb7IqFB1zfe3APO/N0gn4kIbwRsXKKgbwrF6JDPGDTRvz7q@lists.infradead.org
X-Gm-Message-State: AB4q+uFlxscrtXOeajIivEqnoYV8RiaMBWNfDRuir/1mxfs5gAYWqGCp
	0dfyiJbMpUKZKd690mJJNbq5yE1vI5Zu/V5VZOvMmZjQN4TGZrttyXqASpiD1KKoomM=
X-Gm-Gg: AZFdTZdAi+M7TGgooB6ewMKw2a0I8+lRzc/BCAxoRgkUHTrZOPlfmI2QaJaD1syJqEp
	Avxly2C+ek9dfCMKBw/Yrh9A0NuB+RuT1IdhinYgCjEVmdJz50FkMJuEiM9vUlAA36O1exGykze
	x6kgjjR3kAUeoODpqSbFnIYVFSGQejBSyfEnktSloF9mVDjNt9MtMLI1XBavPsveQGO6n+xpMoD
	p6xzyVl3Jzrshp5weBOVHut1oUbs5pgev1c2zWkeM7OeyrRS5DeWZhjpmPSgC/gYLEtmvwDXKVF
	BGqZP3y23yjeQxjgx/FaVHbrMRQ+vAIUW4E0uTZwnYG7+lcGG9pg4fqGytBXWFwlpAx+f5F3uBT
	OevPuwkB1Ff/c7cTHYrOUcmGB/nqVkfBKJZU83fZjEq7e6OJGsDktOCNJOSadfX+9HXB7GCQZM0
	T3zY+3VYJ95TXxvaeLmyEBfA14PT0nZ84YIx+yS2nBHlAzYbp6PGwER/4vjgHz4oSW5IAGFNDC5
	2rfnUD8D4tYlC6gpLDO8FCERkq5olujn5RhIm380OUVsZyhKJOVfB83OX0pYlTjyQOkW/leg8qC
	QdS7jWlxPv0Q0xC5vBrPTKBsvp5f/4WpeXR/6CS3jXh23KzZN3f9Hl/cDcE6L98V4wtkwL6Jj0d
	M1lVFEQEPU63Bdi2m8ZyenooIRa8fUgdpAt2bDg==
X-Received: by 2002:a05:6000:40c8:b0:4e7:4fad:79fe with SMTP id ffacd0b85a97d-4e74fad7d0bmr2582296f8f.1.1797234544163;
        Sun, 13 Dec 2026 23:49:04 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm8193528f8f.28.2026.12.13.23.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:49:03 -0800 (PST)
Date: Mon, 14 Dec 2026 08:49:01 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Eugen Hristev <ehristev@kernel.org>, Chun-Jie Chen <chun-jie.chen@mediatek.com>, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 3/4] clk: mediatek: Add MT6983 I2C, UFS and audio clock
 controllers
Message-ID: <ax-fCPykuf7e4RJK@monoceros>
References: <20261213-aries-clk-v1-0-040b3aa93f07@yahoo.com>
 <20261213-aries-clk-v1-3-040b3aa93f07@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="2afcedp45ecf4wqz"
Content-Disposition: inline
In-Reply-To: <20261213-aries-clk-v1-3-040b3aa93f07@yahoo.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_234906_356745_D38D057A 
X-CRM114-Status: GOOD (  10.77  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--2afcedp45ecf4wqz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/4] clk: mediatek: Add MT6983 I2C, UFS and audio clock
 controllers
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 02:03:40PM +0530, Venkat Yadlapati wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>.
<linux/platform_device.h> already provides of_device_id (which is the
only *_device_id you're using), so you can just drop
<linux/mod_devicetable.h>. This is needed twice in this patch and also
in patch #2.

Best regards
Uwe

--2afcedp45ecf4wqz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfn2oACgkQj4D7WH0S
/k4x1gf/SNq2nflZwi/gYdjGZChIn4yLgY7x0NXisbgMijPkTSSYYMBEd5tZEPTP
pOeYn3ze34fgWSXAI29KoktVEs8P0pVlkbpQMfrmwm72INa7swRbMcqh/GY9xlfI
1q23NXvqskCBA5W+SlVoo+tG/f/4y/l9kbLTyqY4hxAV7B702j6sb8CDpl2LKXOv
Ar/pr4sHJt4zS+oX9KiWfKuyhUwt8vjhDGG9MgFxBeMZbvpvCfqOGv8f8tpHFQOr
enA+FeU3PZuMC5PK/GfL3DudxafZmuVcewfoAxVv/D71gFpkWLM4S5xTkIs8w58a
FEtnvCMJLaHGRB4chduOwcJFuZVBZw==
=F0Hv
-----END PGP SIGNATURE-----

--2afcedp45ecf4wqz--

