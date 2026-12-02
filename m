Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BE7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 01:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xVACZI2z;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=p0b5vJHI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Cc:To:Subject:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WYliAX0g5E/3miLNcEeRkUilb9aTyGr0zwblMMBX7xc=; b=xVACZI2zo3NbFp
	yrwDWIg9BlcjfCCdflPDumbBpvd9VSrU8wgb49wbGgbxxpGwSwALUH3lU4jonA0bKIQuDV0oIGfiT
	qCr3Ylgm1GGgiK5dKhVe5vjN5vsmlRAA4AyrU49hfZMr+6+0ccgQOiqL6qosaidhXjg1VhDIMCxMu
	o5/8hVNjaI2sV3ogNkhn7BzBNEsuK7ZewAGZWslF2JfBbpb3CYTdUorqcdw+55Bu0OeprpiWn+HiH
	gwX1XtkWhbq53jseV1QiEYKXYFKB6IFnp077XfY/p6IhjHxV3I2aPjukw77M21fPYEeLenoRZjjRN
	ItQbicsS2bfuDMbrUZhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYxN-00000009rHT-3TSa;
	Wed, 02 Dec 2026 01:16:25 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYxK-00000009rG4-1BJj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 01:16:24 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso8306201a12.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 17:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796174181; x=1796778981; darn=lists.infradead.org;
        h=in-reply-to:cc:to:subject:content-transfer-encoding:content-type
         :mime-version:references:message-id:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WYliAX0g5E/3miLNcEeRkUilb9aTyGr0zwblMMBX7xc=;
        b=p0b5vJHI+UwoWcdu7AnZli0CJiCNnSb7DYuJQqrCgz4XXoQozaz4+sreccWvWDKndf
         cq2Pl5VgeMUtlNcYKr1nLh71W99Yukce1IAUv6o9Jjr4xdYYG4tsE/pbzNh0IY77x75b
         l4rN3hF8TzSUhLnTv3izigY2DWtEaehHV2bva6NBpnv+/uwXioZjiSpMgzCPnasCsemt
         Md1LN5LC+Kj1fcfSpVK7yEtjVlLu1ZC2Oul9R6iWEXOD9k1Psh05JYhQov4zDKsUeHKD
         OAetXukTNimDBwvw1rK+AWwgV8gnu5Xsi92+lgvc2bSz6xYDKe5gpyfjx9NR4KWUBhtA
         +pKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174181; x=1796778981;
        h=in-reply-to:cc:to:subject:content-transfer-encoding:content-type
         :mime-version:references:message-id:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WYliAX0g5E/3miLNcEeRkUilb9aTyGr0zwblMMBX7xc=;
        b=TfVTYsgVJHWYlI9BGVFvt99gh96I9K+hqGqSQ040mz8ndMmDsBNObsTstRTEqPCJBK
         dM7TNavsd+6wtMBRfJwq6iUqUEhFAr0vTFQohH4wuRgMd/LUN9M7xTFciQi9VZTgjQfF
         J3Io5MqCpjbP6FIlc9+GiI2UNkoVv4AKrxmymeGNyw0PdAHBIBTyQCyRTfm4VVooHwDX
         DQlCcfiUNl7ZSwFs9zn/xFH7a6vzT6TCRCENJeZXMbDngZAZEaE3PUO6ZGjhEZFMaNbE
         PcAsk75XTC0Pbdsp9NumQBNGDJGVekTIlWBT2n2ZTpSxMLzVqKbuoWZJsf+ppby/P74M
         bRew==
X-Forwarded-Encrypted: i=1; AL+hErELh7hyNByIi55VGqQRS/8czK+uie66Zo4B0ivSdH+11eFFj10CB8sJ+HMzjfoyKkuj1Z8TVwfwjZAes3BysJur@lists.infradead.org
X-Gm-Message-State: APuU4Z+YO+KyDuwb52BOZnkCxlZ8o2ddk1nmseeZEv3gle2r2A14X+8o
	AF//Bs8V7hoz9yN1WEHwXdq7QTZb+1smjr6x0Pxs80oQzJnO9KqwDk1X2OxyNl2yYKg=
X-Gm-Gg: AZFdTZdZ/IWR88d8BF1YwSAqk3GNIOVKpurCipNpv03JDcn2zgq4A9AKGXSwPxGwxwR
	4ZcaJ1IwBgXRj0N9g59F2SRA9KD6wQeF0qijQH0VsKuDuznpBBGhStQuxtv9Jg35FsAamYjYDoG
	fNfcjPOrw/FwNNbMIGUXAtc75kCQgkqENqYVdwn6iZ+s0P1BBZFVjGJADta7grNDAZS6LBK/OKi
	HYZmRe9hTAgF8orYaDY6wILnRiMr8E9bxtLrJbI9q36TjQSIt84dhgnIX/9o5IlTcf7witvN1Nb
	4oHKo0v/q9kYd8TnRTwFzSoE9EJtzLRiGqOkRrwtpVhpXgY2aMbcObl58t4/fladOkLTMSNYuHq
	uwXedtdFl6DPPDXJ6qkuqGWfhwiJPAZdRqV9meOh6NjSy/yrfTgby01ybPFd5EjnaS+dm/jUvzc
	BCoW8/nG+IgHstJ+ycXxmOqDS8ZT9lRc9J8nAHXGo74ku/p0IiFNOhTe74pUzG0dr4fT3oFQ3uU
	/bepAOHCJiKJ62gaXA9QVK4C7wn0s3Up6cVswu25ZPmDypUH1gbahK9aG8QqgUR3BeHOwQUOGPh
	68WBcT3sHd+JOdjOJhCCJdB4Fg==
X-Received: by 2002:a17:90b:3c83:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b5aa21c791mr2796372a91.49.1796174180713;
        Tue, 01 Dec 2026 17:16:20 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b41ad0a34asm59790251a91.3.2026.12.01.17.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:16:20 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Tue, 01 Dec 2026 17:16:19 -0800
Message-ID: <20261201171619.4193809.khilman-81486b70ebc0@baylibre.com>
References: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org> <20261102-patch-ektor5-dm8168-dts-v3-8-9bd6d1d128f2@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v3 8/9] ARM: dts: omap: dm8168-evm: Correct SD card pinmux
To: Ettore Chimenti <ettore.chimenti@linaro.org>, Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: Andreas Kemnade <andreas@kemnade.info>, Christopher Obbard <chris.obbard@oss.qualcomm.com>, Roger Quadros <rogerq@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, linux-omap@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261102-patch-ektor5-dm8168-dts-v3-8-9bd6d1d128f2@linaro.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_171622_327123_A6D1C3AC 
X-CRM114-Status: GOOD (  11.97  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ettore Chimenti <ettore.chimenti@linaro.org> writes:

> From: Andrew Goodbody <andrew.goodbody@linaro.org>
>
> The SD card lines use external pullups and so the internal pullups need
> to be disabled so that they do not cause contention on the lines.
> This bug was revealed by correcting the effective bit mask of
> the pinctrl device. Use the correct macro for DM8168.
>
> Also fix typo in comment SD_DAT2->SD_DAT3.
>
> Fixes: 86800ffe84055 ("ARM: dts: omap: dm816x: Correct pinctrl register")

This commit id doesn't exist upstream; it was probably from a local
tree. The commit with this title is:

  158ecce9c32a ("ARM: dts: omap: dm816x: Correct pinctrl register")

which was merged for v7.1. I've applied the series with the Fixes: tag
updated to point there. Could you confirm that's the commit you meant?

Kevin

