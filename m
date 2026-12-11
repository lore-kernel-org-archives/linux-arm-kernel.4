Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068AE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nKythd7J;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLga5+ZV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k5b1GcGwGvdAwJ3UszNrhhv/QY6qaYoEGS7ze7kBaZs=; b=nKythd7J9ZEUYh
	hw47LLT5pIs+0jOR9/lK3rrgW97Ru2amXnXP3GLCYMGMYOIP41Ut8Z94OcmBURUH9Q0baaihzHA9E
	xk3lFiE4070yftUau3JAyVIRYmhdmHf41hrUFTrC8DWRpJGqXBcXSpNJTv0Ms4dcjYSH4MZNpDVA+
	Lue2ue6AZb2rRGGJA4/yJvHFLprx+6mIry5uYfL5sejnz2Gad3HSmI5LfC6DsNjkgmqQeWOgDDvNW
	dBPOt+UZ3hZZkQrpBmLFRNC+wLCkNI+hJeC+8q7XakiDlMIvfqQBGs8oRGBp/Q3htJBLU8VQZXigd
	oK8S7eunqzXmwVeTkT/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxsZ-00000000QX7-3wAV;
	Fri, 11 Dec 2026 10:29:31 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxsW-00000000QWM-3xV9
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:29:30 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f06ff94acfso3125225ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 02:29:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796984968; cv=none;
        d=google.com; s=arc-20260327;
        b=XHcye8r0xDNQoXyvOXnqyVxWqkCZ7Ug2cpKumiSUBsh2G2W3UU80LVABn/pX8PgPMF
         jYYN9xzgo8XpisC+RqcaiJ2Q4lNe4fqP0Q/B9OxnU/urwf4dZGZq6ikiS4bu1RYj3yN9
         eV9ZoeaAVpsAjODGyrjMlC/X9ABc4WJWR/jE55SoRUpfglhEeHG6xvKBviCHanszejA0
         fczCvxlsmpJptEa6Tg2OiCYhn9IIF6d/D5KSje56e7msATSLwQPdtCwrI410vG7nzkIU
         HPfW6mLVTcuP2A7Ic9bKXIxxmWAvHJ8ZjXBY9Ek1ASSkErugvcBMNjSXVGlyLFXEXJ3s
         Bbww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k5b1GcGwGvdAwJ3UszNrhhv/QY6qaYoEGS7ze7kBaZs=;
        fh=NHsirqjySLtbJYIpDDTdCLp8gHS0i5/MSHC77oePT5U=;
        b=WsdOcR9wSne46jlLv02EHD5kc2tBlx4cnwb58vwUBg+MmF1bvMH39Zp/y6rne6cQ45
         pabxnPQITklWe9ZH6k1FbCeEB1vqT0Ur8dRdTeNo7b/1k25BVQ8bxroC4qZiVy5FaEW/
         pj/LcqaZx4H43d7gqEJNSld5tiVA0kf2rY7Mt3CjMS8POUVU/7jOIk7Oas9F5Y8cg1kT
         WSEk91Y1d98GIuzIw3INx63LD9bOxXphFjy1V1aGGxYSzF6Ni51Zey2wj2ui83A5qL0T
         nQWGxawi3cVptRQk6ugKIGkXaxnT7gCSG/d0qS2fQBESN9MiR6g7CMoPWOQ0uCoHb+bj
         XcNQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796984968; x=1797589768; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k5b1GcGwGvdAwJ3UszNrhhv/QY6qaYoEGS7ze7kBaZs=;
        b=zLga5+ZVVswll2BVUZ8MV2PLF9lwZM5enaPJkrhKJcbAjX78pp1lT9DtDoOs0F3Tbg
         CREU7O2lkM7+CVAiyF12f+4VXaEPIMG4qt1n+MtbkZvfjeJtiGBPunrEz4fOXFENlcnc
         YHieMx34tlYo5QKh235QQBdEGfl4/OjVT1wAv/l2hdNm96KJGmZXKE4ALHX9LOvBz1jK
         KqexHNWLdFs2YblzHFKH4tPuZshg2aliF2OQC9MNpKP0Ir8ed2FgNurUt+ZsTF1I7cJ1
         /eOdz5dSF6/BD3dtx9mv6fEmAnq1rw47XZQRbIFbcYzdXI49ZL5EebBG0Rh4xWp2s0/M
         0nxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984968; x=1797589768;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5b1GcGwGvdAwJ3UszNrhhv/QY6qaYoEGS7ze7kBaZs=;
        b=jwyMiO0XTOzGzneqkiMFdfwxRVDiFCS6S+y0ZGhFvqLAhHEsx+JdN9ygF+ro0Xr3tS
         C4vc0beYPRYjNmzrv+KxQzKrLbE7dz8run3c5/210gpZOwMTTZ98no/0GtA4xLQC2AGV
         64VzhJEoT+q4W3YTEYhiBnW/5S/SmY9J1r5ieXoBB58G66GwDA+WaeHO2QEPdf7iXzi9
         c2zdTP+xpD+RTd2YdZdnI9MubO997xRCVjJkd3Re5Ta51oPTO8th32oxBJxQl48TN/dS
         dzhjoP8pfRPSpynr1j9SEcEbxqsS5oxTyVjshGbuNGEAhlG019ql2MZFCjP9BgwBQYib
         hNag==
X-Forwarded-Encrypted: i=1; AL+hErG+VGSGT56u35m2kOxx+NGNm1pHQTiaAR00IQ9evDWYmb+3Qy+nikfswDOpi91gt6sJZ6fNr3P+WAyQd8zVXeMv@lists.infradead.org
X-Gm-Message-State: AB4q+uEnj5/jRfshG75EgITRkBSOdPX0jWGlk5oTEIa/vA297Hfda+30
	Z1HaFmxGKbryywNYpUqWEeEQVmburhHo4erNISAUkEzzzcvEK/eUw4X8Ditng2KZR40cNAfyWAW
	4z8wEMpAON568xxJsbTTFpdUADfM8aUk=
X-Gm-Gg: AZFdTZfhQx+P1bAstfDfrgDo+wdv5pdQyxKETpA01tAhCOr2ZkLzpGFpn17FYZqxASp
	36wtzGN1a/OpL4xAS1uz7aCxdmrrPnxN1vk0lvpmhj5yVXoTiE7QmZkzoQt+apNhXr3ecbRvsiw
	JE5T3EkkExHBUWe0MeArYJeNpXetTfrs1tKu2Q7ZNs25ROOrHko8/ow5F1+te7Su6gQ+j3Z0v0S
	Jxv2iXXc9ipkexPzWG3Q2LaBUcYzl67eW+3l7t3SdPDI/ZD5xbhyl8CT6drDc85Rsltby2/0gPn
	fRQCtalmiLhmIu2J6O8TB2/mxc2dHJl5AnotQCwjLL5bxUshFhVwVMOTdI76HpCh5wqWCtxYFPI
	b76KYqHG1SVtennNJQkmsbSrzHi0x9qmKD/Zd4ju8T7Ge8tc0NbAUR0MmxNGr5A/ewXldZNW/xK
	l5K+p5/4lmnzSD
X-Received: by 2002:a17:902:e546:b0:2f1:8f60:3b7f with SMTP id
 d9443c01a7336-2f47b585027mr20417225ad.7.1796984968032; Fri, 11 Dec 2026
 02:29:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129234207.138115-1-pmazzini@gmail.com> <20261129234207.138115-3-pmazzini@gmail.com>
 <20261205014712.44844-1-pmazzini@gmail.com> <axbUCFv0t5ZMbYgb@SMW015318>
In-Reply-To: <axbUCFv0t5ZMbYgb@SMW015318>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Fri, 11 Dec 2026 10:29:19 +0000
X-Gm-Features: Aa3M54qAH1Hf4mwCmVC9qh-o6NPkBJRoilzyV3XWODu27TBN2wH1lLwDr3er6Rk
Message-ID: <CAAxh=jsHongg21DzdZ=7w2QzUwvzRvb52p6=dPeS_kMGUk_exg@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, Mark Brown <broonie@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Alistair Francis <alistair@alistair23.me>, 
	Andreas Kemnade <andreas@kemnade.info>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_022928_982054_D4F8B720 
X-CRM114-Status: GOOD (  14.11  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 03:43:00PM +0000, Frank Li wrote:
> supposed imx_v6_v7_defconfig have not dependence with other patches. afte=
r
> other patch picked by maintainer, I can pick config one.

Both are now in the regulator tree for 7.5: 5f828ac25ef9 and
2be9dd043c0f.

Thanks,
Pablo

On Mon, Dec 7, 2026 at 3:43=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wrot=
e:
>
> On Sat, Dec 05, 2026 at 01:47:12AM +0000, Pablo Mazzini wrote:
> > On Sun, Nov 29, 2026 at 11:42:07PM +0000, Pablo Mazzini wrote:
> > > The SY7636A is no longer bound through an MFD.
> >
> > Hi Frank,
> >
> > Could you ack this, so Mark can take both patches? 1/2 is acked by
> > Guenter, and both depend on 5f828ac25ef9 in regulator for-7.5.
>
> supposed imx_v6_v7_defconfig have not dependence with other patches. afte=
r
> other patch picked by maintainer, I can pick config one.
>
> Frank
>
> >
> > Thanks,
> > Pablo
> >

