Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D840606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SpFd+0wW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sdw1wOuj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AAC7QZYROPXyukpIESYfwbKZxRQsXrBN048sWUkmc6k=; b=SpFd+0wWof+etZ
	Qx4kszrna/H1l45WIW6VFADmQOlbD8A60EE+SoO6iMB56zZF6A4OaEhGPVwcWY8tl+W/h/juhY4Wf
	3azmQ7qAmoKqwKNocTkMS6D2kN7hGBZYazj7LiExAqfqmEbxJZZMKwTiSsFfPfOA3sU3LwLZctmqD
	UfO6vlS7wzuKp45zcqbJZ69UKmIswFXj9+oauyjnbgVpw2rRkCNHQvy46S4/O50totDqfn8LjuBL4
	hK5xlhNRCH3X4qa2+5Rd8ftp2Bz3fPH1fQTrGfKQ3UXgDKJsywlVZjuoaWwvog5Eqjtsv1mQCNsXP
	pkXK/vaz12FIemb8ksvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB1t-0000000Go5p-2Aum;
	Thu, 17 Dec 2026 12:56:17 +0000
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB1p-0000000Go0M-1Lfi
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:56:15 +0000
Received: by mail-lj1-x230.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so7662501fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:56:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797512168; cv=none;
        d=google.com; s=arc-20260327;
        b=NbyMKIJmodR+DzpcxdHoRnyY+7oMGzEkyHo3dPfRKDhAdnBhQfoeVaSrLSKxB9SAJu
         DNfANCxUEoy0I5wwCUX1F6rMmCSy9FpudWmoGPs4W/ccSqbR2hB5CWi0ljewm6c3u3YI
         6SOEbv3a8/QFpRfZ9AFHZViNOcw4D0FbmXV0uUrlToz+KQVt/RcqejxMWqCy05MTgRyg
         /HYGbLV8+UYZzc6eUC/Ugu3E4zUMI3TdyQwVlUYWt7kizrnoQui08a9CqBNw5HXU05du
         Ql6waIB+PqoykeZchC5uUHrwKPCkVN/UB/O+Pr0WNr8mT9AjonkkESFAdJPQ5/bEUiAU
         EtGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AAC7QZYROPXyukpIESYfwbKZxRQsXrBN048sWUkmc6k=;
        fh=PjCJkPmg+RwxxhOL2Y1bTP0HLl3kxPTpVeIKA6ywe74=;
        b=sO0U/muS5hrwD9w7uz71I4ds01a0tDJiLGl6MciOaIED9B1V3sjkhCjrVSOYXwvvSo
         2XgSpX6jaobKalmn0hjKKEaO9jd36MtPFmR+ZRZbRH2bKp3Ni1hd4/OKIs72P9xKCWe4
         N5eIPEA0NU5Oz5mtByazsfV36U7IeaiHr5NsOYBx+EOm8OWio2dE3COYhLDuIKXI6XMK
         S8tVNCatde7xcD0lWfz/hmCW5q3imn1ukh72RATf11uMZxOPz0T2Ag6Bi+27lZt5m7Ha
         i4QZ9VPai3PHEGRtdUQF8GZa67+42UZdugg7by3yAzOD0Nbs2Fj3xYnnzPdpwfizqwQ0
         IFpg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797512168; x=1798116968; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AAC7QZYROPXyukpIESYfwbKZxRQsXrBN048sWUkmc6k=;
        b=Sdw1wOujDT282X5faMS8kjqq2cE2oGxJhgU8bXzTLcwSgG9adMghzhETqL5oukmV2k
         f86PM5NP4hlP14Y65rjfvGqHAS4k7SbA4zQjFKaobok3x/OO68Inr49IufEBNI1xittv
         d9ktkA6cHOF8U53Ynbhe3Vctj61IUAJYMP/y8zJU3ZpIXHQe9mfaxxFv6Uk/gdoEP+W/
         2sg194Q2ViUMWqE82CIb46Y03lsg/h4I6Z3N+haDmhXPo6TiC0E7FDk/L57HpRokjlV4
         JZUnBY5a3PcTcpgQQMNuO508/LROWnpXrikR9kt8TcWR3I1gJBu0yBFkoyhde4KSIvah
         xPIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512168; x=1798116968;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAC7QZYROPXyukpIESYfwbKZxRQsXrBN048sWUkmc6k=;
        b=ldaWWhd6APONUCcXBN7vsWZmuV1YHAVkQ4ThOM8QBeuHvUnNdW3FfJMhQyeuSjEKkk
         PtYZbBkiMBgQ+3nX9D4APntngqYdCBCzVLDI/ahB/FI+xRw3RLPLV+JLq13QMexJenZg
         jkzybgWhibAyAJiRvU8yxKZ1A8tloETTWP141SPQP9IZNWijspfFQXe6v7hMDuwFrDCX
         CgiA3hX8Tr+csI3cyXsDICnf768eSHXVMGaIJJraFiFhQvBTxVvswuFcp0oQT8GiEkio
         qzsk2Q+zV7t09IYzcnVMCKe2XqSFr60TxqjOmWUVg9wNt+COEcu4kYs3ERw/vXU8UM3S
         In3Q==
X-Forwarded-Encrypted: i=1; AL+hErGaQSwz3gSji8ZkQUJhFv56vRTxusZYfATCbT9OHwnbrg4u1CnGD/1TNxpMT7JRWU8C5fwd/vKUMk7Ff2aDt37s@lists.infradead.org
X-Gm-Message-State: AB4q+uFYX+OANupWhPB3vKKYNsRJeIiVI749Z0qeWx3TjFL1azTXgx1u
	XaVL0hLRklWlryTuSpI1hIXDd66YirFMTrXqMs/J3nxGB86tp8CGBVGuz0XptZR+FbsjMvS5rui
	VXDQuxEcl65dLyawHIqj1EFIa1X6OCE4=
X-Gm-Gg: AZFdTZcQ9hHm5+SSUIJSjF35uDl+c7G5wBb/k3YvGyem7o95oA592IljmgUlWlcCqFo
	XyqlDW9PoOAXGey8M4QTwtulbqLk4OMTt0F0Nc9OMIcXDAbPr70Zcn329c/darX1oHVPj0y10qe
	qo7A3XFgXYn1Ry3bmbaBFNP2k1IAg7X91zV6P8Nzjzo8JiGS9dOAH/J9Aodgg+LyZYwJrVQSfL9
	KRlxm8snbGQfeuGbXMs4EaXqI5Nu+efO41cpAQbmJzvAjjCdfuNd93pRDp/0AVpphkhZgT2vbz/
	QJkkLBq8LdV4Dw1ANM6N0vDP2rdaZa+gXKSRa2HR4UfwXzkckCbREX+qDOesDWG58QEdvuqB3Vv
	khXkl1GfqtCU/C+TnXbT/hQsQOktN0DygU9G2LEfuLXdO1TIcCdKrP/4CoatuZihmns+UVC95kg
	uUU6fdJvNpgGmgLcVd2Wsb+D6CmE4DK+UiYW/Au1fIsmf3q0s=
X-Received: by 2002:a05:651c:2546:20b0:3ae:6f2b:6caa with SMTP id
 38308e7fff4ca-3bba5b02ce1mr3542291fa.11.1797512167582; Thu, 17 Dec 2026
 04:56:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797508448.git.stefano.r@variscite.com> <d4259da750721574b9b0996a0fcafd5be8bc80fb.1797508448.git.stefano.r@variscite.com>
In-Reply-To: <d4259da750721574b9b0996a0fcafd5be8bc80fb.1797508448.git.stefano.r@variscite.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 17 Dec 2026 09:55:56 -0300
X-Gm-Features: Aa3M54q1j3MA0yApAKKU03xTAeU0IuwqXqRelVgACOYIc7MXp4quI89XAMq9ESs
Message-ID: <CAOMZO5ACcjg67RScwkk4DCvG6mG79zhaEn8V4TCObcU5oCTMoA@mail.gmail.com>
Subject: Re: [PATCH v7 16/19] ARM: dts: imx6ul: Update Ethernet PHY reset
 timing on Concerto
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
X-CRM114-CacheID: sfid-20261217_045613_464465_4A594D0F 
X-CRM114-Status: UNSURE (   9.15  )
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

Hi Stefano,

On Thu, Dec 17, 2026 at 9:51=E2=80=AFAM Stefano Radaelli
<stefano.radaelli21@gmail.com> wrote:
>
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> The Concerto boards hold both PHYs in reset for 100 ms and access
> them as soon as reset is released. Use the timing validated by
> Variscite for both PHYs: assert reset for 10 ms and wait 100 ms

Instead of saying " Use the timing validated by Variscite", a stronger
justification would be to add the reset timing requirements stated in
the Ethernet PHY datasheet.

