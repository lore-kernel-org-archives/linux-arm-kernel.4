Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F785606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 05:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Buk40psD;
	dkim=pass (2048-bit key) header.d=k-tech.co.jp header.i=@k-tech.co.jp header.a=rsa-sha256 header.s=google header.b=U8ibvN2S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vePLwV748aBM5NLTSo9leSXqkotzaP4mZmIhYzGC9KY=; b=Buk40psDvWEfaypZu62Jgq0+zW
	JohD9lYcohRJOI9n2Zh+iVjc8KSS/f2FXqn09/PP4dqOJD0BUS83lOSJGesFYE8digMpcx+oCJSN4
	TlyF8ol4PJZrxYNWkxmPh5ArT8Fuu5YebvaK/X2QweWi2s10tAIMqWFsj3SbK77vDAmYACyYlvrR7
	vm5PoK8aATApLHfSjnVAAnR/pf40xqwvL8OnyS1Fc4eE4a3JvQNv9zZuRClukVrVo9sssY7oWKD5K
	fkK43G8u+8uA8kVbAaF4a5EvxZKPmZp9klyM//fkDbOgTZyGF3UmThemE5YX+sbP5cYFRKD0rTQ00
	dr02Yb4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgbhj-0000000EY6J-3dUW;
	Thu, 24 Dec 2026 05:49:31 +0000
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgbhg-0000000EY5z-3lim
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 05:49:30 +0000
Received: by mail-lf1-x131.google.com with SMTP id 2adb3069b0e04-5c5cc6855a6so557773e87.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 21:49:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798091366; cv=none;
        d=google.com; s=arc-20260327;
        b=iX1hnq310u7/Bw3PjKXrfPnY/muErr2E0/4xcKV1rsnT/xtBNSq2pRJR6dLdbKjiB5
         +bUWzAgd9u6DS3w+/dpIXq7ywGYxXLzjoiNyrB8fMhgUM7Ws3/nbtrGJrjP+oWm7UBlG
         /6wk8wwDE2lxWmqH+ov/5k8+JMPtXNiNIHBTavxoCtf3s8yS/LCsrj6qXoDJEWJ81JP/
         YBTkF1MozBLeQbI49TLIT2MIeh6CLVweu497ufeUvgPOpOm4e0BhCY+pIp4XKJHNZKOn
         bBGlHqYBwUh0MKAnufmmu6OIT4krKebfnG/idHQ9Q2BkVzgLQLEeb7CwSHG9IhIl9nEk
         6uRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vePLwV748aBM5NLTSo9leSXqkotzaP4mZmIhYzGC9KY=;
        fh=QkDedUbvyof0bPsNF2Pldj1gXmfnfMaHeOEUnWgX3vo=;
        b=oXahNL4CoRYPc+51P9uVVyc6H61YeV165+ZhAQlNvSlRrGVCXbd1g8AfKQZRrChJQw
         atUg9L3iT54kYDbmp+H/QwOaoykt3P6q5Bf3PLaxngltBrPK+0jWClhNNrsF0D0wce3V
         Cc4BDrUQmuDe1/ELi5MExObbg+de3d2tRHTj6IF60Myisfm30PIEBANb8E7cE/J5zKAK
         bKdWtcWoEvVE5D5PYO85RqvM0apNXro5sVqRzLOKRoMPorK9VlqvXz4AiWgmaxqJ0CuH
         Ohk8b3GtJlwH/oWI7RyJQjqWwYiDcCsorVEsVGY3ZI7lV2aD6/Km0kWor5/l9Q1BUVYJ
         1jzg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=k-tech.co.jp; s=google; t=1798091366; x=1798696166; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vePLwV748aBM5NLTSo9leSXqkotzaP4mZmIhYzGC9KY=;
        b=U8ibvN2S8zggdvM6fKJ+UWhkdXfm3jthvShWtmfYtcxlIw2MeS1oeIAkvahE5juTBj
         M+ioK4b3+bglpTDAz0GrV5hyZr9/xatYcM56xkWgFZdtY3Zb4A60kdXcYetXCaSqlxQO
         P52fk8B9hSDJkTX0Sljo1ariZbSv6AIdHe0KPHOSjkhDXOAji9IyZWsgcKZchuM5M6zN
         hWgOWXuYW5YDQZoJ4wVth9W+UnVGIJspiiDzLnFAg9M0luSn+mtoc2HZ7QqF5JIZnwGu
         lBxjJfZwQRYGHbHfW2eGeUAGgEOHCrjuZZM5WyaBOGbOCLROmsUA3E4YRRQTw7ahmTNj
         WJVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091366; x=1798696166;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vePLwV748aBM5NLTSo9leSXqkotzaP4mZmIhYzGC9KY=;
        b=jPtD6OYvu0GfuRkDs8BxQCZ7wgcvzzgi7mtGRq5KCfZjP7gCXaLUZ0C0SXBK4YXuTn
         i2686jte4Ly8BIBmABesJOR5O573ZkcZn0XAQrZ1bm4UXq3aEp91avPu6VI3EXw9Jwd7
         5d966Ch2sJFWKy7E2M+7S7LOzAJkSw+bQW4XMwJ+865KPg4hivDIcoi9tvN288rEq68A
         V+qs3rpZ7noZh9hhaEVu8yXr2H8mqXA1Lg1xcBa6MXEvuc8tuSYYnrMj3WWBcjLsib7f
         HZFY3GTjuyuJxVuGY+AtXoaJ5+PvXYd5zMR0eQp3y8j+ICX/Jszmnj06C1VxvLF+VdH8
         8Zyg==
X-Forwarded-Encrypted: i=1; AL+hErGQqragrJ4LI/NnCREP/5KyI6dvzXaodhCKqUageeVonH8V00YhLB722NNYzLIe4UvYNiVYhessHfT7MvUUjooP@lists.infradead.org
X-Gm-Message-State: AB4q+uE+A0IOI4EQXZqpSpJ6RQw9ZxCkB8BcoEVdFOtEB6dppc6LZ6YR
	127jquQWGIA4MIf/YMR2xOob4AJxX0D+SV1uKJnd+E9NNUpvoClblYAfxzYjXyJvydr45Gywryt
	uK840MPez7imOdmUymUvNIRe1b7Kbk34gA4uT/HdFMA==
X-Gm-Gg: AZFdTZc1Ff09tGkx7zaEubOb7kLQMNVrvrW7glwED8d0CYeey28ebvyv469BIcKj1/M
	z9wh2No7+KzmOD4LLH+Dj7h+hItng0bn11BcTtWKJOLWZLunFWixeNvFfOEQ+2ZHeDt+dgGjBMq
	rMzUgmm7CET3RWKgzFKVnjeArBjFqPqKIKhb3kUQlDC86bGWflxgYAEfAx4O8DmpRGCcQmdKVuD
	lgWNyQsx9nRSJ3c5Z8epPwxA3Yy4K5vWXkGcB97NsKGKAKLpqTJCNWfUM+/ysp638jMxCfcli36
	klLkWl3PFKA9pndhdzlejko4rn3qioJAhIbhDMDnAXG6hl861WPiaYYCgWgNX6NbZtyUhuT7DPo
	aspThPRoQZBEPwN53/X2nHHpInxbG9RCfWOFmwPXVMaONAM+IqQ9DhYP/MImdPnGzYQNMa+I8kX
	UyHemzFsTLmB66YrM=
X-Received: by 2002:a05:6512:6d4:b0:5c5:ac4c:81bc with SMTP id
 2adb3069b0e04-5c5ac4c83a5mr1505359e87.11.1798091366135; Wed, 23 Dec 2026
 21:49:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224051718.108597-1-goto@k-tech.co.jp>
In-Reply-To: <20261224051718.108597-1-goto@k-tech.co.jp>
From: Yuichiro Goto <goto@k-tech.co.jp>
Date: Thu, 24 Dec 2026 14:49:14 +0900
X-Gm-Features: Aa3M54osyr3OgkpKtRgodMyNqjicraQ1D_I4cX0ScmgbItHfvL5E_t7KDcPr7VY
Message-ID: <CAFn2DuEzcppFfNujJz+VyGkoPLiVRy6QAFW5gVP6KQ-tsiD=tw@mail.gmail.com>
Subject: Re: [PATCH] spi: imx: Disable interrupts on PIO transfer timeout
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	Christian Gmeiner <christian.gmeiner@gmail.com>, linux-spi@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_214928_978808_1CDF3277 
X-CRM114-Status: UNSURE (   7.94  )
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 2:17 PM Yuichiro Goto <goto@k-tech.co.jp> wrote:
> Disable the interrupts when the transfer times out.

The review from sashiko-bot is right: on SMP the handler may still be
running when the timeout path returns, and it can also re-enable the
interrupts. I will send a v2 that uses disable_irq()/enable_irq() around
the cleanup.

Please do not apply this version.

Kind regards,
Yuichiro Goto

