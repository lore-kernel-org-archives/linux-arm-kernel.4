Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F3E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BN3z35+G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCBlMj7m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZTVIh7vcCxkMsJabPOhmjvdQ0ytyRyWCIwcJD2KoLpU=; b=BN3z35+GJ8ZIut
	UfgPzJ4pZ6h7h2g4EdKZZcvBtBhiDkIuGGfe32Nil+61kZYW0As6P7ypBvh1qqcX5V+fuWXfWeEU9
	I4yWEwCAuwamlPf1yXkxvi0fQomZXAMnProCKUyNiNsnhz4FOGMvlApyuAPn3zy+5J947KtarUohS
	uAmbgscdYkbXIPA2upKA23pDviC7Bc20AJVOCOuWeUt207Em1hRI4O0wqpbfr6vB4MVAGv/pR1WkY
	Dfx0+kAI8bD9cqtErcEMjSn7pEV3DfYnErrGl60A8eeQZk0TuLqLn+/lJMks/FCSxE+bpMO0xuEIy
	XlyZc4Piwz4MrsBYx2lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwbN-000000008k1-3bLw;
	Fri, 11 Dec 2026 09:07:41 +0000
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwbL-000000008jK-3qsy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:07:41 +0000
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so581106a12.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 01:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980059; x=1797584859; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZTVIh7vcCxkMsJabPOhmjvdQ0ytyRyWCIwcJD2KoLpU=;
        b=wCBlMj7mrv2yqBa0ve0Ufszc3rNKJ3pb90kyRSeYI0gztwhRQkj3wQhEHJHaLz25/w
         tjhuXoqsrQbw19R5UupnPXcOH99lLc0w+KCLwEGf1Qkw9YbeOZ3AW1UpHTRLRDWUf1oP
         gIYerr6v1ox2kaGYe2onb0m+Lb1DyAwY+0+YEnoYtiHT5ydG3wJ4cG1zIDUjoNPDCTsy
         gkz5mspBqN+OhpHRPsdnewf+MiUaYf6+8IAfHZRfE25FfeKnzXW6j+mMY04gQzUZ0+Wn
         7BO7lefi9I+ZroJWeru3qvafEIoN2xdxgYhsPFj9juN9tEugUnojqtAXvsTFvXPvl0Mt
         q58A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980059; x=1797584859;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZTVIh7vcCxkMsJabPOhmjvdQ0ytyRyWCIwcJD2KoLpU=;
        b=gahQH83QZ2iKpqpjL2tYxJV2m9hiZD1JKbIBMQ+HYaAwJ3yyA4QzvhQps5QOWKpQCS
         5+e3EZ1uKf/Ss1thkgchqBiZQL0c+QMXCG3oSeO/O1FMxTLoqu4mOVXMoFQ7WFjNALLU
         15Y9yDSl7jyH9Wm5a1h/abGgiIHU35BbULKdR4hmVxMQGoDiO6NC5wAWPfuyByx4Ceg+
         sOq72Xmsr4NNsQxjSsVuT0dRA8eYp+XZtYMPGAnQrpGVjcuYXB/axbS3LlcWzCcfF4PP
         cjHMnpkyIoH3zvpSvcUzRVuqG6JnTkol+yuZ+ODhR9BYNw6oIy7q8YuORUPsbjb6L1Lv
         8eQw==
X-Forwarded-Encrypted: i=1; AL+hErGi1aY5CbLv6jqNn7JElIXvDKPO08vtC7Yl1yUayhN9Lcpi3cZZpGy72H4ReS9UTsh4ziZarG6wLS+5XKUpP4YJ@lists.infradead.org
X-Gm-Message-State: AB4q+uGuX+GN3ONJo0EAfnIR5ZIReT/VBpwwdAljsXBeBC9bStlG2lUM
	FzOwd1+WhwMeVW0+014rawrcVVQ6NaLT0csqfU445Ke9BF/2d7qxXvq8
X-Gm-Gg: AZFdTZeJJ1ojJBkz4tOQub/+bX7j6crq+VuejkQ0jrnvrt5jvSvQrzKe04GtPuRXmhP
	S3bq7F0wHAvVwGQnOMc0tbuIn/nlTqp6j63njES+jarH9Dke5Nys2ICogqqCucAyQmgAypvGNRc
	W6CTBTm8xV38quQkAcCgxaH/E1I/VttZfn3pHZcUl6aoA4ExyFBjXQvi0o6L0NNYxlw9OWgAepD
	TrRVfnGUGFJE0Mzmxxv/3vVXvJ3SpqXMajkD/3Wwn054o9bEly3ygft2jhj2pxMQwfr7jmBLpoZ
	eUHHJLcJmlB3ziQ2w8aR5jULel+PLG/8gbQit7nguq7Bb/EiBK9AmD7g/u1WLZ8HV6HHd1RLPxv
	2qkXylpCWvENDzJtgIS8BhtgJZQaomGAzTURfsj15vK+Y0Ud2DdIz6dVzNQzuxQXqmND0AE9nV/
	NXss0QkfdatShXjbTTZfbEX7URtvZ3wdRJ9xAuvS3mc+xPX/20aTJSw/lc0by19zlwpMs/enRG7
	RHQmGuEWYHst4CflGjBc/2WuZESeL+E9FKsD81VqazX8WjcK/lzoyGfi7IQx+BD0PanFYwxvfAR
	oYFuvYlVG5b+aE31xrE5yzpPRdhri0K4urSeMGqvuvFLAqHPF4SI4Awi+y7EAF9hGZLYHoumB3a
	C1dIe
X-Received: by 2002:a17:90b:2d07:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3b8ba838391mr1741486a91.58.1796980058819;
        Fri, 11 Dec 2026 01:07:38 -0800 (PST)
Received: from [172.19.1.51] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc40ce49sm1595012a91.3.2026.12.11.01.07.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:07:38 -0800 (PST)
Message-ID: <998b5d01-bede-4f4c-8278-53515a75e2cc@gmail.com>
Date: Fri, 11 Dec 2026 17:07:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
To: Markus Elfring <Markus.Elfring@web.de>, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-hardening@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, "Gustavo A. R. Silva"
 <gustavoars@kernel.org>, Jacky Huang <ychuang3@nuvoton.com>,
 Kees Cook <kees@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Shan-Chun Hung <schung@nuvoton.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261210000342.1841100-3-shanchun1218@gmail.com>
 <ec583a98-9e60-43e7-bd30-fbc52d3527fc@web.de>
Content-Language: en-US
From: Shan-Chun Hung <shanchun1218@gmail.com>
In-Reply-To: <ec583a98-9e60-43e7-bd30-fbc52d3527fc@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_010739_965613_22E62865 
X-CRM114-Status: GOOD (  10.79  )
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Markus,

Thanks for the review.

On 12/10/2026 5:02 PM, Markus Elfring wrote:
> …
>> +++ b/drivers/dma/ma35d1-pdma.c
>> @@ -0,0 +1,685 @@
> …
>> +static int ma35d1_pdma_probe(struct platform_device *pdev)
>> +{
>> +	int i, ret;
>> +	struct clk *pdma_clk;
>> +	struct reset_control *rst;
>> +	struct device *dev = &pdev->dev;
>> +	struct device_node *node = dev->of_node;
>> +	struct ma35d1_chan *ch;
>> +	struct ma35d1_pdmadev *pdmadev;
>> +	void __iomem *reg_base;
> …
> 
> Would you dare to reduce the scopes for any of these local variables?
I will move "i" and "ch" into the channel init loop in the next version.
> 
> Regards,
> Markus

Regards,
Shan-Chun

