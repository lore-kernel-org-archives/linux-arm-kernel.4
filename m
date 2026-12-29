Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA064606A69D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 17:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t1PIQD8T;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S6CNcyT7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qhr1Np8jMPlByTHqsWRgqyL5dqiYQKe1K9wf6EKQilw=; b=t1PIQD8TWnsigc
	mnolV/xgakePNUiNJMp39US4TegJyg27YIaH4mBe5MJTbk1gmaQRgB0Vfb8923O3o1pu5WT0ccmhE
	he1jHYnC0xcrNly2XtEkgmZWxH3a3opdM06Dpu3uZtjz7sJ1YUAgvhn8z4eIAn1shu6A37FSoZ5dg
	ZMEBNaqxW/6yZiGcWAVljuteR80JLxRWFRMLR/x/XWzS4+BlLE5PA7K1svu/EVNymwk5l4d25OUZV
	+dRm++GJ0miBT3iQW3D7rSSJjhLxDogPGpEojsoZsXuf1CsRGnOlteLsH5OX8LBA8TynTvPS55nHH
	405z69xqrD2J3gtsxTFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiazD-00000004M6b-3Qw8;
	Tue, 29 Dec 2026 17:27:47 +0000
Received: from mail-pj1-x1062.google.com ([2607:f8b0:4864:20::1062])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiazA-00000004M5i-3xlx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 17:27:46 +0000
Received: by mail-pj1-x1062.google.com with SMTP id 98e67ed59e1d1-3bb73499772so4169547a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 09:27:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565264; x=1799170064;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qhr1Np8jMPlByTHqsWRgqyL5dqiYQKe1K9wf6EKQilw=;
        b=M6dCmkD3rxZZ3Cerh/H7hg7Oh5SrRaeWDR2d3OnNiAwWjksYTFgOxsyGcx51lRFY4G
         Jt64aPlTMiyJx2iUlRcbqCWiU43wOXj0MswbB8K0BgULUc0TWMDFLgw2m92gyjHL3pAH
         vmmRZGhd1cbMibno/hwR4VtWj7604k1Fz9JZqPSP/iOBtOwWmxQrb1WNHD7gCSAsZ1vn
         An1lZjq2uMavv9HmQF8PE1kIwv1IGbTixzp6p739AyF6k5ZLBSORWatMRKjXL9eWqZQd
         KsWgRM5gF4aYdrK4mvbSh6Wj9zlJ4efEAbeboYsCwZvgyMHWuooY+xct6qcA63xtmhLN
         f+Og==
X-Forwarded-Encrypted: i=1; AL+hErEzpxnvgOOS2yRFqtN6o6YmLVFe9zNzuJgrZPsXhtsROgFhgXUxZXepS+EeXY4vZPVwoev12VkCU5K8BTZ3jNUC@lists.infradead.org
X-Gm-Message-State: AB4q+uGcSIUTjdMmYiavoIrZsF5K6iwQ+QZD7Ubv6E7GVe1GZfxyc96n
	PLF0Osg3TDnTpwhjtL+fAr/zy4j2+e6fHJG/7mH5kruWrCyy4jZxxvEqcF5/vd1sTdlVUrxe5UY
	EACoJsuC6+V/xtjwBXpPnt+qfsZne0dPjk7QL6I2eSFHZ9tmT9B09vpdk420B8644SpIdD7aoAf
	zr4Cm4JgiJLwHCt4wRsl47sHwy7h/NAII14S4FRQbJWcuDIzngv7lwn24vbEju2LACYN1eiwSu9
	rcIYpPWypHdmDrdSBVKPGhroiYz6hKKPps=
X-Gm-Gg: AZFdTZcCxLGXb5yqKEmAOZtXmoeeH5Vnvs+lQdSelieITSA1vMu9VwrNSxt1Zgcl4xE
	1efwkK/ZFnLFZa6SFiDt2dNZeJVOHm38qB/NgD5tJ7wnze/ah7ZR90uO5RVBcp3xXn2Ug7UU0zF
	70ra/X7xBrEOz0x2CBAd1aiy8W2OdrMz4mLhed7DY2KclOQ4UhvAM7DoAVvXoh0VMfN6G3lKYRz
	Wd7gbepe0R5+dO1l6XGMzGgewUO8anR9LL+IvEKXomCnrFB416uNiGLw9kSQABoFSYVp6SceS40
	inxL+1E73WXqhBYehwMJcZjc0ziA9iombHXe5PRD4Wp3tqFBLjg2gaG/fp5SmMryR6iH6ZBoO3W
	MuCru8vE5H99Nv4CKyEnbAhRmr2jq0dTyOLNA4JT1OQITLl9q9YgxNKIPSsygIvv9bj+3PKe5Bk
	auJgc65/4g/eRg1xKhbrLet4cfkrW+vQgTYLcL2oQuRyQf9iA8
X-Received: by 2002:a17:90b:4f44:b0:3b9:5a39:fd2b with SMTP id 98e67ed59e1d1-3bbbaeb7d3bmr20196244a91.9.1798565263855;
        Tue, 29 Dec 2026 09:27:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb730ad631sm20219309a91.0.2026.12.29.09.27.43
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso9106074eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 09:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565262; x=1799170062; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qhr1Np8jMPlByTHqsWRgqyL5dqiYQKe1K9wf6EKQilw=;
        b=S6CNcyT76E/EWXXM8wPbwAnOvUER3jhxItucXFsJzjUMX1YHnD+Wnn8yKbSJx4Tl/S
         +Gicl3xtmxpFuh3cJndJy34HBt/GjLAjS+y1ILQuIB01+t5qzaj/cWWXZ0TyX2QYFmgM
         Qjw2GECYwt+U4R0mrjoSOtGpitD75/FQpthDE=
X-Forwarded-Encrypted: i=1; AL+hErFVMgLCUqjYxSEfcxMGa5q20ROhgESLPhAg0N4Y/6g9HRzy2mf9TCvjnT9IP//Rd7rnDbc2ifa9keDujbX0zIUH@lists.infradead.org
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr33446870eec.28.1798565262220;
        Tue, 29 Dec 2026 09:27:42 -0800 (PST)
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr33446821eec.28.1798565261491;
        Tue, 29 Dec 2026 09:27:41 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm79041007eec.15.2026.12.29.09.27.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:27:40 -0800 (PST)
Message-ID: <a5443e01-c444-4437-ab02-729f94488006@broadcom.com>
Date: Tue, 29 Dec 2026 09:27:38 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/7] hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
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
 <20261224073316.285601-7-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-7-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_092744_994994_60458958 
X-CRM114-Status: UNSURE (   7.83  )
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
> Move the bus and device numbers to match data and
> add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian


