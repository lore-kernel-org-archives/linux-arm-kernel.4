Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EA3606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 09:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w2mg20LJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVLxkkTu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:
	Content-Transfer-Encoding:Cc:Date:In-Reply-To:From:Subject:Mime-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CPxC5FHa/ssJ6vJyCjW2Po6VMtR2eoPM/EfaFV8CQOI=; b=w2mg20LJ2RWZaL
	TYJ8+3PBNaW0AAVE+Tv0lo5YpSaiffvFiyL3kf2xeMzjrxanjL6NWzSDJEOTa2MjM7SkWUuM8iN7m
	DQ+XzpeP8pfz1buHl80t/WKvo5x1X1OEyZosPuFSCuydxvnnrltofqWVR05MDzrA5uVCHByT8HOPJ
	/qtVybkYi8xpp9yC17FR/BnPddez97j8AlfsV8ZVUYMUIwuiwOFAlr6or+ztgoGyKPSppDcrzxb8c
	Cldx0fTP4B3Q10KhDaYxQxUDK/n0UAY+3akZLjeif3OC/SeWTaf54FhZGGJD6s02PDj2z5X++jPkv
	dmkKU7L0KOtmxcn0mbMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbMM-00000001m27-0ZjG;
	Sun, 29 Nov 2026 09:38:14 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbMK-00000001m1G-0xbQ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 09:38:13 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso133874f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 01:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795945090; x=1796549890; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CPxC5FHa/ssJ6vJyCjW2Po6VMtR2eoPM/EfaFV8CQOI=;
        b=SVLxkkTuppCj9Pbv82O6psGjbpI7/i/2WQeFqpl4rVmLdJueGnAxQnkX6SxNxhn3O/
         AL4RMHPbZ+BazDDVDPNywW2bvq+1U9loVYfcNEyryhgRYn/wxgaI3EL4lfIZJUMzQM8E
         NR2mOgXKzIvnD9u/+T/jbJJaSQ5rfudyRj4FrKhGEdxVmaaPjUrk4tCTnRKTl6dVYGZN
         d/Mc8zaC/jmWOSfmZIG2eP1nSZU0nibVZSlzziBvZXDPynvuLvNcwUaKdP/1xT/Ma0x1
         IZ54ObVS6wKM4cly0TWZ0oc/LOCIQCCkE0EDjSX86xwR3SWfW7wS9aCpbZiIyYCTCoWD
         MbRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795945090; x=1796549890;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPxC5FHa/ssJ6vJyCjW2Po6VMtR2eoPM/EfaFV8CQOI=;
        b=TDio4D5sZs3u6jdzejatoc/rW+DjtgYBBqFCV02VDF2hTvCPnNHaaob5UiAThf6l7K
         YwiK9KvHT2RAL33eeumS8pkZt9BcIj57Kx2pJUoqX1j7AMwrpcBXQW8PIWpW3CtEh4C2
         0u6ex7e0b/vwLZ4BReLMvKioAoYzxJHhfNMQhUmYr43AOqBhrXghr7oePYABOBrg1TZL
         t2cP0qyM0SSlLWVAJNbpcwhHr+rBW5oXGnb+D1l4pqOiHZjKc/Kv28rle3NArQiRaIDK
         Ms7UgBrt44B/nseaYi2Io18LcrHEWFKr9YYliDdnlL17L9rZ4enbaVq9+WQvUxTnKE/E
         3RrA==
X-Forwarded-Encrypted: i=1; AL+hErH/I4fhdn4JvyxiQTA4m6Sj2V5T3+ybtFj3ubImNyCitdqu5HI+zL5R8B93FzyTcojURZotlR/0RjAqhRSUatoM@lists.infradead.org
X-Gm-Message-State: APuU4Z8XxD9UanJOXWX/DZFKp7sYtxbUnwTpOoAJ9t9nvzyen9XT08vQ
	3R1QS5llQPWmBjbDAjsB0hEWFrxrYC9FiWSf73rPgwhJnIiAWU1dW8Q=
X-Gm-Gg: AZFdTZeGag1tC/7a2fXrn27zw0U5UU2BIbHbC1HAqZ/5jmdYmiu4L8aRxUSiGdOLEN8
	5AQElu6RLU7hn+dP8J4llF/3hRa6A8C4G5v2RAEamWZ9sbg3rk4boUh3U3mxjtrJJ61CRevbqdF
	uCJbmh8XrQVaTgj1P3WH3HzYDM3JF/jSrO4xDiUOHODLGiGBEJ/7nrImRiz02RL/1oZ9bkZMPWq
	MYSIVBpIxyK+ctP02SIicX2X445RnHj5Brv0oneHafv3uKoLSXhTao10dIV7BKSNLPsXa1D7V6Z
	J1b+bNy0rlCt9i9RiZonwzaTGmsGHgawBKq3oT2vL6JpI+EgfmimA61+9bv8fNfth/G/zxkrWNk
	A1ZlaoEC2WNWt83A2+qoHlQ4Lsdfj7MIYPbdsvVGEpwWYCIW+j+quBpc2k43hQPDXnTx+pOXvzZ
	4YMXLGkwrpICi4CdbyunUG8Ey9WB1SzXKYH8sHfEp7Kp6qJrWrnlsbgRRtPQg92NqvJIULiMgXO
	VEGaireV2S/sHdRnLpJo42FPnb5up9t5JZDqAQ2sszBeReMptj3RGTfFxw4bZLxP6fXTgmhWcJu
	yDaSZ0r0k07SnTLC7LaVxbySSKdhOtIJ/dv2UF2pSh9gvcLaaS7TZhZaTEoghjZ1KGyEHG3jVGE
	poSFP
X-Received: by 2002:a05:6000:40da:b0:4b7:83a0:6c06 with SMTP id ffacd0b85a97d-4b783a06c89mr35574659f8f.15.1795945090143;
        Sun, 29 Nov 2026 01:38:10 -0800 (PST)
Received: from smtpclient.apple ([151.35.243.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm58407009f8f.44.2026.11.29.01.38.07
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 01:38:09 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v4 3/4] arm64: dts: rockchip: add HDMI RX audio on RK3588
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <20260721064115.64809-4-royalnet026@gmail.com>
Date: Sun, 29 Nov 2026 10:37:57 +0100
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 kernel@collabora.com,
 devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <5B034F4E-F827-4115-ABC6-2FD7FA405E60@gmail.com>
References: <20260721064115.64809-1-royalnet026@gmail.com>
 <20260721064115.64809-4-royalnet026@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_013812_288071_23948CC2 
X-CRM114-Status: GOOD (  10.08  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

Tested on a ROCK 5B+. The tree is v7.4-rc4, where the driver and the
binding already are, plus Collabora's rockchip-devel, my board and NPU
patches and two unrelated debug hacks. With this patch unchanged and a
board enable for the 5B family like your 4/4, a 1080p60 source gave
12 s of NV24 video with no missing buffer (720 of 720) and stereo
S16_LE 48 kHz capture with the expected tones and no xrun.

Tested-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com> # ROCK 5B+

I can send the 5B board patch on top of yours once 3/4 is in, or you can
fold it into the series, whichever you prefer.

An LLM agent (Hermes) scripted and ran the capture on my board, and
Claude helped write this mail. I checked the result.

Francesco

