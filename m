Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F65606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 18:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UhqHxC+O;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vrEZsrR4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:Subject:References:Cc:To:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kReCUXe0Imny7MOttAlQ8xzUnCGy9ldymfzQU0Hoyaw=; b=UhqHxC+O7sFPMc
	e3V9HhTUYKzyGDnBpPml0QX2AqRKhRzoQ9UDx4ci/3tU68oDwrwJyofIk6fip0VYaobmNXF8QxFvB
	FzdwVHmefxSUySmO60Qjmmun1A5pfPfwpc5Cv0f8YOojKrATxMXJCj8KumuTlFRBIAmnp9Cq4QbgK
	nK1Vc1cUKUh3bPRL9tDAt93JwCr4dkHX+ZTzlUt14nqdx/Ri8etmJewnFgSes7iJPVhLgE24BhWrz
	A6BKdSjwGVD5i9sy/P4ltgSHFfJDRzDo3tvtwGPXgRL2afFhkD+79T+maj+lPvblH08L7Q9avZqag
	5giBbGSKCd1FhC8IVbVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgng4-0000000Fc9t-1dsS;
	Thu, 24 Dec 2026 18:36:36 +0000
Received: from mail-oo2-x0b.google.com ([2607:f8b0:4864:31::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgng2-0000000Fc98-1oY2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 18:36:35 +0000
Received: by mail-oo2-x0b.google.com with SMTP id 46e09a7af769-8667f7cff71so1201343a34.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137393; x=1798742193; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kReCUXe0Imny7MOttAlQ8xzUnCGy9ldymfzQU0Hoyaw=;
        b=vrEZsrR41PjtjH2iM0Ab1tJ0WhQmYJdnP1mxZk4t0wR1c2IG9nlctn6SeZ+3Sf3zHh
         ZCNk9/RD6s7gAOTnWn2Dtmib9SKHCrcBARtKGqg+X2gPc0JBWCbAZ2Ovtj3bQNn2iw9Z
         7EE9WOsizOVa9HPwC83hFkS9C7sDPyAbPRMI0jkrvMAax0H6gx9ZUQRYJB4zipixUn4M
         RtQLdm2uwkn6YLfWsfzNkJ9k2qzqgkx3FkljdGnTPZdBYoZecrUtenG5zxHEC2xg9yfb
         lL6Av9EmjwEfFC8DaLQOtlYkcR7mqYVxN4xc9jmG+TI/T4FSYmtIyw9ezwtrZHunfXX5
         XYrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137393; x=1798742193;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kReCUXe0Imny7MOttAlQ8xzUnCGy9ldymfzQU0Hoyaw=;
        b=0lLhedy10OrsZde6mUamFT0PQF4x1RVnnKJF7NA17Ftbi0rr0j7kXFolub0fdYwfuR
         i8KhNDXHzPwYX54W/CLXMVn7rgx0BV1KYMjb70pH3omZeZgT9SiY9EknIk1OpaL0Tmu5
         P76nMutnCHo/Or+1Rdso2n1em/ZmCCQYBtnu5cs2YQCt/RQgU0nAE6ACwRoQxcIzxMy4
         ViwsEBc/aD/Jwy4KZpEiGRuaH7okBrM/MS57wpH9h13DW2X3hHw9VrcTiBZF/VvNLPXQ
         KTtgmkwtB+J7Mc63tu4twTDGuQoxQbYpW+7b/gEi50Ii3ePPjXarDUUZjL0Q3r1+M9v/
         IyTw==
X-Forwarded-Encrypted: i=1; AL+hErF+bkRNIFFQgyCFgRK3cH34Sink034w1MyWWk7+TlPEPvo1Dtoxu3XV0tfRbz7IyGlLVyGZHWOWmkM15Sbd7aRX@lists.infradead.org
X-Gm-Message-State: AB4q+uGjDCx9Knj+DZID7MY6qj77dVZKSvrn7jvMhbC4x2FdSc64lOyi
	sSSYNGGXZDnDRmtpZXIlAV9SWzL/y/ARDWne28Vx+bpFRg3i4ddp0Etw
X-Gm-Gg: AZFdTZeEI9fqMYFiYYLLgVGJKkLxP9KO5rB1q2G8+ilHgtd9v7oDjp4xEccSeKdI11Q
	z7whapJQsons8x+Kvg2Lg6CJN/M6/YYb4p+fat8Q+B3nuQokevts0PGYlcyRV2pquNE1i+HaWBm
	r9QvpRJFm9h3o3hdSZp1XfB1dRtsPzcm54lSY5sGcV1b1DemA/l489He8olwBY0jUZgHuhTRQMA
	HU4GdlzT7SQhG0kKcYsyjTp5B9E+YX2OyswHv/LY1P0HA01Iy5zTB6vYyrlOMervCpjH5M7PrgK
	+kjTurftPOxUi+OvYjZEwqVa3tlWeotBfWSLnm45UXtkZHBjo8ae/9JgycudPp7MMp9ICtrnqcP
	stRFi72iQT/t+by/Z90v8GjFM5yPv3s/Hwda8uyWbgDGIqEIzmgyVHrvBvvEzkeH0EowBer1j8c
	3Tzs3uB/H8S2h9Kq4Pepd9XCrgFwPGi6U38jVKcNNiT1rKp+Fn5Ae0xwWI+6mdGhSBaCZNta16/
	HdQuxjL+bfc8IpfYOV9hp90uCkRVtVzdKZhAZsuz7o0CloRGLGQAnfZeW8cIf+Vc5D4RoGN6mrx
	7ylX+nU3PrBdEJlwpTZJE525HLPOjpdv5FbdbizxUhVkKornXvnq6aYd
X-Received: by 2002:a05:6820:c84:b0:72a:b3da:58f0 with SMTP id 006d021491bc7-73ac59045b2mr7350133eaf.32.1798137393074;
        Thu, 24 Dec 2026 10:36:33 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-73533a37552sm9624630eaf.0.2026.12.24.10.36.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:36:32 -0800 (PST)
Message-ID: <871db1ec-8e4f-4ae3-af62-8b4affdcb32b@gmail.com>
Date: Thu, 24 Dec 2026 12:36:30 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: lorenzo@kernel.org
Cc: angelogioacchino.delregno@collabora.com, deren.wu@mediatek.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-wireless@vger.kernel.org,
 matthias.bgg@gmail.com, nbd@nbd.name, ryanbrue.dev@gmail.com,
 ryder.lee@mediatek.com, sean.wang@mediatek.com, shayne.chen@mediatek.com,
 wang.zhao@mediatek.com
References: <ayZz9bgASf9vcxqi@lore-desk>
Subject: Re: [PATCH 3/4] wifi: mt76: mt7615: keep the rate and stats works off
 a suspended chip
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <ayZz9bgASf9vcxqi@lore-desk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_103634_475721_C9817568 
X-CRM114-Status: UNSURE (   8.47  )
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

Hi Lorenzo,

> this can occur just if (!mt7615_dev_running()), right? Please add it in that
> block

Ack. Will do in v2.

> I guess it is enough to check it inside mt7615_mutex_acquire() critical section
> since MT76_STATE_SUSPEND is set holding the mutex.

For the MCU commands, yes. I believe the outer check was there because 
mt7615_mutex_acquire() also wakes the chip up if the firmware owns it, 
and that would undo the suspend. In v2 I'll drop the outer checks and 
set pm.suspended in mt7663s_suspend() instead, as mt7921s does, so that 
mt76_connac_pm_wake() leaves the chip alone.

Thanks,
Ryan Brue

