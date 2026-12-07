Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A5F606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ta1wm2RW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDGXg6zZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LnaEadTqV3KQTI6aM0nevvacPDe3Z0GFV2JsXpfC8Gs=; b=Ta1wm2RWfW/ttU3Yky4VGusDQI
	I4dWjRKNEAsqq8743KEchOEdYc51i1MhV4QvcBmtYs8cdlRYoI7JV7NCRtUdfKWx1hM4Yr7QWrnk/
	vKkJSOshCH0D2sEHeiJLP1Yi5XQiUFvrbpuSN2RbL1pwygpat/uC//L+1oeamN9IfuwZQZOD60Jpw
	yuqS1rFPJDKxyGoUVRZ8zCQzih7rt5RRDa/nGLbN+IrymZW74haE44gXMwMiyDYiI8+EolM0hQ8IQ
	O395G77myruuHC04CoGsnJ1gnJomyt3kTacr0zKfGJ6AqrLSXP5jRvX9hhYWyhA/dJeGWYzVcMV+M
	cm77h3yA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadf9-00000006vtn-21sa;
	Mon, 07 Dec 2026 18:42:11 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadf7-00000006vsv-0fwr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:42:10 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so23266615e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668927; x=1797273727; darn=lists.infradead.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LnaEadTqV3KQTI6aM0nevvacPDe3Z0GFV2JsXpfC8Gs=;
        b=kDGXg6zZ+05c37XQexL+O8+XWv0TZQZu1tRireQsi+vTtoXxJnGR1dvu4SvshZnLEZ
         2W5DY+o4qz6oZvNRPke6a5Abh7JbaO9PT2aTYM7hstJ2sxP1sWq9MSqhRuGj3Dmssa5M
         +q3nRovH9vAcYOjPNrixbsm4H+nDeU2Z11vPuxFAiULUSXqVeNvN3X2SXP9hiI7/ydBD
         mk8CewyzcQkKBoh4eqK4hlGHUXpTUxQyFGztZyC9UTcW5zvUHe3Tso3btxgHoMhacarg
         PEMvQ4sActRCHXla0WxoTTToLKalClbNZy5smnimPHC6yokrk1mgRDDH2pUpxcemDMeo
         e4lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668927; x=1797273727;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LnaEadTqV3KQTI6aM0nevvacPDe3Z0GFV2JsXpfC8Gs=;
        b=ZvjPRzDtej1VlC+xBjyd6bwTbCsrHxeTj2Cdj1VHpBcTlBfbXDWHJo1pDnAQOA0B5w
         FXKnC43WAA26xIYnhsEZKuGwPl47CsExXUb+spUWOLYmEmm/UQZc/+4pNNrcVArJ6S39
         K2ZI4GMbnGd3T0j9VYDdRedzZO2piUdqNufUfaBUKqoMD+FPGvZEuyyK+1UvW1qW0kd3
         Z6W+QCwq+mQRP1ExiIIRD3QDenllh2JgpDQ5tAvO4w9N9KXyUN/E8UnVm7eq+nJKIQOc
         Nb9P8pZ4S6G9POLWEumQ1PdrhUXcqEZwKZgWxMgZQZxkbw24pFDWkqlftpgr7U2+hDHf
         dOYg==
X-Forwarded-Encrypted: i=1; AL+hErGstBUreG6+QAMrnsSi3UmdguAFhY/gfnPCNB49dn67MbJvIWLE3cQkFFONzSqDSzlqCsYBi0Tw0+qEZm8w5tW6@lists.infradead.org
X-Gm-Message-State: APuU4Z8uXAproQ3xuzmcVVBcWP4WXiH87FyJZrGtRwGoIet/Af4V/fGC
	V8Pe3aGNycvknxGOyQplJ7+Y+5oItVn537OD1PK7B3ZtIXKFBnduOFeA
X-Gm-Gg: AZFdTZftgl55j2LbwmBrTOWOqmJP+M9vV4gUmUCAb1qX2cPXW7lUDhk9QLRgC/r5iIG
	gv9nrNoNEa+lwOOYVBBMSFfHxrc/c+s3NfwrXvbzY/XZ2f0mQkLpoit6GcDvEAuAZE2NeXQdzM4
	sUPOfxMksZM00W9Gugh9KTlLRTUykrVasqjqKNYLeP5Caxs9K9mH9fWdYxBpgI5t7P2KaJSU95A
	xA8sNZlsgqcYmoUA7gGOnVuLGmf+t/9YeJzu7VCFVL7UKVN4hLy0Json3grtL/wJJmuqLxwfEF4
	NkH4LgWVEKvRg9VdiIVM8VKVvLoVb0ElMbiQxeRzplopiU3V8zd1WQ1QIeC1n2oAMd3O5jracAV
	sILFJ5EoYXez2XoRE7UF4ckuEGR7WRLhu988NEru9MFslN5phy6bgkCbsIuALDGpifxHBDbMf2X
	JGGdXAmZ81YbCu512EGjQ9ZjM+mpm9qhDYe5IDp6uS0szqHDMa2u7rYKghVf4nOghMtDc7TN0N1
	oo5EDQBagUgYHxAPvRshL6iIW3aCpfAqcH9BG7j4GkzdYLJ2kz0dtAHYzitGPxj9aqJbUTX/uZy
	oMae5a+IQv0Ojhd59/NpjqBjV+vmxGcrryuHoCon
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr226363705e9.20.1796668926470;
        Mon, 07 Dec 2026 10:42:06 -0800 (PST)
Received: from strix.localnet ([197.250.49.105])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba19desm6470625e9.3.2026.12.07.10.42.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:42:05 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Ulf Hansson <ulfh@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>,
 Navid Ghahremani <ghahramani.navid@gmail.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 mfd@lists.linux.dev, linux-pm@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Date: Mon, 07 Dec 2026 21:41:11 +0300
Message-ID: <nsvnPEOCQFCLVklhhR9zXQ@gmail.com>
In-Reply-To: <20261202171205.GB98551@kernel.org>
References: <20261120-zx29usb-v1-0-b0433258e51b@gmail.com>
 <20261120-zx29usb-v1-2-b0433258e51b@gmail.com>
 <20261202171205.GB98551@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartYX-tyRuTRlegKAGqzU_ElQ";
 micalg="pgp-sha256"; protocol="application/pgp-signature"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_104209_219677_17966ACC 
X-CRM114-Status: GOOD (  17.15  )
X-Spam-Score: 1.2 (+)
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

--nextPartYX-tyRuTRlegKAGqzU_ElQ
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Lee Jones <lee@kernel.org>
Subject: Re: [PATCH 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Date: Mon, 07 Dec 2026 21:41:11 +0300
Message-ID: <nsvnPEOCQFCLVklhhR9zXQ@gmail.com>
In-Reply-To: <20261202171205.GB98551@kernel.org>
MIME-Version: 1.0

Am Mittwoch, 2. Dezember 2026, 20:12:05 Ostafrikanische Zeit schrieb Lee 
Jones:

> > +static const struct mfd_cell zx297520v3_socsys_cells[] = {
> > +	MFD_CELL_NAME("zx297520v3-socsys-reset"),
> > +	MFD_CELL_NAME("zx297520v3-socsys-power"),
> > +};
> 
> Where are the drivers for these?

The power driver is in the next patch ("pmdomain: zte: Add a zx297520v3 power 
domain driver"). I'll mention it in the patch notes in v2.

The reset part isn't there yet, I plan to submit it in a patchset that adds 
support for the Ethernet controller. I can do one of three things:

1) Simply mention this fact in the patch notes
2) Remove it here, at the cost of an extra patch for adding the line in the 
Ethernet patchset, spread across kernel subtrees
3) Send the reset driver in this patchset - although that will just move the 
unused-for-now code from one place to the other

Please advise what you prefer.

Cheers,
Stefan

--nextPartYX-tyRuTRlegKAGqzU_ElQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsW/ccbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoi4XYP+gNN14OUt31laHh760l/
BQtzWKJNyp10jEQJeiFqnD5czNXC2VKeACDHhF1tGCeDkw/+mc4IdPrYsgmHDxUZ
ZGN2RlOuilRnvVocbG1I5riQCQckHDL5MeiSaLmrhsy/ZUO6kZH9WTxCgMB1ZjWT
/9kvT/R6HTOX9oxihqemccLzATqTjBNQT/oeia4QzkfMuwH2merl5Nzod+l8CACq
bp3ZYaB+kFUx3RCxON1WhghOjlPKzrHJDHsTC+n3LNDBpSNJNepWJLqRKH3HOUGH
wGQ9+G35jERYQB4WkickPKnzUA0YzoO632c64I2dl9+krqlhZ8Eh3nbJRhDTW+NN
UfMikWpXcq2h+HCPjxiKHIvxe65/ew1LhaO80HjpyWMrndyuaVr1OyxtNMcKbmGN
ujNdnWsBPbPjAxT4rXpf2VDilMjzy7s5xAix8140uEu5TcYfhrdMSnUS8H8BDWKz
hm84sWs1oS6fxRk0PwGrFLihadUijLQU7v1P4mZePy/kWhJQRldmNaKdRoRgCHjK
k0Xwk2O8cBEc5e93FnuJJO0hqz/yLCVU74MrwAixMwT8bK//FAwTApbRUwjWtSl1
c4Ic2LZWJQsk/ahYW/uL7irG+wAfm1nzEMmdn+7W1ggmvFvtPiagbEyX+DJrA6Fz
lc26PwsA9ijMCqtCGxN2WPdH
=QlQp
-----END PGP SIGNATURE-----

--nextPartYX-tyRuTRlegKAGqzU_ElQ--




