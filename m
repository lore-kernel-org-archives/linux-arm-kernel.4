Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1D4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 18:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qV4io7/9;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gFp24PJI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Jz3r/ozFP/BdoLab6GDnH1aUuPk5p9GxYhuS0elzyFw=; b=qV4io7/98eP5SG
	Pr2j76dW7ACJvFIOUdeVbtRbRNIoRrI9Iri7J7AKw6mXE8/yXbzrW4rEzBgAgMXmdZv8HVH0eZ0j1
	3ODFKFuqvpRePwPZNII4ARXp/ft8o8H+LRNQVim5l4/VCYyGvKAGBCIBf4irpCxdbPYVtohBz47sY
	Z0eltSzWMk5OPSnvykHRwpHPjzkm0wzby8T/23jB/QLnhg82AYPBSJRkTbqxjF2OTQnQGDgmam5Q0
	TODF6dZzF0zJj91NhZRIPDgYOGd+CuEnoTcDKSnw+PCCNEfYO1xw6YK68YcLnxGv9H+Y3goDtNy3i
	QsP/m3hDaJOa/CFF6HGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAhq-00000008VYb-1QDh;
	Mon, 14 Dec 2026 18:23:26 +0000
Received: from mail-pf1-x463.google.com ([2607:f8b0:4864:20::463])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAhn-00000008VWk-1ncT
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 18:23:24 +0000
Received: by mail-pf1-x463.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1696268b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:23:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272602; x=1797877402;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Jz3r/ozFP/BdoLab6GDnH1aUuPk5p9GxYhuS0elzyFw=;
        b=SSvv4Uk/7vJO2hdugF6T0Dz5iMkx2Yiio2ldB+y10fMuUUQOktpYIqestS61ueaM6a
         sdyL79ZdQvSvbpoRvn8EC6d5O+rB+0MEOwWLxwSrFPvYJ4SZ75/Z3zsw7eS843mIQEK3
         jmAP+8mqJdet9uDm0onzk1MtgmqIEBKAtsWrJSjwwzDTYYYBftTieQpTi76hANibn4NY
         fnUFk3fft4x040nwmSY3R2bm/j6WdZgMz6W46BXpuxOujtj03IrGyGmMA2a1mtKQ48vx
         TJ8oVXbHGaMIpb9/P7TwL8JBaBQZuMxQVb3siKpj1oYL+B1+itrph1jpEdEGoKn9DFFz
         IFDA==
X-Forwarded-Encrypted: i=1; AL+hErFx4F3ne848SaUJ2P5lyRq57l9b4J8bvHXZInEcdF7ShQOAFrhtBE6EGlhySFt58P9bMcJWEo9BJNc0OK9JKD7j@lists.infradead.org
X-Gm-Message-State: AB4q+uHZkPsty3/VNYjrLgBGU17MvufgPbzOjdS5HxBJfci2yFJhJVtE
	VjrpVBBA6+0FWd4iIBxZt2roYaQ5/NRNeaCvQdQ3MOuH+VjsWfW8ZDs7KL7nqKP5VqsfhUsvpVB
	EAfO0DdtzYgVUTPeHehXYQPhGWsMv5GkiAVsdbiEMuvp8sTjimPQDLpdUiUPeekaA5ktilPApX4
	XjIIPi8I6HLHdTJUmGITggXgHp2s1oaVYRMswBgt9nlvt2WAmNS5U2pcqWZ3+7ziguIQzT615S6
	9wrrXT0lLnal4+1VttG3XvifKVTbe2gc6w=
X-Gm-Gg: AZFdTZfIhRE8KKdYdLcKxDBDQ2RX7Yl2B7mo9VPT04otXYwxVFX2yD6gvpdgp3dKgWX
	/8nBxREIwYj4AKc2wYa1i3qqyq7OlNHgL76s2zq/i3sS+lvNoQ+M/i18TWO6FuQBiSPW0DnZfVZ
	4I/DudanIlsBu59iAvbKI/5Qd8Qg++c/PNMutygdqs2Q5v0CopaDavMsRvdr9kN1AW1oKQrhR1k
	Qsvlp6JhUEsGXD+qgraT8ZHTWGKHU9yUaXrW7omPoTO6YIYtrG93T4t40LaGs3lEFMu8xpFGQbd
	7LvXAq4+tXiCxKsjjnwKArNE9lJn8dX9GpXRjPjWnlvbM8yGgTqAAgj1RbxEISDIcLXIlmXU7Mg
	C0hkaAyBOyYbZZ0nEJtaRtSVaSJWFCzY5xQf8KozoZlYcSJ1sx596xkJmywST8lN+TzVcgOaf54
	4eJyxv6F3n1uG8qbo5H8o2NuZHIuPZCiE2yfXz+vxT
X-Received: by 2002:a17:90b:4408:b0:3b1:bee2:223d with SMTP id 98e67ed59e1d1-3b8e072e049mr6153598a91.53.1797272601876;
        Mon, 14 Dec 2026 10:23:21 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b92b5b61efsm269241a91.2.2026.12.14.10.23.21
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:23:21 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b6202bd4a2so1265477c88.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797272600; x=1797877400; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jz3r/ozFP/BdoLab6GDnH1aUuPk5p9GxYhuS0elzyFw=;
        b=gFp24PJItnV8tWdWVZ+oLQ4CFPk9QS+RM4Bvc/kU10sKgpRNIws5dwyWdsihAc0TMX
         dK3jkdEDcMZkV7ntMbPRPk1jeqPbxglV1vmOkYDpp86DYPiI5RcJpiAFd4QFRd1eimiW
         7T/8Y7lXGXPbDJX8vtwncXiIF/Nn5SX/KaoGo=
X-Forwarded-Encrypted: i=1; AL+hErHqrCL83OOm3dQkhMRHfVpdrVkgdtq05mctk7TOXyvlE3pY1fXXpoJu7Um0qzO4YgR6dal06OtAQ2p86zmxXymh@lists.infradead.org
X-Received: by 2002:a05:701b:2214:b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b621c0cf14mr6299078c88.39.1797272600021;
        Mon, 14 Dec 2026 10:23:20 -0800 (PST)
X-Received: by 2002:a05:701b:2214:b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b621c0cf14mr6299037c88.39.1797272599025;
        Mon, 14 Dec 2026 10:23:19 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b77c3f5e17sm2566348c88.1.2026.12.14.10.23.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:23:18 -0800 (PST)
Message-ID: <42d2aa00-5e21-4079-891c-0e3b1d863a8e@broadcom.com>
Date: Mon, 14 Dec 2026 10:23:16 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>, linux-wireless@vger.kernel.org,
 Arend van Spriel <arend.vanspriel@broadcom.com>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
 Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, bcm-kernel-feedback-list@broadcom.com,
 brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Grigory Morozov <negrusti@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_102323_522925_B041DBB5 
X-CRM114-Status: GOOD (  25.42  )
X-Spam-Score: -3.7 (---)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Wadim,

CC Grigory,

On 12/13/26 03:33, Wadim Mueller wrote:
> This RFC adds brcmax, a new SoftMAC driver for the two 802.11ax d11
> cores (rev 130) inside the Broadcom BCM47622 family. I use the BCM6755
> in the ASUS RT-AX56U. Slice 0 is a 2x2 2.4 GHz core, slice 1 a 2x2
> 5 GHz core. Both have an ACPHY rev 51 with a 20704 radio and sit on an
> embedded bcma bus. There is no firmware CPU, the host runs the MAC
> like brcmsmac does. The vendor uses the closed wl.ko.
> I wrote the driver from reverse engineering of the vendor wl.ko
> (disassembly) and from register dumps of the running vendor driver on
> the same board. No vendor source code was used.
> 
> What works on both slices:
> - AP mode with hardware beacons and station mode (one interface per
>    slice)
> - HT, VHT and HE-SU (AP only) rates with minstrel_ht, 80 MHz on 5 GHz
> - A-MPDU TX, RX block ack, one TX fifo per access category
> - hardware CCMP keys, multicast after the DTIM beacon
> - channel change inside the band
> - hardware TX power control with the mac80211 power limit
> - monitor mode with the signal per frame
> 
> Not done: HE and power save as a station, MU-MIMO, OFDMA,
> beamforming, radar detection, scan of the other band (each slice has
> one fixed band).
> 
> I tested it on the RT-AX56U against an OpenWrt station (MT7981) with
> WPA2. TCP through the router: 5 GHz HE80 2x2 about 375 Mbit/s up and
> 275 Mbit/s down, 2.4 GHz HT20 about 98 / 85 Mbit/s. AP up/down,
> rebind and kmemleak loops are clean.
> 
> Firmware: the driver needs brcm/bcm47622-d11.bin. It holds the
> microcode and initvals from the vendor wl.ko and the PHY and radio
> init data of the vendor driver (as op lists for a small interpreter,
> not as C tables). The format is described in ucode.c. I build the
> file with my own scripts from the RT-AX56U firmware, but I can not
> share it. Arend, would Broadcom be open to put it into linux-firmware?
> 
> Questions for this RFC:
> - Is a new driver below brcm80211/ fine, and the name brcmax?
> - Is it ok to keep the PHY init data in the firmware file?
> 
> Structure:
> - 1-3: bcm-pmb power domains for the two WLAN slices
> - 4-5: brcm,bus-axi binding to DT schema, BCM47622 WLAN subsystem
> - 6-13: bcma support for the embedded WLAN bus and d11 rev 130
> - 14-15: DT nodes. They apply on top of my series "ARM: bcmbca: Add
>    BCM47622 and ASUS RT-AX56U" (v4), see the prerequisite IDs below.
>    The other patches also apply to net-next.
> - 16-25: the driver, split by file to make the review easier. It
>    builds with the last patch.

Whether we go with brcmax or another driver is beyond the scope at this 
point, let's focus on getting the bcma patches, pmdomain, dt-bindings, 
DTS patches into their respective trees. Meanwhile let's continue on the 
side with whether a new Wi-Fi driver is required/desired.

Thanks!
-- 
Florian

