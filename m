Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A99E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 23:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QWZpjF4D;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSlvr1AO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7vyrNaSvrYXMkcI7aPTcQKUkGmbHIXeRGRfnmz7C7Qg=; b=QWZpjF4DSC+PrF
	wf5FJUsUq+PETStVyzSRMqGxm0Bt5fx+OySguxNPa+Sf3QDX+FnYst2D1OYfeIna23SyNvTti12B5
	p1ci1IixL5cmbR+5Kng9lPH0APefDMKg/5MQkfseOUUD3vh4Ns6k5JmLhiSp0ei09VvVwilwQItRF
	Ma5Hi+e2CypXw3/S5vbJvN3BFSHJsn2lK0ndkNUsDhDIs0KcQSkpPpes6zr2DORSS3mpQBfDuK4U5
	VO9DuXy9YKutdyi4JTw2yqzuFuly9vG+g0pa46FjNtodaDgN6/3HwLOZEvE0YgQlD/pTwbvX5Wxe+
	iag36QufB9T6snu2YiWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYu1Y-0000000D1JU-2R8N;
	Wed, 02 Dec 2026 23:46:08 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYu1V-0000000D1J4-3CZp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 23:46:07 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso18583820a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 15:46:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796255163; cv=none;
        d=google.com; s=arc-20260327;
        b=BExeDeUjVanKZ58vo4TQ6rO9zn9Y/BVJzfZdiAhUFxKyHA/JCKvqfQ23xSn0dOEMt0
         X09QjHctkxIVPmXD1vaMje1mN5debukd4wdfbxtVOU0/BtmNZKfPMNSS7dwWdUHiZbHg
         OanLqOmExtxsH0tRYR7oE95fNQxC1xhxXjdJH18OOFs9Gz2kqPtWmRM6kuq27pbwTQ0W
         BC5RqE/HdapTy7TPprV0YoIQHXEEH5gZ7RsdWPQ3ubKt7uLCoExMMJAaDENzNJH1Mflp
         1P/nISLYHzv6iNyQkhL+PsqnrzRkmHQL8l3o/UfVuVnww+nLbcBdQX3gzO82vOZh0+08
         RfHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7vyrNaSvrYXMkcI7aPTcQKUkGmbHIXeRGRfnmz7C7Qg=;
        fh=1f/aBh7S2KortNZtGcHOCzmCtwo+CjaBeIJ7UzSLBQY=;
        b=MgCiJevf3Vx2TJ+L8eEQcgsSOFIW8dJcezNdEpa+SVcpaTg5X/s6Lga2ggduQGuBkv
         Bwtk22zgg27e9uoqYpX6IEN7zsDj0G8fWlefToAeHLuWTtFzds71m4CZ/5ykUgEifbT3
         6ZP0dErzUyPKF+YRyp8t2r1xO8NpEipvLq7gtWgynw5I1vUqTMgdGecx3it56eJTcK3v
         VtDTrcE+hiqpxApxQSfAIINXZxdUG2VXKA4zWRBZeowRR+fHFo1wrXLieb2xBr/kxowk
         1iHPgGwVP5thL8gBWiDM/DRGboT3FytZktF+xxuoCBV/4R9T1O1oAe8wbD/5MGvedEbm
         3jkQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255163; x=1796859963; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7vyrNaSvrYXMkcI7aPTcQKUkGmbHIXeRGRfnmz7C7Qg=;
        b=fSlvr1AOSlIffwXWP0oB79kJJ8/juvdugXAIYoJRa+yKk1xdecLnuPg+TMVCJ2TH9W
         8mOF6E4WeaOs9E/DkY1DpVRL+lyhJVgR1+SzOHT8BaUzQLl6PPbB05OvPVDwrUQobP9e
         g0lSxLicrzZMPjyelQ1P4AynCqZz9ncRY5zPjMU3LTTAEn13V5Z5XCgS3+BV6zI+Ppjm
         x6vzbyALsekHnFH0fr3GhPtMTUV5alt1Hbs8gDOgVB2pYO1qeCf2x4Ro7ZlQFsBEl4Pu
         MOMrTQ6IP+VJC5YJFeqXK3ksauWbtNRRc+7fYt73CQ3+mNRkODLFSEpDEne+y38QDwrs
         zz8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255163; x=1796859963;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7vyrNaSvrYXMkcI7aPTcQKUkGmbHIXeRGRfnmz7C7Qg=;
        b=HQXqYwlMEwMWexzhgvdYQWQgoFcbLOUrvKoiDWbZRPQE0zaDVyqhwa/hb+OcerV83Q
         nWuwjnmiVByDPz6hiDaUBUBR6lU3KMWpbM/kJPIbnwxuKmSpc5TAw02siSgNWzRM07pw
         wFhk3kh8EYnHdeMtadC8RpbFqi3hAllZY8G7wylsYsaXJjQhRIoSiDyTITj13rwOnWJg
         /6bit+Kdp5FaV37IubKJr0kxyjUVqBnmIQF/LId1WaNxTcCcwEW3GIf/9kmKuvLyHyzK
         jQgetX9x4SJ9rVq0Do5yrPWYdvXtzHH32EYfGzXHvV92atY+fB3S5+LGYKmGIIH+9TZJ
         Sngg==
X-Forwarded-Encrypted: i=1; AL+hErEOn6bNZ4pgC+0OTvazRhZhzg5Dkwh0sFWPHSZVeDKNJowQQ2Mhra4wZIuZnH+hlyEupldNUdHHmjo9m27EeS1P@lists.infradead.org
X-Gm-Message-State: APuU4Z+08ZLqNbpErTzB9vcMCJwObmcVHpNYX8mv6FYWQnfWAkOAtbrh
	hOPhEZvqg8WxxSYAkDWTMhQ3upRl28fmAv8xLBKNWvTrSdc+WvS9WAPfZ3PJN+GAgh7S477WkSz
	yy189+uNFVFTh0kO9UvZGrSs7osMbHQw=
X-Gm-Gg: AZFdTZdRqkdwgFHterHxNfira6jxdGItXj4rVG/ENZ/YcPgNx2X6WFmaFQeYZoMGMrx
	jWd7snYuSVvFZ8rwI22Lg2tk/eLBwlLb3HvqR0C3MiAY4eAakly9JoEW3kar770l6gK/EBbgeel
	mG0Z6ODBDXX2VGjAcbxE+Qwf32QLeRWS7s3Zocm8oMWXgcCkRN+mVwRiDoFF91rn0DTtrkxnwfP
	RNROQ5mJyVtNW3usZ1Aki6XINr7vWLY7cJBg0ax/ePcWORnE82AFtjYUeNvoSCco6oVo3Q+T3pO
	dzc4iOFDKzNSqVRbiYADTM7DDnaizO5zbAjMFmMU1pT8Ck6qR2rsVdGTRnv5MeTJshdeBcG1C0W
	jWyWr3MVHiXuxWdFHVPX2Dsfejj9g/QODbWldvS3I6B8cHF3CC7cHnA28DKlYNcPX4DOvu6ZmP/
	XG5aUnWV3fuALZBR0E1lSCStZ9M7GKVjrUmNtv7lC0PMixmdB1UNNbrmKr9EBDcYTaZ8fROy78s
	CQn8YEkmy9g9SX0aeNnIPMQc11Kd3uBMHPNPghzEkQ1XEE7+A==
X-Received: by 2002:a05:6402:42c7:b0:6bb:bf76:37a0 with SMTP id
 4fb4d7f45d1cf-6bbbf763954mr10374693a12.32.1796255162993; Wed, 02 Dec 2026
 15:46:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-2-rosenp@gmail.com>
 <35b78c18-a89b-4489-b69c-e1ffd8b96fdc@gmail.com>
In-Reply-To: <35b78c18-a89b-4489-b69c-e1ffd8b96fdc@gmail.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 2 Dec 2026 15:45:50 -0800
X-Gm-Features: Aa3M54rvF-ySrgzNFW2_-rhdR2NCEbcMmDlRbwunSAhteV4Hg-W4JH3NoeoFxC0
Message-ID: <CAKxU2N8ai3fi5tsuf=uVebm8eTH-kM_s41PenJBJhLS72rm0YQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/22] ARM: dts: BCM5301X: AC56U: specify switch
To: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Hauke Mehrtens <hauke@hauke-m.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_154605_833675_9C85F8B4 
X-CRM114-Status: GOOD (  18.80  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 1:15=E2=80=AFAM Rafa=C5=82 Mi=C5=82ecki <zajec5@gmai=
l.com> wrote:
>
> W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
> > Add labels to clarify which port is what.
> >
> > Also set WAN MAC from nvram, which is offset by 1. Set in dts to avoid
> > having to handle this in userspace.
> >
> > The port mapping is taken from OpenWrt.
> >
> > Signed-off-by: Rosen Penev <rosenp@gmail.com>
> > ---
> >   .../dts/broadcom/bcm4708-asus-rt-ac56u.dts    | 37 ++++++++++++++++++=
+
> >   1 file changed, 37 insertions(+)
> >
> > diff --git a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts b/arc=
h/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> > index 708599f8c4be..574fc4f76e75 100644
> > --- a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> > +++ b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> > @@ -106,3 +106,40 @@ &gmac2 {
> >       nvmem-cells =3D <&et0macaddr 0>;
> >       nvmem-cell-names =3D "mac-address";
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
> > +
> > +                     nvmem-cells =3D <&et0macaddr 1>;
> > +                     nvmem-cell-names =3D "mac-address";
> > +             };
> > +
> > +             port@5 {
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             port@7 {
> > +                     status =3D "disabled";
> > +             };
>
> I bet you did this to make Linux use port 8 (that's what we did for
> other devices). It's incorrect though as port 5 and 7 are most likely
> usable as well. You shouldn't disable those.

Yes. using port 8 adds functionality. using the others in addition does not=
.

Multiple ports are currently unsupported by b53 AFAIK as there is a
difference in tagging.

See: https://github.com/openwrt/openwrt/blob/main/target/linux/bcm53xx/patc=
hes-6.18/702-net-dsa-tag_brcm-use-the-regular-tag-on-other-BCM58xx-CPU-port=
s.patch
>
>
> > +     };
> > +};
>

