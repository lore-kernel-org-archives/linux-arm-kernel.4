Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF782606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 17:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t+bZK2eC;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IwoBSVO+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tnh3xuHWv04GYWHYI0sbFjblaf5rrboe/Y6gLOWDkk0=; b=t+bZK2eCz6YNpt
	yFn0QffJiQiZODZo4rD2yHy7Fu3Wfi+Hz1GIrl7+pD04abMlgQdyHk3OIr2q5XI2+oVPwAomIyXCs
	D5kP1imvzgEzrA4LMz5jIljcywaME4zzLe4tDfMqjKK8BhsKEg4RQS1lOVFiqOnPaenZzOZQqi+v7
	zzsMZpGUOfB+V5jvV3XV/Ho/rjAV8vwhylhTy4tQ3oylVnGggtjSD5OKVE7ZMQswdss508umcNAYs
	c3cu9dZlaqTJrA7w3z594m8t5nx22b1iaokYp+oYDJCm1hrGrBk7Yko6/p/SqWri7eDoDU0zppV6c
	9NrIdIX5NXJgWyo1mM3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoH7-0000000COze-2PVC;
	Wed, 02 Dec 2026 17:37:49 +0000
Received: from mail-dy1-x1364.google.com ([2607:f8b0:4864:20::1364])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoH1-0000000COyF-3ORZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 17:37:48 +0000
Received: by mail-dy1-x1364.google.com with SMTP id 5a478bee46e88-385c497bf94so2672507eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 09:37:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233063; x=1796837863;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Tnh3xuHWv04GYWHYI0sbFjblaf5rrboe/Y6gLOWDkk0=;
        b=LSsccxnR7KR7bHzj0CXpQYGQ2xzhJj6ikcXZXiDneYfq6xncxs5ziBLH2i/lZr0CF5
         SkkSxGZQRJ6uMz69hwlfhx8U3J5uwQMEjj037yW60beTk2hDAw41qDGJL27dCF2emh+v
         b4Dg16fHZUH4qvBIfJsN0Kh1SmHBToVzb3bVO04ZLn77cNJ43ABZzrobvWQFf0BM4OGE
         16r/rWg2NW7daCkIC9QXk9cOT6kg9IQqD39WEice5i68ekqkLwDFwPdshHv0mCHp+pCv
         9FaepABDfQuF5Ab/PSO27GE2Yh4wAKowu5Irm68uXBGEmXJ+bEk2QtRNvz1a17F4/qHB
         NSvg==
X-Forwarded-Encrypted: i=1; AL+hErHdxe7s/7A50/aiwfBNsnFsPcZ2sh2azxhFpxPCXF9KAO51qTiOkByWGZGdOt8MZyoI28jQ+QJd2lyHok7i1Cqb@lists.infradead.org
X-Gm-Message-State: APuU4Z8SX7NgDC0/stilPgqlwW14PAUSRtwhtnULxfb6E4ZPhb9OPadj
	1Tfc8chYyctU0g4hoPeMyD+ZqA8e1Lx8EpHq6QNqOWfU4qU7pV7YGLCrdSRdRhlNbPQcRX+A+48
	UKZ4JFDFqQSZ+yRfaXXkR0l2BnXOHT2owmq98PKlo5tCfSruVTZXdES5Z6JFMMqfb6wGaKkWHjn
	6VfsgBo1UcBJ+JZmU/R+6wCH3QRnxHtcEL1eV2ycs38A0alH0J+uS8E/+LZfb3SDShPxBDljTDR
	u6LDeQdPO4gJDxVCYWLky8tzBRBsFAABko=
X-Gm-Gg: AZFdTZeRpgLGFN8/+/59IBSA67aAEa3PmdWnfNFUkwYJXUiLLKRXIkDxM9G+UzymXHE
	OsFc7qVrP8J2esQJqhMw1u7OE6p18FBids6/Nsha1+u/wQrLOMocpnlDTo6h8G4o95Vcm2jUwTV
	3vEHyI2NBCM0Nyn7VPYgFa6pDS4bo6f8otx1UgPSyNCKgMT3QSTdcaLDvKsckPhzahQ7x5OKXMR
	zt0zPwx57zVazOMeCF35hGyX/tF20vRmv7oQJZRe5YE4N2/Zxs4cbpqdv72k287aqZqqlNeHwhW
	KRnCs/6CjUfiZM7pYy2lpPNmBXKk0EC0f8ZfX/iRrSL5T4wZE2tm+eYmQCdGlGOv5veyuJdZISL
	IVjVHt5SUGEgMfdau9jBA9/WXqGam/dE9L+CRSya3U25Fg8lt1uKvi+onc5ZGYaG6hCl4WgU2YB
	A2XvR/OkJX1JEee3tvAOKMvDhWHMGCdWP0jHSXOIK3obA=
X-Received: by 2002:a05:7301:e0c1:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-3856c0d076cmr44750567eec.5.1796233062524;
        Wed, 02 Dec 2026 09:37:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38566cd605dsm6645809eec.12.2026.12.02.09.37.42
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 09:37:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f033dc37cfso126057345ad.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 09:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796233060; x=1796837860; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tnh3xuHWv04GYWHYI0sbFjblaf5rrboe/Y6gLOWDkk0=;
        b=IwoBSVO+ZjuKIbFbmM+SpCwH6orTbCnmwCCY3UU/48V6GVc9Xw1JjX9xBApyG4rQQb
         +3QT5/nTIorUYYpdu7c81f3q1hNp9uUNRR0Q9GxmVakUM7afqPV0vYHzwSGfROOuN/pg
         FVWQS40iox5/YEN0amH867jQ+8hfmbJEmUIeU=
X-Forwarded-Encrypted: i=1; AL+hErGO7EQ6ujA/YMlxbMYi0RSKI03eNMWxYOtuvfPFXbQ0r4t/BhC7QCuJA4EAlHCiHcTNGKbns4wjOSctgrbf95HO@lists.infradead.org
X-Received: by 2002:a17:902:dacc:b0:2ea:19bc:2fe2 with SMTP id d9443c01a7336-2f03ef59bf0mr422247225ad.10.1796233060548;
        Wed, 02 Dec 2026 09:37:40 -0800 (PST)
X-Received: by 2002:a17:902:dacc:b0:2ea:19bc:2fe2 with SMTP id d9443c01a7336-2f03ef59bf0mr422247055ad.10.1796233060080;
        Wed, 02 Dec 2026 09:37:40 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f15beedb08sm39487385ad.51.2026.12.02.09.37.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 09:37:39 -0800 (PST)
Message-ID: <3bdefda1-2e22-4daf-ab61-502f5325fc31@broadcom.com>
Date: Wed, 2 Dec 2026 09:37:38 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/22] ARM: dts: BCM5301X: describe switches and use
 gmac2 as the CPU port
To: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
 Rosen Penev <rosenp@gmail.com>, Hauke Mehrtens <hauke@hauke-m.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
 <2138a3e2-51dd-4c16-a6ff-a8f5a58a9ce9@gmail.com>
Content-Language: en-US, fr-FR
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
In-Reply-To: <2138a3e2-51dd-4c16-a6ff-a8f5a58a9ce9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_093743_882981_7D7444D9 
X-CRM114-Status: GOOD (  12.77  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 01:30, Rafał Miłecki wrote:
> W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
>> This series describes the switch on fourteen more BCM5301X boards, makes
>> switch port 8 / gmac2 the CPU port on the single-CPU-port boards whose
>> MAC address can be assigned to gmac2, and disables the GMACs that a
>> board does not use.
> 
> I'm sorry for joining so late for review process.

Thanks for the feedback.

> 
> I sent replies to few patches but those incorrect things I pointed out
> are present in almost every patch. I see Florian picked those already
> but I'd really vote for working on V4 if possible. If not, at least
> dropping 21/22 and 22/22 for now as those interact a lot with all
> those messy DTS parts.

Rosen, would you be able to send fixup commits applying to 
devicetree/next so I can take those?

Thanks!
-- 
Florian

