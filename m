Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E38606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 03:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h0OO8om7;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=kwZ2rKpj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dlXykIPQUIP42dh8x1yXhRkOhM1zyXuH6QBnmm2QZZ8=; b=h0OO8om7QaWOZI
	R7rZh/+oRAqoHRq2wtiPfzP/TwOVm2cVO4l7sJcpipne11tcsKHdZr+4FQV4Fvr6wlwsnw90yLVbE
	7C0LafbuNItt0v1Rsy7rHTqrLdkUL6sss2igQMc5z2sy6sSrEOEMauFYI5BYF7qqRGlZNYRdpSWOY
	I8EQE5yWFPomm7jkPGLjPIIwHul7c9j66dmS3c1KTOcbfklMy9E8LsG687WcjLuCFyz3d573jTOZz
	5bED5IaFTUEhfmdsW1ikv/oyr9m5vRHJBK1+7NbpFLj1AO32EWtXPZOZH2Pi44UnLM50d7jrW0r7z
	PI9pLvrE2hfNjxxTlLzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xel7j-00000003zOH-0bKy;
	Sat, 19 Dec 2026 03:28:43 +0000
Received: from mail-oa1-x31.google.com ([2001:4860:4864:20::31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xel7f-00000003zNv-208M
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 03:28:41 +0000
Received: by mail-oa1-x31.google.com with SMTP id 586e51a60fabf-50bbc4b1832so1770669fac.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 19:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797650918; x=1798255718; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlXykIPQUIP42dh8x1yXhRkOhM1zyXuH6QBnmm2QZZ8=;
        b=kwZ2rKpjpQPgQ7P+jDXE7v4SgRnaEawplvCvznRzDSXgprBB1/0wWrI4OG4x+8fmcY
         c5JXq74g8GqAtjOw0tO4bXXGCJnaGoxPaYZhJrc61DV9iZKVIIR5NKuZ0mtDIddFnMIm
         +vagb/nlBxTNC8Mgecz32Av8Z5Kv4zcd1WZ90O0SyvioIU5Vl1GPf1nXR98YZt+0IT6J
         eVXxiUVAEa8JDluEEQI50PgDe4itW7Vyx0PLPHblJr65wNaz+7mLTHGNJBvquweDnxQi
         b4LNotTI/T8R8CCEWfGuHsorp80mxkmdS8hHyLSrSmtOGQGgqVYtO1+01GqSYGQm2iQo
         FycQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797650918; x=1798255718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlXykIPQUIP42dh8x1yXhRkOhM1zyXuH6QBnmm2QZZ8=;
        b=J8ZACBPQdQdd22kZzOH1rh5FcrIjDC5uv0gmfhmydWUQ7fT1Swn5pddrq82qmYYxja
         I2dZVci72dVPM5aHNURUeXq+Z8dWhNTAlQ585EzO8wmN/S2kj2Z7yTC9VBpIfezO89rG
         ZsIyCwLGUpmeXdGMUE8w+egPY4U3Yt7q8CkqpyM2SlYNfePAJf7k364c5l+W/ysLDNU1
         jEMPisK9drzxx/JspxTZ1JN5fSEuSZU+Ap9eLP3X8OIGIxogYyewSvrGQN8Uq1Y7AtNr
         qoaBS8U3jNk9q0G9UFywANs7OuSTVPUU4y6KJo+xMSHIKHmvyqUqX0rBRkeKj7RGTrC4
         4NMQ==
X-Forwarded-Encrypted: i=1; AL+hErGsgaIVqHcsLa5/Y1Ec7fFcvMUIZK0BkhiO8eZWuaAlIZOAXnczeaMfX5EXqico/CwX+0537RvFEEFm7yZSKwdd@lists.infradead.org
X-Gm-Message-State: AB4q+uGMmsMBmisI5bGODaFfAH1tpuTNuU2HlrWSf5qDM7BW/0a0Lexe
	B4Qs/EoFYOMRKN1Tqui+NMqWVjQPAMu/ydp/G4o/b5quK0A1kEDky6XWxejvA7yGsaA=
X-Gm-Gg: AZFdTZcN8KHEf1G0tIvNzu3uPJz+hkguPYTNG055+qwydSv5LWkIg5BG/aVO/TDNknN
	nEOnFa98VJTqxIZzltUc1edD2/+x9wtsxdLh6DTJ7Ht1x3NktNr1iVhIjxf8qcyiUsFkktVbCJO
	FMIqCPdXGC5iPBBI0yHLfIq1/QF2Pnn0S+YRcJVlriKOG2iAH/l3hYtesmYyzQe/frdic0l6j+Y
	aABMyo8wY5zQVZqcxvc5E84Phl+Hs7Tt0L6Ky6pSgG7PDhJUdQXNZcvAlT2w7kyVRLEPoyGRAZz
	TmS6qWyF8bZNOeBSR5vbO7nJDSPkhp3y282UQCZ5nXiflCoLsF0PiNLrLXPNy90rp9wJcF3hTyP
	77mnt7bD/nTca66mkHPrIPJ3FqhQvoWtLTm5zvKeH0JOoVlYMLuJOb97kVzCOO+ZJqLpVHewUbS
	BirFKkh6B5M6qoQtmpM21QJLy5ip1o9aBWVT7Qhgh20dNUhaHnCPx8aJOTe9yrVY+qY9s6CGoUI
	tsZ8TQhCSxaiNHLid2Ysl3lHcnSRyGsl1EJlh2Sj1MJ2e5mq5uKFWqz3CU0MXWYrwFM1rX98Vwl
	y9P43yHlqWKR39YZ/pK1rSmIJqW12bJb7OGid4/k9uGM+A5XkwwaQx6o+RqkCQsvLuuMplyhk1w
	=
X-Received: by 2002:a05:6870:82a5:b0:4a7:424b:934 with SMTP id 586e51a60fabf-5121ad9952fmr398949fac.12.1797650918142;
        Fri, 18 Dec 2026 19:28:38 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b8210d1sm648172fac.17.2026.12.18.19.28.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 19:28:37 -0800 (PST)
Message-ID: <51e91d97-d6aa-48bf-bc1b-8c35c38e845e@riscstar.com>
Date: Fri, 18 Dec 2026 21:28:36 -0600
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
 <5738c671-c72c-4bbd-99b1-47369dfd2b73@riscstar.com>
 <7e2b7331-8b50-4e69-b3a8-5c01127d26d8@lunn.ch>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <7e2b7331-8b50-4e69-b3a8-5c01127d26d8@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_192839_548221_01B1B2CF 
X-CRM114-Status: GOOD (  14.39  )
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 4:58 AM, Andrew Lunn wrote:
>> Anyway, should I simply omit specifying what's supported in *our*
>> binding and just inherit phy-mode from "snps,dwmac.yaml"?
> 
> Seems reasonable. Make the C code fail the probe if an unsupported
> value is found.

I'll do that: inherit whatever values are valid for phy-mode,
from "snps,dwmac.yaml", and have the code return early with
an error if an unsupported one is found.

>   
>> Otherwise, I think something more like this:
>>
>>      phy-mode:
>>        enum:
>>          - 10gbase-r
>>          - usxgmii
>>          - 2500base-x
>>          - sgmii
>>          - rgmii
>>
>> (Should the rgmii option be constrained somehow?)
> 
> Can your support all four rgmii modes? Or does this MAC have hard
> coded delays you cannot turn off?
> 
> https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bindings/net/ethernet-controller.yaml#L287

I was aware that there are different varieties but thank
you for pointing me at that great resource.

Our board does not use RGMII.  The 10 Gbps PHY is a Marvell
AQR113C and and its connections are labeled on the schematic
with "USXGMII".  The 2.5 Gbps PHY is a Qualcomm QEP8121 and
its connections say "SXGMII".

The binding would allow RGMII but the C code (initially) will not.

Thanks.

					-Alex

>        Andrew


