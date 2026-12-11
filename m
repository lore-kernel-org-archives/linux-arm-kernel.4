Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2274606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 00:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lswy7av4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HtbzSpYI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VBja5nAdqvuSBgNfJ/wco/lv56BmQLegVoujRJPKhBU=; b=lswy7av4+8fdID
	3gMPQFH6lISeuBo+ZTJuF4pmh8HefUzkL6+EYO5boDUejcQFz8K6RHBljiHfy5YLEqgL0TD0mohhL
	TvE7plc/+H/UsduPhVGuPE6d023wnasEjM/qDuHcsyMXkZiZgMv9k0qcuWUdtmoLM4SC61Hn9h6+W
	6p9qL4A8QX8V93lWcEu0JwI8jpzHAhi/DWv/ytxnWd6LH4l0gO0+2BOTNfpvAk2KZXwfODHM3rrH3
	3f1Iayznn5o2gOshviyfNETOIMjOSrXsN3EMYDRTiooolwWFMlBKhCY3Q0fT59dOTn2a5u4khB3IP
	uOmQTjAleIU4EiIQufjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbocI-0000000Gw8g-2pqT;
	Fri, 11 Dec 2026 00:36:06 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbocG-0000000Gw8A-2UGf
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 00:36:05 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f0426a65e0so639455ad.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 16:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949363; x=1797554163; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VBja5nAdqvuSBgNfJ/wco/lv56BmQLegVoujRJPKhBU=;
        b=HtbzSpYItEqPI0SAn9kIMKLRFtxNFX3bqlBsvHNVaPopO70Cif53wt4nM9+Xk1TK4j
         edlEv6QxXmV22egorRqTmYmvOFpGiyz8EbSy/GrjV6LXh/NszKcGDv5gUmFq+lScriZM
         eW9YbpOkpdtX+WvIhrKAo2Z50zwlw7X6LHAZ7JMzFeqLFeqRcgY3kZVAC7lTB6bJ6VZD
         gZMIe2JgStgaVagaiV0bJb7OgSAEZBVphaLz+CEc6VBQW959ipqiou649Ejg1++cJVti
         /AA+3HmGO95AkzrTdJSt5mRm1S5EIFDneHVM/la0DWWz6c/VS8E33e3t9TbO9xyF/IHs
         Wy/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949363; x=1797554163;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBja5nAdqvuSBgNfJ/wco/lv56BmQLegVoujRJPKhBU=;
        b=BcmIJqeakCaKYJwotkURR3mtMj1imKOCB0PGH6kWeIryYOtnFFc9e9DdEB6R2/c0sU
         TxFqGBjre2VB83b34JU8QsoZlXYSn+n+liFMOg1ZfLIagi31Fq6cpEnXbisEbzTs8/0H
         UX7q0C2SACRAb6mmPPeQ17IPKd0NwksX9yXhTEBEY4b3i4UsuPEKBd3es6jnZSRa4pqV
         Q2jnkILeyupQZKr+9lS1GZRS9kPdEnOISbxHtCjG24RyfI28ZX86LacrraNMzgA79aLj
         eTVhrjUPNP0tk5+s36e7V7E9NMEuzi983fY2LvGfYPOdaorzXoreQATMzdcmaz1+ophv
         GnSg==
X-Forwarded-Encrypted: i=1; AL+hErHfkfkPBqHg+YSBJw/bKy2AxqTSbV3xpAW57xzhdCHad1KGH9uvXh7g7e+8O6hTFllN1T+2xUHcZ6Oeml6x9FZP@lists.infradead.org
X-Gm-Message-State: AB4q+uEkxh5I4GM5dHL+byfdwqFz/EpKeBI0KhG2OZbQ3YgUk/YPK2fc
	TDYRfG4SSgow4rJK0ZNRnlRYZMkmBWtDibCVmtJEewcSBJO/31PI4e7X
X-Gm-Gg: AZFdTZdM0G83+4HNvXQR1Tw8ckZAgNTmX6TV+WdU2cQFwlbR0qrGHXDvybDL83a+vkk
	a8HjtDjvp2gHEZaaZZx2T4wTJ4vL0yjImDayJ1vau+fCFsYSzS6xPUDNQ4uIP/VG9YLVdQeQg0k
	vmm55gmpe+Z+OggBQ/fwXrlwppZETzNDhM1rx+VxCuXLc7YKMnakDQ9kEKUCbDGHRCIv3VKPGU7
	hxA+sqWKW2Kc1vWn8EDUlKph89FTa720YmAqVLa5Pzd7zfHc41h+Wp6YlOsA+P4gmw1TC/ELUQj
	3mZ723lvpoXOIRSMag2uAzC7+tK2iE5EWvzsARc976xz6JCkZdxGE4gztswGZvoGt7RdNf4ux4y
	/A9uCRLzTYnYc/If4GBBHq71BldizA6ypBL6cECyoeYKdhi0DvSKhEY+H3hDmxnAvyeXsPhjylE
	CCLGpCjMRdQUhjHcPXbZSfcZRpjoFRdlYG61F4nQaVUyv4y5q/MfiOjFAR4LaE5eRJRJnp5JWFE
	d3JGvg4iOuisolmQiMgwxdPepNdJ9Vpn5VTpLKtik22ZFIXb3jn5ta0rlpZ2YlAoY9CsdVUMfyk
	0h49qNxW10Z0qUyupGFHhkx82Q6O8BYcx2Cw0gRuUM4d/xwHUMGHQe+yRZZmKwLLLYkiO7ij9tg
	vOEhm
X-Received: by 2002:a17:903:120b:b0:2ed:1b26:2bf5 with SMTP id d9443c01a7336-2f47ba082cdmr9454785ad.44.1796949363221;
        Thu, 10 Dec 2026 16:36:03 -0800 (PST)
Received: from [172.19.1.51] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990e57sm3495665ad.33.2026.12.10.16.35.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:36:02 -0800 (PST)
Message-ID: <a61cd138-8f71-481d-afe8-fe17357e7342@gmail.com>
Date: Fri, 11 Dec 2026 08:35:58 +0800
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
 <795c41c6-03a1-4cf8-9de7-4caffe07ea33@web.de>
Content-Language: en-US
From: Shan-Chun Hung <shanchun1218@gmail.com>
In-Reply-To: <795c41c6-03a1-4cf8-9de7-4caffe07ea33@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_163604_637297_1501F46E 
X-CRM114-Status: UNSURE (   9.32  )
X-CRM114-Notice: Please train this message.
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

On 12/10/2026 5:20 PM, Markus Elfring wrote:
> …
>> +++ b/drivers/dma/ma35d1-pdma.c
>> @@ -0,0 +1,685 @@
> …
>> +/* PDMA registers */
>> +#define PDMA_DSCT_CTL		0x000
>> +#define PDMA_DSCT_SA		0x004
>> +#define PDMA_DSCT_DA		0x008
>> +#define PDMA_DSCT_NEXT		0x00c
> …
> 
> Would any enumerations become helpful for such constant values?
> 
> Regards,
> Markus

Thanks, I will use an enumeration for the per-channel descriptor 
registers (PDMA_DSCT_*) in the next version.

Regards,
Shan-Chun

