Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F66606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wcw2Afim;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iIFwoxR8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BC3/cguxOofAUOGj6HnJ+e2u92rc/r/ol4MeAvmd1ek=; b=wcw2Afim8RVY4LMjSI7zJ0u03f
	M0a9TJXIa02x/T11JQ/E/TxPjY7kLq31USgW0SKo3H/qhXmbo8/McDkBKCnjQvloO4ZK08LqBJVpH
	lBcumMJvsNxeUiFIypxUJVrsCNi7eTtoFbsOgiM7edugiaYKYARMpj9R/bolr1dBIr2xGue3q7S34
	28ao64feSjuGbOhzzzYHYm5RHvj8LwkBE5VcDnuD5O6K1Vxsn8o62nBejfg0n3pW+I5TJQcpGsaiO
	c6qP2X61+a9DnbhcYKf4kGAHvQFnoVovKa8Qreuw9CFrnDi/XbqnMF08BoG0CGPv6zbYuuqpCsW77
	N7GpWldQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwK9-00000003fyH-1pRq;
	Mon, 30 Nov 2026 08:01:21 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwJz-00000003fv1-0UJR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:01:18 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6b596afb4c5so11832337a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025669; x=1796630469; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BC3/cguxOofAUOGj6HnJ+e2u92rc/r/ol4MeAvmd1ek=;
        b=iIFwoxR8s2s5/SrO8dJKnEW/wFahib88Bs0QPQq3oEL9MaZOEewsui2/OUiwwYrADW
         A51nRRuarjv/ak0a9RcuR+TME2gD/XEp15LRLdOrD7V9aY7lHBIM2QZ6MLXMzcqUm3Ir
         ja8sTlmdY7lp0erMKxD+pGwE5VsgL0f7IxNMvFp7+jN2NEeJxQ7NgCOBFrbB2pJr7ZHm
         959T7jEJr9Wk2gJrDYZmEtWeL5KDYKOybtlxekROSynkF+zapPTwlLU/BNCs6jWrlmdO
         qA0XY3zBerbOAz/TmQ8bTPF5zT7CRlwu+t+LPMLypW7x66kXu1cJSBP9GQLU7E1YkuYb
         66Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025669; x=1796630469;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BC3/cguxOofAUOGj6HnJ+e2u92rc/r/ol4MeAvmd1ek=;
        b=Kb5wLb2AE579SPXj43PWpPSLL0AOj5QYW2ggR4NLNY3mH3uaK33D8uE4V8D7Yoyv/l
         cs4HZVCRFxx1me+zlCLbjPGgiOAjCaihU8GOeiqLV1wOnAVAiVPI250NNbwndwcv6g6P
         wq73SRove0Co7BeodD3/d2P5Ye9Oww2HIevuqYd23FBGtc+e/69Dm5cr37QP3LNA1o6S
         YiVfKUVUb7IzKDFowfSijXsFyWMgfsugHLA4DGtXZtYvDdzcQXODnCoD1YemSdtFe7WJ
         ouvyRr1ziFpCeE0X69elN0N/EV5MTrO6SILu564VsCNmyOFmIWApywuxMtPZ0IPU7r+c
         x3iw==
X-Forwarded-Encrypted: i=1; AL+hErHNRYfwHe8rtz/kkKvSxP73vaxwoYPlHyNIsnEexQobs2wfqogQYSBKtDa1pNyKn7cT5IAjNqUF27Z2H3M8Lmze@lists.infradead.org
X-Gm-Message-State: APuU4Z9eGI0TBYCfWpjuzzflWsCmJrwzrjYbBDPzAR5URG13JdMv8Wqa
	3GvfFKeydTttRCxI9kWmZgKxDGayBHUbUf8Y4nDH1BKgpCKQY5E44i68
X-Gm-Gg: AZFdTZcSmUEbDhV7fcQNGST70zA/7MI/zLxPBuHf55CGu+aDLf2gaj0p6Qw6Vi2SjXZ
	cm5QOhJgxoKaeid1rBbbGHupfTX2mjzRKeiDabtQE/YFhKRDg2Xa8tTeJ7b+w/hQjgEu/+yUI5n
	Y2J095g7rssyFFrn+3OY1kbwDKGv7+XSZrARGTfxsLiBtZhC8YhkvZqYdwrWIIS2uOndp3cpqis
	5/tzl1NLGV9CFKznm7U8l6oqbuQVem47OqoYw8lyxWikWEiLEvW0czWBcjDizAjAYKYi6yCprdQ
	HuENFjQ0UYUtUPjZzRZsmStaPlGwrVnUkRZKUVUXk63ge2KsJFKpzfBqYulJ31zf1BydYO9lUSI
	bKy70oeqGqHf1G/d+9pFxXVN5+ekfJvOFHWcFZQsbcqwMmi0Rw9AChCcenHfcRoZi2K2qAhIcHO
	ilY/xRGdHqv0SAN1QPHGlMUeksrUV7KciXGBJJNWEOQ3trMIOL7+IErZRs3brSLp1PK/aHbPYHh
	1niJsbutF+rwM6ORe+2SD+ReZOzJ+3EiWzGSK3hLSfbaFQPgBdTtNKGWVdrbNSErC5s7isYrBIl
	LDLw0EAUJS575kwhPh1WdgNq
X-Received: by 2002:a05:6402:1ed4:b0:6ba:7eb0:a289 with SMTP id 4fb4d7f45d1cf-6ba7eb0a426mr17319493a12.12.1796025667895;
        Mon, 30 Nov 2026 00:01:07 -0800 (PST)
Received: from owl5 ([2001:861:3201:3d10:2ed4:4d4f:5c90:9359])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989eesm62476951f8f.50.2026.11.30.00.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:01:07 -0800 (PST)
Date: Mon, 30 Nov 2026 09:01:05 +0100
From: Gary Bisson <bisson.gary@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] arm64: defconfig: Enable MT7921S support
Message-ID: <aw0tQQ8YrTJzMAot@owl5>
References: <20260310-mtkdefconfig-v1-1-717eb3e6eea7@gmail.com>
 <177850089272.133673.2886390087848759794.b4-ty@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <177850089272.133673.2886390087848759794.b4-ty@collabora.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_000111_155602_A618FBF7 
X-CRM114-Status: GOOD (  13.57  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

On Mon, May 11, 2026 at 02:01:32PM +0200, AngeloGioacchino Del Regno wrote:
> On Tue, 10 Mar 2026 16:52:12 +0100, Gary Bisson wrote:
> > Enable MT7921S which is the SDIO variant of the MT7921, also called
> > Filogic 320 [1].
> > This driver is now used by Tungsten510/700 platforms which are now
> > included upstream.
> > 
> > [1] https://www.mediatek.com/products/broadband-wifi/mediatek-filogic-320
> > 
> > [...]
> 
> Applied to v7.1-next/defconfig, thanks!
> 
> [1/1] arm64: defconfig: Enable MT7921S support
>       commit: f86e8870547299cb6ee5b8c29d7e35d942b4bc39

Do you know what happened with that commit? I don't see it in master
yet.

Thanks,
Gary

