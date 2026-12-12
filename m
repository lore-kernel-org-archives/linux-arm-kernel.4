Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05AE6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 01:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cyDRQdSj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FqjwSSue
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:Content-Type
	:References:In-Reply-To:Subject:Cc:To:From:Reply-To:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZxKJhDzh/xiZB5sNIuqtB9xGgWJ3LwfbV+oLKJV3txI=; b=cyDRQdSju9r4MMf6t7xwF79Cyl
	DTRpHQbI8qO0PN500s0m5icMMV9GkJ5vIoRQIchveUP9g0of2VoN5h92+t4/EaBYjcHIZu2t2Mtw6
	9JhbV9Biv3lbmGhsAzcUBoa3vHGEXwiaS7LUWOryuRyuAZvGGh10mitVwPTtJG85ZicD3NiKXc1hE
	BNlI6Wm8jHBCK4V8bialUuUHSnz9gOFQSPNpmkl7hRN+9xUNSxCRl/nKJ7JfpLPl3AQF78O7sqeXD
	Q4K+J+P9t3mLRjP6BrynzsBA07P+JSclpFNs8PQoSWZ1sWhXX7QKFEvWJNA29Ill3vVGpVJXAjnii
	V/ufJAOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBZb-00000002Ha7-3xP0;
	Sat, 12 Dec 2026 01:06:51 +0000
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBZa-00000002HZE-06xn
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 01:06:51 +0000
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1299565b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037609; x=1797642409; darn=lists.infradead.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZxKJhDzh/xiZB5sNIuqtB9xGgWJ3LwfbV+oLKJV3txI=;
        b=FqjwSSuemgHfDFMejarOq61A1ruiAGJaFez9VdsTANuV4yRvqhKyGLBvanxZJ/awdX
         RryIZWmY4ONxmdhMN+zkzpnYQjkkF1xSVn6px3TEF++krbYDdmLK1DymlufeTVI0R/bG
         FI8uiScPPbjdqdviEfK4J07/swks8JuJk57OiITc7oEqgueX4UoNq72t8hpz4SgyOj+K
         //9WVLEx1Q0MVaRrsMFB4MOWsmi6h+/rInGYs/bT608AXzBxsA9tOGRteeMHHLtENQAg
         T2KWe3PtgUeRfmiAhdDMArtORmU8htbm4+h5l5lGNln593PvZD7FETlUhVhKZigu740Z
         NVpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037609; x=1797642409;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZxKJhDzh/xiZB5sNIuqtB9xGgWJ3LwfbV+oLKJV3txI=;
        b=Th+BfpG00w/aGj0u8lF8U56nm0mPKbUgF9hmTzxCemvmg4XrDyMCdDOi1Lagxux7WQ
         Xwdhvx6y9AxUj6xfmAQYGMjqm19Tj9okDottuwvO/607wwZPsffEFOHzCPTKEa4Ks3ef
         +OxpfDHO0wWWCsKgY4yN4IpNN0B1SEs4qTevRZabX4C1gLc72+Z5J+n/pQ4J4YdbjTRB
         frv3+AupPe60nIN3LYSu9VgdUesXMfF44otGkE2agQUX4F+S+DEjrK58FfahAavsr2kM
         PcfA7ahVoLnYgxTLXJE4+bcnADmIwOa/8wDZVyCD0cl0V/pBrg4XO8tLV+JoRAOVp+re
         GTYg==
X-Forwarded-Encrypted: i=1; AL+hErFujFvGlkzhxMIVJSwgiiE2evVHTpxaxNCFIcDIvZpNISXkHFsVvvmaGRYgsfrs0lM8HiXAGbZTaGPloXaZfhVB@lists.infradead.org
X-Gm-Message-State: AB4q+uHVubuDaKshO3oyYyBZGlQhmh1bW5BaDlCycCiCg4RnDgQ4gGb9
	CwvQEU8MT9V5m0cu+9nDH05FbiGvD+XFqpuhYPLpVyJQTNymkUcgCSaw
X-Gm-Gg: AZFdTZe49Zh5R0fjW3SCRysyXsFHqyd1qOcTT5OzJwU6QHIKQnXxuKyod7E+q8xHAFX
	LZUF2LuqWkx/r+i9ppLdUX8+4SUsn7mwOlLG2J5Y1ypDISuK2xLv4gOPSYDEbz/HRq8YzUevK6s
	LSjpl3WMtSNeSfsHUge3apBqDrZuOiReU30oqvliTh89TaIpw0MMW4VW6GfLBI6Qo3/gc4AKI5h
	KOZWY9F1aR+b/YiLL/Gnz/hZIF798D0T9G5SRQVQJpMPu/9bvIUPa7x6+vRQsm/EUnZooynjatq
	VvBpa+pkks2cI55ZkL1JlMpUz+Rsd+Kd2uOgI4BqwwpwfW6PT1WQS9g0br5+yB4WveqCkMZm8l3
	Y7dyklqT8A9QiOm2UNvXDuQ4uE4vE4suGlG6cYb2MIwR5wWQwUVQno+iJ/jFWnn/6oaBoPxVCMf
	JY7iu7es7dEiDEcrW2dfyLDRR7ilV6UFP5+sEue7m736s/QxoaOh2vrbuFYkZfsEHJw71jedpeR
	7fP5fio0703S2PzyLPnifH2wnePcRSDP1TRBiUOrFHFW9XOdzWlQ31Eyfc03P41D+y9CaOaXriI
	tGhS6XGqox1+AkDdOvnRlgG5hzNZV1POHWAuFIAN67K6I6Hy+1yC7x2vKDn5qM4ECoP3BRtoAe7
	d1KojdsxBi5Ihlc4ahtcXUqM67KAWOit3V3ZSnqLm2cFRLy1V0xPi9B4bKyTi
X-Received: by 2002:a17:90b:55cf:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b8ba420f89mr3645585a91.2.1797037608998;
        Fri, 11 Dec 2026 17:06:48 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2400:2410:bf75:9000:f002:185f:e0ac:bf9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf002b59sm5740862a91.4.2026.12.11.17.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:06:48 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com, Chen-Yu Tsai <wenst@chromium.org>,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] regulator: mt6358: fix MT6366 VDRAM2 vosel_mask
In-Reply-To: <20261125234822.94684-1-iasnezhkov@gmail.com>
References: <20261125234822.94684-1-iasnezhkov@gmail.com>
 <CAGXv+5FgDoHPGcSHqMvGKb1R+2me0_JPr3xq_twbw-n693KNHg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Date: Sat, 12 Dec 2026 10:06:43 +0900
Message-ID: <179703760344.238.6076611581715604021@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_170650_063174_7D620622 
X-CRM114-Status: UNSURE (   5.14  )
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
X-Archived-By: <archiver.kernel.org>

Hi Mark,

Gentle ping on this one-line fix for MT6366 VDRAM2 vosel_mask, which has
Chen-Yu Tsai's Reviewed-by. Please let me know if anything else is needed.

Best,
Ilia

