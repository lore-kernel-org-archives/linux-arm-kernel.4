Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31450606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 23:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gobLRUPo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMroEAHh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WKmwxMOPMsYgCZZZAr6zavM/wpKAsDHbV4GkbB/UU8I=; b=gobLRUPoVBhOog
	pyjoYKn+6MjljdFQmbffOjDvhZQFkHB+5asikE1aILqiCePugqhkTD14yazIrTcF8llNjwiQhSTJ3
	9QGmcS+smZXU4Kn3P29rxG3Sne5gpruldjoiJ7uIYy99ys0+PsVxFxfTNu2YG1bM30dl4CRJ1Tm7c
	rrFhC1NO9nawo7qmHhsmxjGLSAFtfYyFViZN/F7Wys1yDuLVo/qe4vnUnsfrGnEYnIT+/c9ByKvCU
	jGc/3toOP1Mnrzm6Bfmvpyr1ZHcbUk9bFep4RsuCa7d2zgvtn0GBi6fZxjppBLQaJVsnCjaJCqXPW
	XFnwyUsMc/+qz4jkf+PA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYu5o-0000000D1gr-0mO3;
	Wed, 02 Dec 2026 23:50:32 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYu5l-0000000D1gV-3PIP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 23:50:31 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso19768565a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 15:50:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796255428; cv=none;
        d=google.com; s=arc-20260327;
        b=cpAHycv4PjqTTx+zV4GBYOXdSWLeXggS6jwh3rrgXZxtj48P+HfHmXGO7HRNj2Hvao
         f1zDabOrAV/wcCxTu5HZfmKTreJsDmWWZT3dD9xWticfKDLaRiZYqcLFfrxjGpPpgOhS
         VFoD4YeDjnnGGFVConh1pW9oo2P0TSwOeQIWs/uCatUnud6AJqgn7e1znn6O0nvzfC2M
         ApM/IHCq5INTyNpji1WENGLit2PFOMIceTqlZCzq6BreZf6r2UMfFIOHtTH9PWYsrOuk
         U8YObkoHaPKiJZnQy4tYE/0WwbESEldFw1kaWC4uaS3AViZJ4jis9V9R8Kp8BMuJhubH
         ZC5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WKmwxMOPMsYgCZZZAr6zavM/wpKAsDHbV4GkbB/UU8I=;
        fh=R59xwfYOX42Fv+XK0XnBULbTmLDCGBy2zpzKAC3sfpA=;
        b=pzK5mZ1jt4SsEoNKsI4BLuYfWx4VwB8oYSOErpsoPeFgIzCuswFtoqt1SP1kf5aAjR
         tZx3JOEX/kLUJjvLlGqYTPRGmzCiJoaUd7Yfq45KziFG9v9DFyDXiu/CohapoaOXXr3P
         MIz2QyVK0f07hjwVnE8jSRR0uZUg7zqVe3mNi+wr8FmKYpL18W50Tz18Ru+BjivqkPMd
         M+oFTBxIMVOk/5G4ffNtW8WKVQfUCAzD5sh3TuQ/TuRCoqPP7qp4aSpkahifqmJfWtLb
         VGlgw9VOOlus7Asm8JBLpzZEsZLArK0z56FtEQ8SJOhUNEeb2ggurCgGpMgqurC+lKvL
         1upQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255428; x=1796860228; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WKmwxMOPMsYgCZZZAr6zavM/wpKAsDHbV4GkbB/UU8I=;
        b=eMroEAHhRFZ5iUzzNRfvSxtm4b07Fq7Rzy7P0QdtQyuWYRe4eSZezT4WDm/+1M7tG1
         eI8LnbpmDcmXC6I08I0hNR+hzveEQjssfERGhYrDbVlj8N1Ln7mCfmK/TXXtL0h/kGps
         6NQVFp9r3NbhitGd9gDZ5fx+erL+sXC8/rt7yorQYJeU4z+sEa0ODwDNqSPVU/sdXngr
         5jJYy9gSbpZbjOCIrW/Dkx3FiaQG8FJFE6f482g4gvZBQwlMh3z+EYHrx8q7M6SJQ+R7
         36Swpb0qTerkjO15NZ/RPZiI3u7hzX/UhC55DeW2BTZdkFnj+naUHaZoYKAgjtlm/j4q
         eYpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255428; x=1796860228;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WKmwxMOPMsYgCZZZAr6zavM/wpKAsDHbV4GkbB/UU8I=;
        b=vz4Zw2MDBlhbAVQmeU9lvnsWlE2mdjG+LAhCZ1EnPFoz7qoHEtOKrpIZnaGWnmIf4P
         tb1jBJHFLN8xa4hHBT0FuWH0MwHKlLoHoSjVEcbmSRpKe0dXo/hm083V3wgWk32cjoAW
         73mKr9vKZ84Qk+ixAgMeUaikBqU3NuqBuv8odreuBKwxuULSKa78Fzv2irDhzOH1aw+R
         L+D4R5CUApjlUEFjt7h/qneL52K9AV5csNR6y978PdFiiScHmwhz9PZmy3bZWetP2evS
         Pxc/CF8cXx5lWMjpAYTX/waQLYOrMvJ3aVlNtOJWkMVKhtrmhNw+VPw/AXLHDZBjF3Ww
         aZaw==
X-Forwarded-Encrypted: i=1; AL+hErH9x31o2VQ2SPV1nr+K6/0cPjdVpfnktuVVQp3KwKMwgh/Kx0XwJiSqeO0ZI32MuIgCcAEGlKvstd524S0W4qgc@lists.infradead.org
X-Gm-Message-State: APuU4Z+jNfPciNaLAuvcP4IhWuSV1Od/OjUBtbNULJLGviDb3KZozUjb
	D7GLPmKi1mziklbfpBB50+l4l52OFatwle1UmLLzdAA09cA9s5oxmIoDOqdwnk6IiUpZme0Bjxn
	C8qlpd8kZ6Izx0+Wz795fkU4bkrtNT2A=
X-Gm-Gg: AZFdTZeqcN9bW4WUq20P2uH4zfRXSe9YE4GWreFDAkZNgU0NRJL84NYmdpYkBXY2/XN
	K2iFVj8AG+SG44EJ6AyDu4j8njXh0EgYUu1WiSSN6GQr1tNaYSokLVS21VclWlWDL2I9ayUg3U9
	0SwzjSv4GkM5WuEH8YFhrTsasZ0B2Wvr81aNom1IRvaV0XZM0D6EmvZzmftrx48DL+50mvHiv0k
	wiO0EeALBw/2CjTxafC56DJgQs+JBvLpaj9EdpzACggEHNcS5BQjRUztrQzf7ZbI1xlH2CWMApX
	XW6n7c1bssqyqaE7szz1vwWySUJ19oVek7ZVeHyD5r3SdkZqsYGxtAPT6aZ+vhwx4PBOuWLJZPM
	Y5kGJN+S6sJbHBH+FQvn3bDuMyVfHpqFVVnpdiXiKBO92ESJ4d8oth8pPsMSByn903nNxgv+vGg
	XYeAhQW/koVLV6n36fVD5xNK536ZbrMGEXR5NvLc6ixJppw3j8Y3BbtWbZIzF+qmuVxs/6S3NJo
	6CKyRnQMPSpSLFZ0HZm7gXRCW7mqLl3DAMyWmNJJfMC07JRSV7OxO5FEGZcaFkO5mo37GM=
X-Received: by 2002:aa7:d355:0:b0:6b7:cad8:e3f9 with SMTP id
 4fb4d7f45d1cf-6ba37f055a3mr23515419a12.43.1796255427767; Wed, 02 Dec 2026
 15:50:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-9-rosenp@gmail.com>
 <8680adbd-59ec-4c43-8336-971923ef1f4b@gmail.com>
In-Reply-To: <8680adbd-59ec-4c43-8336-971923ef1f4b@gmail.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 2 Dec 2026 15:50:16 -0800
X-Gm-Features: Aa3M54rxTVeAh4JInj7GgZi4Au7V85PP9lsbNhji_dBd2bGZOomi86qI3XDZZD4
Message-ID: <CAKxU2N-do24o93guKSsm=SNM0bvLq_G7+z0StCOuOej59-ogEQ@mail.gmail.com>
Subject: Re: [PATCH v3 08/22] ARM: dts: BCM5301X: phicomm-k3: specify switch
To: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Hauke Mehrtens <hauke@hauke-m.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_155029_879876_BBC3DF35 
X-CRM114-Status: GOOD (  18.47  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 1:19=E2=80=AFAM Rafa=C5=82 Mi=C5=82ecki <zajec5@gmai=
l.com> wrote:
>
> W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
> > bcm-ns.dtsi specifies a default layout that is not correct for the
> > K3, which has three LAN ports and a WAN port on switch ports 0-3.
>
> bcm-ns.dtsi doesn't say anything about amount of LAN/WAN ports. I don't w=
hat part of bcm-ns.dtsi switch description is incorrect for K3.
It specifies port@4 with a reg value. Should be disabled.
>
>
>  > Port 4> is unused, so disable it. Also allows setting the WAN MAC addr=
ess
> > properly.
> >
> > The port mapping is taken from OpenWrt.
> >
> > Signed-off-by: Rosen Penev <rosenp@gmail.com>
> > ---
> >   .../boot/dts/broadcom/bcm47094-phicomm-k3.dts | 37 ++++++++++++++++++=
+
> >   1 file changed, 37 insertions(+)
> >
> > diff --git a/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts b/arch/=
arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts
> > index 5b9250976f13..018faf90fd4d 100644
> > --- a/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts
> > +++ b/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts
> > @@ -52,6 +52,43 @@ &gmac2 {
> >       nvmem-cell-names =3D "mac-address";
> >   };
> >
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
> > +                     label =3D "wan";
> > +
> > +                     nvmem-cells =3D <&et0macaddr 1>;
> > +                     nvmem-cell-names =3D "mac-address";
> > +             };
> > +
> > +             port@4 {
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             port@5 {
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             port@7 {
> > +                     status =3D "disabled";
> > +             };
> > +     };
> > +};
> > +
> >   &nandcs {
> >       partitions {
> >               compatible =3D "fixed-partitions";
>

