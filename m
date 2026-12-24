Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A08606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 09:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qCXSYbt2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bm/MtvyD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=; b=qCXSYbt2QKNxrdSOKV3OX2Sh7L
	/WOkYiYFvJQV+J2St4CW2oa3Dapj9+sDcnLOvLvCPESZjxhNBQEGXeu2NNjFNXNsJFFgc2NJWEVMQ
	PXu/ioDiHMLnbJK0Czu8MQAiisrELQUuZFZDu+wAVdp63nsfPDFWhvtEtshUQ2v4ZfoiJhmoZPXeK
	fZLiux4h/yN6OD+Vwmd/5qYPniG/3f9HmFU6q9ifj3bb3YAEmv9wsVD0+SpP2ETWIn8YmUMdw9mbP
	KEGGgxjEzQDCDRRQxpohQfIYcprQaHM1fE4EJ6v4WkEpVQlye4opkBRK2rYX1eJntf5Qal5jHzDTx
	WpNVuATw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf8F-0000000Emxt-3YL3;
	Thu, 24 Dec 2026 09:29:07 +0000
Received: from mail-qv1-xf2b.google.com ([2607:f8b0:4864:20::f2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf8C-0000000Emwh-2tYX
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 09:29:05 +0000
Received: by mail-qv1-xf2b.google.com with SMTP id 6a1803df08f44-9248de3c318so2597556d6.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 01:29:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798104543; cv=none;
        d=google.com; s=arc-20260327;
        b=YrhDIt/7yXJeLpe3ysZeDSeVFs5ijm6BTAR8rhUNMjjbayXq+noEwv/kxlbU6VzP6S
         zi+uYeXlnRfAx3ZR28GxLSimxGQlSM/0u0/FtMqnzciWrhDIqArqdoCUASMGmxPJ5npm
         dqHO+vY/yIpTrg3k4I1sRWYUADQQ//3pbfiOKIx9fODl8xnf9mumuFneeVY/l4nr6dLQ
         Gck9mVs4beRuE9b1PGS4PoY0PfA3582Ulk3CTkXuCs1t5y/eD5VWp7/+VOp+8xxiWUTg
         EfbnfCiNHWvrjkUgNwxh3jhLc6+9IVZVufyrWGJ2AgrzSn2zKGq739QyU7+sNCxjJrYv
         xXRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
        fh=e2+DCeBcl47Dn7bOkppd+vXIop0QI5Kd3uSeWOLGxfk=;
        b=HCvjscv3ZdZ0PqSYSvCs5LoJ486KYrRjFNnmoDqi/bW7S/08y4L3R/FYnK9Zf0B3W7
         WAXPtt2VT3QL9IH4cNVnQWPTH9QCIboNTBBCMzqropUG2jReVO7tiTyVuGim+Whhy5w6
         H/KHRhEM8b7HzKvKZkOWINCjnvj6wxbJtyFZnJuWG4zDcN27KXMGeXqat8+V631IgdBs
         AcE7RSXCLKcOgIRUZa40x24ZnJCHInfZslC5CUPk7z/G95lr9rLuN+pmIUhHlg6fiM9m
         D3cdMZ4KUTVfspYiJR7S16UpAEnukgi7Go3NSBNUNBr/N77H8cIrD8zGE1uPAlfouzFm
         V4oA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104543; x=1798709343; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
        b=bm/MtvyDTdT2uTdI+DK74GkQFxLvH4k38u8epSKIggtlpUQ/WakLJtcwu5+fbHWUTI
         BEax53rLX7jDCNUMq2Kd3BABi46DrnxLTQrVS9coblBdEHHF2zsZUIOSR4H3EtDMvJvt
         WB73/j/G/H2YY7vhRGkz6J+zkqtuGYRup8/BIR2xQq9kF0GO+uRNj76xmKA4j4LuQ6q2
         E7LlHLfpiRe6rk1GuwNnQgMYff+mtmLa06vFUFhgib0vpoZtxXIUqaNNA4nTEb63g2fk
         LKAx2/BWDhMk5+jlusDH8qG5e42U6nQ9YLqFLFGNmg8veaqZdh7yNlol+OuvBil4I2tF
         DG+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104543; x=1798709343;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
        b=QWl+T3FwpI5obJ5qxyJETR5uF/g9n97SEAZETxUzylJmAF6AYJRbhNuhcdbtrlhgWt
         UKH7hgizu72pKUUreM8b4SP/4DcsoK/Hu1HbLSdDcqpVeeVSOZEV/dV9JJV1FbgDthGM
         Qw8gtDk+xxml8Cg7aEEgTuLvQZL1/yLKi8WYUzgXF0Q6reZ959f/rCKhDtVf6/3J6+lD
         s1AJaRE4C2IJyYVtx2ZCGSWqa56DaYmCNVevWU0X/VW6N2j+OtwnDtOG6hEQP54ZhgNc
         SmHqBjnPY4CwXkzHfF7clkqxzej6YIYkB+a457lIFWixezXkkNqog435GXKpU4MaiNTs
         Sa9A==
X-Forwarded-Encrypted: i=1; AL+hErFBaKEBjXTdI0Kl5I8o2Uv38OFF1lyrHjmaBOnJonLCQfUpZe8uKoj4PQtNNATFg7rLGyewFSPG2q2QLhtEaX0P@lists.infradead.org
X-Gm-Message-State: AB4q+uHB0ltiR+9CWmZaVuoZPbnPPOU69O5icDNGSxo6UkectfAi/5ac
	EQBukSNSdLN3kYy+chuNofsNXjdb79yb5l6DdV0AoDoagNg37BfifFPL79zWh9V48um6vj6SEHk
	uGrgw68B3ODbztKv5WuIkd4tBpjv6bmA=
X-Gm-Gg: AZFdTZdSQbq/vuZcghjxdFYo1wyElPw4Tswyg5jWLxLREXNcSRIXkHg9p525OKbyUN3
	xSo+Ifg/tYlHPNj4ZX42jf+IfgXq+bpDrICczFRpy0WxMZD/3hH6KDv11swu5/dxZNFQyuJZell
	YakT2s+xsEzLa5qQ8gdrGucOPG+arVfqmtBZg740CnA70ATKf7MHCVUUjEBe4Dw/l218HK2MQcK
	t/9L6O5/1pfCy/5N+3gj3eIjDPjrqs9Mn/AA/JCnC5FZkBCnIhpxeAMaqfAQcaelHe2DLzwBqF0
	Ayi1cKUghdJhk6E1f6GrGaLa4DJuD1AyFGCcE1aT0CkaKFiZZE2rnm9n9OmC/UgyxUvU0KYoF15
	xIJOsRt8vEDfrTWca83FKdq72VhyGr0dRrKvZVht+mOPj575pwKyNpAcIsw==
X-Received: by 2002:a05:6214:1313:b0:924:8a27:beb4 with SMTP id
 6a1803df08f44-9249fce3551mr202206246d6.5.1798104543125; Thu, 24 Dec 2026
 01:29:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com> <20261223-bazooka-mantra-61d57d5ce88e@spud>
In-Reply-To: <20261223-bazooka-mantra-61d57d5ce88e@spud>
From: Mayank Raut <msingh2127@gmail.com>
Date: Thu, 24 Dec 2026 14:58:52 +0530
X-Gm-Features: Aa3M54ou7DlafUeafgGzQsrYouYsL7xyd6-R1U0Yx_5ILqjiVD6qgBfJ48SqKKM
Message-ID: <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
To: Conor Dooley <conor@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012904_736564_42C45F76 
X-CRM114-Status: GOOD (  10.81  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 11:10:07PM +0000, Conor Dooley wrote:
> On Tue, Dec 22, 2026 at 09:08:20AM +0000, Mayank Raut via B4 Relay wrote:
> > +#define GPIO_TEST_N 86
>
> Is this an actual pin?

Yes. TEST_N is a real pad on SC2. It is the last pin of the peripherals
pin controller and a one-pin bank of its own (pin 86), with its own mux
field (bits 3:0 of PERIPHS_PIN_MUX_F) and its own GPIO, pull and
drive-strength registers. Patch 2/2 registers it as the TEST_N bank, so
it can be used as a normal GPIO. The A4, A5 and S7 bindings describe
the same pad as a one-pin bank too.

Mayank

