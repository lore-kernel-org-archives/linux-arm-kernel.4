Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FAC960A2619
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 18:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PeQCX1IN;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fxGZognU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HwOQuGvuSuvZ3xQX56k+3chmtQM4PHJqiS2AhbQejVA=; b=PeQCX1INt+f8YJ
	kO8FXtne5wtK4ZQIqe5Y4L2Y7J93yMYyXs8w2gs5qTRSsej3HvI8xb7/h1qX4DhClRnd4xjaM/lGt
	uw1mg/FB2OlUEvy7FNfVOEUgmTgfeMT+7DytHjEoRaMDBBLSnxlTVb17SxTS6KecvVU91R18i2SHI
	fDhJARzO+khuFkQmqYRYfveU5t9dxxF8qV0FVY8cgMCZKMZqwdV5X5zq5ydPN7sCDg9IXhD9Smtwb
	Zicp7aWbU0U4aYe78pwVRf2zJ336A55SZFqSl0BgRqQfPfrdCCScRK56Jucf14yCEUHSuXpqLDVmf
	5aQirHie07DSuAtimQ/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXc9-000000018DI-2A1U;
	Fri, 04 Dec 2026 18:02:33 +0000
Received: from mail-pj1-x1062.google.com ([2607:f8b0:4864:20::1062])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXb0-0000000186a-0Yvs
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 18:02:30 +0000
Received: by mail-pj1-x1062.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so663783a91.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 10:01:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407281; x=1797012081;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HwOQuGvuSuvZ3xQX56k+3chmtQM4PHJqiS2AhbQejVA=;
        b=ZiM6yQyabmshQtb4cEaaN5YTEQw8o4Gf6Bumpmtj1qV/GBcd4xz//z9klJLRIKLQyr
         o4EvoeLnXxAg1hv/UC7LjSD3sqrFli9DsNaJW4uqojPRwr/HzhhEdSzyI0KmIy1AD60K
         9xCxkk8DJr84EFQLCMcS7ae8o2ANf0SlmafA6SGcJTV/X8DQNlsm/uMhKKOn6iipef8z
         VwmoFYaE8j7TOYmGrEZyaibio7oa2kMxoWh6d11ew8SGrgqJOmht+vP2dvAmIO5OLNHD
         dxnsdIQPxsdEo6Gx8V4l2RAqkIHi+Q8kplprDdGV/5mpkGnlJ82BS2MJhf9Fdfb7rdeo
         xvJw==
X-Forwarded-Encrypted: i=1; AL+hErE0hcJOk6wE1Zups9+GAHz5e1107zDtKZDzETPNCdAHzfCm7ghGjVyMbwN/yzlr5wqugvPYVJGlPtisKb4z0Le8@lists.infradead.org
X-Gm-Message-State: AB4q+uEJgKSCPJJxtuls5fs3Qo00Y9Yfg7yLna3m9DW2Afg+COYZzA5h
	H6LtuM/jy6kyHJR7k7ixNPocaYYWH8JROtmSN2DsPyp00zhBw+/tkcpBplBpVIdg4LzSrdywTsK
	oldAGz/hktXsyAwbl6YX+OS0SZ0k3vplEilT0csDAoyz/aTFYoIfFV5fLL9pCfmkPN4FmtmqRYL
	v8qCbA1rjR5UtwlUPYtNPkQIxjLKmSlylSJb2bRxmma8hbg1kobadfG1320YfTmfpYZc6LlADue
	Wz5Hsxi3nAvX/pl3lqEJBUwpKMx9OZhxVM=
X-Gm-Gg: AZFdTZf58IpLJzYDLcKFB9XkXZzrVNgMitOPYEQ2v3xUWw72ScUT3tJAKHKwpJCZXhD
	SYFoE51jnbonEp525wRUVCJEnOCAgQOG4W+zpT1wAqswnKeGZgLLOe7bsW/7hs+JY7h94R4FEXX
	TfjzQlE51M3KXBDbCCO3ifUScwLCQy+QpB8W1VaqpMnJDQvPGcQfYUU0uJnP6pMmk4BlWhpbKQf
	Pb4bJb2ttspQtji6awG+Fx7DdmZtr/BTbetI3PYT8Rko3CKe32wdvb+cZenULPYlpvt/HlkPY7z
	o9ytbFDCX12n6Gn7Rt/J/70hYPwsROSdUbTulpd0pgbNpqSXlHo1VehwL7huo7cuke1tLetHoXF
	HW5E8K3cA2X/r4RYxwD75f44FdrGQMiOw6RldIkIN+xwpnMAgoEwW0oHza43yv5pBPxHsJftiC4
	7X0hJGNyM6+gVMwBwnsr1I+B0O5fhcQyfvqA8PCE/G
X-Received: by 2002:a17:90b:280a:b0:3b4:1621:ba5d with SMTP id 98e67ed59e1d1-3b5e0695e75mr2503528a91.38.1796407280986;
        Fri, 04 Dec 2026 10:01:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b6166cc85fsm8237a91.2.2026.12.04.10.01.20
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:01:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495af07676so164085485a.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 10:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796407279; x=1797012079; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwOQuGvuSuvZ3xQX56k+3chmtQM4PHJqiS2AhbQejVA=;
        b=fxGZognUY3ZXd2P1rczI/JRcnzE9u3o+rbdRUfNPcr1SA8udAW27dkCx7aTmFuNWU4
         AhT91m9cpnhRCU4jWCOYf+W8G44e31QYFVNZgvhXvC1Mb4fqwcgJIFdmaSQ+paMs0zyU
         j3OfQmecdb1srB31AhnUBryKqHVUIOj3aix0w=
X-Forwarded-Encrypted: i=1; AL+hErFO1hkVK4nYVQDS5X8/igGtpXD+UuleielKu/hNb1VTfrdagyNrfdLlAa3pRx2tepiava8ECLfKBSTw3Olq9BPp@lists.infradead.org
X-Received: by 2002:a05:620a:4010:b0:949:7bf4:3b47 with SMTP id af79cd13be357-94a82790e7cmr488855385a.27.1796407279170;
        Fri, 04 Dec 2026 10:01:19 -0800 (PST)
X-Received: by 2002:a05:620a:4010:b0:949:7bf4:3b47 with SMTP id af79cd13be357-94a82790e7cmr488845285a.27.1796407278477;
        Fri, 04 Dec 2026 10:01:18 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47cd33sm285976385a.11.2026.12.04.10.01.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:01:17 -0800 (PST)
Message-ID: <aadc4ebe-04e3-40d5-89c1-7ff9a948c036@broadcom.com>
Date: Fri, 4 Dec 2026 10:01:14 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 6/6] ARM: dts: broadcom: Add ASUS RT-AX56U
To: Wadim Mueller <wafgo01@gmail.com>, linux-arm-kernel@lists.infradead.org,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>,
 Russell King <linux@armlinux.org.uk>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261204151052.393800-1-wafgo01@gmail.com>
 <20261204151052.393800-7-wafgo01@gmail.com>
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
In-Reply-To: <20261204151052.393800-7-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_100220_059628_F0916CC5 
X-CRM114-Status: GOOD (  10.93  )
X-Spam-Score: -2.2 (--)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 07:10, Wadim Mueller wrote:
> BCM6755, 512 MiB RAM, 256 MiB NAND, CFE bootloader.
> 
> Working: serial, 4 CPUs, watchdog, reboot, NAND (read-only, stock
> layout) and the WAN port.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---

[snip]

> +/* WAN, internal GPHY */
> +&sysport0 {
> +	phy-handle = <&wan_phy>;
> +	phy-mode = "internal";
> +	local-mac-address = [7c 10 c9 e2 3a b0];

You will need to figure out a scheme to assign the proper MAC address. 
Can you use a NVMEM provider like what BCM5301X does?

> +	status = "okay";
> +};
> +
> +&nand_controller {
> +	brcm,wp-not-connected;
> +	status = "okay";
> +};
> +
> +&nandcs {
> +	brcm,nand-ecc-use-strap;
> +
> +	/* stock layout */
> +	partitions {
> +		compatible = "fixed-partitions";

At some point we will want a dynamically parsed partition list, does 
bcm63xx_part not work here?

-- 
Florian

