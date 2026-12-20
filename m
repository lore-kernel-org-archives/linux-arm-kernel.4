Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B08606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 05:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XfvPjB3C;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qun514Pm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Odd0kLSCJk+tPYwQXc16AFJSEBQ69NzUQ0cf9MiXgKo=; b=XfvPjB3CjsMFDN7759RiK6/DdH
	zOKkQOpCP4cKVBfNj2KDRFusBO60Hw5GsWKOt9s04uhs7ucbL8ZCpp8mhgkSj4NCURA2hgGPZhUwa
	q+M+zTjOTr+yP5WnpQI3YA2DOFOGKIR8ead/Q3J8+Q5niizXN9r1hEJLChZbj5r+m+L2bPqtq8HH6
	1b5zbpTPGcmEpc7LWW2tvGh9+iQr/AcfFca+q4yDjgzgZWn8rsKs0EadGZfgN+AYBj8ooITnZF5lV
	OSVDAbrYDTBzEDxiTVRV3rdJnmbjPhkAwfxZLmTTYUEVeZIuzpfcKNWnJ9u2Z6fpWnLsFqkuUY0L+
	Yb6Z+rMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf9AE-00000005iYL-0V2E;
	Sun, 20 Dec 2026 05:08:54 +0000
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf9AB-00000005iY3-2v8Z
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 05:08:53 +0000
Received: by mail-lf1-x12e.google.com with SMTP id 2adb3069b0e04-5c568849c81so1982770e87.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 21:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743329; x=1798348129; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Odd0kLSCJk+tPYwQXc16AFJSEBQ69NzUQ0cf9MiXgKo=;
        b=Qun514PmBa2J9w92r8Ns85Uf6XvR9NVher0VbBrEp7qco7eDV/pryhoTng7xRU+Ad+
         i1dLq/bBFFBfyGFz3o0jXjRWlwkIp9JzQps2+6BaM4QCRJCluih963hvLR7ZXcdRVMXn
         z5IclYgxASOwjyJDro3nkk6G7xH7I34ueuyOYQYGuwnDLTx7nj9/HwzaT1a8iVMZQFMS
         GiYNVFjby13v8A9a4WwoA0dOo/0J6pdvw64CpzlD8my9OxpQ5zzGRX74TGRpK1hfqK3R
         8IhzJUZqDtpq6mM9YyDd4qV9PagJHulKlpRrtQdXVw6rouz16iIpfBnbkWI3PYQzh+e5
         xRfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743329; x=1798348129;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Odd0kLSCJk+tPYwQXc16AFJSEBQ69NzUQ0cf9MiXgKo=;
        b=NITswVKV8/oiJOLJLcv1NT+o7n4Gp9w7mD0TEaVhrLQllerZjeWZKjbddQJmjDFYs6
         4yXl7Yd7w9FMpE0OzL9rMiiES8G3j5yUwT4IELs+jlLkgMi6ou6uTseDkwzTOFV6icoI
         JmqnukdszHCqJJvlK6fIRgEuISE8JjzDCyhr/YvQBPxGRuPThaJbV04DRHLslAXRz77o
         22HY2Jp8noRRJLm6GHyg7SfVZtRBHdYV2O7pTUUqczjoFqqLmubqF6dVqZVffKDWCLUF
         5/OGxX9Ssa7G68NDeYlJ2rwJfeJt6sVJw4DDHCL0ITj3nmfo2KQf5zWQJmP56wXAqY/J
         f99g==
X-Forwarded-Encrypted: i=1; AL+hErHFsKH0Wn8U9VnxxJdvZMHmoQZrj55rbJuUF312wiWZcx4TxeufCkj/4xwgri2DV3RMX+9RbyYSNh7KtwW/qFKW@lists.infradead.org
X-Gm-Message-State: AB4q+uFZIqfYtmfpvybay2sfaIuxPCkqxcH8FCFUJk5qkAUZEQQjL44G
	61wVZlZeQZEfurkwUZx4zLJAwRcfN8rXnrl7ohYd9Raqe1WvRJ+2Nn1z
X-Gm-Gg: AZFdTZcPADD6Ued/IaByacIkqGWeo9D91tcZ80xEX9O5mtvIqAaGjFQcyMvbCrykcmB
	NIeZoTG0huMTjTgtV9p+mK0fsuw6I9+yO5BPXvZItDva+uTB5kLKetftCgOvBxMplWfR0xA8UKk
	LIZqjWeLQk39rUL7ibCh3PO0rggIEd09nMoCWJ3RcJWU/eNs9VDgHt0X4rm+d7+y066S1RFsHFm
	TV+dnuokeP3gkhLqZp0H8BO33xxuxstlT3+D2PMPykKWsh2v23pRRNg9e/+ZmxFnzM8eRLmgp+x
	v69WVD3JdSqLwsV1axaaeLSclMY9+2gyfeaATpd98R76/USfGAwgBeoS0VZLlKV7ZF7SaNh40v8
	/uCfFreS9zFawU+A3A2orJZ36ASoUIrxJ5M1Ku/aumI8Zz0UTORKquSDZ2zgWzs9gHsJfvPUSB/
	Q8YyBD+WAtl1e/nx/P9PM9iaDahgl4aaFNKkooyLw6KZ3Lh5K5Orc5dHiQAwgQWsH7Zq/j6X7hV
	YGx0DyNQUN+XKuG84/PqHiDXA8EvbawuMWwhTc3pmZMqNEiE9dLGBnN4zSjOcbJgfAb0nPXaECH
	rc16s7TbzJVvwlNjMlW7jpLqHGhI2zLTgIl1GEu07bE2ruI6q/+NNuuUQprhF0ZDVbcx8rKDn1r
	u
X-Received: by 2002:a05:6512:10c1:b0:5c5:7880:49f0 with SMTP id 2adb3069b0e04-5c580a53e9fmr527400e87.45.1797743329314;
        Sat, 19 Dec 2026 21:08:49 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e5b69sm699575e87.34.2026.12.19.21.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:08:49 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v16 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
In-Reply-To: <179744727884.3136.18156986134418819983@kernel.org>
References: <20261213-b4-cs7542-ethernet-v16-1-0cf059deb94b@gmail.com>
 <179744727884.3136.18156986134418819983@kernel.org>
Date: Sun, 20 Dec 2026 08:04:54 +0300
Message-ID: <179774309438.12.18076991162549466005@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_210851_750414_AE6A494A 
X-CRM114-Status: UNSURE (   8.07  )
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

> Shouldn't the binding describe the hardware, rather than the subset one
> driver uses today?

Yes. There is no existing upstream DT to preserve here. I've removed
the three-interrupt fallback locally and checked that the schema
rejects the shortened lists. All 14 interrupt lines must be described
even though the driver only requests three.

The reset header comes from the CS7542 global-controls series. I'll
make the dependency explicit and check the example on the intended
base before resubmitting.

The three WoL interrupts alone don't establish that the board can
wake the system. I haven't verified a wake path on Almond+, so I've
left out wakeup-source. The board uses non-coherent DMA without an
IOMMU. I haven't identified additional clock or power-domain inputs
to describe.

Thanks,
Fil

