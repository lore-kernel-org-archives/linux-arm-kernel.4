Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9665606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 17:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QpY1HpxM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGttGDUq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3goUStjf3llf2IPQ27WWBlo1ZRPbUF299AVlmDYY4fg=; b=QpY1HpxMn1UlgCI7WJh/3YTKjd
	4ufPcU46TNpNgPw9iR4X17r9eeefhp80R3Zz2ept5qyRrGvIT8OzGYIparys6HNoDoS7QqlB7aIJt
	yIazR8mYJPPfSXRJoQ1/b+6z6StP7Wx+Hm4Sf4p2TzRZ3g2Bg2guAodcqyD/Ecx8t+0KHlGYi7yIG
	aQp0nWyoV/2cMcjqe6f+h/urVCEGecP4Unv3tG1Fn04lpOMtWyziJIAISavappK/py5MqWWxD0eed
	s69bZFccJynaPoqOezDQ0Yoepbv2RbX2aYJrsDXKw4qh6nEvvBMbuo3bOVgzrkY0RZYzVAv2/UHeD
	gKxepQ5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh9XO-0000000Gcyf-4Alp;
	Fri, 25 Dec 2026 17:57:07 +0000
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh9XJ-0000000GcxL-47bi
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 17:57:05 +0000
Received: by mail-yw1-x1130.google.com with SMTP id 00721157ae682-8b8f73b7093so33954567b3.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 09:57:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798221421; cv=none;
        d=google.com; s=arc-20260327;
        b=S471GuuqhbeHKpQpeX+3cfBSFF3Q7a4wUt6iqPZ8OOMbARuirByjxL5jS4qF62cRDK
         d3Z69mUmNKyS9sISkIlbHDbZEJUK3GKmXALLoZcPSIGLHsyZ2+NpNSj1fkgvOkJLq6DS
         rzKDGrZwi3zNpo7Eysox370OlaEeTJ0d3eUZ1HFPHO/TV3ERzvZVFnJV046z5GNisYdB
         0By5lr9RoiqLb+42xiZ4IUM5fXUY+/0/E+TXGa1C54k1m0MYQI7PkJE8k0RnEBQzTEAt
         hyXfCCZHaz824BL27yoQOhsI0eXEBSG7h5EtzWRWIb51IqQMHPYLMdYu0XIyvPF/wTAU
         OnTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3goUStjf3llf2IPQ27WWBlo1ZRPbUF299AVlmDYY4fg=;
        fh=qUzlH10s3PO9Ire4o/xw47l3MUA823fVW2BKARTr2a4=;
        b=mici81KS1wv3AUkh/3UG7xF7amCFKm5MzZijF+uGuharvSD1ygEzRfU3QtuJFERgaM
         cXNS+vojIH13FcWAuFbLJ6ozRDnxTsg22dC4d/2totm0+W57gt2NT8MJY3XZD4gVTWOa
         izgbVgg4lzCOhgiNtqyvy/+kl+jlzEeKnChIm/gFKd187gjoJhysNd3AGB+JTQDE4mL3
         K5BmlsIX0PO2rus4gaiJ+djKu/RxHIwSNNI5t1paqvGAS/RrnSFsmY/pa3N4qg85U+MA
         cPLZGN5wkbngimUV/nQOQf2TtTrYb0SWGcATNDF/qcE9XnJu8TkLabA4FBsx0NTENetS
         Hquw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221421; x=1798826221; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3goUStjf3llf2IPQ27WWBlo1ZRPbUF299AVlmDYY4fg=;
        b=UGttGDUqTLdx5BSndzT8Tvd0nSr4QHOL4vol5yHGvg4nZMCIuSUJJ4lLgqUxTpwko8
         QcPJSQGfo1oJnTH7tdnXdOTKnPrLE7Vo6GzJxY6UWzbpPAixpq6QolSawSn7iivsAko/
         +FAU31rZzq8Jd0TJa9o4GJ0VKG2AsBgGR1xLizmgShoBgNZ2sco/NIXzJeKzjRLiuvGJ
         bL8u4scEVWDpJA/QBIgBlSTIik3UIf48d+6i959Aw+PT6Mh0z1uSTyU9YV5tYRgjulW0
         2OcbrT6pjDRsvYsy/dxI7okPT7KX3ygWq+uU7vv4NqG8yiuUm/SKYV/w2PxTDoZm3XPF
         QpjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221421; x=1798826221;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3goUStjf3llf2IPQ27WWBlo1ZRPbUF299AVlmDYY4fg=;
        b=H1fzptrygSaF7rUQPvuH2DGbcFvfrfH7bGnjcaR+GxF92TotieLveOfkXe4NsN00/O
         iwvd2Bg4L4w1JbD59UYWiGII4eLj1+U9Cnvnleiu5QCJYUphQpSn4aapJVUHlth00v+g
         KJjySATLvV+NdPj5C4edBQbi3/6WXOfqYDY57VwHsTKo7ykVs/VXhjpU9G8VG7n6fV4k
         CjPkw8MCXc7xES/rqxCq4pmgZ0+rjyK9QL2oGMQwz6Xdz8aHyjYLwu6Nh/vuXZOhEzv6
         ZhKNljO+aKeutRCMvwej0q2DOdKwjOvTUnJQUSfp+FzZFRK+Fw0DbkuUDQb7+DplU8Lj
         LIZQ==
X-Forwarded-Encrypted: i=1; AL+hErGsqHPQI18XgacZHbZpp+mtJwYK4zdKxwMv6lVaEJNDkz+wXkxCNgME2RCsKlc1VAOKTO35F6EZURHnybqGVWpI@lists.infradead.org
X-Gm-Message-State: AB4q+uGBlDnYnPVMPTBJUnsRGGD4r/Qbv9tU8FwvdmSrkIj90KBK1vaR
	GDA/OcO6NDsO/e3YU5Xae3zXAYMEn6R6BgaerO/sbZxRumWAOBxLUR6ijMygl/M+6sGWWwnUMvS
	UoSgEBPIsiID9xtA1R6y08s17L/b4cQ8=
X-Gm-Gg: AZFdTZc7NYQk0s6C6YGPK9UsuXtloPZXprA8I4AJvWn4WHD/1XTz/bQSeG+1Ok0jxie
	cejYCpbTtwVfQwO3zXHWvnHIxMnTkxapR60dAbMaLXsfgbnnPB/GspAw95Hm1jEWfcKC/mtoLtx
	sTfcDoqn5GQ1Ed2JY9H9L5prkjTQmvFre+itY52LeUtYH+sr+QbTYtfbGbaHNNcsv5/MDgsGW6M
	cDPvUU3nRHwJfWV/nY2//2Zh+G/osJIg/L8iOcS+r/uOdjxWf9UDU5zsYNua/p8B3894wUAI1AD
	MxcQmH2Y4JbCxUJY27gq6Ez168bbx20Zhi8Z8Hnp11sWuWZJpY8LBbKZBOpbP9frpa7zafn1Hzy
	5aUADc3i6uLfxS8kq/pwFu3ZeFgocOZETvP8tax5Bh6+9dG6SKQ+pirDEqhfzFTXEdITlmB8O0O
	nzRdM6XvsbVjJvt41rxuQ18hRS8MW3qLpkJnzF5LVhPBPu6mtlYlyl2i3xwUUlaU9a6bvVhGIHF
	roxFiZ47t5LzDbNKXcjlCLvEzIx+GjB+7wjGjFXkRs=
X-Received: by 2002:a05:690c:dd6:b0:8b9:3e5a:3e58 with SMTP id
 00721157ae682-8b93e5a499dmr14496827b3.103.1798221420722; Fri, 25 Dec 2026
 09:57:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-mt7620-fe-phy-v7-1-0321d629b44c@gmail.com> <179772795961.3147.2503981041254255886@kernel.org>
In-Reply-To: <179772795961.3147.2503981041254255886@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Fri, 25 Dec 2026 19:56:47 +0200
X-Gm-Features: Aa3M54pI2ykTlifXjcPL94_4aH4J7Rdf1D7Hkc4CZvpDyre_d_CrR5FGwjYeTWA
Message-ID: <CAKb52UTfU=m9-eYnV3dxg0v=g-SoFeFp1XSJc7H-v+oV++KR8Q@mail.gmail.com>
Subject: Re: [PATCH net-next v7] net: phy: mediatek: support the MT7620
 embedded PHYs
To: netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	joey@tinyisr.com, nbd@nbd.name, daniel@makrotopia.org, naseefkm@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_095703_103349_9021705C 
X-CRM114-Status: GOOD (  13.35  )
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

[Resending as plain text, the first copy was sent as HTML by mistake.]

> What happens if the MDIO provider sets GPC1.PHY_BASE to a non-zero value
> from 1 to 4?

Shared tuning would go to the wrong address and the per-port values would
be off, as described. But no provider does that. The only one is the
MT7620 switch driver from the DSA RFC [1]. Its mt7620_setup() clears
GPC1.PHY_BASE (register 0x7014, bits 20:16) and resets the PHYs before
the MDIO bus is registered, so any value left by the bootloader is gone
before the PHYs are probed. It also has no support for external PHYs, so
nothing needs the internal ones to move.

This was tested on a WE826-T2 (MT7620A) with my current switch driver
draft. With the switch driver unbound, PHY_BASE was set to 8 and the PHYs
were reset. They then answered at addresses 8 to 12. After binding the
driver again PHY_BASE was 0 and they were back at 0 to 4. WAN and LAN1
then passed 20 of 20 pings each.

> Could the base come from the hardware or the provider instead of being
> hard-coded?

It could, but the base is in a switch register, not a PHY register as in
lan8814. The PHY driver would have to reach into its MDIO provider for a
case that has no user. I'd rather keep it simple and add this together
with a provider that needs a non-zero base.

I'll keep the code as is and state the requirement in the v8 changelog.

> This isn't a bug, but should this paragraph go below the --- line?

Yes, I'll drop it from the changelog in v8.

[1] Message-ID:
<20261213-mt7620-dsa-rfc-draft-20261208-v5-8-04f79bebed10@gmail.com>

Claude (Opus 5.6) ran the board test and helped write this reply.

Thanks,
Gleb

