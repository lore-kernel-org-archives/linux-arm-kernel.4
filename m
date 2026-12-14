Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B407606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 19:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YManqGPU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HeRRBT71
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=; b=YManqGPUzlPwCm
	rh6k5ixHll5L/qn/DmxL2Yd/pKBkteI7BMdMLrZdWnfDo9qI5spkOaX+R36lXeJ0nLG4kxd0n/xwy
	UbSDF3yXb/nO/Z+nTTjjqdT87I7i0Y2TcGNbSztVqfbuc/x2VEktP4RB1kYPpPkRFu0UJeCg3P0z+
	DwaDahFMQgzFUmD2ZkRsz8ikjs/fvpIHde+dNca8p30pbfdulN2TrskQMc5eHjorGTuB/Zxlj0HYW
	8LL9awjuNTDuSMc6hwUtqHychBHxBhaIlTSF1zpomWu7BJwiYuMjZjhhcmvO3llMRsNow4LD76OMV
	uqOiFQhs4q7oEQZqehDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBk5-00000008ivc-0xjl;
	Mon, 14 Dec 2026 19:29:49 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBk2-00000008iuq-0MGs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 19:29:47 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso689904a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276583; x=1797881383; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
        b=HeRRBT71nRkwrGSNekJP48QreGGTbkUP7Gr/g3QoveFhzeQIerNbTlPsb58W7MpSjH
         Z8kEgfDnG86jjmVWp4K6mdlxUrvIVikXG0Ua1LVn2kVSVbsniTc3vaPpIHuGGoUY2Zln
         znneTKFUZ+fDyi+0PaSJd4ZcMKJ9ezupmfxpWV/yT1rgwq6OeOBOA7PtejwvAx6zph10
         nYnkDJKXlRDpwl+GCNvrDT5i9QydjH/DTY4epgPMaUkIubPCeWiKh07DLWTSXawWAkQi
         sxdOhLCuqNCnomMPtKpvmSwcvrq5w/FdfOpdf0NrtK+GGImdfpJH2A58XEUzzdfknbDO
         DLpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276583; x=1797881383;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
        b=IBtfs/1+Ed+kDZiETE+eqcENMlVWPsAKoBp6VmXjVveTxScFvKtMmZwYiemf6ujWhJ
         8CDVV30vVfzPFU1J4ARlHbljCU8MjapmHUJaPo1Ukb0CMcaCVA1j7le2Gf/RpxZrbeST
         37ZylQywRgloHKd1+HtbLHRO0xcKD6gFU5GMxDo96HNoJdQQBy4R3qEnW4GBV49tPzFJ
         rlvvkgFvYCLB/J4UnU1wNscvGZCrMKVaaBkLN+1W7jSf5cF7jBO6QLitdEaac3e1WVVc
         GF+hNGsj6O4/uIzGUx3iCfj13ryvdgKwBEAS6a+Jwk4N9NyCX0O1q3yUmAg8ibuygkZ9
         nDew==
X-Forwarded-Encrypted: i=1; AL+hErEDX15uWVvli0cTPKOj+3B5RXP3ESdmExegvMuSM4c0/tg8+XFeY8mboWFsy9J7zU5oWoMbGChTck+YSd5PIYLy@lists.infradead.org
X-Gm-Message-State: AB4q+uGZjNHy7S7vNwBKcMX5NnNzOWzkEpkdNg93Husko1UZk0cFxLz3
	ShIQTWVwTRgmBCbZuHOdDY9jf3fpwvkuqM/y6CENDR11YPGxBRgEEAxm
X-Gm-Gg: AZFdTZcW8NL+U2TphtozfEXXVlocpW+R2MqS6fV7RnCa6X7A9kSQ55NVmc6IBathKA9
	navtradPDW8XrI5h4SRhy1WjYdre+ebukT/+u55iNk0dj5bB04bFhsA0I1aG0PeFsfWwQI4Cbql
	VpBo8jmCnTKNwULO8qJO3OW1V5hXqjAAvZKiYq7hQPIIqbQNdzUz5vPh7RO/ZZEtfzF7XCOVznG
	mLNduNuKD/4PrNVFEHaSO4Lp0fgVSWz8kWxwKJEKtGDwfps031pGsssWQNMeGLQU2N3OFElh97M
	EmWS9KmySX1xTtTuIgeSjTwwTAr4Vv8Ut40gsjcB5EQ8Bqhu83lPxMKoDRmWR764fmTywssLwp4
	4KRMJW1TLnSyOBGsp2qe/R+5FYq2jexWTojpiaKIM38YkIoyvj6aRJzt2Hz+cLYQqGYtjwvBYVZ
	P8Hs6EfblGIMCF2goZvpP7JcdYBtnL48iDPdX+j9QtI1egih9gkkSlpCgDd+oNmaVbeACkYnklE
	Isj0QaBtqhY3y+SfvIznQoMeLED2OcgPwrJh5OdMezxpYHCxpLAB+DRpJDlPU+bXbvdCQ3ypRLN
	+GEoPfHFR76RWgPao2Q6xnXX6lo=
X-Received: by 2002:aa7:cf88:0:b0:6bd:2fdd:4d32 with SMTP id 4fb4d7f45d1cf-6c7c5afdbe9mr37530a12.1.1797276583383;
        Mon, 14 Dec 2026 11:29:43 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9e0csm2399264a12.5.2026.12.14.11.29.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:29:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Grigory Morozov <negrusti@gmail.com>,
	Jie Feng <hjf3108@gmail.com>,
	Alessio Ferri <alessio.ferri@mythread.it>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 20:29:35 +0100
Message-ID: <20261214192936.3524787-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <42d2aa00-5e21-4079-891c-0e3b1d863a8e@broadcom.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <42d2aa00-5e21-4079-891c-0e3b1d863a8e@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_112946_151399_79F891EA 
X-CRM114-Status: GOOD (  10.72  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian,

On Mon, 14 Dec 2026 10:23:16 -0800, Florian Fainelli wrote:
> Whether we go with brcmax or another driver is beyond the scope at this
> point, let's focus on getting the bcma patches, pmdomain, dt-bindings,
> DTS patches into their respective trees. Meanwhile let's continue on the
> side with whether a new Wi-Fi driver is required/desired.

Ok, makes sense. Jie asked for the same split. I will send them as
separate series:

- pmdomain: bcm-pmb WLAN domains (3 patches, on pmdomain/next)
- bcma: embedded WLAN bus and d11 rev 130, together with the
  brcm,bus-axi schema (on wireless-next)
- DTS: WLAN nodes, after the BCM47622 / RT-AX56U board series is in

The cover letters will point to this RFC as the user, so it is clear
what the bus support is for.

Thanks,
Wadim

