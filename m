Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8DD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bpuLoytE;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=ThiOV1Ie
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z4Ra3o9EJVfXhaKmg3XXlKvX3dxL4CvVFZwEMWy20tI=; b=bpuLoytECKiquE
	I5XWcrLfWgDArYC+AvdnRJvxNEthaMOu42pXE21jC2enr+0rhLLncfkrx987PS/+KB9vhlIEdashZ
	OhLlOJuzZ2Gec9Aan8cgsTNhqdjHfm1uvoKcV6eXnSiJ+WTDVRq7IDPDlzhL6ktK3qjP7xH3j8Wcz
	gcUzr6lrnoq7ZaO0UL//RtX+Y3rklLHM/f/zS9OP2qugKeemN4ZMKNNn9eJGOJFV1A/VU2nzpMXOm
	3LAu7QRBMApR1ck81HCWJ6zmwm0IIug0lM/sknZ+unNGC9on3iGK6gAkivw5QrCJ+FB4vHqyl2+J9
	wTfytTUhur3yGmHyJ1OA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJiW-00000000YNE-2SIT;
	Thu, 17 Dec 2026 22:12:52 +0000
Received: from mail-oa1-x2d.google.com ([2001:4860:4864:20::2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJgC-00000000Wdf-3gAX
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:10:31 +0000
Received: by mail-oa1-x2d.google.com with SMTP id 586e51a60fabf-48e94879f02so560982fac.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797545427; x=1798150227; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z4Ra3o9EJVfXhaKmg3XXlKvX3dxL4CvVFZwEMWy20tI=;
        b=ThiOV1Ie98pKRw+Dx26siR701BnL9dzwbKMv1GUM+2tfYZejtYJGFA3nuo5drH2O7O
         cFoyPiVCqbf1J6W3MT3SR7bOOHXwQatM8NAmGSVQ4k4/YnYDGr6EF5FKxa2YA8vNlQcB
         SeFGjvQQFQZiPFSEARyPFB+hLngedwwmphxjsGe20GBaftU2PLJIQJyxiyFQmKWgS6X9
         ntv3n0xW10b7iKhUlhXDgTxnim4iXedg6P8WeCd/sfWChgu4EiBNRKCX8S0ZmmbdDCJ7
         BVXO/BYBahVxv8ZGzvSgK9okgPzm27bVLjYjD0Rcs/9DasLqgpqYagkfCxr4C/rRSlX4
         w/vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545427; x=1798150227;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z4Ra3o9EJVfXhaKmg3XXlKvX3dxL4CvVFZwEMWy20tI=;
        b=gaV0B0XYaEgiGewDx9mgk/v8r+uTTZROykOAzzrQgdtIEtK3DA1iWrLP4uz2rXtybm
         5RBJ1xWpZLZ8rX+rzAx43o+Sr1nvq56C4DN92Ez6Ppp5ly60u+ipb3F4Ewm3fX0bRwGp
         rBJgnQ7zSx1R3v2WkBrc2hL/vGHLFI6fTdMuwf95HNfeYL/j8Q1hDsiG4YRQYMvgQHsJ
         GiOIo2ZKLPMrlg4PJTDcj2FjTz6Jrl9vk03ozDpkASNmdMFAFkNqVjakiYL1JFO+atbq
         lX7TQuyl8YqdTawO9UWWd/C25NVT0iXuSKIBVYTDROymL/duAbsDh1vQ0ccdilmC+TRU
         ThhQ==
X-Forwarded-Encrypted: i=1; AL+hErHI0OvmVu4+aPffODVj+3EFbgBCph8C1TNqcCxymkaotKQEB387mS9YItVmklCzwHhszgqgj9vAY4WdNJjVPuDT@lists.infradead.org
X-Gm-Message-State: AB4q+uFtUT4JA6wINz+849h2XrGAWYNGlRJUlRGld91MJqt0dlR/8R9V
	is7UKOB/0iWMKYgDGTuBTITcMFok0Ye6pYNrHwifu9uIM7WsTUXhyocPhtR2ZNBDQUk=
X-Gm-Gg: AZFdTZfmjOq6qzZ4cnYdUbntsR+4n8qBnDloqhI04W+dMiljkc1MJr9UIxmzN9yi+i+
	ul9LumoYBEFx9TZb66jTzh3gIVHRB0JsgpYnKgZt2lq9dz5rDSWPGXvlMz432fOwga3ulYeHWDf
	U1RDcoIdG6t3Eyni/jc+Nt2tuzz92WDBJmJdjbfdJx+41y0fK7zrn02PrNVh2u74hWFBer/K7JX
	G2C0Xm8Tt6qZcKsm4uSjA+sQOr/IWWfJwTt1xV7S5D0RvQxaCV6pkuTrvAU/Cx+UAvqNUzNkcEH
	yH9lJyhIbrzon3Urj4I0WCnhjJGbubbrpefQmKqUaO74tGXPGuV/78WA14/Hv75rd8IvOVAw2q5
	xnS2voiCcg5Wd34xRP/4NNi18H/EhgG9wiiYxMkBeD5LjuzaEjZZvdm5/avvMHrMPehcLyRS8Ng
	cACaWMvGY/5R6+UGrqinA5s8SHJvYv4ETzmA+iDoFlGDP/oemmyyYrr1SWYuP9mFzlAYNSbAhTI
	K74Z6Gup4+/gKhlpL6C8iXyFdszYvEoK56JShZ3CWFHCtTBXQX0AqdI0QgTgiVfzS3gP6a9Yvgy
	TUE7BmCP1muUV4/MU9mO3IGPGSJ22onzF1WvUgVuxpenDNDy1lbPOA==
X-Received: by 2002:a05:6808:152b:b0:4d6:90f3:74b4 with SMTP id 5614622812f47-5827265e743mr2205382b6e.52.1797545427354;
        Thu, 17 Dec 2026 14:10:27 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043ecd41dsm7637410b6e.17.2026.12.17.14.10.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:10:26 -0800 (PST)
Message-ID: <5738c671-c72c-4bbd-99b1-47369dfd2b73@riscstar.com>
Date: Thu, 17 Dec 2026 16:10:25 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 1/5] dt-bindings: net: add support for Toshiba
 TC9564
To: Andrew Lunn <andrew@lunn.ch>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, richardcochran@gmail.com,
 p.zabel@pengutronix.de, peppe.cavallaro@st.com, joabreu@synopsys.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 daniel@riscstar.com, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-2-elder@riscstar.com>
 <7ea35e21-aa5d-4ded-ae4d-fb88d072cdad@lunn.ch>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <7ea35e21-aa5d-4ded-ae4d-fb88d072cdad@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_141028_980660_56F66625 
X-CRM114-Status: GOOD (  18.72  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/19/26 7:41 AM, Andrew Lunn wrote:
>> +  snps,tso:
>> +    $ref: /schemas/types.yaml#/definitions/flag
>> +    description:
>> +      Enable TCP segmentation offload.
> 
> snps,dwmac.yaml
> 
>    snps,tso:
>      $ref: /schemas/types.yaml#/definitions/flag
>      description:
>        Enables the TSO feature otherwise it will be managed by MAC HW capability
>        register.

Yes, I needed to add "toshiba,tc9564-xgmac" to a list of
compatible strings to be able to use this.  I will do so and
will no longer define this within "toshiba,tc9564-xgmac.yaml"
in version 2 of this series.

>> +
>> +  snps,pbl:
>> +    $ref: /schemas/types.yaml#/definitions/uint32
>> +    description:
>> +      Set the programmable burst length.
> 
>    snps,pbl:
>      description:
>        Programmable Burst Length (tx and rx)
>      $ref: /schemas/types.yaml#/definitions/uint32
>      enum: [1, 2, 4, 8, 16, 32]
> 
>> +  snps,force_sf_dma_mode:
>> +    $ref: /schemas/types.yaml#/definitions/flag
>> +    description:
>> +      Force store-and-forward mode for both TX and RX DMA.
> 
>    snps,force_sf_dma_mode:
>      $ref: /schemas/types.yaml#/definitions/flag
>      description:
>        Force DMA to use the Store and Forward mode for both tx and
>        rx. This flag is ignored if force_thresh_dma_mode is set.
> 
> 
> You should be using snps,dwmac.yaml to provide all of these.

Yes, agreed.  I knew I should inherit all these by reference,
but at the time I was working on resolving many, many warnings.

I no longer recall why these definitions remain, but they will
no longer be present unless strictly necessary in version 2.

> 
>> +  phy-mode:
>> +    const: sgmii
> 
> This device support 10GBase-R? So why in the binding only allow SGMII?

There are two Ethernet MACs, both 10 Gbps capable, but their
PHY interface options differ.  Port 0 supports XFI, USXGMII,
2500BASE-X, and SGMII.  Port 1 supports XFI, USXGMII, 2500BASE-X,
SGMII, and RGMII.

Each port attaches to its own PCI function.  We don't use RGMII,
but it is supported by one of the ports.

Anyway, should I simply omit specifying what's supported in *our*
binding and just inherit phy-mode from "snps,dwmac.yaml"?

Otherwise, I think something more like this:

     phy-mode:
       enum:
         - 10gbase-r
         - usxgmii
         - 2500base-x
         - sgmii
         - rgmii

(Should the rgmii option be constrained somehow?)


Thanks.

					-Alex

> 	Andrew


