Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1724606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 06:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZTV9apNb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SeZVqKSC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n/IeKCQjNBsEqwHvUkqyIy9x0JesDSHxJ3SpmJmqIyw=; b=ZTV9apNbXVB4q1
	CInXwcXoCwcGF8mhVbgv4kUBJk/4sqrNLSNoUADJ46ffeBc8RLM/TnUglLNm4XlAkYh7LGqL9Teiy
	NFAwUC3wnC92gUnX4+fB6HqxqludYuCqf332yWZNOmNc4n1wiionQiAMkrpilTiqSM5oJHwXcVvp1
	WNoBktJzyOGmzmmsGTQfPdNIZjwwS7P/gh9x3o0y+ktPEIy+zuBnfsx2JHcebCVf63gj+0LXdZuJh
	js1OOJ+vCKOuPXYLYQzup38qljavc1t63W5eyb41uKPxo1lbu0d0f4Zd2w85Vl1D2OGJsiOk3DOwU
	qiURybupxonAvS0HRYcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5Sy-0000000Ftn0-1YuW;
	Thu, 17 Dec 2026 06:59:52 +0000
Received: from mail-qv1-xf2c.google.com ([2607:f8b0:4864:20::f2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5Sv-0000000Ftm0-1TsI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 06:59:50 +0000
Received: by mail-qv1-xf2c.google.com with SMTP id 6a1803df08f44-9213922de73so4584966d6.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 22:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797490788; x=1798095588; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/IeKCQjNBsEqwHvUkqyIy9x0JesDSHxJ3SpmJmqIyw=;
        b=SeZVqKSCD5gBy8hO/6S98cJgWnPNBa2n6p9hx3KcexHiLm80l+FxWBHwLRnVbeBiDh
         MAvtgVBGDLsspnBFBV1apg6N4B/dR647QXlNsfXLGefZbewH0HIuaNL7Oxe6lFAotdKY
         No+DfGnFJbhPP3aAK9Dwc+wyDboFjqDoedwz0z9xziEmvp07vOcrZtl60xQpgEV0qvUn
         TZSBHvaOQaZhAOwb9GSJd4Uo1EF5T47Bd9xCy6Ar2720vlRQDw+vFj8noo6iY71SDQ3L
         PDWZndZ7yMkd+5W4QVfjoonW7yoIpAnBZFHv7eYzY8feuPEU2XtPSqQzTLUI77cMKh7S
         TvCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490788; x=1798095588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/IeKCQjNBsEqwHvUkqyIy9x0JesDSHxJ3SpmJmqIyw=;
        b=FgiG+x5RVcuTC9V1k2yU2YTjYRL6FF3ojGrHLJ31c4Q/rsHqhYAgZYfUk426Cm45Ye
         HR1gXeybedwU7angcu3R4nCR0WWYXHnGNFpzQ4WjbEA5FsxbgafAFnruH+vWSwQwHBsz
         yNgTjMmLFy+Yp1bcF4bM3n1F9EofUOl3BEUBJfa59sOa3IUCpzefpmt+IMPYtqqXcVj8
         YWfIsC3HM8k2lDDRqBAGVbaVmOabzKhgK2FLoktXct2zcx5StpJo+gvhs8OS0DP3hucP
         P1rK/POXvH8Yq3WLssYSyANKnwfNt53pA//ViSzN/S5EaqohcutaReV0LpoQynUHrmrV
         LHHg==
X-Forwarded-Encrypted: i=1; AL+hErGmdLqLk6iDUSQrliNjrcYuvKRZ/qJmfVyLZug3VubLnW5tAL8lFDHJc8lHmgoJxCIsC8PhSJmYaVhjgHSonk82@lists.infradead.org
X-Gm-Message-State: AB4q+uGQGfjC2+M3C+uQ6yIWFKzyfOp+7itRfuX5tIWS99Q4SRCnl0++
	nrkqtmajONkMSh4ONk0/UbN+djqB7V1Hn+LRAq1fSf7CUZFbinZIgk7M
X-Gm-Gg: AZFdTZeEm+jEDqz1O8L3kHMM4fQpe/8I5EJ4Wt+/xuDE6nKcJenC22I0bBbEOkX6/8k
	f1CnjoTFbe8EQjNbbLahI6c4GGxvYd1V6apCIsi/y4RawiiZQtABzO8mGCSLu1ssRtthi76XGSI
	2SRof1hXRBN/L7zet1MjH559VyyFPnWA2rjX77WmSW3Ye5mLl92+/AIjDDtc2KY7/8/NxC5J53s
	q8lt912+DHva1iU64A0KCttk9RQdkppUIaRhJffkG9OgacCVnLLIT3jBUEoP88Z8c6x0Ljs3UkM
	dw9JeQYgA7GK1A9SfEAfdT3cr6NqhgTwUCn9FXihbpQx9TrvMzyXsUO2fYXrH+JmWgsmGyTZjUT
	lNhbPXoHeq+I6Nxr3gEJorHTBWqrgzS5uxxHtETiByAjqJBv2vjNjeUecLNbdLGQxA/OqmnFscm
	mtz+9/1TusY7HhadhzV1EAq8J5QzYn4aNeK58myWLaDGTJ0bCpvr1KHeoZDHhTeV86szoL6KVuW
	+EbYU1VKVAaQjUMNDhUyOzufuqVzusoPKwyxbfUJM7ocIxQWb55oGwFY3dMtDf3K1jQ20z4eqvC
	U8gN1EY0mYdP5KgoZ+xkHbVWU7E6u6rGaBs9z35601w2/XI1zPWWzpi4g5tbzTDu3y55wFaKlf9
	AUvzWuu64sx0Ya/cX0ON3sxP7ZzHv83eC/qFwiNOv5L7SF5eI5dW2ho7A51A+BdkJmMCtDTSl0Q
	==
X-Received: by 2002:a05:620a:40c5:b0:94d:7587:2d63 with SMTP id af79cd13be357-94f120f337dmr144168685a.37.1797490787720;
        Wed, 16 Dec 2026 22:59:47 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm308135185a.39.2026.12.16.22.59.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:59:47 -0800 (PST)
Message-ID: <c1f5b0af-5bb6-4727-a868-8d01fbd03201@gmail.com>
Date: Thu, 17 Dec 2026 01:59:46 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] dt-bindings: pinctrl: add MediaTek MT6835 pin
 controller
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261217-mt6835-pinctrl-v1-0-d20dbbb65f03@gmail.com>
 <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_225949_397056_8A6EAC79 
X-CRM114-Status: UNSURE (   7.91  )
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 12:20 AM, Haipeng Lin via B4 Relay wrote:
> From: Haipeng Lin <jimmie.lin@gmail.com>

[...]
> +  '#gpio-cells':
> +    description:
> +      Number of cells in GPIO specifier. Since the generic GPIO binding is used,
> +      the amount of cells must be specified as 2. See the below mentioned gpio
> +      binding representation for description of particular cells.
> +    const: 2

[...]

Sashiko alerted me to this stale reference. My apologies I missed it
during cleanup, will remove this description: entirely in v2 as it
is redundant.

Haipeng

