Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15134606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3KXcCbC7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gGRpnVJK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=; b=3KXcCbC7GoMkKzqYTMmF0Y1I6o
	NvETOXOouqzZjIYe6zAI5Cc4aPvOO2CaPFXh38+J/lKWc6Dvz8BKp9MojaLlUGng3v32yfZAzarLG
	1b0P1DFu9pFbLVfaWLADhky0ZsYDMRd32cLZfELJuGzcHD5MC3y3JDn+gIGTVE8twOtDOF9XFWt5M
	sw5GgIYhJVBoZyUqvt2C6at0gxsyCgkU8xb2lGLvzYXw/qnWlhUkTNXkNYtol8KE6jQ8pkEGsDqxr
	1H/mJQBfSQN8HwC7MDNRwZUn5l24XciZP3aTQVqx7FeewfdB0dttIzPJVOsVTr5pIfvUieb7SjdsH
	gaKsVdPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtu0-00000002kaA-00VU;
	Sat, 05 Dec 2026 17:50:28 +0000
Received: from mail-oa1-x2f.google.com ([2001:4860:4864:20::2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZttw-00000002kZQ-0GWU
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:50:26 +0000
Received: by mail-oa1-x2f.google.com with SMTP id 586e51a60fabf-483c607ccb4so1110716fac.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 09:50:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796493022; cv=none;
        d=google.com; s=arc-20260327;
        b=V0s24u5hxJyTzucfOCYmSzguXvpzIqkViKN31uFRIz8aEYNdE5jyTWXiYRRGrGVp4U
         HlDe9jULFo0/j4yv/rOMarX0hq5MLswilsOb+yh/xs86PnRy5QWymfsmcRj7JsBwIksB
         ri2RJzEO9FCrqpE0AvrUBEJRE/f5E7Wq5uVWp8rfo4AhqSriXYCUmU7cmaqqkDPXWy9r
         BMM5ZPWBP8DbHr1vRD5y6tfvVmBydt7VwsvzHSeYY+3vPb4olT9z59xJyoimYtlqhsLf
         yQWyqvaVn6pYSxmZksHDCev1PLnjv4FN+FXaSKR02bXGnUVGxhlwwCMYTNClIbfFptAz
         E21g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
        fh=b7CrI5EA4w/WK/b/FE3agU1ATICR4ASUUp7V1NVzM3M=;
        b=Yf4rkQK6m+49T/3aRK78/Msj0Npw7R/myYhExPeQJIMMULu6CCR65JOgFRbMpvwmpW
         WQiJ19Ez7njkk8CXzBJoyq7k9hQULc+Cp8lGQ7+7tnDqnqf1ncNe3nR6g89ef0PyFmgS
         lWCHhPWFpnCnx6F0BZPvcxfvOdJtm8nK1gfnf2PnR4oj5S3DS1KWAd4K5WrW5XnxWOTg
         xFpcsgL4sDUIcbAfNiXfT85TqNDprJrnEHg2/NpRSV3ZXnpzQKibgk0ZXXWEjy/0/xFG
         BbZ9D8qN7Y8i5SleuBhmkaLfqH3CNOaNuGXYDv2uEigYv2LFIQWmRZBjLYlO3tfF5M9S
         xTjQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796493022; x=1797097822; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
        b=gGRpnVJKoszbYfW8jMJ4WC5xSHUzDEWeZ7ylgR5UoQPf3aavUh0LAHUkasmztU4MDm
         W+iXT7tI5lecVEbVpHrNzrkI8CU8DKQER1IGMdwygOE93Imhw2D5pIwUg+8OXxCPJcYP
         L3LerqdA5YsQXKwv0j9IYodhNGmyou+G911G7Qjr3bV1qPtembg63+v4e7BXTWMFuafe
         l7IoQsLkHi/9QhHYCNo+6+M26A1lfcIe2mZRiSJfujHk2HC7NuFE0GrRTJ3wbYjvif9w
         Npx01evanctvOCxqbjkn+h0e/Yh5wsXWJq6eyg/D5bg3oAEuutexKlgMjw/8zmKZ9/hk
         fgJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796493022; x=1797097822;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
        b=QxbHHbtd2ykzZB0NY+QqYgZf1PXn3eIL7Pkz5ERFcVRMXf3NpCdxjcyvzKLnqsogIr
         HgMuAWL9kQTX9iD2y7AuwVRF048MnopiVyRNmbhVuIZiYs8lMWr90/740/EoxTr3JLqH
         J8AeYQGIW4z9eE5BH6AFpg4ely4pYCHZT2NukuimYM4ABNOypGXR75iJxXzbMhAmfVNU
         SN8za43XhNEsjHzqjAeWm9pU3puuEKnG4SKqz9UwCR3+A1iZa/a6d5jkvZ26Smy/gOga
         QmDEYJSAIwRv/X987zNpBC9+zueSpGqp8DpzEOfEXBbzu/nac1G2jV8fxuwLRfdODKTr
         hCcA==
X-Forwarded-Encrypted: i=1; AL+hErE9XGg5Yt03PKUKk+dC7YAlw4f52z6W8X2vIkO7Aynty/eUodZMwlcvmHtPoBVzdxDtSooPSQZts4eUWT2dylR3@lists.infradead.org
X-Gm-Message-State: AB4q+uG7oTqCH+Db9oDIcyLCqN+1PVM4UY/UoAbAJfUTlHsIn0bYaWe+
	E9jJ+1x0bOUUy2ztaRuBefWs9j8CVQnrB/1ikjYDujtgaSbK703+a63Yags9BD3C7PNuX/m+cy6
	dgNoNV0CdhslaCDB8tg1tPfxUACrzIiE=
X-Gm-Gg: AZFdTZfGX+7IAOfvluUTndc4cuM3RlGxgBMm2TCi6SNzM9oXnxhmUtQjT6nUGoXpriA
	Lk/OA5GHkJgtME5jO2PgfvzeoMGdh/cRWl5omoqekMKSTm1X/qiS4ULtS5G7OzYrWxYzO9Awi4t
	29P6Q0ehWnPUxjF+JcyjkktUmK7rkTWnTvW+SUDuklgmpSoW++9wpDXmFXKNHLwTIuUAc9heGVC
	/hKR6CAiHhhXwe03JFqyGe2xndbONHuAMovFRrPfdXtKIXrNyYvieYAMSzXJzPMC8Z/JDsqxXFM
	4rFBS5L9H8g3ZKv3H4gd2pI4AAMuvsbCVksYeRwQH2BkmPE2yS+R8975AT4Il7AIa0z5eBXpcQi
	unbm4iE6a3MZmV87yPfOZdktenx6RxhZYkcjy6jlK5GLy2Fuh27doMC9uoG1pH6XpfpmlbQPPz6
	prL9YwE/TfiCCbUBDZKT59YoP9kKZWhp4=
X-Received: by 2002:a05:6870:2f0b:b0:475:e2e9:4f55 with SMTP id
 586e51a60fabf-4e3d6608462mr5076824fac.35.1796493022393; Sat, 05 Dec 2026
 09:50:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205172152.3142989-1-hjf3108@gmail.com> <179649173545.3305.17875935913926139200@kernel.org>
In-Reply-To: <179649173545.3305.17875935913926139200@kernel.org>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 01:49:44 +0800
X-Gm-Features: Aa3M54pB2BYr7vmtbB8baJoJkTWsds9DQJDCrWgye1vOdvfW94gBEOoReYcISyA
Message-ID: <CABOQOSWBFS-gZSFbm0v4CD3k8+sSh=-mYjat+_N_ORWakfvKqg@mail.gmail.com>
Subject: Re: [PATCH net-next 00/13] net: ethernet: mtk_eth_soc: add support
 for RT3883 and related SoCs
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_095024_138085_FAEAD912 
X-CRM114-Status: GOOD (  20.59  )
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

On Sun, 6 Dec 2026 at 01:28, <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
Only the first commit is a fix, and is obtained from the github link.
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
Other patches do not seem to affect existing chip support, only the
new RT3883 added here.

