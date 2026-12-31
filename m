Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4F6606A683
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 15:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TCMReoYh;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=orosqCz+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LeysaYUwwv/kvR86OF2G7U/AWxrB9W37xkCI2DE4dgg=; b=TCMReoYhRNjwHY
	MuYvpVNMquTggAhWTJNMlHhurw3m54XpPO2RLtcJAxqQi0tNLt1TpaEXrk2kHm+HRqoco3rrz5LsB
	++J7l7eCKJistOnHEYmWubwEXVz7J9f0n3t6fSbEBzgliSIeq+JzgcoudJIJXqTJNjZmvkm6E7KIo
	dy8mKeFsQ3QponOy3cqHM9iP07xGlzJgULnq8JQb1BUqWXRtMlHXsZE5DrvcqIGUyQuNix4NTiYWK
	fpVaWqKZDH61RQX61FWAT4NJYA8pJmaBm9PQVojKW7BQkv+B8F6/24Z+AWu6cTvgj2HryaiMqkgGj
	kGWvZjdN40wDr5U6Jz7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIWx-00000000H8M-22x9;
	Thu, 31 Dec 2026 15:57:31 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIWu-00000000H7y-1oTU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 15:57:29 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so12658515a12.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 07:57:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798732646; cv=none;
        d=google.com; s=arc-20260327;
        b=EDkYBaRNRq7SonbUT90zt/7UV+ayNrUi5V2Jel8wr2Epynifs8Q6pkb/mRvW63z9OP
         ZnTj2gLHI7DuMfbZjrVxDdzt4AEUHQpojqhjtW7Ycsib27/ldAr2BdWlMPfD0Oqgqfbe
         P9CdTQo+PdN+x+X5U6YWu1G7RabSY7e+2Sraxcvdg0QG5eElJsGXT5TMVInql1Uh+ifu
         W/exW/kuFlDGmKemkzt2LBDU2zz7tZmjarsbui/nuRwc3GvwrdaBBvU+TKUsVtU+9+FM
         dT5lRU8VIxE+TsyJb02oyz3u1HZtlwigsQt/EEom31Nhu+MMp3/LNbtQsa3YfIzg3CZM
         8CUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LeysaYUwwv/kvR86OF2G7U/AWxrB9W37xkCI2DE4dgg=;
        fh=lLD8flSmBp4AKD8shqAwSLKNmFSK0dBzvVw8VI3Jd6k=;
        b=agpg6nq5fvDiVhFwcA7I72ND2MlhBpJNQJVQvlIe3z93JJns+uqNDgTWFdk2sj/wW9
         Byo8JBNRJCN4INfgs6Yk3yYrkwcuIstl/OlvaUHNXRpq7q/Z+/Rj4rjKHXA3vl4LPuVY
         4XuYfl3OX2RZJWKV/De7WuYf+e8zkgqWENXzfS11yN9x/QUtd2jX7V2MAKe3wyfEc5A5
         s65Jmj8mgup74zkiFdv91hjZ/OWigws1SLiFJOff4JaJdryNZ11u6E+s14RNwGhEGjoy
         I9wrROz7SSBmNnu45G7xseXmo8W0ZXgPedzNO6mMEHFrstHjC132nFfJThEUFaFMqqdq
         90dQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798732646; x=1799337446; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LeysaYUwwv/kvR86OF2G7U/AWxrB9W37xkCI2DE4dgg=;
        b=orosqCz+9o0Mg6vSzDadUz1LarZe5cwwdIRXeqPb0LQ61TuXihKaS9RoGKyu0GjaFq
         qp3XTdXftMvJ9nfHumwj+qc5/IRsF3F424wvuHhXwXEYm3cQtqIcHlq+vv4TCNoC7zEW
         qndt22nHQmZox34MAVIe63LUGx3C5TD/AtxSfDoV2eIw1dlk76y950XWksoaYFjMDb7C
         I9ZqNAzDi9TRoYSkSXg7jyUCH80HRql1zvbgkYoWAKz9nlXm2i/Q7KvEl9SiWmbBWf/g
         5q3iPl70qUep/gRY46Ze7/h9AhhrbmS7RMUL6JZJovBW0J2QUyt4nlCsS2qqtzOppYnE
         0Rsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798732646; x=1799337446;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LeysaYUwwv/kvR86OF2G7U/AWxrB9W37xkCI2DE4dgg=;
        b=PvVtjfW7CmUxxsk/zVPP2bGQ51iPcDT3FOfw1RKCIGHZPPa90nFWDz+cr5j9GwU23U
         gVGdUJv5BRvATZoB6A9FWyeZU2tOIY3OO+39QUNvyuG9Zkhxehfsw7jh8pPf046IBD4R
         nwDegE5s51gtd2pPPbLbzbg80XRpCkzp8ugQT2iUaNVlnuuFMpwc5KC6HM23Gf/dgJvL
         OqSxH2sCgEScZkiviFiqU37I5hG3PjJ6LFIYIVnNnrHFnE+4ykm2Qa/hBWZ0vRU/XLvQ
         pty3W2Mn2C2QMCPCT0yINA2ZxZRbeye8udubFGQv5/Q/YHEZON0NOWIuhrPkPbcl7hRF
         r/eQ==
X-Forwarded-Encrypted: i=1; AL+hErE54E0fYQWdyI2TWUovUwDZvK4Bxm6NiOuToRn1wyEzMeNAJxnrLugiuILFr21WSdPLsRJ7jNj9AkRYpW871tr6@lists.infradead.org
X-Gm-Message-State: AB4q+uEH8Z23KXbKKc4Spl1gN41CQXpw1tsX6rEI82+DvboDGmJp7/KR
	Kq/BMO4zdDs3mqf1NKlfvzsxK+vD1ILL7ByKVI+/jrMXdLnZzr3bOjGxmil7LkSNoKxH3XO7Sbg
	ETTFfPSGL+AhFnKaHzGKD2ZiYOTCJrE7jCPI3XGrskw==
X-Gm-Gg: AZFdTZfGS5GbxwKW28rqjIDJwlEsOT+bzIV0zwT9leKhIHSkZKTEZW1i+YKJhSIPjrR
	q0/XoKGYtl5tMrJ/q5h+zrpt7BXKUlIO7oDPprdp2h3tyP04dmnk8J90I+Mcw44LiZ1a7WXzxYp
	gJolNlcnABonvN7XdT7+ShHA/45HINCKcVbo9vkKoqBHnWoT/MLSShZ02CVdCWaeM51xmDAnAVS
	VB4qwDhPdkw3CcJ1rGUj2rLK4f54L0um+FtuPFh6JMdPBaMxtFsVAC4q5Yt/5FrZs4PUduIYQLs
	jujnGTK57g4CfpEwesYkUGwFxWSPEj6qZ5rrmnC2EE5h1mdVoUd2Sw2r92fBgx8IXbzcokb2xlA
	GMwc8M8PNO/7o5ARzc8u+9+hfUo+JRkKc8pSB7J/zlLT7tikI1IYb0UzNsKyHl9z6ZsIheZ0s3v
	VQgvGuN/umIZaWHHSqVaX3B2D2au9OSf6tlmljWB0PegSE5GgF6IPPlmUKGNJWRAl6RHGzq/bTt
	pF49jq+ajZf8p5+DkaqH/dm
X-Received: by 2002:a05:6402:1d48:b0:6d0:4530:eab with SMTP id
 4fb4d7f45d1cf-6d2ff8cdb83mr15020522a12.32.1798732645946; Thu, 31 Dec 2026
 07:57:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223183920.421213-1-aubin.constans@microchip.com>
In-Reply-To: <20261223183920.421213-1-aubin.constans@microchip.com>
From: Robert Marko <robert.marko@sartura.hr>
Date: Thu, 31 Dec 2026 16:57:14 +0100
X-Gm-Features: Aa3M54pXkGdagbHNKUxOclMLwcFXYl6q6gQeUnHMwjOUWQodeBkBvbX2OVG4AR0
Message-ID: <CA+HBbNHGfjV4LG9_Xox6_crcnX5U1jWiAygGXdbmAxCZ4RNurg@mail.gmail.com>
Subject: Re: [PATCH v3 0/1] mmc: sdhci-of-at91: disable selectively clocks on
 pm runtime
To: Aubin Constans <aubin.constans@microchip.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>, 
	Claudiu Beznea <claudiu.beznea@tuxon.dev>, Eugen Hristev <ehristev@kernel.org>, 
	Romain Sioen <romain.sioen@microchip.com>, Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Ludovic Desroches <ludovic.desroches@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Ryan Wanner <ryan.wanner@microchip.com>, 
	linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_075728_498682_3F47C83A 
X-CRM114-Status: GOOD (  15.00  )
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 7:40=E2=80=AFPM Aubin Constans
<aubin.constans@microchip.com> wrote:
>
> Hi Robert,
> Per Adrian' suggestion [1], please take this patch in your series aimed a=
t
> supporting the Microchip LAN969x SoC [2].

Hi Aubin,
Thanks, I will include it my v3 series, will send out today as its ready.

Regards,
Robert
>
> This patch makes the run-time clock disabling scenario conditional for
> SDMMC hosts in newer Microchip SoCs, notably SAMA7G54, SAMA7D65 and
> LAN969x.
>
> [1] https://lore.kernel.org/r/8701b079-9195-43fb-95f6-a7604b290cd2@intel.=
com
> [2] https://lore.kernel.org/r/20260907132617.1198548-1-robert.marko@sartu=
ra.hr
>
> ---
> Changes in v3:
> - Edit the commit msg, referring to the "GCLK cannot be stopped" silicon
>   erratum.
> - Link to v2: https://lore.kernel.org/r/20261014202619.715573-1-aubin.con=
stans@microchip.com
>
> Changes in v2:
> - Edit the commit msg to say the patch prepares SAMA7G54/SAMA7D65/LAN969x
>   SoC support w/o immediate change.
>   Also, move and summarize Romain's own commit msg close to its sign-off.
> - Restore Claudiu's author and sign-off email to the microchip.com addres=
s
>   he had upon writing the patch.
> - Link to v1: https://lore.kernel.org/r/20260918153414.909333-1-aubin.con=
stans@microchip.com
>
> Claudiu Beznea (1):
>   mmc: sdhci-of-at91: disable selectively clocks on pm runtime
>
>  drivers/mmc/host/sdhci-of-at91.c | 48 ++++++++++++++++++++++----------
>  1 file changed, 33 insertions(+), 15 deletions(-)
>
> --
> 2.43.0
>


--=20
Robert Marko
Staff Embedded Linux Engineer
Sartura d.d.
Lendavska ulica 16a
10000 Zagreb, Croatia
Email: robert.marko@sartura.hr
Web: www.sartura.hr

