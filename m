Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD0A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eIa6tVbF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tlom9GY0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4u/J+qpPnKdHrBz8vz8ftbE83ej1C7At6HBzaqmSroY=; b=eIa6tVbFyB6rLX
	kRV829rGPd3XHBt0n7ZbYc0B2Cp8PWrlmv2lsfZ4wfVXVQbPBOkKqeZoq9PUttBU50UbV8Fm3qXmj
	5J50qlWwTle0G/1DmXiCK+H3nFlg7mgs25aybh1yU+PHm4XzeZOGWViIT4sfSvq/2dzSJbMtI9SHw
	kAcpL53hBGGLEYdpaGF44zrxSAIVxLYvAj61pi/WOMcW0LCdzRLJ1JVXgRckzGZTWY7vVqX+h4RhN
	hX6aGONHrmq5IF+8OvwFMbwukbXJ/9N96RdQKP8opUTAQWpPFFoKJWh3F8/Qf+9wMdRFsgsm1sncF
	olViwxyepz6+anAnFdxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrsg-0000000CpZG-144y;
	Wed, 02 Dec 2026 21:28:50 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrse-0000000CpYf-1FZE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:28:49 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so140122585e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 13:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246926; x=1796851726; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4u/J+qpPnKdHrBz8vz8ftbE83ej1C7At6HBzaqmSroY=;
        b=tlom9GY0rkO7so6lQq8qWbeajw/T1z1GnnjMryo1q0b0RGbSDuRSgl7N6c6RQRvba7
         97yxUTGtXNl9+BnTI+7FglITahRY+Em2ZKd0AfYypHjN/6YWzOWaYobYQkgwHfi9RNty
         1HC5bUU8EiwRXgaiMFAWY5aE0MPldKHtcbr/SYhrZGAYSQrLPbhKnivuOs2sQ+RX0GVa
         ldV2yglVjqpynnOIIlIK4KRSlAKPB3/IjLbdeq7DMmodxrntcr09qOFdMR6Il8oFZfiO
         bvI0O8nGHsC6eS5v9ChL9YTp7CPFl2yMwkU/47jfuTWKj8MA8lsF9eoGMBKGbVUkqwa3
         PrRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246926; x=1796851726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4u/J+qpPnKdHrBz8vz8ftbE83ej1C7At6HBzaqmSroY=;
        b=np4EdXeOphBM+EVoJv0eIKPylXPxET9C/mqnEL/5raxUZlGQiyvwgD4gxgKDaCpEAe
         L4mGK8RhQNRJaMXxniyd1kvzYiAfE5zODlj2QwBVW3gpJZQEcRxv/o06urF4Q9A6Fle4
         mWaF88EJOKL3JL+AepJZf0BMw6QlpnAczoU16XZArQasJa4AoaviCLlDrEhHN4MeLdWz
         ksBsE37250GMCGanKVeAmfiaSYMV7Kn5FvRDgEOJwrPPXNfHDoWhdDsdlSnvWi8tY4iA
         RZuH7gpsZnNKmVu3iynC3X7BbwiMapZKJVy2YIAKjhSY966W08DaA/i34Npa//SR6WJU
         KGEw==
X-Forwarded-Encrypted: i=1; AL+hErHxADiWriPyzjf0dD2fuaaWIgBhIHdI44A2at27EERaWa6chv6lJEJM9iFiHZ1lflTF33EW0iQSVFVCwPx1zbob@lists.infradead.org
X-Gm-Message-State: APuU4Z9ebxoeEG03KC/7LAMASAnZfSAQBEBhVj+gopLLgCd2C7Yhby07
	SFymIQlFHAOjJFEgxQgEa5/0/S+Q+2ts/jPxzfYi5enGyaCISLczZxXh
X-Gm-Gg: AZFdTZeMRSoA0uEWMeA0nWyi8IVZtLsvE4PEZMa46fA7/X2YueLcjHSzU09f7afNyDr
	a2FfdFQWVHfTrKQ/Dl2xjNeZRf5O7bi6E4sH20QSiVgJv6qfFNfG9hzWCQFROtCoxFjacT2j1v1
	gno9qQ6ePR2qeU6MCFkQkcOzLaqrodGKEumi9m1nhpW0zi043dMlL04bkuXdliiUDjLXaNyuv3d
	PkvpzCEh1of1eLIQUH7O4mxonxU2mh7tdlJMz8Cw1ebpVarHyCcDvF80exjFqpzn5TLd0Bc5mgf
	QB7obuOFHw93DfgQeP84mTslsmzr85v5bYXYWlTjwmRanTCaT1t88XHaxJbYZuCLDQ6JLCkWcIY
	AuOhukfRY9+BgL2IwQf5etDqkUcY4v9VvylQlLD/77gGif2x6dhhX9d88w0ieeHJAkE7qnh5s1R
	Zdx0BN7GjdUVjSWqZH9USI9ctYEeBn2e3T8+2xPfvFkYB4LmGJc8zDY5pNFmyPYATij24H69682
	BqRrxREHVdVDaQ2RJTWdie81rfLG9F0j0oVtdBZMKnLm2mwbKyetpC7p35mw/6dYJoQB12jPD9H
	44cm12irUxAbq6MCNOHoB9SyQeV/Oi3PiM+0qEnR1FXjQhpeSmwr4MnGeQoax36RKVr/wKKA+Ux
	1+TXs3OART0Yd6rTHGNn1EOxYq/HqR1aWzPzYDCX6Z8SxoiCas4o5j4WY7FThtPxv1zrBBcjIvV
	vAgiMn6Pz5GbjJ
X-Received: by 2002:a05:600c:1d03:b0:4bb:6118:4f57 with SMTP id 5b1f17b1804b1-4bb888130cfmr933938955e9.18.1796246926108;
        Wed, 02 Dec 2026 13:28:46 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00daf7fsm16659225e9.13.2026.12.02.13.28.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:28:45 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/sun4i: dsi: set the connector orientation from the panel node
Date: Wed,  2 Dec 2026 22:28:42 +0100
Message-ID: <20261202212844.3032693-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261101203406.1360656-1-romain.tisserand@gmail.com>
References: <20261101203406.1360656-1-romain.tisserand@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_132848_342093_C6AE4A1A 
X-CRM114-Status: UNSURE (   7.40  )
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

Hi,

Gentle ping on this one, sent a month ago. It still applies as is on
today's drm-misc-next.

Thanks,
Romain

