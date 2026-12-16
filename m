Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C76606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 15:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aMAJEaV2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9itb3mf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:CC:To:Message-ID:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5M5r6AOnagzMqekOrPO83q9XoBzlseFjXIMZMh0fONw=; b=aMAJEaV2JD2kS0
	OQZplm1DgypNFoNT9Y9Ubqj1qrn4rm/s/kDERqCzIcHavpEhzXIRkQBjrwhJW1jwxSisE0KO4wiN5
	GiBzqzo2iOtsbvA2H9u9M/HQSL1GqnEy9EWl9qewsADvM1BnuBposD5gY+gpIxO0XfYJ6LUEjsiB3
	4Vw7Li/t2NHE5sWD52ziEVfWheoLSeMNFynSb7sZO7Gasq8CCCtbxTaw6VpSRmVxsuysPf7C3+s77
	5/wJPSp3Eimd/LFTg11y6v8nybkkRNP+KxLPbrpGkF4lgVSnrmNjIuLFL0KjG8vEkAsT5Qs9BaNwF
	WVVqpfUaNpv4TFKvncpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrPP-0000000EFrc-1o4A;
	Wed, 16 Dec 2026 15:59:16 +0000
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrPL-0000000EFp9-2e7r
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 15:59:12 +0000
Received: by mail-lj1-x231.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so22942401fa.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 07:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436749; x=1798041549; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5M5r6AOnagzMqekOrPO83q9XoBzlseFjXIMZMh0fONw=;
        b=y9itb3mfcZEbCqZQBdXZcS0mvElhskFBk6g7QzgRMgpH+nZGLxeIWI7gAWeueaauiD
         /ikhH9Zq0HvCDLKdSvH8NaNmc538KUwwl8JIlYVqSHVo7V6kAVOVQbddJ418LBi3f9ma
         kLOsHtrbow76KMR0cdNDHDdDx0s3kZKfomYMGb51eWbo1h07QKaSGeVWckKSUHYCBzbK
         3afO7HbSgdeh/NHkTKEBUeBBSpwVDQKWrJ2f5A/y3DDXWlHtysClxkkzAU7R0vNPPGFY
         siwewX79aEMFp1zoRPehJA2Evw2V2tEoMyV7HK0tZhdRoE00XpFFaaTvFpeU0+c63y1p
         WYnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436749; x=1798041549;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5M5r6AOnagzMqekOrPO83q9XoBzlseFjXIMZMh0fONw=;
        b=VxzrGS7OgQOpsKdVV9cKlcBD4Ddv5hfOd5fEckE8gu9ast4dM3Gi1FjRD4ojgv6CfR
         qNUEc6vFT0zwrFAVF6csufFr2qDLWE3yyR+HUIoU70Z/AByESBeG03e8ZS3m0HdXbmL0
         3btTMt8YjbVd2qHbuhQd7n1rCHDa4AZJo802U4MycaQEhGrkV64miTfUKRpQ4lDQyLxy
         Li8tURoRvSxF9SChlOGseoVdt4Z+8TpJvjI0St2cVNbWa58QPaqo/eJPGRzWgLKmnLE5
         lCEL3bx0ONaxIryn1ocF+tXrGNd4jOh7ewtBg3XqaT+SsYgEO8R8BRFEieiKc4b/OCPg
         5jpA==
X-Forwarded-Encrypted: i=1; AL+hErGqOsRf9MMB4YtNHnHe+d5FsTo2QdVL1SRNysXAAFWEPLKI1s87+rWn3JxZyWILuFWbAQ67HSqT2ZFHj3v8o33A@lists.infradead.org
X-Gm-Message-State: AB4q+uEgp2yeVwxPuIElgyvQ7Gf4cRxHdsY3SlEpMyK1g8Mrr6GiBVAW
	GAWcA/rB98N0hu5ASt6jJrKY4+Y0lQA4j+0DLcBQ31ZBYAttCkGkygFb
X-Gm-Gg: AZFdTZeni/cZE6p27YT4R+mVvJygnClGlwWW5KKKrMERmgHTB2804L9PiL1RXz6U5DL
	fVS++e0SmMAKKyCVWD/vBfJSPm6XU2o8VEEcGdidomweIhH/rEImKrekscLzqXqi9flYXh7R0Nz
	l/qhBYz9rw3Vw3b6LlGuC8a6py5W3LYrwvUZZx0klKv75Q/7OnsuqTW5AU2RtzDDD8DxSqJcvh0
	txFwxPo0/qXz/pEDHqL93nXe7guMsN0rk+6YSR09cJ2wfufQmY8/HpAEXzvYiwv3yp7M6x7Ngzi
	qyAYvzZVuwnspk56QiB3d0mUa11QRK+wFco7qxqpL1OAdF2iUWm5XO9PPWw7GFTBqqY39Y8VI36
	zVDvNCOywkkkHBeop/NFkgAqRHDdZGbmmyjItaKsrpPxL0U/YpJDbn1O1mxYptZ/dG2J3ZATmXS
	45qhdQFcQGP4O7vNZyrz50WCkhV4v6bEsVj1c8FJ8O4gY111Tm+Rl7DSQe3w2iuqn52YVGOIRuq
	uX1vZ/t50ljwCEW4rz+8OXCRHeo5wPEbmc6Tye9MneMNxU17KPyghhkt99K7XLUh+0mxeRjvgWP
	OuKTTwQ4DuigvuIDbuLPc9lltUrWGsJQ5bmFmbp/COlUsJxFiD0s9+vpIw==
X-Received: by 2002:a2e:ac18:0:b0:3ab:4f5e:3edc with SMTP id 38308e7fff4ca-3b9c930d719mr9981811fa.15.1797436749012;
        Wed, 16 Dec 2026 07:59:09 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dbaaa8f2sm7478581fa.2.2026.12.16.07.59.07
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:59:08 -0800 (PST)
Date: Wed, 16 Dec 2026 23:00:27 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <368146494.20261216230027@gmail.com>
To: Alexey Charkov <alchark@flipper.net>
CC: Heiko Stuebner <heiko@sntech.de>, Jonas Karlman <jonas@kwiboo.se>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Fix USB Type-A wiring on NanoPi NEO3 Plus
In-Reply-To: <CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com>
References: <6b204aeb.f2bb4143.1bef7e.878e@mx.google.com> 
  <CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com>
X-Bat-Referred-Message: msgid:CAKTNdwHmi=3jKMuZBzWEVKMOvSD=zt_3Lde2OdvgjtSTQ_RdYw@mail.gmail.com?to=Nikolay%20Vostrikov%20<anergo@gmail.com>&from=Alexey%20Charkov%20<alchark@flipper.net>&folder=\\anergo@gmail.com\Inbox&subject=Re:%20[PATCH]%20arm64:%20dts:%20rockchip:%20Fix%20USB%20Type-A%20wiring%20on%20NanoPi%20NEO3%20Plus&date=20261216163304&size=0&uid=1603&baseindex=1584&action=reply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_075911_677548_DEB10F88 
X-CRM114-Status: UNSURE (   8.19  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

On Wed, Dec 16, 2026 at 12:33:04PM +0400, Alexey Charkov wrote:
> Why phy-supply though?

I used phy-supply because the Rockchip USB2 PHY binding describes
it as the VBUS supply. You're right that USB_HOST_5V powers the
connector. The PHY only senses VBUS.

I tested your suggestion on the NanoPi NEO3 Plus. The usb-a-connector
node worked well, so I'll send v2 with that change.

Thanks,
Nikolay


