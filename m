Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C321606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1rD+zUtS;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Kfz+k5O8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yGN670qIVp3VAGMaNv6LSkHTG5LDvuuUxDXBqM1RZIg=; b=1rD+zUtSHqlXxj
	WZ8pO9fDxQo4zw0sd2kyHPdLBN+rqvMAXOif/+Mn7lXzsu+ddteu4iuPDexbtc3jPknOd5lhFhM3s
	wiGeu8GK6ZHv3GsRPmSCaAaUoQL1nvAz35aORmcmxSp/8KaV0KqgbjmfoT0HaavGnNDJy1aJY+R6z
	fuNLKqLAa+A6gOClUy6Oo1gkPT3proDOe6yyTcc7dnFwe+BlLfUxnwo9R1R3kr3udi4wwuH638srt
	Zknfqz7s1LsZk5mZtNUKLYhQ5UEzakTG7bUAXmUzi4eSuR3sPGhwHys9AA3SJTjyuiDUnGbAQIrt7
	967TYUhweauk9RYA0A6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIG2-0000000CD1C-2oFK;
	Wed, 09 Dec 2026 14:02:58 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIG0-0000000CD0S-3HcK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:02:57 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so9578545e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 06:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796824973; x=1797429773; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yGN670qIVp3VAGMaNv6LSkHTG5LDvuuUxDXBqM1RZIg=;
        b=Kfz+k5O8w+vVsS3BSSpk1wuHfgWK14Ba4ZVbmLhlp6RSbL7XvfBKFtVkyCWtLgpvA8
         QNuQuxHrsCiOh3cGRgXMyC/zRfwx9LLeMZV8Av/CdO74l+jeEMvGplJOoJlh+M/HLq1J
         V6zeQeISvvxlv21xt1hownwT0gDXpgvlQbQpLT+H/w3NzQz4nwDtHL11jo/cbfynwIun
         TFQPTLU5++Guu/07Z8mpo7dLvf4Kp9RebzMfhY1+Uqh7bLrBwG+LxpH5fy5puUc43Wvc
         50tpH409a+8TSCcXj7kx7UK7FxL3in/HKX0A+WrL9qgJWoHdEFX8adkFItzarMmwYtoL
         zV6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824973; x=1797429773;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGN670qIVp3VAGMaNv6LSkHTG5LDvuuUxDXBqM1RZIg=;
        b=yGZPzeojhD0736TaoNFPRKO+5+qhVOWLVli2xiX0NV7m0WUHh2zprGXVueElkKAzmv
         qVLATTBGUa2czyzZmYr0sRJL3CeQspvC66MrJZuW42gqDS3fi1p1WjEHcR9dmOcLLXEL
         8oqvO6URGnHh/7Nh8j9KUOIRyiLe1n0/5U2WBZ4yHEpwu69NyPTC8VirCU4svPWcKxiQ
         I4VXzMGuX53Qr0w5ETaAiEjKD/RGViquetfLAHqHSbVxMy7qfrYhwg+zKWJ4juVEjUT1
         xpxydD6azLlWZ7r7aqMNYT27hthUS2HGdCTyJ1LAbrBy1WstHbEJ+UHmFj2WkaxouCKM
         l9AQ==
X-Forwarded-Encrypted: i=1; AL+hErGD1UgHAL/z1w2DFq7wXPG13ALYmqWyAFWsgt6WXEBSk11NXWK/asQk/VFulL6N86asFcOfxaQQN8c8vEqIx8sc@lists.infradead.org
X-Gm-Message-State: APuU4Z+WD4BLKXP/2wtUktRXdYFKEKfUzei4C4eZVM8p6LwzKkecrq03
	vlx3AT8in0eNRmWMOFCK15CJKB5xZzv2RtKzwvkDU99uphToSL/3FK7m7ZV21A1ibRk=
X-Gm-Gg: AZFdTZd1B68VSXJ70tz1apAta78lvB3SVwwavNfhTli1e4q+jcuGFd3wzKcoymKi6Zj
	EjDZiKw05Gx4Eg8LgdJVRNadzPpsYPgCUH1PHiF04znZzP9WHu6lltZWYTg3SI9+Qcobj7fT4w5
	Cmz6QiSKzi8sAV8HVYOECfqvjgcxvliV6U9WKp4xTXESDNCfnDl99hUUw6/WtpQHrjRBqKdeNVQ
	q3weLCl4zHFxathcpAhg4FH115vXgatF93OnuCuIJWdV114cHpMZQkxtqszZmzhYcu3a0CY25JS
	aEzvhW6rVSv/nzfnQMf9f+gEcGSugWSH2qGnN01lhXHilKQQHQ8Xolsi5lw/8x4y4+zMDbWlddQ
	H+EM+cSno+XQeM+Sl8nlSmflIS7HUf9UFkHidQw+ZWLndhlkMmNKfmCxPno2ORV9ezUEpDKsk/n
	gX/qO4bm7pnZYJnXcBOMOgiJQc4INbpq79FN8pO35ppreEW0ly8/RUp0dCf5SZjdkdfG9F87LWW
	XLl0hrA6ZITSCS3s31YtO9Skcxkb82Ewe876/oM64yoZQt5KH89TLmzcKgaQkYQCFYzGNebXpVP
	3xqSAt4uNCRKFV14uQrvbQkteUDR55yPOorUPgnH8KEYBeIWYSBB7H/pWBpld3uCowRtRg==
X-Received: by 2002:a05:600c:674d:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bc0ec6f8f4mr48685785e9.0.1796824972777;
        Wed, 09 Dec 2026 06:02:52 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f16bae3sm37551875e9.2.2026.12.09.06.02.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:02:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC RFT v3 04/13] clk: meson: axg: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <29dbd070-4df7-4a4b-9623-93fb425256f4@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
 <179631186463.3767986.3442138496590879190.b4-review@b4>
 <29dbd070-4df7-4a4b-9623-93fb425256f4@amlogic.com>
Date: Wed, 09 Dec 2026 15:02:43 +0100
Message-Id: <179682496330.3916230.5528377883562741468.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=658; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=2/ZkQ0fZ9BzTsIZFDnSAEUhAd6JZ8Dvthv5yMA3ViPU=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmS8c1sUx/8XvKKYeVHb0G2iJOLnjz+v+V4puPn7ypn+
 rN/74370lHKwiDGxSArpshSw10t/k5S68us6Tq3YeawMoEMYeDiFICJtE9lZHh58O7W+Z0cH4+d
 79DQbj97PnL15Y/TD5QHFPU6Sri2rlNlZJglNOtcbgrL37PzNmVL/F6n9pj/2KbdvVeV5rzkcfv
 /xpEBAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_060256_840302_6EEFD2A3 
X-CRM114-Status: GOOD (  12.80  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-07 20:04 +0800, Jian Hu wrote:
> 
> On 12/3/2026 11:31 PM, Jerome Brunet wrote:
> >> The pre-divider is currently described by a dedicated n parameter,
> >> although it is a plain divider between the input clock and the DCO.
> >>
> >> Model it as a regular divider clock and make it the parent of the DCO.
> >>
> >> The GP1 PLL table lists contiguous multipliers, describe it with a
> >> pll_mult_range instead of a table.
> > Fix the description
> 
> 
> Ok, I will fix GP1 to GP0 in v4.
>

Hey, If it is just say that you will do it, please don't send a reply.
Just do it. Reply if you need to discuss soemthing.

-- 
Jerome


