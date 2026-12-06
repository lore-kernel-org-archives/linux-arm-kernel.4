Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304AC606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 05:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X8Qrdq8j;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDzVpxHd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MTobsMFQt9KxmOfK9IIh3kcDkLFzw/1z+gkLR6cSWl8=; b=X8Qrdq8jdoAb1s
	ECnoLkUkkq9AsPnHSSa/DAC+qerXFN82hxpEOqV4d3/lUAaLt3sRU9WpxYpARxiwts/qfvUm1nXPt
	P6T5keVyS/6XA6c6aKWz3jPsIxIo/ozclLqz+sQFzSjfFVZZgphIYHY9dLuiNWtyBqL3qF7KK5aTg
	WJQBdlTPGZMI+f9jt/vN8T+qQIiO8gkaoX/ETazM0e8c1IvDHh9sViZgIroc9D+Xr+mSx0CIAAhNo
	bWjYLVsmg4XpOpAkgjRKeH+NFG2cWGwsguKOCC5Fr5MGGtC+vdUCRaQbpFit48KgLMCx7raQ1Nmwh
	HZws+4wh0ftHWX3lK98Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa53l-00000003GK5-2PNJ;
	Sun, 06 Dec 2026 05:45:17 +0000
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa53h-00000003GJi-2vur
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 05:45:15 +0000
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-1b59dfe466bso3004535c88.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 21:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796535912; x=1797140712; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MTobsMFQt9KxmOfK9IIh3kcDkLFzw/1z+gkLR6cSWl8=;
        b=mDzVpxHd31hjOXZKccHvhKQbG8+qHnqyKM+DNTlI0b+Ivx1PmxLUPdmDHmyaQNkt7L
         V9MQOWpOApFwNvws3Ql/ZX9VgdOcFaJqaTsP4B2Z1H6EpKVXcOLJ0Be3uOGO8z7E3rP0
         g37dbg/zXd7lsttfAS9u5oHAqzwwVliQmdO+k9eGQIatA04zx/6VFvZhr/yDFNPqriOD
         34ijTfCaK5iUV5SDx+Jy8GWGXvHRPvoEW41F0c6a+EWCyB2TaDtlP5Gemb5p45YUq34M
         wNHs5dAdTGwCIwXeWjMe/2ayP1xt4+sF3uRviVD2V+AiIX5w50j6NpWtO+6lcZ51bCbS
         QEMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535912; x=1797140712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MTobsMFQt9KxmOfK9IIh3kcDkLFzw/1z+gkLR6cSWl8=;
        b=jjRaz3KI6h6AlLOTibAB9+OIas6TNCorfBvBa/vVEQsg3QuIIsFXbx+e3/lePrTD4k
         NWC7QvsSGWLyTeHaDl9ehvpeDLWF07VjZw1iMm7EWx4C1dzS/8u9er/eFoWXgUwmE+y4
         3pOETSq8uxxB/j1ifawQ07iz2bykcmnGimdWQ2cF6IY9U4Ryi6xmK8bCW3GTkIVc7Eme
         K0cPBdECgYDThmpDDYPmvbHK85+WlSax8vo2Q2fxndIQd07di5yKpPwhoSGKkduehoOQ
         870ONndN56pHpzHex7vW8uc/9YoFyhP5QZfKELDx1HBFBeAdR7p/6684OBE7D6iMbhrq
         vlPA==
X-Forwarded-Encrypted: i=1; AL+hErFXk3eYyGO/RwryH7NjjKbDJ3Soky8uy1qITpbuWRyO35EhOkmFfjFiYmaJptGTiNLpJtWhJlcZgKhWBZo0O6hu@lists.infradead.org
X-Gm-Message-State: APuU4Z8zxQnarM79YY4AQTbcOWTBlkGsILIa8+WMpS8nJq04vEhkF13/
	9379TCaZEaqVv75L0lvwjSsVLINGs+afGRGUVm+MGM3V8fEkTy5yQQVN
X-Gm-Gg: AZFdTZf/zBYLaKz61KxPyvy81fEcBVgFa1V8BaJjAU5wb8FRDjTo3BoyrsDNtDK1L8G
	1+qapRSqr75WCGM1TUrbzKp6YBKZigdNy1Waf6iO7fxuLh52MSOPEEcXg16Typxxk2truT3L+HX
	R0GrqH6ynL0XumgtZwHMDTZQ+gtm8mUkLdrgQkwipnaw3T/qQjQf9dxjlgMV63JBjje4n9mXOWY
	L21M+QxK77P2h4tA7E16H7XKBrvpWBNqeoWJ3NiQXUDsYbGIunPK4VGcxAU2DN8sEjj0/BFfhUA
	kMrrFP37BE2y36S8LZIAaMlnSmzlbI4i+DhpaEdV6I8iJ6x8+CVenTHHFizxb9xeVAZ4Slv4C7k
	7t4FKfbHZ7EVwA6gX6DP4ETRe5mH0injQzifYXxZLrxkB1DfZrAjqCKoUheMQuviyFNJ9WWMmzp
	3hLbOXjTtnyzkGV6FxBucqnXbKg8mC59VrVcBQPQcgVWX4uNnM7shCUHb2vEBoxJBNn7Og3wHXH
	W1G9mT3HKWpzN4Jf+Fho8lBwWnijwIlcsTuiwP5FfxnPJwEKqe5+0vc+Uc5rvEUwaqUysFr4gn8
	tXX15HHPhqAkiZ83LQaTElprsMAn7ibIZZ6QJR8yrHDYTWJ2hS4HGmVppjq45S04ifU=
X-Received: by 2002:a05:7022:e80d:b0:1b2:41af:c21c with SMTP id a92af1059eb24-1b5d711b4d7mr8911924c88.39.1796535912267;
        Sat, 05 Dec 2026 21:45:12 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm23377865c88.14.2026.12.05.21.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:45:11 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Richard Genoud <richard.genoud@bootlin.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev
Subject: Re: [PATCH 0/4] tty: fix a stack overread and missing locking in serial drivers
Date: Sat,  5 Dec 2026 21:44:53 -0800
Message-Id: <20261206054454.2995902-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <2026120538-morbidly-rocket-6fc9@gregkh>
References: <20261205063536.2519566-1-praneethb2002@gmail.com> <2026120538-morbidly-rocket-6fc9@gregkh>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_214513_766506_52DC6127 
X-CRM114-Status: UNSURE (   8.39  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 09:21:55PM +0900, Greg Kroah-Hartman wrote:
> Your tool needs a lot of work, please be more careful.  I'm dropping all
> of these...

Understood. Please do not apply any patch of this series. The same goes
for "powerpc/pseries/hvconsole: Do not read past count in
hvc_put_chars()", which I sent today to replace patch 1.

I will be more careful, and start again with one patch that is tested
on real hardware.

