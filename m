Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C790606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gognI+f8;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UxxCc57T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Zryd9Wla3sIZRGogV2m59e1Kj1OxMtDhuqMeq+dpf9M=; b=gognI+f8+3/+E9
	m19pfE8Wg2pNZRguI+9tb3lYDXKaDswxDA/IirCyxZo29LEYcPrnadKswF+61MGUD9ZnkD85bEEKS
	tzdOocTPKEIX/dSVl6OzBvPiI+VqVc9kvHgRXWHHJ03lueAkg7a76eQUvtnrOi090W84cAC4BCyij
	nZ/RfGdCSDVH1OWrZCK5xfomrSC9KHGC8bQwbQf3yW1xPTbe8u/TqvwYapPEqqZtgjjSFeviQ4+Vi
	kFOfeL1v3Rmr94dzNlhrpl5KTovUMGtWSNB6eggqm30c65gXzx/ap4Ez/7B3fj6s9SveRPzHI07Nj
	vYOhOs1PgpnJ1I3k6JHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadHN-00000006rJi-2xau;
	Mon, 07 Dec 2026 18:17:37 +0000
Received: from mail-pj1-x1062.google.com ([2607:f8b0:4864:20::1062])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadHL-00000006rIV-1RxO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:17:36 +0000
Received: by mail-pj1-x1062.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so1684925a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:17:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667454; x=1797272254;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zryd9Wla3sIZRGogV2m59e1Kj1OxMtDhuqMeq+dpf9M=;
        b=sIN0TonINeVBcf0Q8rsu928F5HvpyqK2n5jZa9N5pXWhIXC1UZwi5CgT5Z958MQCTv
         TEmCoDbWh8cuxfNL4qENUfLZdD80fBkgApeqbALcqUc8+gTVjz6BMPUrqFiKcUecc0NN
         wEF6eKwmXgmPcgcLRivib5CMdedAgrynXocnoSmAsrb81BjQR4E6jrBH2LH8U4MTtlos
         NC5hcNtegd8rdkeay+WlGqxbp5nnoD1qoFRniS6KKoCOXu8EWwhTG0C77vrB8X5gqETH
         +NhRJoA39zGgX5UXUnB46tvNgD8oM4FY0qKKLu8WDwHb5eChc7zErnMAqj57j6Pky7+7
         sZrg==
X-Forwarded-Encrypted: i=1; AL+hErEPlVIQt5fG/nla2SdvMgZAItriacWBlzkfr4yoExheO2Zm4EdrU8WEt3Y0093a5KcyRkUFqO1ZJCldrq/77sxq@lists.infradead.org
X-Gm-Message-State: AB4q+uEZ/5m/I2FRGkLjz4jeTeVjAtJypotiZPxofdyceE5sAy+8OFaq
	3DjBIpOsLQwfk/3AklB/3X+gbWdsiQTgqJ6UIXhc78t9tLGijBFX2w9ZEKHaLKV2ox0Ikdv3GjJ
	KxDFKqSlzxW4tV88FU1Yx/IEUeC6xDc/NIJqJWoHxw/V2uEisGNSEcVXEcV9dLvQvDCeb3h2q/V
	QMy7F0wJw8zvDDVfVkZKwJwqQ8A2rj8w8FaXyqTmXbS1HCFdyGdXRkK9QXmFNhIXY5Bz7sdCjAP
	1QKF5eItUm9sWPOAz6PQ/rgCLjvRvm5SKk=
X-Gm-Gg: AZFdTZersyo/4+BRyKGhtJh5097ahNetzcTjPiqz4cK2315abfIJS/TK1K38eX9TeFJ
	kpn/D3sKbh1nIBqCfGFR9DAl1GjQebEXaDqT8oy9BHWb8QgD/q/HXQJ/c0Bhgyz76pjxBiCCQwf
	OhoYiSv2HmHFoo45S6L5mtTEp6fGaZAYDV88U4M3bmCz+EY6ONhQfe01CV7UFklWmOpJmWIKFly
	AvkC0t6fD8X7wcI60Ze0gZz3BTSEXCNQSQojOj3o6nJ2YTMoKvR3qqeSlKpOr5I91RnRWz6+OxK
	Yq8G00/ETgNGm9K5op5/DO7kwpzGv4q1UGGgJLciq/DN75AVYEyu3wC/+N2ru826+zeegMcXkws
	67Eh+Lhe6GZWI4QNlJxJds6ie7lFaV57vS2lsE0zjvfTlW0+ab6F5K9BYAhYVsFkFVt5fqwZvH1
	Z1xFb27qlDmFyoxLVznQJGBIcllxyiIIL1YMRPqbA2
X-Received: by 2002:a17:90b:1dc4:b0:3ad:d4aa:8559 with SMTP id 98e67ed59e1d1-3b5e0623fd5mr8322459a91.17.1796667454236;
        Mon, 07 Dec 2026 10:17:34 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bd267b1sm147187a91.4.2026.12.07.10.17.33
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:17:34 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so8820b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667452; x=1797272252; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zryd9Wla3sIZRGogV2m59e1Kj1OxMtDhuqMeq+dpf9M=;
        b=UxxCc57TNrQ3IJmr26wGSyH8Zr+jCc4NcPiqdayufBDNDRJSy+iUzqV7MdRVgrbP+Y
         jsYRIwOZIKEbpmjgENq+bpCGOCUhhko2b7rLBHfPWZUEZ0lSaWnwWQlKe5m7tfyIrkSE
         xWHeeGIbefuW7GvPScwwLCSqaSk4Lpldynuy4=
X-Forwarded-Encrypted: i=1; AL+hErHCg9v/GlHTqqWaRb/2lvlJdlJRdTJerwkpeCqhytAA8U96Xouhj1WFnuryZZpqlHNNBuAZhBSl8e2yxUNXDlf9@lists.infradead.org
X-Received: by 2002:a17:90b:4d8c:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b5e064c9b5mr9464460a91.27.1796667452604;
        Mon, 07 Dec 2026 10:17:32 -0800 (PST)
X-Received: by 2002:a17:90b:4d8c:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b5e064c9b5mr9464435a91.27.1796667452156;
        Mon, 07 Dec 2026 10:17:32 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd12359sm144672a91.4.2026.12.07.10.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:17:31 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	=?iso-8859-2?b?S3J5uXRvZiDIZXJu/Q==?= via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Kanak Shilledar <kanakshilledar111@protonmail.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Eric Anholt <eric@anholt.net>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Miroslav Ondra <ondra@faster.cz>,
	=?iso-8859-2?b?TWF0b3W5IEj9Ymw=?= <hyblmatous@gmail.com>,
	=?iso-8859-2?b?S3J5uXRvZiDIZXJu/Q==?= <cleverline1mc@gmail.com>
Subject: Re: [PATCH 4/4] ARM: dts: broadcom: bcm2711: Add DMA to sdhost
Date: Mon,  7 Dec 2026 10:17:29 -0800
Message-ID: <20261207181729.768983-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-bcm2835-spi-dma-v1-4-8b134991ba2e@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com> <20261127-bcm2835-spi-dma-v1-4-8b134991ba2e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_101735_391083_D4F9F346 
X-CRM114-Status: GOOD (  14.21  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 27 Nov 2026 16:21:09 +0100, Kryštof Černý via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
> From: Kryštof Černý <cleverline1mc@gmail.com>
> 
> On BCM2835/6/7, sdhost gets its DMA channel from bcm2835-common.dtsi.
> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> added the BCM2711 DMA controller but gave sdhost no channel, so a
> BCM2711 board that enables sdhost runs it in PIO mode:
> 
>   sdhost-bcm2835 fe202000.mmc: unable to initialise DMA channel. Falling back to PIO
> 
> Add the same dmas as on BCM2835/6/7; the BCM2711 legacy DMA engine uses
> the same DREQ number.
> 
> Tested on a Raspberry Pi 4 B: the driver gets its channel and reports
> "DMA enabled". Nothing on that board is wired to the sdhost pins, so
> transfers are untested.
> 
> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

