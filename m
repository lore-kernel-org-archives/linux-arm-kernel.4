Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D24606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 17:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ag3mOcN7;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YVlX5CYw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=; b=Ag3mOcN75vHSw2
	k6zPf1TBhe/AJJzZFbGH6QTzsqVYlckJ9mRa/knaqBUJ+l/kNIX4C7/Eaywfr+mCC6vKmiiIJWhC8
	38Wi5cTA8uldsahh/7uPxA+8867WpDH2UlRlWJH05WIsrhFuTfOzEoVaRg1U/po39kKKMgbs6XK88
	pZIwwLCiOqcnoDkrV6iOAJmffhLFazBVX0L9W5P6jqQuy6EZUE01JNnysIPMahGinR73A25ZrIQbP
	vUKtmGz1Oml14bIIYNz9W5PgZ+pc0s6Kbc+zUV7PnkhiCsJlrgjo7sTxVY+wRfW8MI1PYO1CcMcwb
	3yDShN40Kqchktzmj2DA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiawi-00000004LQ3-030q;
	Tue, 29 Dec 2026 17:25:12 +0000
Received: from mail-pl1-x662.google.com ([2607:f8b0:4864:20::662])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiawg-00000004LPN-00sJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 17:25:11 +0000
Received: by mail-pl1-x662.google.com with SMTP id d9443c01a7336-2f76f7542edso45443915ad.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 09:25:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565109; x=1799169909;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
        b=a7EeMt4cHtT0F3EfVZ60tthzmfwD9xQwOSrykSwX6ad/bnPkVB4K5pBx0fYAbFFpRs
         KJQJuFnD01ETuoVEbDPzbRP8bt4PVad/2dmw66q+xZvylmPd6eB7iQUbMHGx97DIVDpc
         zb78KzEs+ST4rz9R00WIT4dCK1GAHDxYfXDYDL2B+ZGk3HOrVXCC5ydXq6YFrQDJQRLT
         ztLgpaukkH+HuGPfbB+zcU2e6+CsYPp8IkhRLzsNUZH+lOISbU5MvdJU7Yhh3phZQyNI
         lfmHypKdDaf7O+JKiFxgqljvLTHNHk80mIr7Qn3RcVQIFy3e2d363MPeeEOiIo0O0Q04
         xvxA==
X-Forwarded-Encrypted: i=1; AL+hErFrc5v4/3lKqAlYdp05PMghT2CIPMhlzJqgOcLslascJFubJDOSttDLyGkKwIX4vbglCkXgX2y7XRH6yqIdABes@lists.infradead.org
X-Gm-Message-State: AB4q+uGODyrokghIoqKAqWqKvi6v8TrTVk24NzBYakbFpV9siMTnJDgn
	Qn54IiY1KidKgVWa4s40j/zs1EDdJBwQyR4VqLUgN441Uu9wBV5ZUkZE+IMyPF3XjkqPzoJHTh3
	BWKxkzvDXt4xuvNGrW2OavSecZodxQr2cXyGjYHZObFn/eGkiJdmiYtRyoKaDosU5Ylx+3un4gs
	TeCFUzBTPVBPEFq56W7j5qZ7rKrHN03bZsS2/oWJxH/BuruQkvtnmMFk574UVF3ELiDwtDEQ5w/
	zTh0J6DsfbnIpWKvKHzdPaWW/kXVTXTDAg=
X-Gm-Gg: AZFdTZfwzaN3K7jYKPYA7oR+rnjJPYrQjLBDDHU+0G3hoRBfks70iakTPfQeDt1KW6u
	nYRO77DrntFKp1loO1BqEejTASQ4007y+E2Gx0uWazz4Q4dk3RC9uowwQbiYBEKJuFS3wQsEO2Y
	ai0mAWFMDmxPGu/skQctbnYcGeNRyP4Prs4iRihJvBYo5MpXKHFMInV8bM/A3OGikaVMIZDBBDY
	P5hzFxLiynPR7rjS7g8ab3pqdr0IaYKsFy/bYpP8Jx6hwn9bEJwxLQpBYcRa5nKQ/gKqTCupkkg
	R9zH8nFhdK+FONhp8HOxRsGrVcUwUsmMzR5sSo6beJkdRjCsyXezi5Uklx3K01DgTHr981ZphAQ
	Wj9diLNOBIXT1PJDSVRXdSnv4IbDJ7QHZ9JtEvK1dUV7y3HClX1sNKUJ5VvPaaxjYh8JD4gqasv
	e/O7fMV5AAQlPh4KjKPlhzUOrD+PWm/qjB+NaP6s6sgPzAV1Q3zHg=
X-Received: by 2002:a17:903:244f:b0:2f7:55c1:41fd with SMTP id d9443c01a7336-2f772321142mr196609375ad.32.1798565108947;
        Tue, 29 Dec 2026 09:25:08 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f800f1a6f8sm2171095ad.6.2026.12.29.09.25.08
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:25:08 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso9171471eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 09:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565107; x=1799169907; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cKcmZmx2L8w+E41dsTzeKUOyhpCVElmHXehL4fyQAMc=;
        b=YVlX5CYw3ZRzW3fmhfH8aDxRu9OdjnR9hQ+Tp4NP+EcwRio9Kjm5fgfxWRkn6A8IuG
         DiQZbROeAMjeIYwsQOgmt3jaLyUAm2rWVyXJGSV4jqntoH1uGWJjrivIsfNd285zM8P+
         i7Hz45/aZL1zBwcA1cDw3ndzpatjLIYBpj85g=
X-Forwarded-Encrypted: i=1; AL+hErHHwrU5FgBY1f6Yg+dzLzqF2oI/Zh+oucstIkUTpbfwZ8adcWWOkOEHPgD9ZTTnaP7JYRrtD7FVe6Kq+XM85sh7@lists.infradead.org
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr33424186eec.0.1798565107069;
        Tue, 29 Dec 2026 09:25:07 -0800 (PST)
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr33424125eec.0.1798565106245;
        Tue, 29 Dec 2026 09:25:06 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm92978281c88.6.2026.12.29.09.25.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:25:05 -0800 (PST)
Message-ID: <fe714228-1686-446a-bc10-220665b1bfbe@broadcom.com>
Date: Tue, 29 Dec 2026 09:25:02 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/7] mfd: bcmbca-pmb: Add BCM47622 support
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
 <20261224073316.285601-3-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-3-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_092510_050175_83F61912 
X-CRM114-Status: UNSURE (   9.09  )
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
> The BCM47622 has the same PMC3 keyhole interface to the Power Management
> Bus as the BCM6846.
> 
> Move the cells to match data and add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian


