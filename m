Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1B9606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YNIzNX5N;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kEiGhBjd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=; b=YNIzNX5Nc5FdX3kR356wVHHG6+
	y+EvH0qv3Uluq/xmusi4rUdOYv/K6HbsLRJ9GIbg6vhviLIjYwAUNWS1YQVlMQ1pjlHOPZQTi6JQU
	89WKDqtnZmb37Rf8Ikq73h903LuFGQOEW5QgVcmAmYy2GbnpvxjEgJHsdADHaoioPGToYSVS6pcYk
	CCuZ7XvzhU5OPwN8nWb5KbI4VvxbxgQhIQNTf7cft1sZo2SCwEHNN1U+XGsT2y5AXdYf41UnkD2I4
	iTBEg7MoaPj4oKwG3PxZODpE2bjnOmIEhL53br9tS6kbQKlSaPs6cEVmkwvlnW7mlsyaw2IQ1uneB
	eNpBPVqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW0h-00000002892-1f5R;
	Fri, 18 Dec 2026 11:20:27 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVmd-00000002768-1ETU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:06:17 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso9771135ad.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 03:05:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797591951; cv=none;
        d=google.com; s=arc-20260327;
        b=TqVoqsdZZ6JNCPqMZqmpPHGajocEcUkhbHjf9b7/4cDXA2lTQifib948Zs3/Hj9JdW
         o8lUUWqQhd1rZGkU0Bb/AbBMYqithyvEYOuUKU1AL5ME1nN8M4bSbnvBi2Er8JwGcNnr
         2dF6BSLO4P8+nAl7k9mQT//W4uJRJOOv/RQRRDMKK/lruGw15NIQKuuZAK/kFsgGCZKA
         Zp/futwQFBg+Qg/kuqa4YfDomZyHPPn8yGcamIHfiiOA7VT9wmWvs4btlnZw2e6LZVU3
         JBKxJh+9NsUVoYre3hghUP7TnlANYTdft+Ep6M550xlquhsMPea+DOVcgx0nIC7KwhYm
         y4YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        fh=OLbhgpUNIwjlgPQ3uPNe7acY5ZG6wDhg2qyeXQDbGnQ=;
        b=MsHau2ecnTUr+YAVYvzz1nADttJQUWB9/fXSqjckX+5htJCJnw9bCnGi4vuFZGhzoC
         jF0jUuxXTcwa6uLHjYqhM3Ibq4x3qCizHg2hm3TEGBT2mlTCImRe91J2mefM70VB7Bbi
         +NU1f/1e3ApXpeFdLJpPDM9ar+j8W+2amcNmbNc2RSL6vi/CzkU+tKlrW/zu1UB+yKbs
         td+GtSfPS1Tw0DNq+2Rp4yXwFw/riA+uw0dF/eqCj0E2cVTw3pUVUAp4YFVz5xe8EPgQ
         lupVv8pswPtQVd2MCOXpEgcspADTjnNRxXL11hvSjeIo1wGvfr6ChHlgdWyuSsAxStUQ
         jyaw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591951; x=1798196751; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        b=kEiGhBjdjB2jhyUzQpM8HzZiQjqlsUfOrol0ev3sQaDRs4kWAOlefUKejn8EBN0XE4
         I5JeGCuXezfk4Y4ZQogu1U7DzfimlDRQL2fXQLgoHA6cuQEn8aDZUiLlvc5+ar1RzeR6
         Z00bumqwIyRucp6yvQJiJ0fB7sRNvgi/S6hY1Hn1+MVHJpmuoX4EelHZDr83lEOeT10O
         3xUd4woGT9ef0/uUYAY2Aa1DP2oWnUwaPMPsBnCusQXlDpikT1f5BrNkLOAw7hm2nW9A
         Vt7DdtU+PcrxtHhmZQKcDJNo6d6dceC1YnZ4eeIkovcjpl3ZEjN6J0rbWFrLkeq0j4gc
         qEgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591951; x=1798196751;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        b=Ei7q9hQN+rSrBE6rs/Kk+MMZ3zlhulZ7fnhsbSjwPYt+hwZh7AjjPrtCk+R7LXICY9
         l/blfBGgF7uglltUfLUbp1jDZlrFWqaahNMcxd2qdAiknAHhk9iO/fRO64msent4sOGN
         iIBOJaWM/LdD0fcNDMwUh8VbMnS/dXWc0p1kc4Fwef1kz74eLF7yHRo/FVHlVlG7NQaW
         WH+bZVxdrfet7uiH2aV7HSPDoBxNheorwVnB/OPrm7agTXzcFy86gn8drHrsJa2+DioW
         7vcPAC1IcLJcb0q+VwLFclPCRb0VuJ52a2l9giDwmHXH9fwtSyVkTsu9DY/B7oIWiJeC
         Tqew==
X-Forwarded-Encrypted: i=1; AL+hErE9pwK9XSKSKhaF78Uykd/ZszWhiMKa9hi59fkwUrjoaSLf5ibbWRlnk7JbDSF8+2ebZJNF7tJBlJwzXWeG0PeL@lists.infradead.org
X-Gm-Message-State: AB4q+uG6l5ld93PfQXoT8dK04jDk0Lvg7XnKGo7PDx4trKWURQ+z9XUd
	CxQxk1qeekDYR1iAQTbByzN2RD6OM8U5bYQKUcYGgW+0RiiFUip5sPBNpwHohI4nWuF5UsE/ZYl
	bgaLNbwNeKtK5G6bg26DqXebsSIMIVEM=
X-Gm-Gg: AZFdTZeWpZDotGAo2oM6UkUYU+1dj+2eT8HxEVuTe79sDJ8A8YhnJgy/R/D+v3Rg6Ed
	18sIto3rL/LCZIzhVxPR0EYNIa70OYLMV8AtKGlFLBLJfVnV0MjG+w95sfcUKkbYCe3bHhWwmap
	5JWYgnl3rKccc+EmJyoJCgKeENhM2EXCTLJIV0nPkq1wniXP+/3voe0+IDYXj9yL3nfTe96vpch
	r27j/gJYh28p5GAZ8E0xfvaBxNx8kbwR88eFkMnfNWJYQK9dXQ2lbPt3kjvKjV2RoxCkhrO6FhL
	Qt/lc4GJk+c93xLZjVbwCwPbs6zluHkAmvmTAOeZLcTbosfFgleLZeuuKkT/wrAOUFggWEtjd1f
	j+Bftp/m+xxDFZ9tmNftAX3TyNvvRqd2vIQfEFrLYr7BOJNYBzqLmJLgfq8Nhj+CYkP2SmVLjzw
	cyt/mbMzMRmF8WnWhHvxBOOLIRLU3wCHktJQwwxDpVjNHJ73/OV3YaN/oV8e7RHYMxUKYnag==
X-Received: by 2002:a17:903:32c8:b0:2df:35f1:8771 with SMTP id
 d9443c01a7336-2f548ca3877mr48277615ad.54.1797591951296; Fri, 18 Dec 2026
 03:05:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com> <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com>
In-Reply-To: <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 18 Dec 2026 18:05:39 +0700
X-Gm-Features: Aa3M54o7XNjPBuHEhdoKJgNFPA3g5lLHpMvht0EfvdoMRlBdxLqDq0PM_Xwlwdw
Message-ID: <CAABR9nEAuzR=4fW8y_Z9PGHgq_JuEyFecj6B4YVT0dDLg9vCQg@mail.gmail.com>
Subject: Re: [PATCH v3 01/16] ASoC: mediatek: mt8192: Skip audio pin states a
 board doesn't define
To: venkat.yadlapati@yahoo.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_030606_456501_E9D8EDA4 
X-CRM114-Status: GOOD (  15.05  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> @@ -111,10 +111,14 @@ static int mt8192_afe_gpio_select(struct device *dev,
>                 return -EINVAL;
>         }
>
> +       /*
> +        * Boards that set the audio pins up once, with a default pinctrl
> +        * state, have no per-function states: nothing to switch then.
> +        */
>         if (!aud_gpios[type].gpio_prepare) {
> -               dev_warn(dev, "%s(), error, gpio type %d not prepared\n",
> -                        __func__, type);
> -               return -EIO;
> +               dev_dbg(dev, "%s(), gpio type %d not defined, skipped\n",
> +                       __func__, type);
> +               return 0;
>         }
>

Thanks for the fix, skipping undefined states makes sense to me.

One small question: gpio_prepare is also false when a pin state is
misspelled in the DT, since the lookup failure is only logged with
dev_dbg(). I wonder if returning 0 here could hide such a mistake?

Best regards,
Phuc

