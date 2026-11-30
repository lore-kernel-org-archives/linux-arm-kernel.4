Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06D0606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NpaPI+IA;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FNGEa9ci
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x4+jz3ZjmNXRn6zuWFB/kmhgWyxPkf2fzpKHkCO4OgU=; b=NpaPI+IA7HjilR
	xsMViAUkATOTAF1Ba2Too2OlGW2UGjRj7TQja4NcDA87mdHTW0VlYHjqKny++hAQDTXT2Q6NQt5QM
	cyBkJ11bQz4lYKdB4nDXXPwg8u5A8a3piz0+rB/+2YLAigRwHSiME9dcAsBOPeFYW7DTl+J+XY/xN
	Y8+aXx4J3wr6+syVnERscRpGQMNWI6R/PgGqm9tYyRK2A9ziOW+mT3GJK9WqAQMBkKdncqSdwIwch
	zN5i3Ba1p/sS81BiSckpu3wZYQrQoXjvNtI71moj6naZM6EZubaTCpfnzCBUzT0L0ozX6tVViipLv
	nM4fW8F6LAgUnSP6RT+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6RL-00000005hBw-3cbM;
	Mon, 30 Nov 2026 18:49:27 +0000
Received: from mail-pg1-x562.google.com ([2607:f8b0:4864:20::562])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6RJ-00000005hBO-0ULZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 18:49:27 +0000
Received: by mail-pg1-x562.google.com with SMTP id 41be03b00d2f7-cdb9f760337so5762724a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 10:49:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064564; x=1796669364;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=x4+jz3ZjmNXRn6zuWFB/kmhgWyxPkf2fzpKHkCO4OgU=;
        b=nUtyMSoFIzIdNuSSnEMrCGA5ikpABNcm+jXBaqxLcTKojXP6uZW1iX4gHIwmpo6q9p
         bbsyd5McyD8B3sW/WCCo0e/uAbb9QCj9qsQlapbIbvCv2fSwSjIHNWXGxPkZfVOhRALL
         A+hzCFK2lT+gYZWhgxWROyRGoL/eaIuYiCOEiM0OFEn+BUE3ALLxcpwACSQFsGWL3n8N
         xA3qqHv3epAqnnaOsDVxhHMKbXxNT8uZQ9B0NJUyIGXxtRysSgbKK9vgPSiscd+WXgUp
         2z3ouMi9bZpOo2ITbRdt3TNA67aNlAJraTmiIU1VPeMlAh2rguvVp7NBA0xBDQIxjqm0
         yeag==
X-Forwarded-Encrypted: i=1; AL+hErGZzcjF7bNkl9gNVNVc+R0hsA8/Xh32kSTNjRZ84TzndyrGtduiYpad5hiTzTTKNF5MXSRIU5eWayqk4X+kCDyC@lists.infradead.org
X-Gm-Message-State: APuU4Z9SrmI82Hg/zqs7tTbu01ElG7f+VF3JIcgLrpmfp2areRVIFn0m
	GTwUx20W3pWYn07qk5q8K4aHtX+VLxOKbnyUxrZkniE1av4wn7rdMSUgNgEajvlB82uoJazZod7
	CmuXy+jhN9XL9+L+qp44vqenCDilrt17Z1CFFmT4NYM1XMf4g1dpM14BDnJ8BT3D2xr809wbrpR
	jUsg7PAfZ1SK556+2JQOYW0FKLwHXde2FTTnt0Dua71SLgkB9LidUO2KFg3l/Y8DjYDev7q7pbp
	BbaQQ008JLrJQ5RXUf6d2y9znLt/lJ2RJA=
X-Gm-Gg: AZFdTZciJGvhxvgBmaUJXOQdfStooYC8+xhkplNRZOwdCFGiJKvwvc+ay0hLqA05Z6Y
	YYGCfD+9D22/pb3L5svJDmSxbCfkUamCEFeU4TMF5JkO40AB+OrgEXaeIc74OCYiBJMphch0CW6
	MP3oH9P7glUzw+jtBTK2DgTYYVoL7QCPuIDkLJkbH6LbXRZAjWOaCIC0Lqc5AOgdOpLOXZoU8wm
	Xa6T+c8yoHmlKmRV66ZbdqY6WnRtS5KqOjkhcSnNHt60/DNV8EFAulEgCCVAqBaD7xpvtxuQL0t
	51GWgMBpXvcJGtWDKQBH3QeX2FOOtzWKiN93tFPWc0WSz1w/D6SFuqlzWT9hkByaya4xoYw/x+D
	AJJZ1xiEIAum+uYSfB38oIWgM9UVgwdc9fkFe2/VToYqvWRMT7MHr/e7Q0uwtFYz/3ri6KqWVsp
	i6PwrE/ses56G3dtX0BcZKFZR3pVaLlQR0widHHItCctk=
X-Received: by 2002:a17:90b:3c11:b0:3a4:7195:ecba with SMTP id 98e67ed59e1d1-3b41c907eb4mr21038888a91.20.1796064563650;
        Mon, 30 Nov 2026 10:49:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41cfb370asm11579305a91.0.2026.11.30.10.49.23
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:49:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a05b68f851so8579290b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 10:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796064562; x=1796669362; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4+jz3ZjmNXRn6zuWFB/kmhgWyxPkf2fzpKHkCO4OgU=;
        b=FNGEa9cisGeGn2UtvUGUCIbSElxdSAMpy/DXz4OTecOQZiplasIcWsaJ9MiEO9RaBH
         OiP3Q072QxSSNsC1QkuivR3Ag7LAwtDv31QodwcfBcPCNG9DshRou92oZ5rkah12qVfz
         pmTseq4MFTQ9czSFDB1rQ+syKUUzYcdRJfy14=
X-Forwarded-Encrypted: i=1; AL+hErEZ1s6ozMbfWKB0oUB2L6zht/VPnTPi7ynZXosmI17dYhmZ6rsy1ngYtD0UIhg/W8XrFis0yjOQkfW2dMlikUag@lists.infradead.org
X-Received: by 2002:a05:6a21:7704:b0:3e1:1faf:eb73 with SMTP id adf61e73a8af0-4014ea4c67bmr24983844637.38.1796064561954;
        Mon, 30 Nov 2026 10:49:21 -0800 (PST)
X-Received: by 2002:a05:6a21:7704:b0:3e1:1faf:eb73 with SMTP id adf61e73a8af0-4014ea4c67bmr24983830637.38.1796064561444;
        Mon, 30 Nov 2026 10:49:21 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d05782asm17600165a12.24.2026.11.30.10.49.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:49:20 -0800 (PST)
Message-ID: <3ecb745f-1d81-4f8d-90bb-2af00c8a99ce@broadcom.com>
Date: Mon, 30 Nov 2026 10:49:19 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/22] ARM: dts: BCM5301X: describe switches and use
 gmac2 as the CPU port
To: Rosen Penev <rosenp@gmail.com>, Hauke Mehrtens <hauke@hauke-m.de>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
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
In-Reply-To: <20261121002603.25254-1-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_104925_163667_9FEC6D10 
X-CRM114-Status: GOOD (  20.93  )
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

On 11/20/26 16:25, Rosen Penev wrote:
> This series describes the switch on fourteen more BCM5301X boards, makes
> switch port 8 / gmac2 the CPU port on the single-CPU-port boards whose
> MAC address can be assigned to gmac2, and disables the GMACs that a
> board does not use.
> 
> Patches 1-8 describe the switch ports on the RT-AC56U, RT-AC68U, RT-N18U,
> R7000, EA6300 and Phicomm K3. They also set the WAN MAC address from
> nvram, so userspace doesn't have to. The EA6300 and K3 get an nvram node
> for that. The port mappings come from OpenWrt.
> 
> Patches 9-19 do the same for the R6300 v2, EA6500 v2, R8500, WZR-900DHP,
> WZR-1750DHP, WXR-1900DHP, Archer C5 v2 and Archer C9 v1. The R6300 v2,
> EA6500 v2 and R8500 get an nvram node and use port 8 (gmac2) with the
> MAC address from et0macaddr (et2macaddr on the R8500). The Buffalo and
> TP-Link boards have no MAC address described, so they use port 5
> (gmac0), which gets et0macaddr through the SPROM fallback.
> 
> Patch 20 is a fix: on the DIR-885L the nvram MAC address has been on
> gmac0 since port 8 became its only CPU port. It moves it to gmac2.
> 
> Patch 21 moves the CPU port from port 5 (gmac0), or port 7 (gmac1) on
> the RT-AC87U, to port 8 (gmac2) on the remaining single-CPU-port boards.
> Port 8 is the switch's IMP port, and gmac2 is present on all Northstar
> SoCs. The nvram MAC address moves to gmac2 as well, and the R6250 gets
> an nvram node for it. Boards whose MAC address only comes from the SPROM
> fallback (et0macaddr for gmac0) stay on port 5, since gmac2 would read
> et2macaddr instead.
> 
> Patch 22 disables all GMACs in bcm-ns.dtsi and enables only the ones each
> board uses. Boards with a switch node enable the GMACs behind their CPU
> ports. Boards without one keep gmac0-gmac2, because nothing configures
> their switch and which GMAC carries traffic depends on the bootloader.
> Boards with several CPU ports (RT-AC3100, RT-AC3200, RT-AC5300,
> RT-AC88U, WXR-1750DHP) keep them all.
> 
> Compile-tested only. Every patch builds, and dtbs_check output for all
> BCM5301X boards is unchanged by the series.
> 
> An AI coding assistant (Claude Code, Claude Opus 5.5) was used to review
> the series, write patches 9-21 and parts of 22, check the board
> descriptions against OpenWrt, and draft the commit messages and this
> cover letter.

Thanks, I applied those to my "next" branch which will get into 
linux-next, will monitor and submit that for v7.5 inclusion if all goes 
well.

-- 
Florian

