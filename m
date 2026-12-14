Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBE6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o8ox4cij;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=lFZYSvv9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5IbcbIEtBI8jJsYAbe6JCqzQcMGDidU7lL5uG1exjDo=; b=o8ox4cijSTlSLN
	/hxI/dtBAo309EgWWESNNrTs28oPYJ9mMwwnc3lUPGI/L9iJbcjBqketUutRkB3S7isxZkvxUK8aS
	R7EKAfg5al/hIFAnI5P8AJcMCg6MI5ztu7K87zcEfRnsuAsbK/Tt7JXXrYJlFgvEymN0BtqZhB7Xl
	T/TBhBhf0Zb/SPNJdCm+1COCyZK3i1aTC7RxtTpJzsMLExPwuWTUrE92i2Uhq2HyGS4DdA4RiJMDS
	7UgPJBfh+VzACkihnK91Um8uLvPBXy7VZGBJPlWXFR8vsldl65+4407ZrSgEac6BzhcIloS5CUgbH
	9tmC26jLJE9OqjmC4RjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdClG-00000008rFG-3Yej;
	Mon, 14 Dec 2026 20:35:06 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdClE-00000008rEu-27Lz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:35:05 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so592205e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 12:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797280502; x=1797885302; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5IbcbIEtBI8jJsYAbe6JCqzQcMGDidU7lL5uG1exjDo=;
        b=lFZYSvv9ffKOflzB/XzGjsjH9l4/11TcKucQoNP+EsxdoHshf+phvBfX1ixUFVf3n6
         Udc1yETzczkYgWJRkOvaSaEfJDk9gJqiMJ+Rp99xtaq+SSxVkd4rRrI5aI5na/jZFNmF
         zWZOShJmYzDoK+st2N6Om9pH86BdYM6v8aT1Tatli0eaPdF+tm+Vt8sxoMYUhUndWsP5
         6Qnlx0QK15nNKn92gYjqT7olvCgD0zgDD61fQWtpSSY23mlpNumDG2OabTSOHLQhRHfk
         WjMtehDMcO/T5EB/37pF9+VFNlvicsqtzMevaO99rmJK1L/2v3HKwBnqInOt8mbQB6YQ
         DexQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280502; x=1797885302;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5IbcbIEtBI8jJsYAbe6JCqzQcMGDidU7lL5uG1exjDo=;
        b=GbQJarTpocHGXdsD5HvgDLXSmu3nPRBTO/VId1Lvtyq2vL9pKM7svuiNc6bknubzPi
         y6WZI649yWRuKaxzZRx7jLvbSjcIvHFtegN+fntS/Df9YIk7N8hXYC4+F+Ud89RmaMMT
         A33NcONCRWzCmFO2w1Sw9dkc6q2bi+RF18MW1ZdCdjGL6HD2tvqkc5jvmOUYPyqnIZzV
         VJDOykaZgCKoNcb3VWNenr+TEeMPNM9k1TaIFCMbfpIL2yv2ZIbycqv3C6pSYYipHN+H
         Fg2D3nqKKiob2lGT+P5/B8BzutGPlr6zVVKTMkXy9ReDdZTgBpJ0LGaeEhsrBW6ZPvCm
         Wtgw==
X-Forwarded-Encrypted: i=1; AL+hErG0/DGU+41nj8LkUu09D6wvsmqihclsWKamKSK67v2tLMvu5P3sN7imi6g5rND+IHLprVopBcvBTMlO6Vyo5B6P@lists.infradead.org
X-Gm-Message-State: APuU4Z+oaCSZ0ms9StX9G9jDXuwcaVHYtH3rE1HKW6nUFD8WQWGJsjD8
	9YG9wbw5lmun+A7m1un9ct85yJnyz/48aZaa0B4a2Z/EMnrb4xAgYcnqeOBOSfYcFUg=
X-Gm-Gg: AZFdTZcJx1CZGbtyoZlzDih7WJtUJd4UrKmtFg/lfXekZGdlhMz4XL7Fdo+hJmcUfb+
	8RHkpmD4Sl8ReP3NAeMfUDwRGOXIrnVI8lT4tFOSdqVFqlzGkZohFszqGd4VtWMY5bgKCeV0uds
	pNW1dnsisZhz6jyZdEhF2qmJpdYeFWCmp97s53vchEeIAK9pPoIcMJimttBZhAnU8N0HG5n3G+c
	Aml0f6X8YTHCt1HtRZvtYqbx9dAmZ7ONAdgALcwMRNf7BogPDD9z7tr0UT2JYz9pXm5NIx9URMR
	KGiEbjljn5aWAwD7vUKEP0lnzsP1QA372+OaTchKKHmt0K1CSo0LLQSlVToKNdgqFyvzQXY2O7V
	vU2OQ8MnL2IEjo0oGLLdp6k7rxtEqgtSgiB0JUrc7Esh6g+heeK+YwOFAUoHAFjATwuVe2Edh/v
	cdD+OMlwv9ErEPyRHAqOJTiLTgAPPRTNmvdVur4UHxydXA+Mwx2Ep4pw+aiJeYLc8NifsNRz8BH
	26pvxix7SMi26i0/G2eA2iBi6E5vNYbLpeP2pkI3+ekm5N9lSAXmtSK3kS0WGPx+MG7RiJnLTgO
	Mr00pOTVYIgvVBnFzOM1/Kr8IaRL9p2+I/dZUA==
X-Received: by 2002:a05:600c:b8d:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bc36816e4amr146553375e9.1.1797280501373;
        Mon, 14 Dec 2026 12:35:01 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm23871185e9.11.2026.12.14.12.35.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:35:00 -0800 (PST)
Message-ID: <9e21cafb-6a27-417a-a110-fa6a857d0bfb@tuxon.dev>
Date: Mon, 14 Dec 2026 22:34:59 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 15/16] ARM: dts: microchip: sam9x60_curiosity: Enable
 OTP Controller
To: Alexander Dahl <ada@thorsis.com>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Ryan Wanner <ryan.wanner@microchip.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>,
 "moderated list:ARM/Microchip (AT91) SoC support"
 <linux-arm-kernel@lists.infradead.org>,
 open list <linux-kernel@vger.kernel.org>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-16-ada@thorsis.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261207091603.37152-16-ada@thorsis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_123504_559227_42C7F34E 
X-CRM114-Status: UNSURE (   5.99  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 11:15, Alexander Dahl wrote:
> Allows to access the OTP memory and Product UID now.
> 
> Signed-off-by: Alexander Dahl<ada@thorsis.com>

Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>

