Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B9A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 16:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ePdgnaFZ;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=A2+DAmjW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mNCDA2L7hb45ce5pydiGAsLaz0LTMKMJNAljZfBGIQk=; b=ePdgnaFZspo6LM
	K9sv34O32fOCQIjQplIsj1r2AwNAsuHNC4N8ha2VTbNoQjACV2IuaDjZ0igXYjpHb+p2FixiS22nl
	1lY9B7UeVywlo5GRgDSfRAtu0aVYtOQsICZcylslXmLnWKGhVx3WMJ7pU3qwk5foVcK3cwuGc5BrC
	QzRVHyJAuCj7Yu+1VlgwDA965CKz+bZA4v25DmRf+E7tc7+FNMrBBsAgF1EqX0XgbBz5gIrmJ9TlM
	R7Of7ruOCD/xmxbzJLLEqqfpzI/Sx022IdofkS7uGYbrxAynyq15xYsopBYf3Rb0asYS2WI+70K9G
	d25VVtRJ8jxrBdOMGGMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaxl-000000039iD-0rfk;
	Fri, 18 Dec 2026 16:37:45 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeawd-000000039Wx-0GiS
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 16:36:36 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c50aaad19fbso255729066b.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797611793; x=1798216593; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mNCDA2L7hb45ce5pydiGAsLaz0LTMKMJNAljZfBGIQk=;
        b=A2+DAmjWXhbJ5jY5CRBqPwRwB8AGlYLu+uP/BMn3f/QfP62X4+Zxmi3o/DBCzOtz+2
         Ldi7XBVA08n12h4syThr/G+qoL+GS+5jsmX24yBbVoLdevyNjPY2BBMi+nbsIQeKKis1
         M+qN7ZBQzXmcfop0IX/Y/TkOg29NBm7/VTAwM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611793; x=1798216593;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mNCDA2L7hb45ce5pydiGAsLaz0LTMKMJNAljZfBGIQk=;
        b=XhH9q7Et1ipN+3IsKo7qRVGLvJ0KYHXz7KMrMeOFP9rRuJ1+Vba1KcZd3iFImBq4Za
         TFGtRcl/G/3nW7SQa+cK+Djwhox2iGNuHzEoYO+/4Bj786nVZ2TLjeFevs8t2h2qu+RU
         KEZPnyCAXsRgVQXi2TN3nQAlaHeonz1zuequM7C8XrQaylJolb8t3Qt4Y5oEt5vrD6Dm
         sv7TYkiQoOKtP/cvr3kPj8QhgVWSO4BT5ibHyx0SGF9ceHCyCiAwEdc/KC13gvgikDUK
         sIOOIh5J9as2vQx+7j/UNgwEPjjCBWYhk6GVosPcUcM7yDFTvePj2L1G9eq3iPRrtqRr
         i2ww==
X-Forwarded-Encrypted: i=1; AL+hErE+bphu8PGcGyNjClgiiE0M8NhPAxj4JJ7n2d/Kes9koffQCTo8cWDMvJTIzWm0LIPC9rsspcJ1G44nRe0wv/38@lists.infradead.org
X-Gm-Message-State: AB4q+uFHyrZM/7CagqX+7QZk5nCFndE0LY5Mr5AsqhLxbBbogqY507mI
	MrR66A8hPYGibTjEN/o81VntoeEJQi657t/5Cub8XJJxJS8gEWL6uj+4XNGrzhJPBDMoo3Bl3mB
	GU7ApgDJV
X-Gm-Gg: AZFdTZc8mnMtlklgzwlYiq77p/W9GE9YzP+9LMLf6yMJJ3sGwYZjfbCWKtYddmQxfKW
	ZlD424yTJOgKr9MnhjN6rzGrWDg/E4HfI/0oIQqg5Byxx0dlPk8ipWrPlxAQyc4OSzqIIYIBRsT
	CjnhP2+OBZKSk6bcq7gGgzAyXT1mICXWGZV9IeN3nguEDVrzoEIKvoxUMvgCaAWi7OkGdaguMCM
	LUQ1QV/QkL0rJI1vHlQ81In/83c5loGTHKehN/V2Dnm/DIxe/wPUP+V1CHJswU5geN0Co3LqIIV
	zzc5LJNUZC25RyrcjNvtcRrMHP1KBfl6YOf3gjNiIMzwdbRSSTwVXuZXxetE+5MYvWs7i9ec0j4
	iRyHzHsz5oGuggBrZuQI9dPyL73A9O2Y6hLreaKpNmveNpKZa9ur65fzqa1xi6RB3vYD0dusZ4Q
	5kDwI3bM4P0+X2AvHnZikWj72WkfyfmEmW+Pt+M3cQg0ASbeZNtxGdaCBJAtf1FwA3tHS33iL5H
	8QWboFVUD3H5qO+Wm9BtnHXAbhXRx7c7jTsEQoDIQeqqMEKpX6iazPWQjksieb9Wi5gtyppLUqu
	ZJMLjnkt49IAIQI4lrTulFIJuN1LhwhUuC29ooKfSIaQosvEKfQuU4s22iwkEBPX/eov+j0Q0P1
	SCa7+4oNXqsVJNA==
X-Received: by 2002:a17:906:4fcb:b0:c55:66c3:72 with SMTP id a640c23a62f3a-c56bf841933mr215801366b.11.1797611793028;
        Fri, 18 Dec 2026 08:36:33 -0800 (PST)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com. [209.85.128.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cade60sm276958566b.8.2026.12.18.08.36.31
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 08:36:31 -0800 (PST)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso20204865e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:36:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG2Uev2bK2jEuSadbjcwDA2Jh/5BZJh7fvflKlJl3LEIfbhyK7KPo/YuhOEceiwXPnfU8La/UDEdwuvLqgvY2E/@lists.infradead.org
X-Received: by 2002:a05:600c:e554:b0:4bd:8835:d13e with SMTP id
 5b1f17b1804b1-4bda5f4d3acmr41274435e9.15.1797611790688; Fri, 18 Dec 2026
 08:36:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
In-Reply-To: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Fri, 18 Dec 2026 08:36:18 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WOOWRmgxSyGGJ_BdOm85j2Bxw_+n6Ysg3GqUeiMzv3fA@mail.gmail.com>
X-Gm-Features: Aa3M54rDidljyQ5allNVfW8OEJ2_otKfaEAGtFIq2xc0b9ujq8jrUS8Yc94nQjw
Message-ID: <CAD=FV=WOOWRmgxSyGGJ_BdOm85j2Bxw_+n6Ysg3GqUeiMzv3fA@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: add google-soc mailing list
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Brian Norris <briannorris@chromium.org>, 
	Juan Yescas <jyescas@google.com>, kernel-team@android.com, google-soc@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_083635_441852_DDD1E76B 
X-CRM114-Status: GOOD (  12.09  )
X-Spam-Score: -3.0 (---)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Fri, Dec 18, 2026 at 7:46=E2=80=AFAM Andr=C3=A9 Draszik <andre.draszik@l=
inaro.org> wrote:
>
> A dedicated mailing list for Google Tensor SoC development is now
> available at google-soc@lists.linux.dev, archived at
> https://lore.kernel.org/google-soc.
>
> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
> alongside the existing lists.
>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)

Reviewed-by: Douglas Anderson <dianders@chromium.org>

