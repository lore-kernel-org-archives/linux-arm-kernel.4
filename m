Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46805606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 23:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1HRsmA63;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZbLRENTM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0XLTCz4dSRJwkOCyvbaGpC3wC0spEY28W7x0mQ/TvdA=; b=1HRsmA63dbbkdf
	aWNX88VlzqLzI5eeUd+iK1U5aXNmqOEJDZSTIDNvzurru7SBGU6DWMQHGeExhcgyBzfjLhE4dYe4P
	J3+l3FSqCLGOqa7T7X8dtuFNfCs3s234Wm+XevTwbTVo5vXEN9itm2r6eWP2Q7scyhfFXFIcrBZSY
	TYNdGI8yB4G4mq+urtp4XvyP0s1DjneZiTRaodOa3F43rGiIZn7AwnuxyTaj9fNdDWCt8a1F0IYen
	6b2D5M8mi8K3J8JjX0tjyVDViYoib3M5wZcNYp697Xjm2zpy3HRQj2wFisp20LY3NE0hJbrPWrRGO
	W5QzISYIQrLjhaYuglPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYu8t-0000000D26s-3WOk;
	Wed, 02 Dec 2026 23:53:44 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYu8r-0000000D25o-0GAd
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 23:53:42 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c4322d310e7so1354085766b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 15:53:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796255619; cv=none;
        d=google.com; s=arc-20260327;
        b=j/+ug880q1c4cbHIJMYO4RVoe8Bv2W61ynayoyXuIRpokgaxMZKC0tYeullRiK1Zot
         qUJBJWp4ZeAkLiYJ1JWbTxCcyusoGYNh44wWkMlzMwam6D+DMt3XMDgWeRNzzZLl7SHQ
         +tke6sxnVpdfwXDo6KfF6y3Dhhp4crZY+CPd1rgLdtPCPWEOCD+VOKlHpWPBByaTQDBl
         PTKRdGxbX+wWiO2WqeZShzvBGPl0F0Lu2FCpbMnQJeBgiL5tlHompuN+/6RJTzNe/fsf
         bRQvo9spwHIKWB9mDpPrSRODkNRdbNrBEPrR57HP3GS0kWeGEkhHsgQn9LTrPE5v57Yr
         8HNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0XLTCz4dSRJwkOCyvbaGpC3wC0spEY28W7x0mQ/TvdA=;
        fh=F53hzexV3J+aWV/SmjwyN309Sl8zJ5664Z4DQcT88jw=;
        b=NQH/37zhUZwNYWCT1sKC33owGsLv9ItZAkaS/MwTR4owPisM4jYJLfLerzjiy1v8ZH
         5kFZ4jpyMxxT5358ao00gG7KB1dGFlPLfYpAQWaLQn1z4PxJSlg1HnWBF3FdS3Khrpn1
         JN6p6JmyiSZR3Ey4yj0yMual4Gr0sJ0qNPdSKh+KwL80i9I+SqdF9eEKd1X2E+sgrhkG
         TrbwMC3YIhLHxksBdN/MOdx4d3vcbiHcvK1rlQZRNMEJpaqSxtSXAD76mx7L3bvP3VBS
         fd1XLNmI314DfbenuQry/brg4xDHYEOd5tksE3QZD7jgRFAhXGShnhNTQkNt6kydRhOH
         GxLw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255619; x=1796860419; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0XLTCz4dSRJwkOCyvbaGpC3wC0spEY28W7x0mQ/TvdA=;
        b=ZbLRENTMX3fOXYthy1fzzx/sbl/XKUDMGxbUYINdZFj2PMKzKlVsFIrK2hPrSTMzEo
         nLE+zO8/+3kkkhBw7zQdLA0iFHipwmRtQdNFznavVeSnDaiJi6zBQGG6bqrSjladGpNh
         XoE+iRbLjTMXZSdrlw5Rf6h4sc2Ic1CDsIE/oBwjJtZwBjWBHe6KuNzPwD0JWUvsDCSz
         sb6D9cPKdumCoAbgX2R2v/ORKaSr+eHnxrYc11TaEqsU5wk0lmSzVRSL25q30kC/UKE8
         d5mrhbqOTRmj+nTCjvqy+jSLcfC+uofGNTtp2F47sYP94NyVmhVrOPFnAoeysYOL8BDQ
         irlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255619; x=1796860419;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0XLTCz4dSRJwkOCyvbaGpC3wC0spEY28W7x0mQ/TvdA=;
        b=Ceg+Ff8TIs9YhQAY3nkqhjpB5U03hkAxAFhEK2XOFIIR5XmOWKRf4B/2+EesTyVKBh
         co6FNimvfyw2gYXF1IPhNo/LGdMZUpm6ynN8T/3Kg6F5iKJ6fRrWojedo76eCxKYOlbN
         XAS2I76LvMgglGhpQqvo7Hj7Jo9RsQ19M1qjWGeI0jyg+O7j0a1/9Yq4h22lcqEdKeRz
         PbjGWHddygKMHZg8WNuh/UTfFxY8h6OVwUZU504WHl2iQNqzanQ9Te2IkwF2un4BpAhC
         SnHRp1XFkovWB3pjC6/B4CAcrbsLPGI3Ia4tkNQt8dJhukYJPWpw2WgTA76GFM+QUEU6
         PbxQ==
X-Forwarded-Encrypted: i=1; AL+hErEK7syRkaiWLI/b+hC4ZTIzL2Sc/wNd31WDuzJIdb33fHZ00A4gqLIiK3XWaPpN/O/x/3Cry7DXBS9210KIiK4X@lists.infradead.org
X-Gm-Message-State: APuU4Z8u1x+kxAsr6Zpk55TgsfUGF0CZYWaxNdqfCDiTRGOVdBXzOK9z
	c2nQbcmEthIToiqH5+jh6HKGkcs9sPi0Wz/QzAL4FZOSDEXurZ8tqkG5lZeKRkxVBPiehe/P3sN
	8i19IvFFVkoYElZ2G77riYUCAydQofdI=
X-Gm-Gg: AZFdTZecj2G78tp/XED78zWYm3wG1+7N5Idq/oVUW7kaMLWT0WT4DhxvgzGjIqmNV03
	a1EICt8ZBNzf5WuZytPSH04+EZLw6UKGHnl5LAc2WQYl/ES9oHGOg9W7aTRPC12N2K/g1G6dAx8
	QimKH3R/RRy14Jws5SiD9mhD+pUSCSzZGqw1i6LMWGHyIul2cQ7tapUNV2tQXA3/pr1seFlIjhI
	icorOOAxEya6kplH79Duvvtd7v7JUjfPNA2nJn7DCSBOjGSCn4UK0ArWAf0kWN5sT1Acb7Dmeqo
	ISD9VmTREVs3VGjPpOBCxUITnqap33J86ljWaL4kIiBRaoeZEZym5VUJcV46qCCNVpvRW5wNN4H
	QGZDy+nNMGW0nI7kCilaTmLXwjlQqYkI56QJffD26aipFXQGQx/zE7ADBFIUHU9PrrDy8OTXr4Z
	7kWcHMhDeViQrGIYQiaIW3l1x/H9tnpKlX0flWnRTzVeE1qcNUhjUkUG234Ab/88+F+8PaDqzqb
	p6MizXEVctmXX1nKrw/nCUP8irCQoe2HzDHkfD0n+u1yGdM/g==
X-Received: by 2002:a05:6402:1e92:b0:6b5:87b1:ba05 with SMTP id
 4fb4d7f45d1cf-6ba37ed95c8mr28611556a12.39.1796255619061; Wed, 02 Dec 2026
 15:53:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-16-rosenp@gmail.com>
 <93d0f8f0-7a0f-49d6-a956-b66d75c4167d@gmail.com>
In-Reply-To: <93d0f8f0-7a0f-49d6-a956-b66d75c4167d@gmail.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 2 Dec 2026 15:53:27 -0800
X-Gm-Features: Aa3M54r2zQqhQsrXOIA34eY2Nzf1O-HUweCAeb6VpCHIa5KHtPeOhAKAZ6jFels
Message-ID: <CAKxU2N9HsxgnQzJ7KQJpbMqnZVyHYr7wsJb5FahOz9X63gHidA@mail.gmail.com>
Subject: Re: [PATCH v3 15/22] ARM: dts: BCM5301X: WZR-900DHP: specify switch
To: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Hauke Mehrtens <hauke@hauke-m.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_155341_125479_55A30F60 
X-CRM114-Status: GOOD (  19.75  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 1:22=E2=80=AFAM Rafa=C5=82 Mi=C5=82ecki <zajec5@gmai=
l.com> wrote:
>
> W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
> > Add labels to clarify which port is what.
> >
> > Use port 5 (gmac0) as the CPU port. No MAC address is described for the
> > board, so gmac2 would get the SPROM fallback et2macaddr, which these
> > boards do not set, while gmac0 gets et0macaddr.
> >
> > The port mapping is taken from OpenWrt.
> >
> > Signed-off-by: Rosen Penev <rosenp@gmail.com>
> > ---
> >   .../broadcom/bcm47081-buffalo-wzr-900dhp.dts  | 38 ++++++++++++++++++=
+
> >   1 file changed, 38 insertions(+)
> >
> > diff --git a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts=
 b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
> > index 7655e4ff2d1c..6cb27ea2dd94 100644
> > --- a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
> > +++ b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
> > @@ -107,3 +107,41 @@ button-restart {
> >   &usb3_phy {
> >       status =3D "okay";
> >   };
> > +
> > +&srab {
> > +     status =3D "okay";
> > +
> > +     ports {
> > +             port@0 {
> > +                     label =3D "lan1";
> > +             };
> > +
> > +             port@1 {
> > +                     label =3D "lan2";
> > +             };
> > +
> > +             port@2 {
> > +                     label =3D "lan3";
> > +             };
> > +
> > +             port@3 {
> > +                     label =3D "lan4";
> > +             };
> > +
> > +             port@4 {
> > +                     label =3D "wan";
> > +             };
> > +
> > +             port@5 {
> > +                     label =3D "cpu";
> > +             };
>
> This is incorrect, please see commit 2cb156debfa4 ("ARM: dts: BCM5301X: d=
rop pointless "cpu" labels from switch CPU ports").
Indeed. Will write a patch dropping label =3D "cpu";
>
>
> > +
> > +             port@7 {
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             port@8 {
> > +                     status =3D "disabled";
> > +             };
>
> Same issue as in my reply to PATCH 1/22.
>
>
> > +     };
> > +};
>

