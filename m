Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5542F606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tRqWfVaB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkX3xApQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UPKMtY2soONwADbhvDFc29mnRU4C9TxwVK8BpBz8uyY=; b=tRqWfVaBe3exjy
	NHexkN0LCRuCrmDSmMDfpXnjPHQ7TheuxpXOPY9sFXgVYOuSQFhpDoTqwbwhhpfzRTJPuTC+/v8Cv
	ZACKbSoVrs5bltEEqb3miZb1ARkY7nVWD37xxJP7AFPXBiA22XJrLGn3HF7Vq1byo1qnGSLzfk8Ce
	L32tPityzSQvoqistQQZfRSUzYcGe84+OBg3dAFm/ZXFqeg8lgKb3xbndL5senWwsKk6Sfl1Nb0V3
	MRr1d6GWG7cSuM1b/TO/1AOLEFktJWcto2AzzP/iuBjrnS5zoTLZvVg0VuaF5WMPddX8EHE90fMm5
	om8IEttxQZSSCdoZ7GSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3Ts-00000002lRc-2QpE;
	Sat, 02 Jan 2027 18:05:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3Tr-00000002lRV-2DZe
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:05:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 25ACE601E1
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 18:05:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D28FF1F000EC
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 18:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798913125;
	bh=UPKMtY2soONwADbhvDFc29mnRU4C9TxwVK8BpBz8uyY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SkX3xApQVHwD4g9pVJADaZrBgX1HSqB3mO55GQGJZV+pmQ38vRBfYO4DvZiNvO696
	 /COz0+7vzUPvewMe4S80hB5Quj7bt2+mS0rwf0ph1IM0nh+Vp9td9C2R8SgPNPDExM
	 7lY95ZBbnW68B0wU/T9cN6+Z6itR+QLOTTLZvCoWwQ8LOUW7Zd9GdPTDRMYC05QZYP
	 T3/zwHTdprjpM2Pj/DUiocTWtJff00DpSjM2TmNuouAw+EjBpq8tazeBnhlZTOPtFg
	 r5AUI59a1Oa8gunimBwmR5ZWt9yfftK/6bcQrinhGd/jSOrs1Cb52lwkA3DVxhiIKn
	 gKpWCwr2PwG3A==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3c4a50a7f89so68726731fa.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 10:05:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHj1uweyZTkoI//Rz/AWxxCii1TEo/H7yp7RmhaVgN0GWFPLhXujCMaXHqiaxDWOTb3yjoFpaCQ6Yo7UhELTb1R@lists.infradead.org
X-Gm-Message-State: AB4q+uHUoViZTUTLUFNvjJ5W3uvLfKDpTalOx4Tdlkih1tsrlYrp4MPL
	K0vpZlB6OmSLBQHsKxmjfGG4Tcl/PihJ8BNHdzwVB000kLv5vs2AvdNSIbDMhiTcl4+ZqB8tet/
	G7duc1l5ZkeI1ZVex58lCtD1x6PDLeiw=
X-Received: by 2002:a05:651c:a1a6:b0:3cb:81c1:4f55 with SMTP id
 38308e7fff4ca-3cb81c17741mr39629721fa.13.1798913124249; Sat, 02 Jan 2027
 10:05:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20270102140417.1204477-1-hjf3108@gmail.com> <20270102140417.1204477-2-hjf3108@gmail.com>
In-Reply-To: <20270102140417.1204477-2-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 2 Jan 2027 19:05:10 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Ewd5pK0wP3uSo+8Epzfh9+Zm1TycCEm2vU47hkaHLew@mail.gmail.com>
X-Gm-Features: Aa3M54oqOiFjWUYaWoK6j9rxZ38dGEXd-ymxTDKR4IKbxXuteolkvJCE9pqV4Uc
Message-ID: <CAD++jL=Ewd5pK0wP3uSo+8Epzfh9+Zm1TycCEm2vU47hkaHLew@mail.gmail.com>
Subject: Re: [PATCH v2 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Lee Jones <lee@kernel.org>, "Rob Herring (Arm)" <robh@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Jan 2, 2027 at 3:05=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wrot=
e:

> The BCM47622 has the same PMC3 Power Management Bus as the BCM6846.
>
> Add its compatibles, and BCM47622 specific data.
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

