Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1A5606A6AD
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 17:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=psIkhhMr;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SSwzSQtk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=; b=psIkhhMrhN0hB2
	SE6HoMY0+8b4QA6idAtIuPkQnzKQVUEhZ23N1EaV2e+uLfgGa6P17/GrjrXWJdOh1tXeG2ravPWVq
	024V6OQTnodnYB0tQmk8Wlhns1CcyzUlfXNL3t3SvUtNK4wT3RjFqMMnI5KLah59W5BO7szGdaEiK
	BUpDeUh6koXOKNTZndCO+u9wEqV4aW+GpTXvRxUDZZeheGOZI0pQ0kAMI0bEQbXDB6GrMRoVcSl38
	Pqs/BwE6mvHbIgrzPi/D6a2Va6en41j7KuHndTMo7z3f0/rUm0nSYRhxGKrLT0aLzt4B+3rksWRpM
	J2KQGRy+YH0rSL8XRuTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiayB-00000004Lni-1RiW;
	Tue, 29 Dec 2026 17:26:43 +0000
Received: from mail-pl1-x664.google.com ([2607:f8b0:4864:20::664])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiay8-00000004Ln0-149N
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 17:26:42 +0000
Received: by mail-pl1-x664.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso44122655ad.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 09:26:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565199; x=1799169999;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
        b=vxb3CGHx6JKWvOWyYB/n0ByDwSH4LFNKSCAarIvlTT0ttmi1aFfPwosF1Cnc2zGePH
         t9oeTKA1XM/vm7UDxw0l5q48JlM5sRpIukmvb4Wz6j3OLHfCJ/8/BoayQGJjz2CQgFSZ
         OQMe9RNegrdwBDTqqZV7TjrKKNUfNelNplbh6SrI0YIilTdOjPyKR2LHOlMJ4ugxl0HL
         V6s5NlmT3Ta0l8JY3I9bF15VjWEzixVSY04C6ju8xhzXFu0Q+FxT8dAxFWOLsoqzO/UE
         rzMwspc3ZfsptbyZ5H0IWTw5tOUJhN9OCstNc40xyYwS7RrKU6QBalz/KP0FxaLSFqHW
         rxMg==
X-Forwarded-Encrypted: i=1; AL+hErHX5qrLMIV5vtFL5m8todxhxSWmCZ3zwVTkvPkR11Ixx2w+ROId/1oLUf1tr7foQOJxpojt0JJFnL5Pv/CpH5Uk@lists.infradead.org
X-Gm-Message-State: AB4q+uHmAFk7ToXTgTM+muGCWRv1rpUdOu28XdNDGh6b/C4WZFYVKTlk
	bcPDR+UkUa7yEm2JxaCjRHE/7tgqn09q2N20ST+QblgNn/y8Q7ho0w5ivGSZJ9eimJwd7oBfGfP
	uMx26bXrKWQ1w0Pbl29fsNVSb4WmWhNtbURAmfloPBkeru2Mp6EzCYCzPqirvLKJi48hcZAI4qN
	nZFYE7kCMg/R90ZPp6F3mhDe9aLg19sBnEheRluanFr3FZWj1pq+ETcm+DVq8FTix1T/iYjbjoQ
	d83DKiyiMHzoQ5AAY3cbc9qoV823BR48/8=
X-Gm-Gg: AZFdTZdqjand3eWEs2G3kxu7PEn/RcyfxyCTpsfe42CYUoR3bvrLXyOFqzZDfrdbjOC
	i4SX8I9o5MmZOvJZCtoJU5ncRgvjACI3o0xRDSoODpg/hWgjMo9oUCvo01fL6MQmFzkJF6K+LRe
	l9Dza2iVb708c8xL88ZhY5D8WIuJ6lfdTvWSZUkaX8dJYldwLSzkPGDWtM8DWT4J46Z4G3B9lxp
	qz3wTYUwStubsn9ILPFk9yDDNPtp+vpUDWb3X6+f/ICdUdhg/Q8S2sBmqewb+SNRRqETaeh6uKC
	/VhM93vfKpzfRZv4Rq/G6ygd+JCud/opS5IhZ8DHiAvfg13MQeNrOu20p669sjfmLLd/fH7ZV+5
	AWkCVHhVUUZ8ySZseD1MQboZDuzckgT0bBztmdw9aGqHAjah7lvdL6m80C+14wuFV1livNt4uvJ
	awXytXEmD7ci6xgVD66k2Y8ZGMLcB9dd5pAo0ae0kl1dpte4so
X-Received: by 2002:a17:90b:1c8c:b0:3ac:b867:81df with SMTP id 98e67ed59e1d1-3bbbb7d1855mr17578632a91.39.1798565199257;
        Tue, 29 Dec 2026 09:26:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bcd0e982ccsm573501a91.3.2026.12.29.09.26.38
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38d15a426ccso5791769eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 09:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565197; x=1799169997; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
        b=SSwzSQtk7r/KI1+vZKKOYxmIAe+0DXh+Q8Y6fZxm19lN5jFXGF8gBWPj9QD+79t8nw
         l1+ZXl+ZzSVsBTt85FXEtY9+ICtnN4LK/NdzxORZND7P1sOFNpaBCvZFxXc1Ec/avqFl
         K30xPYXu8bSNcUce+PQxfaOcmrU0rpSw6yESM=
X-Forwarded-Encrypted: i=1; AL+hErH+XxuPR58mfri4mMXQZp2o8q142Gk3R/vRe/e3BojrneMACK4BQZXkqWiY8/44sbobnTHKcpcrMto/3HAeUu2q@lists.infradead.org
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id 5a478bee46e88-38d1d8d9352mr16378774eec.0.1798565197301;
        Tue, 29 Dec 2026 09:26:37 -0800 (PST)
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id 5a478bee46e88-38d1d8d9352mr16378731eec.0.1798565196511;
        Tue, 29 Dec 2026 09:26:36 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm58952470eec.8.2026.12.29.09.26.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:35 -0800 (PST)
Message-ID: <26bfa7db-c7f1-4f26-8209-c7c2f2c02d69@broadcom.com>
Date: Tue, 29 Dec 2026 09:26:30 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/7] reset: bcmbca-pmb: Add BCM47622 support
To: Ho Jie Feng <hjf3108@gmail.com>, Lee Jones <lee@kernel.org>,
 Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261224073316.285601-1-hjf3108@gmail.com>
 <20261224073316.285601-5-hjf3108@gmail.com>
Content-Language: en-US
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261224073316.285601-5-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_092640_312249_CE176450 
X-CRM114-Status: UNSURE (   8.20  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.0 (---)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> Add the PVTMON acquisition reset of the BCM47622.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian


