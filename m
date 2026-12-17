Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9070606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 13:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aAfHpBMO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRki+oku
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IjriHrdgTKEj3wAPQ3AgS+xY+OfNH94OU/lF9At+TR0=; b=aAfHpBMOSNOUyj
	EDoAC22s5qsywg9gfv84HZmZ7pnXMm6v1RYRbwOsqav3CBiCG0+tTCrruV6eVmRNUd534KwRqBW/6
	HSkCu601KqzhGXHQbcxUzFlUAY/HDq7cNfrq0hGfeOoY8L06rGtrEuJCuIMh5ZaK5dS1sOLstK+1l
	mu5m4nDh2ZvDy0MmP3s6bouOJb1+6VCRcWcpx0aUkJNBJRrPhB04moaYfypNcaojHRDeZVw3X37wb
	asaMkqg7Iuh4u2/DhmmmIWqBr4Gh7O7dE5XlsIGfbk9T03kwEx3e5b8rWQkbCW3J2zDoHuc8nWwvG
	OpkTvPvQQYKIfjfdY3Aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBCX-0000000Gq85-3R7h;
	Thu, 17 Dec 2026 13:07:17 +0000
Received: from mail-lf1-x133.google.com ([2a00:1450:4864:20::133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBCU-0000000Gq6v-45F5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 13:07:16 +0000
Received: by mail-lf1-x133.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso404972e87.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 05:07:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797512833; cv=none;
        d=google.com; s=arc-20260327;
        b=qpuBmg2TJPJZM5IPUJY0yCObuJj3ylJC40Qzl62+cfNji7b7g78YlFYdXSdvkNOFc4
         O0MIIKNa6dU0r/3uxkr74nYmfMmmH48MrNx0rNoionr5v3TcgrAbpypHxVM37ONZRZsT
         ZehXqu7IIxpBfHLxRclJevKVV5NIuwdqq6Umnn0OkfjfIQ7iSuNhuy8SWWEBdaRETjHk
         yM0rJ1mOvnu/0aLTrl/TorXzGnsGdEafNcYUvvq+iON9UPYSO39dBNGa4IGtPBN16vns
         5hlzLcPJGfx5wRYBNm/r9FzJwyyQ2XoziiZ1uNy7PhP7DTYAkqbbdwEFfOsdG/Mm/yv6
         x7Pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IjriHrdgTKEj3wAPQ3AgS+xY+OfNH94OU/lF9At+TR0=;
        fh=3zcNNCTWIQDlTw3yM0v+btbZtBTgz6MAl5/SNmVTYoQ=;
        b=RiJkAD5ejbnyNynuQ17p1ooSkuwt+rb6RwXoMw3ifGBsrkZ42MH/PFShxhEkn0SaQi
         3jOSDJPiXXHOKcayhRSk+jXx5np+2MO6npvdifPcQ1jV2h6c3U7Cw4yD/wmk69fN4ljN
         9zcPXvlv9KB9EWid6Rg6j9iNY7o2+6DTpK7p1L6X430220QZLaUcC1zdwufM+yw1IvYX
         uUkKCnyr2vEeu9fTxv9iIsjozjJ3xh/sAeY1qFgtfKxcIzhTgELBlsD9SMN92E+FMa0C
         ahiRt4bCn9s7VowoaJyNYx/iokQg0iJE+uaUORiLrIphG+Tt5lKclmXmF9pX5pnqAexh
         UA8g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797512833; x=1798117633; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IjriHrdgTKEj3wAPQ3AgS+xY+OfNH94OU/lF9At+TR0=;
        b=PRki+oku5ISIUpzQNZB4AHgC2XWJQyc5ovy9ChXWr7HFPE4ZOll+CT8tCYrSx+0jkE
         Y/GDY/vEln4KSHSPodvqZZlHXwbrioGfdOoYZPd8vc0BsR1j8kSqyaV/hDCDZrlIDejR
         L80cs4jBDZ3tYmghHdSeikv95PQxjoAchTtFhoh+2od7onIhK4njTUjDjzD6usER7/Fm
         FyLTQAiq/63Q0/7lp73upFkJGr9dQn1ELgnSrvc4LNXwrNEmTVU5+3fZ1qhrVTl3KBUc
         Uyh/VcWSXobjMv0alncAELc782dGcwfpWRAWo70z4E8+TA4yfZgquaPr2f9GjK385CE9
         0a3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512833; x=1798117633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IjriHrdgTKEj3wAPQ3AgS+xY+OfNH94OU/lF9At+TR0=;
        b=veKVuuGFIEW77dcIs+eg0xiGYrPYtVIHuN5b9TFhbSPNIn9lGPKaHg5Q7MFUI6TTph
         qa1Mqrp90DSEqJzd+5CqOVsWhSzQ2YTust5XrIPvyennaReBmS6bdXhS91wSCV6fmrCQ
         pm02C1Xeb3rJ3IPN58Ad1NGwIPVXpqBo6fZJO92zDIIWy4SIKhSDvMdnGiLJcTasu18t
         S3hKh7g8diYskIZ5lGjVQnc5WgKnvYp2DBjfV22HFIm41gu56xlAsQEM45HXwEr22rHw
         t4100emK9cI0FcV6ZI7T2JN2enP93wdhiFU2iu7lH+uemZQDPmmDY6jZtldUsUQuR+2f
         r6cA==
X-Forwarded-Encrypted: i=1; AL+hErGjRSzt8pZdGWTXiLKc7xQ2fTzFEr/uumTjshvbHVsjl1Ywci/1w68vxw+8lDhdfo+Qae6cMYK/7Vkv/xo2aKhT@lists.infradead.org
X-Gm-Message-State: AB4q+uEJ6vl9ETD5Tvz6JEBcUUmmCsecv6cTjoAPfd6OTVZi//7Syx/E
	e6AVz8+yxl2ZqHY7n+lMkF9/u+IDLZwz3gN4TMZFSvZw8EUSXyHUT3Puc3CwiZtoYFCJXKoZUEc
	DpLTAdeUWAMnv7lWQkg6RoxGWALHreVw=
X-Gm-Gg: AZFdTZcrAP4Hof4agbATVBYZf7XTDkuKEu85H4UbLczO8OyIGrxP2PSDU0CnGM4kNcq
	H4hCvR7Pr6L5znUl0I6+Jq+zlVvCY3vA+y5IRZb5S9ELWdoKPyUDxcaeVEW+JxCGmg0qxCOiKnj
	EExB4bo1+3MigaqXlCwCUPLom1FFmLfSIiWw9sKVIiD4O8p7GgaFHLNsw1jsfUtZtL0vPGY+byW
	3P6jqn6OM74e3H3GkfCMef9AYXyegtuXEFtUmE5EU7RBy/hNLzNxRqRvFBBX2hsN5yds6RQHagK
	SBd7DYf0F/hmYrHDAIuGLtFugZVCjCoe4JVbEMvzyY43tcEuxQ0w86cxaywzQZP7oznQ0x4N3lE
	jA78asiTal714fe4cUU3hfTovSlbBwBXEwwSWrNonYInK2vmlNW0PPZYW1U7ZFJDCXYROK7bB8b
	xxxmAUm+dveQE9elSPIaswEC1xpTLuZXuJZyFbnJUN/klMVF8gPESufJwetWgGkChbvzSX
X-Received: by 2002:a05:6512:224c:b0:5c3:80c9:2b91 with SMTP id
 2adb3069b0e04-5c55af1987fmr682443e87.54.1797512832446; Thu, 17 Dec 2026
 05:07:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797508448.git.stefano.r@variscite.com> <90c7d94f8a1f4e476caf3ae1d571c66ce004bd08.1797508448.git.stefano.r@variscite.com>
In-Reply-To: <90c7d94f8a1f4e476caf3ae1d571c66ce004bd08.1797508448.git.stefano.r@variscite.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 17 Dec 2026 10:07:00 -0300
X-Gm-Features: Aa3M54q0fNvJqo_VZtCTKpAUe0m82tkMAcbwpy5_SF38fh1skeTYsRrhDWpdTx8
Message-ID: <CAOMZO5DiThvK=LOUUnS2ri1cC1Rr2nmq-6wvAQeV1N87Mx1oUA@mail.gmail.com>
Subject: Re: [PATCH v7 11/19] ARM: dts: imx6ul: Add LVDS support to VAR-6ULCustomBoard
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	Stefano Radaelli <stefano.r@variscite.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Daniel Baluta <daniel.baluta@nxp.com>, Joseph Guo <qijian.guo@nxp.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, Benjamin Hahn <B.Hahn@phytec.de>, 
	Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Markus Niebel <Markus.Niebel@ew.tq-group.com>, Leonardo Costa <leonardo.costa@toradex.com>, 
	Antoine Gouby <antoine.gouby@toradex.com>, Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
	Marek Vasut <marex@nabladev.com>, Qiu Guochang <guochang.qiu@cn.bosch.com>, 
	Shawn Guo <shawnguo@kernel.org>, Antonin Godard <antonin.godard@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_050715_058430_91B8DC06 
X-CRM114-Status: UNSURE (   8.34  )
X-CRM114-Notice: Please train this message.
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

On Thu, Dec 17, 2026 at 9:51=E2=80=AFAM Stefano Radaelli
<stefano.radaelli21@gmail.com> wrote:

> +       lvds_panel: lvds-panel {
> +               compatible =3D "sgd,gktw70sdae4se", "panel-lvds";
> +               data-mapping =3D "jeida-18";
> +               width-mm =3D <153>;
> +               height-mm =3D <86>;
> +
> +               panel-timing {
> +                       clock-frequency =3D <35000000>;
> +                       hactive =3D <800>;
> +                       vactive =3D <480>;
> +                       hback-porch =3D <40>;
> +                       hfront-porch =3D <40>;
> +                       vback-porch =3D <29>;
> +                       vfront-porch =3D <13>;
> +                       hsync-len =3D <48>;
> +                       vsync-len =3D <3>;
> +                       hsync-active =3D <0>;
> +                       vsync-active =3D <0>;
> +                       de-active =3D <1>;
> +                       pixelclk-active =3D <0>;

According to the schematics:
https://variscite.com/wp-content/uploads/2017/12/V2_VAR-MX6CustomBoard-Sche=
matics.pdf#page=3D4
There is an LVDS-to-parallel converter, SN75LVDS82, which should be
represented in the DTS via the ti,sn75lvds82 compatible.

