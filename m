Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5C2606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 00:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GaCVPUz+;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WxPavjPL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uMMhGA4PKl+kvh6r5bxJqTtT559ztC2wbYBShFi/GUM=; b=GaCVPUz+fO22qQ
	1x37yevIznUgBO0uvNAn/OQNthN818+rpVudaneNSRrh9YtSq5nzMsta3Z4ymeZLQcFEaRI9MEBel
	bbtJ0Q6+SIGpk3jovnOPsvxLmLkOvpZGD9FkWfaebkoBFbTZ4W8gQ0kwtF+ECGGsgK/BBpaNhAc19
	ytIzREETxDZyINm2oGAG4fPXgutiUMb9+USbbiIKg1CRrGUU7KjwY5hZBURircBEHJDpdx/Yv6giF
	OGvoHYKl7xATJA4DBJtjTkmwZwb+E/mXBYCzNOaKm99HLk+K3j4kjK7bJ5gmvFlhSZEvJtYI90G20
	MFZ65kIMNcCsxyq89g1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYuHF-0000000D3SE-05Wx;
	Thu, 03 Dec 2026 00:02:21 +0000
Received: from mail-pj1-x1062.google.com ([2607:f8b0:4864:20::1062])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYuHC-0000000D3Rr-1GSq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 00:02:20 +0000
Received: by mail-pj1-x1062.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso7395009a91.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 16:02:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256137; x=1796860937;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uMMhGA4PKl+kvh6r5bxJqTtT559ztC2wbYBShFi/GUM=;
        b=DYRsXqUiP48XWVhamlvifwhAh/2vWjcisu0Qk4SUpVNiTbzIH6Fde4j5/Rqn3icWYM
         NHsvosLwReKuKLSFIgTwDmp3mm22f+1SloW1RgyxdUWVG0fXBIGjIpC+AupX6JU0pO63
         rIN7ObYEplNAE7pJ7034LMucPh5Le9Flfs2AFuVtlcqcrAQz41vUPZqtNvXcWdeY4wZG
         Lgj6xK/t5JvzslyAsBl/66Up29+HrI0rMW4c6MS8KK9DG4jEShA4AimKjCnNFEOcQRWI
         9wm9H7LttPzWO5GwKxwtNZT2CxS5vts9NOY2zFIsExT8dyUVj/WKk2YovKpFCyQwn25I
         QgGQ==
X-Forwarded-Encrypted: i=1; AL+hErH8cU7dbSn+sLgLNkRIw0/l70Y86QLjDxL7amZctmE9k8D8VX+muoLlJ6ZvdTYwakAoWvntMQXkXxTrhEOYVXHe@lists.infradead.org
X-Gm-Message-State: APuU4Z+2gXLdPObihN9GUcCzzqPOfyrA2GdN3f157QKAlNim4QpJpk8h
	SvXDL/ECg4KJt4z94n7VqFvw7zCkHfbDMMBljOXT02he8MgiU+aHDWqWaHb/41mBWoQxKqw3GBo
	LKELK9XKpvSYuUhhdYWiSfNH/EwakVXuwr7l4rFYZsp0UxUZz9F2fkEOfIheTjVf8poJb4xKLID
	/ud28UwZg+h+BxRDWArx/kL1GCelqANk8eRb7kNBHzyOwQuZmOfdNdsQlzQXROuIGgwYFerKiJm
	2McPUy68c6q5IWFSlip2ieX9/xk8VphePo=
X-Gm-Gg: AZFdTZdobqLQ7M9DscTgxNEHzHDL4be10C+IdTtuKAsbzE4WSeELX3u6Ty7KaQPmLhL
	ckCmSNAqkHdujA1XWdXkHrMnH9lp+GPEfHgC4zcv8okC+h7/0Alm+q1y09jK0jyNSS+s4+5QKTI
	dqYtCB0FZ1OEnMY+t8IHJ+S94zKEc/tcsLuHNiGLlc9FDYeghnHXg4VTzJWUPPsnwOIPy0oCor3
	4Nto3UyzCDwapN3545NH+EApSInZqnXXgi6fRK8rf6bPfkDbPm1p+y2ojfeCUNKu6mtwjVDr7IK
	14I8SsSyUpUVe1i1Odh9UooSV5SVQWCNjyCyTZ2AJ15D0+TSdL1DK9OOzi9cmLINNoupNcgLVKT
	iL/474z+alNWlrmUIYzENRFo7aUFQ1mlh+PHlIakunstwCUzuzzRuU6AFtcwuljbgsoM7qB2mcV
	ux7hD7He14ztbR8OJWjHVtNKjKHpgfZThG32JwIYF2vKQ=
X-Received: by 2002:a17:90b:2cce:b0:3b0:aaed:48d0 with SMTP id 98e67ed59e1d1-3b41c94ff49mr43079481a91.37.1796256136599;
        Wed, 02 Dec 2026 16:02:16 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7629112sm623460a91.2.2026.12.02.16.02.15
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 16:02:16 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5363fa3d3e4so229744001cf.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 16:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796256134; x=1796860934; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uMMhGA4PKl+kvh6r5bxJqTtT559ztC2wbYBShFi/GUM=;
        b=WxPavjPL7ANtUpD3zQIBTufXLJ/yW6f43Jt96DjfIxIwVo6p7q3s3TmKsLrHP9KfnT
         gS+X6/J0Ht0DR8+Mu7cmMRNdoYURdHrQkCkFs+Z/Mapw0Mm7rumLdM30yIR52n7DvxOf
         vvBH6SgqVZu/YNueE5MduGTuNMDbACSuH4ec8=
X-Forwarded-Encrypted: i=1; AL+hErFGpRwHlE7HfYo2mEQy/c7FE1jIxFXXi0iJ+/6DptnlRhKdFtVBv4JNjTxeInp9oSDRiVXAhHf3QGgTb9YQQJgu@lists.infradead.org
X-Received: by 2002:a05:622a:1a97:b0:54b:e2e4:247b with SMTP id d75a77b69052e-55d76ac6897mr814568261cf.59.1796256134231;
        Wed, 02 Dec 2026 16:02:14 -0800 (PST)
X-Received: by 2002:a05:622a:1a97:b0:54b:e2e4:247b with SMTP id d75a77b69052e-55d76ac6897mr814567861cf.59.1796256133803;
        Wed, 02 Dec 2026 16:02:13 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e040a5cd4sm55187931cf.10.2026.12.02.16.02.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 16:02:12 -0800 (PST)
Message-ID: <cb02123e-daff-44cb-95a8-46543c0de0a3@broadcom.com>
Date: Wed, 2 Dec 2026 16:02:09 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/22] ARM: dts: BCM5301X: AC56U: specify switch
To: Rosen Penev <rosenp@gmail.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <zajec5@gmail.com>
Cc: Hauke Mehrtens <hauke@hauke-m.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
 <20261121002603.25254-2-rosenp@gmail.com>
 <35b78c18-a89b-4489-b69c-e1ffd8b96fdc@gmail.com>
 <CAKxU2N8ai3fi5tsuf=uVebm8eTH-kM_s41PenJBJhLS72rm0YQ@mail.gmail.com>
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
In-Reply-To: <CAKxU2N8ai3fi5tsuf=uVebm8eTH-kM_s41PenJBJhLS72rm0YQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_160218_413240_ABB5D9D1 
X-CRM114-Status: GOOD (  15.34  )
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 15:45, Rosen Penev wrote:
> On Wed, Dec 2, 2026 at 1:15 AM Rafał Miłecki <zajec5@gmail.com> wrote:
>>
>> W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
>>> Add labels to clarify which port is what.
>>>
>>> Also set WAN MAC from nvram, which is offset by 1. Set in dts to avoid
>>> having to handle this in userspace.
>>>
>>> The port mapping is taken from OpenWrt.
>>>
>>> Signed-off-by: Rosen Penev <rosenp@gmail.com>
>>> ---
>>>    .../dts/broadcom/bcm4708-asus-rt-ac56u.dts    | 37 +++++++++++++++++++
>>>    1 file changed, 37 insertions(+)
>>>
>>> diff --git a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
>>> index 708599f8c4be..574fc4f76e75 100644
>>> --- a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
>>> +++ b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
>>> @@ -106,3 +106,40 @@ &gmac2 {
>>>        nvmem-cells = <&et0macaddr 0>;
>>>        nvmem-cell-names = "mac-address";
>>>    };
>>> +
>>> +&srab {
>>> +     status = "okay";
>>> +
>>> +     ports {
>>> +             port@0 {
>>> +                     label = "lan1";
>>> +             };
>>> +
>>> +             port@1 {
>>> +                     label = "lan2";
>>> +             };
>>> +
>>> +             port@2 {
>>> +                     label = "lan3";
>>> +             };
>>> +
>>> +             port@3 {
>>> +                     label = "lan4";
>>> +             };
>>> +
>>> +             port@4 {
>>> +                     label = "wan";
>>> +
>>> +                     nvmem-cells = <&et0macaddr 1>;
>>> +                     nvmem-cell-names = "mac-address";
>>> +             };
>>> +
>>> +             port@5 {
>>> +                     status = "disabled";
>>> +             };
>>> +
>>> +             port@7 {
>>> +                     status = "disabled";
>>> +             };
>>
>> I bet you did this to make Linux use port 8 (that's what we did for
>> other devices). It's incorrect though as port 5 and 7 are most likely
>> usable as well. You shouldn't disable those.
> 
> Yes. using port 8 adds functionality. using the others in addition does not.
> 
> Multiple ports are currently unsupported by b53 AFAIK as there is a
> difference in tagging.
> 
> See: https://github.com/openwrt/openwrt/blob/main/target/linux/bcm53xx/patches-6.18/702-net-dsa-tag_brcm-use-the-regular-tag-on-other-BCM58xx-CPU-ports.patch

The tagging format is you enable the flow accelerator, see this
patch set: 
https://lore.kernel.org/all/20261201182227.3990791-1-florian.fainelli@broadcom.com/

And in fact, we will need to use port 5 for traffic that cannot be 
offloaded so we can keep them enabled, just not in use if we prefer.
-- 
Florian

