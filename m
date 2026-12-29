Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B9B606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 17:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yxEkm6ER;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HdLOjBmn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=; b=yxEkm6ERwow8yo
	AKNlLo1wJv9lHvGvsGNZAwYZVnk1OR4+x1I1pvvsvObUpulOW8uP3DKDmSmYIPSp/Q1V6BwumybDN
	3ndq4Cau6dVCfcMCXAdgeeJxWQ06EOl02jwplYPeWN2lCKmyPIPde8S0evGFGudmQ5wkViFS6oYcB
	EO+2o92CoKf07vpfFFRBVh5KeWqfAeBmGCGJ/nyN+nQRumSclS2d3YXIEiCBL8WAyh6+pd2sE8YB4
	TdZ0RYd+lqh6qidoFeuz9gCS2tNx2MgMty5GFuYykYBzQpBRpqsyoWDuJ4/GIZppeHDmPne/YgxBH
	atD2Tk+rvVdYHFzvVuHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiawO-00000004LKW-1GmV;
	Tue, 29 Dec 2026 17:24:52 +0000
Received: from mail-pj1-x1064.google.com ([2607:f8b0:4864:20::1064])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiawL-00000004LKB-0x34
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 17:24:50 +0000
Received: by mail-pj1-x1064.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so2992448a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 09:24:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565088; x=1799169888;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
        b=wmQrBNE+9FHLRbISx/24kzTktJ26zvN0S1KhjUuMN+72mXQ8juC2CMtTCLTFEDKWtV
         2bX8REXr7yUchoPNVss7iwOA6nvTIBi3V22eyo6dHAeJ0vcFDAuFpOJ+fJYUkzndZgrv
         35ooXU4RXATZy6ucEFmH9ZHZnYfg5LjCozqLPkguMNHm7d7ON1UgQRh3+1IyZgXOLRH/
         hg8bNHteNxy1XEWcGGQ7L8c89NC5rg2QGrw8W8tujYdz9+RV9vzC1mY8wmzp6SxtAiAf
         7EbfQ7pxkfEWESVGRKa+P+kj6PqTSj31uRZL+lMt6iOPRhPotbAse1i+2zMHjuaFCWde
         aeBQ==
X-Forwarded-Encrypted: i=1; AL+hErFi9ZmYQYZBtiLIHml6MK8va2qUf73gwZK4OpYx3WchRGGFMSsY5XPZfoZ6ve5ZqKhWi86PdNili7GnFaKFdrwW@lists.infradead.org
X-Gm-Message-State: AB4q+uEIplThDZGs7u93J0D9Vz0Ad8hmsKkIGDS2yuLjh9E+sBoXMYBX
	PgV8TSYDW8D16DmWZ0P52aPqhcIUSI0WKsH2HruoPeoMdegaTvH3kGmzU8f3g1B2kIevCWZ1Wgc
	jLMjeGMLrSXsa1mHXF707Z+FOHEJ2Pg4Ppxv70DX57x8eMDQvlYmpdPn0XmRjlu9cL9sZeYZ3k0
	Un25PaCQHjh8xVeHJnfI/l7jR1TQCGLz6E3sYkiu7jrCJQXxgpJhZb9DDKtfUwjWY8Byi+B4RUs
	vNgbnMS1X4D5FAms5pBEGrPIDsAOjNVNrA=
X-Gm-Gg: AZFdTZcMiCZN56L6ZBLkwz/OYtAL5MARaBJtOOkfLUDfhIHRVzwGZ0wi7+PGP0wC/Ko
	yPKMB4DEby3I88gcOF9kkx6kLkPZXu5gv/e2UNKLFvKZnr+344pF+424QTXQkU1DFPfhXBCfPWB
	MngxeJAQ8cnaOxskJMGOelj4N7QESfOuywVRtiOGpACTAJvgDTUXXbXgJHYqP/E3canyVb86Z/j
	M2Dlhx4MGFomFekcAUw/lZYEvzmLNYE3f9QN37x2VxCeaGrOms2LJSlgp4Autsc6ao+zf3fUNd0
	rbDfCKyHyUXgEHQUDUrlaWWfaEvFfdILygT80TPYha0sWxW/D2W80hPXJBiBgLtyqu9XiKqib54
	wVwusfiN72pCXXBP1pVBCiTdslvfdV/gsbOwJSpenX58qe2NUKpLKhOXoxfOUF1LxM7aaAQ/5A9
	gLmNfQsJA+XR/kQJCenEdV3BhXQbvMp2SeKDj6gxqPbLlfKH5Sm7HarA==
X-Received: by 2002:a17:90b:3852:b0:3b8:ba9b:d4ce with SMTP id 98e67ed59e1d1-3bbbbbcae9amr17600847a91.58.1798565088134;
        Tue, 29 Dec 2026 09:24:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b6ffc46fsm22267276a91.1.2026.12.29.09.24.47
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:24:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso9327063eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 09:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565086; x=1799169886; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zK82UuQ3n3MCg+URRyYFuvEvTbC3IFd0zuycJoooYyU=;
        b=HdLOjBmnD3oTwk4svsO3Xk2YTfDoh4+iDwpDMLGOWPJV6j43VoMITteBrt+7n6eIFA
         /SiMb9/fjQAtSH+R2CzQnqKZBaxrP3gCLkQoDzrZ0CGhsh926PP2mlF1p4lOCTL3RlRp
         QS1Wc9v+osUWVIxzTPslk7W2/joku7moTeN3w=
X-Forwarded-Encrypted: i=1; AL+hErHxKwbPpt8pBb5LVsLQzJ+tax+g+gA3XBX9VXOSqXKQqCNR/zYa1uQwb2i/uct1mJtwEZON8aD3vLrEC7dgKbKT@lists.infradead.org
X-Received: by 2002:a05:701a:8157:10b0:1b5:b04:139 with SMTP id a92af1059eb24-1c9ac57aa6dmr22032232c88.0.1798565086554;
        Tue, 29 Dec 2026 09:24:46 -0800 (PST)
X-Received: by 2002:a05:701a:8157:10b0:1b5:b04:139 with SMTP id a92af1059eb24-1c9ac57aa6dmr22032191c88.0.1798565085872;
        Tue, 29 Dec 2026 09:24:45 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm92976535c88.6.2026.12.29.09.24.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:24:45 -0800 (PST)
Message-ID: <41ded3d1-9f1c-478b-ae10-821ce2d11b01@broadcom.com>
Date: Tue, 29 Dec 2026 09:24:41 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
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
 <20261224073316.285601-2-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-2-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_092449_275046_E78F53AD 
X-CRM114-Status: UNSURE (   8.61  )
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
> The BCM47622 has the same PMC3 Power Management Bus as the BCM6846.
> 
> Add its compatibles, and BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian


