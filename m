Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A90E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 00:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s2zogG4x;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEMqB8wo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jUk7nmQrDZH4odEwQqSq8haBBsE1dsPlY7GsSnbI4JU=; b=s2zogG4xnT5+WC
	gLtfJMI/K7isX3SA/mSXLOx9v4HJciXwvFoFtFI/oHx8BF685uOczzUiMDM7zPd7E+rpsOaazhmaD
	xvQ19i2dtYMCdFdz4ZO0Io/ARuOnyvMl2+pCCDvjN/KNojTSJzwDLdMzbF+mvk8OZXYlC0Zo3BNbL
	a5Oz2xoz5qt7D2ke6u3yKauANYC4wwbYvjvCFkgczq6eAebXBIUCfrqNr4dcWmTBZyF270TKZD2It
	0UNlWNlmrTG9zJ7qSQOcqRrdx5igVf601mF19pNQAl0TvJwJYrLMv6aKD+Prvuo7XwXNy/JVKJjRF
	nAkBqVzfBntsBYoLrFqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZzk1-0000000321k-2Fb3;
	Sun, 06 Dec 2026 00:04:33 +0000
Received: from mail-dy2-x09.google.com ([2607:f8b0:4864:36::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZzjy-0000000321N-21N7
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 00:04:32 +0000
Received: by mail-dy2-x09.google.com with SMTP id 5a478bee46e88-38748027e51so2183487eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 16:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796515469; x=1797120269; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jUk7nmQrDZH4odEwQqSq8haBBsE1dsPlY7GsSnbI4JU=;
        b=KEMqB8woR4JMs18ITma78VETDF4Z/q3ObrLC7nE/7aQ510TRN1UwKifZfE8M/WFeVJ
         8eUa5Y5N0CeTnprjBIshsaEQZHaVezUbHvPx7/JDTAHu601g5LkZUe8ZecHKLRg3hoae
         HrOx9Ru1GJBOVtfsGq4O8PLyPRlzSDLU68K4SgVepUr40vS/N+IpaZXTB0v4vYmfTT1c
         U+NLSJxr9NTJk+mSUTW2WejZBU8vSoO3moZKqfqCrzJTtWYXoLWwn2gABoPLtRVOOQo7
         5YxA6+XaT2d9PMI93rVuba0Fkqjp0vw6WzFHl0kMn7w/ipZ59HEjhqvqG/pcT7yKGxj2
         Tdcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796515469; x=1797120269;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jUk7nmQrDZH4odEwQqSq8haBBsE1dsPlY7GsSnbI4JU=;
        b=CzgjmBlm4nOOa1OaCAK7xXgw3SopY+NDz4bCvU7d/oPz2KlnXkTZzazaPZhqfrWPFk
         0lfz9bAHpa2UTJWnyckPzSYaD2k2JH9OknpvFVq9K+yBHt9OfyCqzccKjHQYMtoUQh5P
         mjSp2raK69S3TP+B8EDmGh8eGadgDIyOujHDM+uFkgyyRa1MGtHNVlrNvjTijTXmG78n
         po0uSBcHh//X4yPbLlNUiwJli6vxzgnG150dIPXMTFjxvxsfTyFqiZdSKBrwYC+/vTKc
         iGLRiYLCxN6A7UWDv2ZZJ3QMjfy5hsAYhng3yT4S7uetaxOXPR5yeAqI2EHe82e7jWQl
         I2ww==
X-Forwarded-Encrypted: i=1; AL+hErFftuPEa7MvO7kVxXC/AgtVdrax8ZR/IjK8KFb/3b/y2eitC3JMiYn1RB8djrQpjbkrSeLDnsBNHDrX/ieMQM7I@lists.infradead.org
X-Gm-Message-State: AB4q+uHGRdCYS8/eBkFjiHRpV6jwZcyhYHuLsYBIBHh9lC+I1psyFV4t
	LQ1Eq+mYq8NmGI27NjhG3kIM2+6t+F1Vs2CdJYJuWmu1XkrXTU4WpqBt
X-Gm-Gg: AZFdTZfyUkcTXyqFMyImaWhi1egB4VxjGceedPT5qH1vldBEvcYlr7sxivE+S+l6B7W
	u5KaDKHepDK+hfjV5jVE2WBZptTX9q8EhRijcAARFW3VOCmVIjPc2qz0b9fF1zupo+3tHLoEwlA
	382ssYPnJYCZeqpQTLbBrYbkfDzG359hKWuWLqVmRCi6fc4icjGmxZ9e3kmSGHjwywhi9HISh1w
	N3MpzVbtYbNar+KpWKR8Am4gfcl+CGWIjg2MvGaZgfzkBqC7v+L2IF6zI+eeHnjzFIEQ1xzBdGG
	EkyPnloEa9by71CTtUIuRCmvXJCxOcWbjlJVLvl0t1sfp9Shbs3U16DBmvAj9KsWxGGQFhjZ3cC
	vHMCm9dzluEhEXSbTLNJ1WMQ0U2TYAR2plhwEltEL5P/MsVHCiHJczk2gnqqGl3Xc3BO+y2kRbG
	Oe36UACLe3JZMNiKZVKU8e6z9IMxDXKLp4I1EoIZpumTWJiSJ2FbL5c+2v82EY85/Ef53IW8Q22
	TPo+I4LkEqD/uz64QMoohLr+AUIjyKq34ExhSZ7bPGFit4jSoUEHX8s8pODhDSGxBFYi2Dj9Mzs
	4Mb7RqDdme6kLxAfez5mxmxsIPJR+GStUtCN91aZwIne+gDtxCHD7sRMmEKaU/LgHa9vvJkddBr
	emAYdRK4PbiFPuGqgkFic64TdRXoef7nMioWEoSZUVt3RdD5leYClB4qkPW8NFTYJ4ww7Nge6k5
	kroXUWTzTs8a7VZU+siZrFsHdm0fzr2+Y=
X-Received: by 2002:a05:7301:279f:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-387521de23amr6622312eec.30.1796515469355;
        Sat, 05 Dec 2026 16:04:29 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm38320144eec.18.2026.12.05.16.04.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 16:04:29 -0800 (PST)
Message-ID: <bc0047b7-b1ea-47a0-b73c-2e7302952189@gmail.com>
Date: Sat, 5 Dec 2026 16:04:27 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [GIT PULL] soc: deprecated platform removal for 7.5
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, soc@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Russell King <rmk+kernel@armlinux.org.uk>, Vladimir Zapolskiy
 <vz@mleia.com>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
 Andrew Lunn <andrew@lunn.ch>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Frank Li
 <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Daniel Mack <daniel@zonque.org>, Haojian Zhuang <haojian.zhuang@gmail.com>,
 Robert Jarzmik <robert.jarzmik@free.fr>
References: <7d052ff3-6d0a-47ff-a1cb-b7864ad2c248@app.fastmail.com>
 <6e65b544-ac64-42b4-a204-8bb2ea0008a7@gmail.com>
Content-Language: en-US
In-Reply-To: <6e65b544-ac64-42b4-a204-8bb2ea0008a7@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_160430_598707_1CDFC9ED 
X-CRM114-Status: GOOD (  14.30  )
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 15:48, Ethan Nelson-Moore wrote:
>> Link: [2] https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git/ 
>> log/?h=board-remove-7.4
> 
> This doesn't exist. Are you planning to push the final patch set there, 
> or did you mean to point to https://git.kernel.org/pub/scm/linux/kernel/ 
> git/arnd/playground.git/log/?h=board-remove-7.4 ?
> 
> Ethan

Hi, Arnd et al,

I noticed that this patch set removes mach-rpc and the Risc PC drivers. 
I submitted patches to the ARM patch tracker several months ago to start 
cleaning up mach-rpc and removing special cases for it, but I have not 
received any acknowledgement of them, and they are all still listed as 
incoming. They can be seen at [1].

I also have other related patches that I have not yet submitted because 
I don't want to submit even more patches until the ones I have already 
submitted are handled. Crucially, they include a change to detect GCC 
support for -march=armv3m instead of checking the GCC version, which is 
necessary to build the kernel with my lightly patched version of GCC 16 
which restores ARMv3M support [2].

 From looking at the list of incoming patches [3], it seems like other 
people's patches are also sitting in incoming for a long time.

Russell, are you still regularly using the ARM patch tracker? If not, 
how should we submit changes to core ARM code (which can't go through 
the SoC tree)?

Ethan

[1] https://www.armlinux.org.uk/developer/patches/search.php?uid=4435
[2] https://github.com/EthanNelson-Moore/gcc-arm-retro
[3] https://www.armlinux.org.uk/developer/patches/section.php?section=0

