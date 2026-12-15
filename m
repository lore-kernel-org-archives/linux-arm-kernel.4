Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A83E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XKEr+Dyj;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MhkV2a57
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x2KF+8yxLeQaGTAFsNkZwhhAZo2+a+b7lbtZAUmAaxw=; b=XKEr+DyjBJf/3s
	4es4fMHRErC8UKL1jOLRlVfORQo8TFGytDOONy+C+HcQ8/RWM0iUi9Sb+L+DcIbhOpRETpmvF8ZEQ
	pt8aZoWBhqV8cvRK5h8cLDwgtBsH60rww9ZmcJNDw10Jbr/sopyEd2mDyXtE7XhETRArDlLAYYhgO
	nTqFxNz9yoFUsylutmUmtNr/DMNICKKiILuWJXhumwdGAURoWC1jXljFndVFvt9mMFF/NpXIY2ZE/
	EonJR+PgboPuTFoG2dC/qY8LmiU86/f5W3Oz2FeCOylzuKgwPg79MTYubmAeBm7VTvuIiwRxRPKVG
	Urr/4Q+hfKjyWyPp0msQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdY2e-0000000BRSO-0oki;
	Tue, 15 Dec 2026 19:18:28 +0000
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdY2b-0000000BRRr-1pl3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:18:27 +0000
Received: by mail-qt1-x832.google.com with SMTP id d75a77b69052e-56020306a65so25201cf.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:18:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797362303; cv=none;
        d=google.com; s=arc-20260327;
        b=AGd4V0RthNWZCBGzcXVclLvkXGHNjFQRipYxEAriUYkCKoBdfNQJ82tJc93YmGdsSW
         xdIKeb5URDDMTZfAO2FC7Iq0TFu72r8Ye8qftMx+8ZVzH0Ot06w7iY7pxDCwjI8nLtgO
         rZ1z0YYnSAo9pfs6gsADdYcKgoAsXqt5bHpUfG7QXpPjFx20petcLbEjtB6mSMPcLGNm
         6wmGU1y2Wav20+9E5GBFzuLL2rSLM0PEiYG5RcayYsaMZ2MwgA8NqELCKDxdWG8tMbRn
         nIHRw9q0S3hR33dQsVT8ulruTif/F5BbMwXeb3cKGTDJ94uv1no4SsGWwPqKiu5RZouv
         IBcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x2KF+8yxLeQaGTAFsNkZwhhAZo2+a+b7lbtZAUmAaxw=;
        fh=69FyIZB3rlc7E2Dpr+5FriQ0uSRmRX55mGtLtuDLb6Y=;
        b=lhtTE6QdXzWIpdfphpz66ZZDoQ+g7HcCfFWBl1MklR8F4vaMv3v6sP4eETvcnvcf2K
         rYGKcj1qHh/iJkOOQaN1qqP/UOrnNjLeitUI1tTrId7EoTwfr3VmXsMXmdPYogfzHHcl
         1ULypaoQyBpe3bEC2E2aBjzRmzpmjP9ra5Gy1VrYsHa0sjdwtAVuQNe/dWTeZ1CkCrAx
         7ExplTfdsqV5Nf9Nb1hy8DOl/KM30uucEv0YVSQLdHEeQl5mootzxJXeD167ZT3SRrA1
         jo35/maDEXLPMUoSu+TouvdVKM3YdD0nSCGr+azQy9C6EAq9uzVM1VnHfinUrYOmwfVq
         2hPw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797362303; x=1797967103; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x2KF+8yxLeQaGTAFsNkZwhhAZo2+a+b7lbtZAUmAaxw=;
        b=MhkV2a579KTDWsDdFdBrrp2XyEwTZzv3YU1w/1vIust5Bmb/iwEIgBCmIC7fBi83X/
         p0kjSGFf68rZnk5aAMKpcabrkya/lpvv2HQID8SbyQNG9zezt58GW4kiIQ6YXKO1bXee
         4LhnpWNBQ4mIu69xFAY0VESUt/QTHmZy4c8OAh/RLVaDeq3B9LmyG1K1Knx5v6HxfCRn
         oisA1TYotXGPvetQOW3d/tzeTRg3NJALsFhGx3w6+xAuSS8/BPrmKF5RaFxaojZhpNQy
         t/H4W2vMCd+CHj9fxHBY3n/6Y40ECuvkMW5ss30MREf8PHBkPhXESBIgNqtV9yrncORU
         xXow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362303; x=1797967103;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2KF+8yxLeQaGTAFsNkZwhhAZo2+a+b7lbtZAUmAaxw=;
        b=1z7/G1IQqAduTQcIvrZywPw0NE9+Z1PxLYkVtXKOgj4uT0jp1aWl9LNheaimJ70wWZ
         NpOle77tPv8BVBHpATTRLs8YHJOuZ9V4BvJIfjt6feC3aFcD/tDgbRE+lbVP3fs0tuTc
         0tM2JBMqUh0od7u07LxEW8sXfjTnpVHpjZ+55n2a0xP0oA8JKrXgKdmQzxyMLr2weQbA
         ZgQFxNrEtte6n3omxFUCci0Jbl58gA4sH7rDp7gyC7psWj6PkcwZqUSRHjzOif1PAa4V
         nr/9XjTysE1PHmOxyJ8I5/WYt+M7JFH+XkLtrZ2dVhZK1dnlwre7tBb2ItULG05fh9Ne
         oI0w==
X-Forwarded-Encrypted: i=1; AL+hErH3l5IUr1Flg7gNKtQDGrPPwOaeMUEeEj+SXyBpXaYVhnInYUS0Y4fiuuRNYmH2b2L3TJc7PIDdjn8Ey0PhQuVS@lists.infradead.org
X-Gm-Message-State: AB4q+uHFhu9m0BgTviChJnYOURHYYDUvujPiLdSzuMeYcUjFUSHNiLf4
	G60cgCsyZg50VBaRZZBYq+YmlLj9yc8dtHx5J5Gq0vgGB5sqwV2uWMMZQe7+t+aLnVkhQWqynWJ
	ndpmTehn+YKuWfE/joukOV9Oj+cR5Z0tT0thIFUz6
X-Gm-Gg: AZFdTZf167EWd30+92Tt0dbuXtyNNeSc0Mc/kWlgyEEwOCLAp8tsZZzDRHX9o6EZyr2
	gsgMSjmBhxx5/eDRkPJqCcQtET0j7IDyuhR095FxZDRWjvBc6r6Atr0Wj/L3bGZw22xOthvDSaC
	Cos/2RpB/JfVNKg51aDd2Gax1ZLd8PTyxWv6/6YQvrM6LQYpBBIXaZGoaG95C+k3XRTsd5WPK4+
	PhRgbH4UvnCTzIbeXEtrcTOC/+gsMhDdmMX0HxrnTSzMv/3TKoVYyyRRk4Pdbt7Zeodsq1WYgar
	L/ieS7a9b2gVKkvuZwknfZmqVRrPpJ2dVnrW1WUXgI1C78zxLfx5UZtiViy+ipXFwVsNv6vbswy
	yng4/O4HY06hG+CVuLmDct2t9bgML4Z8vF/s4C8hLvZlY4UHN2CArByX7Z2X7eHEm6axehFaVLL
	2Y+TukgEPbhGnrEumZokkmUXf1WOHA354KbZpMhpPUUHer3+dIl/2E
X-Received: by 2002:a05:622a:17c6:b0:536:6ae9:f55f with SMTP id
 d75a77b69052e-5603d7989a8mr2408261cf.7.1797362302103; Tue, 15 Dec 2026
 11:18:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261115180147.1208082-1-vamshigajjela@google.com>
 <20261115180147.1208082-2-vamshigajjela@google.com> <CAD=FV=VLjPe1U_6LOtxZO=Zkc0sRHH+28PgYVqyCGckEJ=nAtQ@mail.gmail.com>
In-Reply-To: <CAD=FV=VLjPe1U_6LOtxZO=Zkc0sRHH+28PgYVqyCGckEJ=nAtQ@mail.gmail.com>
From: VAMSHI GAJJELA <vamshigajjela@google.com>
Date: Wed, 16 Dec 2026 00:48:08 +0530
X-Gm-Features: Aa3M54rA36sN5sexiU0jGOCQ9PWb0J3PEyFcQUA28gTh04zojBmhJ6IL8QvPNnE
Message-ID: <CAMTSyjpR3y-GMVctTVW_UcaKzYWgxx6H3oTexKGHndQgFUdVFg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: spmi: Add Google LGA SPMI controller
To: Doug Anderson <dianders@chromium.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, google-soc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_111825_519275_33902177 
X-CRM114-Status: GOOD (  22.10  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-25.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 2:02=E2=80=AFAM Doug Anderson <dianders@chromium.or=
g> wrote:
>
> Hi,
>
> On Sun, Nov 15, 2026 at 10:02=E2=80=AFAM vamshi gajjela
> <vamshigajjela@google.com> wrote:
> >
> > +allOf:
> > +  - $ref: spmi.yaml#
> > +
> > +properties:
> > +  compatible:
> > +    const: google,lga-spmi
> > +
> > +  reg:
> > +    maxItems: 1
> > +
> > +  clocks:
> > +    maxItems: 1
> > +
> > +  resets:
> > +    maxItems: 1
> > +
> > +required:
> > +  - compatible
> > +  - reg
> > +  - clocks
> > +  - resets
> > +
> > +unevaluatedProperties: false
>
> Looking at downstream usage, we may also want to add:
>
> power-domains:
>   maxItems: 1
>
> Since at least some instances of this IP are power-gated by a domain.
>
> We probably also want to add:
>
> interrupts:
>   maxItems: 1:
>
> Even though the driver can work with polling (and I guess that's what
> you do now), the interrupt should be wired up and the DT should
> describe the hardware.
>
> Neither of the two should be listed in "required".

Agreed, will add optional power-domains (maxItems: 1) and interrupts
(maxItems: 1) in v3 without adding them to required.

>
> > +examples:
> > +  - |
> > +    #include <dt-bindings/spmi/spmi.h>
> > +
> > +    spmi@14853000 {
> > +        compatible =3D "google,lga-spmi";
> > +        reg =3D <0x14853000 0x100>;
>
> Should the example address match an actual instance of the SPMI on
> lga? From what I see, it could be:
>
> reg =3D <0x3a1b0000 0x200>
>
> ...you'd want to update the unit address on the node name too, then.
>

Agreed, will update the example node to spmi@3a1b0000 with
reg =3D <0x3a1b0000 0x200> in v3.

> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -25243,6 +25243,12 @@ T:     git https://github.com/cschaufler/smack=
-next.git
> >  F:     Documentation/admin-guide/LSM/Smack.rst
> >  F:     security/smack/
> >
> > +SMARTDV SPMI CONTROLLER DRIVER
> > +M:     Vamshi Gajjela <vamshigajjela@google.com>
> > +L:     linux-kernel@vger.kernel.org
> > +S:     Maintained
> > +F:     Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
>
> Instead of a separate maintainer entry, maybe just add this under
> "GOOGLE TENSOR SoC SUPPORT" ?

Because SmartDV is third-party controller IP that other SoCs may also
integrate, I'd like to keep the "SMARTDV SPMI CONTROLLER DRIVER" entry
for drivers/spmi/spmi-smartdv.c and its binding, and also list
Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml under
"GOOGLE TENSOR SoC SUPPORT" so Google Tensor maintainers are copied on
LGA binding updates.

Thanks,
Vamshi

