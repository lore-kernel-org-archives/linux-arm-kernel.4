Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039CE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p8c8MleL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ee2pXmlT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GPq7uQPqPKPgohCnh2Bp+2kGIalCDKRegstiTGHLe1o=; b=p8c8MleLASEGYk
	f69dQy6QKB8U2rYRCg9m6K6BD1uMED89LjO6lI9ohHmDrPB1pnHEVbhKAQGCjn/3Qkp9K494+yKk3
	4JVJYqM0PUuEypFFM7by+Mrln+hT3TXZdyxwEy8PZY3kzurKNMjSosiQQliDTf/iu5RJp5NdsbJa2
	Z66B/ItX9lUn6D16ZiILFd9Q5eB+8w7pWtdOjzACnDgmuNDL83GFX2gHmIjCe4Hkp90O5nU+RDEig
	EE1z+m4YlMKNXJGFOEBwsg68Wf41YcGh2fbAblzveAuP9rKL/1VajHUGtypOoZR90AWXBm51ocWPZ
	vCSmfbQceUZcJDg973LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZyK-0000000EFZc-1p2f;
	Thu, 10 Dec 2026 08:57:52 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZyI-0000000EFYo-1OIK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:57:51 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-ce14634f546so905803a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 00:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796893069; x=1797497869; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GPq7uQPqPKPgohCnh2Bp+2kGIalCDKRegstiTGHLe1o=;
        b=Ee2pXmlTDOVT8yU7/f6U8egNjvZxrSuKP04LZwckV+VoYuRz9MjQ7MXggentBAmZAH
         FpJHwumY5IEAOL3KM+f6Wl3cCs2OdwQQy4tDMFQICXGuNRxEDxLch+skKR/CojSjDQgB
         mx/6voQaUUMAkQxhqTfOlm/Kticwk9k63jdPE53D9yHSHd+J+F+IOBqC/gWSK1OjhEwH
         rka2VMFcUfJb/HrPUNiLXX41FfG2Xrf2twK32Dr2BK1WKIvh7IoXjs0nTrvdY3atWQDa
         qxhyjNhMkvbfGqQuvXGH+0KD3XslWTgbXy19ntLGitIqBNHQL9s1vnycTpdYF5jegCl0
         2T+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893069; x=1797497869;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GPq7uQPqPKPgohCnh2Bp+2kGIalCDKRegstiTGHLe1o=;
        b=0Oe5/s0s6U8Ep6PYcn+/veCYvUDShlXgQdOt9S6NqTIXihMZPEZEUZoTTSA0hrphOj
         EuEsfJadnZGRAzD49/EGNWpvpzOVVoVHJCAXnlsmIz0v6IgRhf/0Al3UJsz/RwzdeHgD
         1+kCCRzcW8SIcnulYKbV2+g5j7YpBu9WYep0R9kOEsNfh6KL/xPGfuyJX+T1Zd4NXkj+
         pTFPenT0iFCHGmvHrh2h5nZBy3BRDT1E6PeTrkyQVIvnP5kLr5GKr1pQzf/PnYB8FKE/
         PGCVS3bpifOQSlIACroej4avMe9TirXEloYp3BoVoRzHpoI0tEh7hpuT1BXHIs5TfEjU
         EkGQ==
X-Forwarded-Encrypted: i=1; AL+hErGQK8NCKFIkxPBkZLF4dbWaelue5rYpEKOOdUwCc1kycddqXxco4lR24f1dnsi03pZ3YI+Zcx2jDh4YJGozXZmz@lists.infradead.org
X-Gm-Message-State: AB4q+uHLVxgyLUDtwW6H0ApN66z6IL37BvsJVIRji2/KyUAxMFdZVOC8
	5wdOaso+N3ZXRYxSlUlYsc+N7suVP4W77kkPoVb2iQsE9YgawmmcLjI3
X-Gm-Gg: AZFdTZc6QSOkb8zDirdOeGDVQcFHXeeMkE9ae13KkmQ4sDqu3E2VO4jPzAd1ZYB3Ulz
	7exqYMu6eaoTXkggRi/5Gy8pbLwzdw/QonGcaARHY+j0AS3M7dB1CYYI7TSoTluuCEcVikAosmV
	9ZGVWRKsrPfdlsCQS+tfG+eYe0BKRt3UgxOltn520FnZMmtAeBlPBW5YvVOeheUlaZg9rD61/Dk
	Zzb/nidj+NJ8fD3ivUzwHRbFNexJ9y4Dsy+M2L3rKGw2LjiF1cT+6+PUJPiJsTT6LmeF+c3wvRG
	o76zDu2Zp1BvmMbp+dOoUMdjcRGJr7CMXySNZ8gylG3tNUqqlV5HpWWXPIhRuDuk7Ti2ldW1bjH
	XyjF6ZgdwVQ6KBfbuI1mzL8IgJ1eqkd3Mz9IGBqWaT88bcZWL59qwhqR8xFvZVfLjCkjiIhMjR5
	yrclfsww1WmH/4Vbsa0O9B48pa8C0xNIarpB/sgPTV6lErVlxiW9xEvWeKEXnSect7F+fh2ZkA5
	MdbETa25vAlYM3/bU6Li9m5pAQmcFRYSyV61cBUgpJXjLOxuN72B4ylBI9SNLj/ladtYRcdl5A1
	tQDrUKKDEXayG9RFkzLD7GDWvuepoekNRZzJMbJ0RyxATe0iL+tdwf9i13Wex4VqUvLxeWwlEAW
	LYawY
X-Received: by 2002:a17:903:2289:b0:2ef:d99d:479b with SMTP id d9443c01a7336-2f42c545725mr52109265ad.56.1796893069237;
        Thu, 10 Dec 2026 00:57:49 -0800 (PST)
Received: from [172.19.1.51] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f434deb6d6sm30091985ad.56.2026.12.10.00.57.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:57:48 -0800 (PST)
Message-ID: <0f485390-98d5-4356-ab0d-21af4e7ba0d3@gmail.com>
Date: Thu, 10 Dec 2026 16:57:44 +0800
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
 <b0dc032d-fa43-4f36-86c6-117af5cdcd74@web.de>
Content-Language: en-US
From: Shan-Chun Hung <shanchun1218@gmail.com>
In-Reply-To: <b0dc032d-fa43-4f36-86c6-117af5cdcd74@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_005750_380017_2593CC80 
X-CRM114-Status: GOOD (  10.47  )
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

On 12/10/2026 4:44 PM, Markus Elfring wrote:
> …
>> +++ b/drivers/dma/ma35d1-pdma.c
>> @@ -0,0 +1,685 @@
> …
>> +static void ma35d1_issue_pending(struct dma_chan *chan)
>> +{
> …
>> +	spin_lock_irqsave(&ch->vc.lock, flags);
>> +
>> +	if (vchan_issue_pending(&ch->vc) && !ch->desc)
>> +		ma35d1_pdma_start_desc(chan);
>> +
>> +	spin_unlock_irqrestore(&ch->vc.lock, flags);
>> +}
> …
> 
> Under which circumstances would you become interested to apply a statement
> like “guard(spinlock_irqsave)(&ch->vc.lock);”?
> https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/spinlock.h#L642-L645
Thanks, I will use guard(spinlock_irqsave)() in ma35d1_issue_pending() 
in the next version.
> 
> Regards,
> Markus

Best Regards,
Shan-Chun


