Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD7D606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 16:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uBYFjQ8W;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0tyg0ps
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZUesBoVbpeQldSA4uYXlwHLuLUf230sPKJckk0WOtkI=; b=uBYFjQ8WJFSQ3k
	g57u05WYRi2KNPr4av4WwmbLjUDKyhcB9v1D5AU1SGN1sAgmoSbEsT77LEMAd4vqfqurpbz087qmE
	ql7NVTwBIXbV4u1Jnb3TwMipfjsze20aMvfGCSfq9Un2R6yTDXgwhioPyR6z4FQsK9bzB/iS/hY5u
	FiPPT9fruSP4ry9ZbEqiszUHuszFLa9q8gd/nRYC8OU+VLf/8+lWDwuU6yfb5sUol8hpnjf/G7f7i
	YHtS3UOa9vrphsdlEa6vbggHMvqNNjP+GDSId7UApsJu40z2CNsF4xMoL5St4gw34Hb8t1XLEliZc
	zQRqK2OBhGrRhkZ5Ykag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9cc-0000000FGrd-3y0G;
	Thu, 03 Dec 2026 16:25:26 +0000
Received: from mail-ua1-x931.google.com ([2607:f8b0:4864:20::931])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9cT-0000000FGnI-3I51
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 16:25:18 +0000
Received: by mail-ua1-x931.google.com with SMTP id a1e0cc1a2514c-990a39ba4fbso3740102241.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 08:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315116; x=1796919916; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZUesBoVbpeQldSA4uYXlwHLuLUf230sPKJckk0WOtkI=;
        b=I0tyg0ps88GyGzNpvjlvGROIZypzFSP4rB3SwGZJK0msSRgGlhH8Wx47//a8O1uFCC
         SnSwO81YV/y0R9a2/gKizCndr8+toOLNPuzIzOE2iqDASouRUpjEHpIfZKOnUYnaOcza
         2RotsBRGcsXBExnQtMJF8dJyx1qrCoq5sq0ga/ux3Q0FQF9fTKBq+eFNJnGKYPD2NclP
         J2tUbu4sdzTeonG5fkDxdJe3H/jm+fYmBdcEq/3XjYuAGKsUh9AkZwsXgIgbhWRFVquY
         KOeDgRNLV/tE5VPaPf+gSNRzd8KAfSTen2t02t2PivdoBviidWwNZgv5wjYM5acY30y4
         HG1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315116; x=1796919916;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZUesBoVbpeQldSA4uYXlwHLuLUf230sPKJckk0WOtkI=;
        b=Friov3MnerN/1zoiK+/Vc+fqpqDFc2+uBDHhe+sgZ7ucFWKQ08esRDvPcD6/TJawNC
         yuyjISdI0Sc9LCxT4nR2D5p3dVLdpn+Mw+HoFIAGmvd8/UkAul7Fl0TFdmHcgJVyXVhq
         x3SlC73IN04CoUpil6/XHb3U+cZIcpWdiihAmuuKJuspqx/+pBT44j8xFAxPgwW8Y922
         d8K/StQESHMNoN2zYpiCDlQAkN4BnblIRPODJpv2zi91NTfTjZOROZNUfroAn8qEqDuy
         N8ZDI+U5KBGAO2I8HZb69Dfb+Kc4nQXsh+Utox+kCvvGvi4T4Rf7pjd908of4r0TNWZv
         uJOA==
X-Forwarded-Encrypted: i=1; AL+hErFci78fZdbvK4NdGUjIfNoWgqmaldbiAiQOCziPGktM68Dcvkalq1zw0IuAamgMu21Z5bJkqh50XwJaUQjykIOk@lists.infradead.org
X-Gm-Message-State: APuU4Z9dNYGUsJ/TRsxPfYcY+J1EeP0Dy7OOfcPk1YOpBxJifw5yn5lv
	+LI5O92oc27A36nOx9HNRLhLOoLEgmHhOki94NXbhgmBQqrpHzRhLjW9
X-Gm-Gg: AZFdTZdRuWtZj211rPXdGSiLWFVqBK3GH3aj3W0Ug7/cNyYr9vnFfkAP6WstgLc4MWN
	0GbTtRGDZnegwFzIV0m1XjS4EuEYSgFt6rUB9NxhKIvjQRyyXV03veD4XB4tIHxZ2Lepe+5rwkr
	zECXwwLiZqdViR1pwjvFhmVZU97rNWFXiqyB6e9XcCU0nlzsoG97ceCPVa28RCL6GCjug1TRiQr
	v7xNDaE1S/ib7KWhaBbrm7mrgr563rJbE2NPEIg47aOanU7uEW5WQ6mB1g6/DAr4G5Eb31e6y1N
	Fsr5QgwdiTPqwb04Ck/uTZxXxWY2URys6XuxhlODYxFsVZCDa1mc3f/HLenkCI8wD/YWP11jmDj
	0NhgXZh4mRjULkiKfQ20NOxh8Zy0/KhCX9xz0pEnJKJg7imUasJ2vVJObL88qyVPnJY3cHB6eb0
	gHdHS0Cgl5SZnoskd7O0iIfY0Nr2jcoxEZ8lzDwamlI9kqtzJTtR1JGqjVaX0oOzYD31ZHIA2dn
	bmdSNjXktW6qbZmE3Xz2ewFcAkRLrZhH+nG4pO2lfGemkg622TPm1qZzPkOsG7+RtasjEaWiFmV
	EKgGth4NzaPjGUad7wk0v12VO5SnkXxO7+kyzTsjT/hnlk8XtQL9xe4eQGfg0mD9xIMk00l6OrE
	UfTv0
X-Received: by 2002:a05:6122:4686:b0:5da:9b81:1aa4 with SMTP id 71dfb90a1353d-5ee8ae8f5d3mr26736936e0c.5.1796315116559;
        Thu, 03 Dec 2026 08:25:16 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b4335e1sm43471540e0c.1.2026.12.03.08.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:16 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: wens@kernel.org
Cc: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>
Subject: Re: [PATCH v6 3/5] arm64: dts: allwinner: add Radxa Cubie A7S board
Date: Thu,  3 Dec 2026 11:25:13 -0500
Message-ID: <20261203-a733-dt-v6-10-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v64Z4ScPVdZD-tpQLUaPHDXo0yYSAmQ76eeb9gfQ2B-1Jw@mail.gmail.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-3@gmail.com> <CAGb2v64Z4ScPVdZD-tpQLUaPHDXo0yYSAmQ76eeb9gfQ2B-1Jw@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_082517_830628_950F0904 
X-CRM114-Status: UNSURE (   8.40  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > +                     reg_swout2: swout2 {
> > +                             /* VCC-IO to the console and microSD. */
> > +                             regulator-name = "vcc-io-card";
> > +                             regulator-always-on;
>
> Shouldn't the pin supplies handle the dependency though?

They do. The PB, PF and PH bank supplies and vmmc point at SWOUT2,
and sunxi_pmx_request() enables the bank supply. v7 drops
regulator-always-on from SWOUT2 on all three boards, and applies your
other comments.

Enzo

