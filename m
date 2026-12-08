Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25DD606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ok6ge5lF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TnVwhjXY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R5x3kvI1nQq6oVfyZJ7SH+xn8TqEAWeozcY5+fjqrNk=; b=ok6ge5lFKNh7hNBBDMaP9D3I5w
	a2V0M9WaX6GWwLocneDN3IHNVagytH9sAmbiQVTlADUMmKQq6A6Bpzu+Q4RG/9QQubStCY00QUYD9
	BGhTsuJnme5eXjT9PfPfWUdQ2tG9obvH7IzadUdf7MGVkp+xUmrtPsh/4t+snw0nCYCBWtdxQir0D
	eWhCwHD2eUJwqQFgT7aB+xD7d9xampVlAgiUhyb95Kuu9pz+hytvoTAcWzQLTu7vHJK8gLnyo3KPs
	9MQEt+W2ef8Wy4GybOUUjmovSmBV2NQ8FwH6OzmF2UKKccJUjMZNsjFmHkS3Mgu3/sGZr4ACFGOER
	20gQ+j+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1JH-0000000ACkO-1TJF;
	Tue, 08 Dec 2026 19:57:11 +0000
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1JD-0000000ACj9-1F5g
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:57:10 +0000
Received: by mail-yx1-xb133.google.com with SMTP id 956f58d0204a3-679aeeddc6bso236416d50.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 11:57:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759826; cv=none;
        d=google.com; s=arc-20260327;
        b=oSQiNrMaAe28+BZ/TNT7tfokDnHYOY81aHdDbEAXC/XHnlQtDKgajeDO+ci9ehQtX3
         V4XmGOjIygZ5J5mgf429Y7vxZexn2lMEQeO90up1H6NJzS7edjwcAE2CxsMaaOEEfs3n
         w4kXopMPkz8A7yy4ERTXD7DaYqrVE9kszOwxad8qjgx8N9yp4BHQaZrzmD8vfIgIbseX
         1WQ8xQ5DA4wRgzFdjZNIR8oIuLE/aJTgXfolN9WfuDduYxxoBqABr4z500zMZ0nmwq6R
         VAHSq3h0LNpl8QjP5z/4Cd0pB4FePOinWqbF4L0A8pZpVu6y9gNzwjYO5Hhgndb0KGQt
         tv8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=R5x3kvI1nQq6oVfyZJ7SH+xn8TqEAWeozcY5+fjqrNk=;
        fh=UrBUeignhr8CxtuHKW7KIGxE7MXhkownXbyUgAgtOYo=;
        b=Ap2WOftAuN+XFFqKBxBiOFXkzXTzIC6MbfD6DDmpxsnxIfJMljEEJyL3sOT503Kg12
         BMSxpMnlj6W3X19QfNvP6y80x623xCbM2JdnyJ+oJDjcJWvsgOr/gQoWKz5YBpfMJRCi
         lexSjT5TahE8qY3nfHvqFjZ4t2j6a+A2R+ScnIkZOqG+GtL1ce6bhFGyrXvE84D6QZqM
         jzBJfRntzkapQaJ1rprDCBWmhe3nLFT5rbNRF0S6NYkRor+LOEgJgc370F3pMALOqVaR
         Lrenngoz6KW81oU989JZJlr2z7BWSWGOTWVTBCDsjHPTD18Jcd71YpRNdfvR8HCpFPQf
         gSfA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759826; x=1797364626; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R5x3kvI1nQq6oVfyZJ7SH+xn8TqEAWeozcY5+fjqrNk=;
        b=TnVwhjXYEHvtr7NLG8IDSvsFD1urLlfbkQp53YBfOErVnrPBgJ1GG/Y/XP42miWRFv
         DeIEFMLv63DTsRzlIyBlFYmh+Y52i30h/m1SrMV5TLiVQMEVPdi9YM4Jgfa/Mlf4WkcI
         Tqd6EW5mpVvTWD2tZ37319zxlUGwrH+oNyBFr7/6ZEjF+kfsZjnv4aqbSVG/EXtEE1ZD
         WPO5qsBzGnmzbor7HjSvdlHWF54szGOni5Iz8XGNEdNbSGR+V2HZSa92eJRZPc08exxc
         Lu6Qp5k4oGzu+163AiSEoGC8ekGqwHlm+ceEUKYnggiHwrz8z85LCH8iJGEskKGCEbbG
         VSYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759826; x=1797364626;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R5x3kvI1nQq6oVfyZJ7SH+xn8TqEAWeozcY5+fjqrNk=;
        b=lRmeppcYzR7xMB2txz26LDvxznVwAgsMmTkMcIWZ3tPardgyvjcjkVSRtEoxS6Z5jB
         iERxiOC11MjlzRqfXYV2NMPzTT5yLfRTWSc4AYjrsxBQADzCYKrBIefKQdJhWeWph7MM
         uWTB1fMQnSRfmCI9eALAEXXWyat3SIMZTP+UkvTel1IZZQSbdekZ6BvTtMih9XkyaTW+
         O2OSHqDqAgh1CsVb93V4jp/08vULful3eejOnT+J5wQERU8B2FmjGvG5e89mJsN1pRsr
         S+BYyahB0d+lGs8qZfNzZ5rFWQFdhUeNf+3qt/qXej6TIKWvXkoNO6fIqf/5TfJiFjU3
         Gd4g==
X-Forwarded-Encrypted: i=1; AL+hErEYaP12eE5UzoFENMNXn3bWTaa6AIQr1MXpGGFIEH+SXrl9chbngmN71udlaVorsVm3n34gW0G9wdr09EVaMDfq@lists.infradead.org
X-Gm-Message-State: AB4q+uGULyclqTPVib8lepc5MOnLThq5fvv6WYQ4aeFIlzPzgZcKSqgi
	bYOl0GU7YPUdMjbKsqoJY/jFpSaxYaTjLYkHhUaDMeXXbnI316otcBL6legU8p4t939VrGdQKwZ
	DJ0Na5/p/AwiwMF0VW4olNcnsxvrooPg=
X-Gm-Gg: AZFdTZcEV1/lFxjap6j+zY/cpjr8IrNUISNbQOjDhFhJoc95phZR6tDW2EIIOArweQO
	S7ESubTD2yGI/6LU+3EcXEMdgeuSZCP+BxLCRNu/d3GenvWYHwixSeL6iFSJvaW9KWbeLdGGqSm
	nkfUQHNfNttHTVB/siiWjlt8Tu45iERynFdZ5FKVN5yivo/GOoAd+29WhrVywC0pTdAzP3tnBwv
	ajWrH2bhdpnV+qhUCfAMGHkjU7JFhyuCE041hGO4CA95yjnAmA6pXJlCuLAm0zub8IpZqO4mOnA
	uUfIvAmvGMOXBEFiyk7J/7eF3B/RyGzQf1oxGeFGoOHvs6lOsJVkDqo7e0oILsXLLQny1ivWzDU
	d/AUem4x8suoXCLHoE9nECz5luzTkiRvBdCbPRYiZgyyrWbYPN+uhvQGcr4ba29XkAAaLCufbyC
	3BbWaUbgQXD0tuVkyPD+Yv65NvOnO4gk7GugCF+UkvvbcTi2XOo48Lhp4HYWFjY6oTyVUK546OF
	kFMjLcV7u0NmCt2QCMC
X-Received: by 2002:a05:690e:11c7:b0:67b:e062:2983 with SMTP id
 956f58d0204a3-6802da7638cmr62676d50.27.1796759825870; Tue, 08 Dec 2026
 11:57:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 11:57:04 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CABOQOSUJSJHMUfSDo1nKGVfmY-x+d0bE1DdcOHMxFbgXAZOtKA@mail.gmail.com>
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com> <CABOQOSUJSJHMUfSDo1nKGVfmY-x+d0bE1DdcOHMxFbgXAZOtKA@mail.gmail.com>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 8 Dec 2026 11:57:04 -0800
X-Gm-Features: Aa3M54rM2TpV_fGGnz_lbbdk-XGvmrI4Wrw0Qjl_jAchCEgw39JbECaK65MBZVo
Message-ID: <CAKb52UTMk-AeLoKq6X_djXhuOdn0sTL=aTg5oE9gTm+maRXWrg@mail.gmail.com>
Subject: Re: [PATCH net 0/2] net: ethernet: mtk_eth_soc: fix PDMA transmit DMA bookkeeping
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: netdev@vger.kernel.org, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stefan Roese <sr@denx.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_115708_121734_D2C4ECF0 
X-CRM114-Status: GOOD (  19.03  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jie Feng,

> I can drop this from my patch series in v2.

Thanks for reviewing both patches and for carrying the index reset in
your RT3883 v1. I'll include my original PDMA TX completion index fix
as patch 3/3 in v2 for net. Please drop it from your RT3883 v2.

Thanks,
Gleb


On Tue, 08 Dec 2026 09:49:20 -0800, Jie Feng <hjf3108@gmail.com> wrote:
> On Tue, 8 Dec 2026 at 09:46, Gleb Pesin via B4 Relay
> <devnull+dormancygrace.gmail.com@kernel.org> wrote:
> >
> > PDMA packs two buffers in one TX descriptor. Keep the skb until its
> > last descriptor completes, match each DMA mapping with its unmap call,
> > and clear the saved lengths so ring teardown skips completed mappings.
> > The first patch also corrects the shared mapping-error unwind, which is
> > used by QDMA as well.
> >
> > These issues were identified by code inspection while developing the
> > MT7620 port. With these two patches applied to net at 06fe740f7bec,
> > mtk_eth_soc.o builds with W=1 and KCFLAGS=-Werror on little-endian MIPS
> > and arm64. The standalone pair has not been run on hardware. Earlier
> > WE826 tests covered a larger MT7620 integration tree, including active
> > teardown with DMA API debugging. No MT7628 or QDMA hardware reproduction
> > or DMA mapping failure injection is claimed here.
> >
> > Codex assisted with analysis, preparation and validation.
> >
> > ---
> > Gleb Pesin (2):
> >       net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
> >       net: ethernet: mtk_eth_soc: do not unmap completed PDMA TX buffers twice
>
> You might want to send this in too:
> https://github.com/dormancygrace/net-next/commit/c865cc487e7008aabd7a6616be5515b7541a657d
>
> I can drop this from my patch series in v2.
>
> >  drivers/net/ethernet/mediatek/mtk_eth_soc.c | 32 ++++++++++++++++++++++-------
> >  1 file changed, 25 insertions(+), 7 deletions(-)
> > ---
> > base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
> > change-id: 20261208-mt7620-pdma-net-20261208-71a1a9b539b7
> >
> > Best regards,
> > --
> > Gleb Pesin <dormancygrace@gmail.com>
> >
> >

