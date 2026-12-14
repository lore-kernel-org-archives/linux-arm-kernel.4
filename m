Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBD8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 18:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RTFvOYoW;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hx68Ty79
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=33UfEeWFkOSSuLYvrulEiL08ZXTyJAMtcE9JpUR7wKQ=; b=RTFvOYoWc1+PKT
	TXyX9GInCbdy+cT8AypjeS8vSpixugrDggRhWUUMMwRiRqwB/GJzkSHPwVNnfGfMUuJIeiYMXo/BL
	9MTqX14R70y0L/ScXjIjfd3UiTzpcO+wiAZzBQKi8uiptAAOAJTuw6l5PUbAcHuV0lcPgxgmBVZLB
	CqyU8PCYR+HiW1ScVTqgMoEvNgH/BvBiJk31/R4Px0sfRPzsvLBWk4E/q1mzFhfr/poiFIxNSIu2N
	jT/FzjHe6mwdgid2nrJSWiU121r32pxmH1xrMCE+ggWelVsC3GkGwqNAdmfYHXXsVY9Q+BJ9ge9Wi
	d3SGHBsgm2nSnIRwF8tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAlt-00000008WeF-193U;
	Mon, 14 Dec 2026 18:27:37 +0000
Received: from mail-vk1-xa64.google.com ([2607:f8b0:4864:20::a64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAlp-00000008WcY-3V0z
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 18:27:35 +0000
Received: by mail-vk1-xa64.google.com with SMTP id 71dfb90a1353d-5f17ac6b797so2001127e0c.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:27:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272852; x=1797877652;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=33UfEeWFkOSSuLYvrulEiL08ZXTyJAMtcE9JpUR7wKQ=;
        b=jKbEBuSMIC6SfTJ21Zv5gJmz5zugkNGJesCIfQAc+eYAOYQtXS5s2UqxJENWBRvMR8
         7SZvH1Jet2Kc/qjD6lnclsyTwGlmJzkG9MhZ7DAfZrpBOq427dXpUDabGYCDk3n/98a+
         NjMsH5d7YLEq4AH6Vsal0r0GFmgQ3AgcuimwxGwO3xcAhtQ7ZwRM7cWdhCjKQfmEMLwL
         d6S+uXcXpt2Hr1ucElH1uwhUMzO2KOjyZZxyxb4WBhiI7H6zN6l/TTVkLRRsWyGfSP4L
         e7TWXuLBqZwzyC6OIubi+G+MDMhsGKl33ug5ACt9VXfFviqc8ez8kUnAC+fZvlpisl8N
         AeVA==
X-Forwarded-Encrypted: i=1; AL+hErEV/K6WxLEuHVhJtKI/92rwRM0wHqhdatvn8YVOb06SZSq+WmYeEobAI66Cf50WX+yn3KEWSa5UPY+pBUZdxvfg@lists.infradead.org
X-Gm-Message-State: AB4q+uGPQymMkulndy0djqUGIBv/YdkIfmV4e55uNb+CJBCZ27U1xBpA
	H05e7keevV28HJYcgMr47sEDdFU7IKKWJdnUbYqQNixHQMCDOrY+Z6aFXoDL6NEwHdrS76s5A7n
	EBlkuB4JndpHOluup/wWqV3IB5bMLSLs8Xxl6CRuMYzj/guoAGCRSstXuOCoFp4/0xj/okZNo2s
	Xozw/zAmQRW3G91AFma1gPkQ2Xvrfhn/D2ODzy2jYDWAB4lfbzL7nSh2vtc8UkCqc9tUApPo6c+
	pTdvhI7sszYbstcArG22L0PwWqGInYQ/fk=
X-Gm-Gg: AZFdTZek5+hEX33BbyRG3SlnBKmGcTr0T6sFVC0QqmLz60QLdn+U8p9rJqk5qE5B4/O
	v7+/YelxAkDPkgI4PNAK/U/w1d7BbNGKn2tKWOGA8V7XNSn0n48r8vmkz3cR5uR0nyS1zf57UDx
	cT46RtNDIwfOuaMoQfMVzZM6mIv6rZRvv87pZqVR+hHzRnSL49itkmIN4Z561fgT56MQxWRgvHa
	ioo8DZ0EGqBG2lvXIL7IMLdjE5vxW94zAVbbrOQjuh2ZWd0sSx1Wwa/DxYke58zUUy0942waAmY
	groTfQkDuuzz8r5f29/iiQDto70ZkfiamQgDjl94JcWwUh+LIdnO+GDrAJUCR0W0wzGFI/qBZ/n
	vlEfYCOLY50IASJfhyz5+hcAOetRiYv3FR4fhj4F353RinEEeGWCXyrA4oaPaYtXxkQqynNkEVj
	96lHMXuGXg/9AHjqorubSivk5FILt4o+lj3nB6BQ==
X-Received: by 2002:a05:6123:2c5:b0:5ec:c186:d22b with SMTP id 71dfb90a1353d-5f18023709dmr3984240e0c.22.1797272852297;
        Mon, 14 Dec 2026 10:27:32 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 71dfb90a1353d-5f17df53007sm161823e0c.19.2026.12.14.10.27.31
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:27:32 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1b324c797so928966a12.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797272850; x=1797877650; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=33UfEeWFkOSSuLYvrulEiL08ZXTyJAMtcE9JpUR7wKQ=;
        b=hx68Ty794wYiGHsZ5i2I0HwTM1y4WVl4D5a8mgJqmjhOYbZwq+gfkeYdIAS7XQGLul
         3twpYPY7I3OvxRoEgDxU4rsIVXNWCqWByyaOPgA6iu/wiaLgZH0sb1DEP7YcPXh97RXz
         Mo1h1XV/Mhkx/dg6Or81HMJYFQdLnIPGl0xaw=
X-Forwarded-Encrypted: i=1; AL+hErHwavmIFy/5qEMqnETcEieMpjdt010NGOuAH1a1xsxV5PY1uKBj6sQT3oXWkfPiqZ9LOSobfx0x+9dZAMUGh6AE@lists.infradead.org
X-Received: by 2002:a05:6a20:2445:b0:3d3:ae1f:d7f8 with SMTP id adf61e73a8af0-42340b2b7cfmr6358460637.24.1797272850478;
        Mon, 14 Dec 2026 10:27:30 -0800 (PST)
X-Received: by 2002:a05:6a20:2445:b0:3d3:ae1f:d7f8 with SMTP id adf61e73a8af0-42340b2b7cfmr6358423637.24.1797272849954;
        Mon, 14 Dec 2026 10:27:29 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd907sm4336407a12.9.2026.12.14.10.27.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:27:29 -0800 (PST)
Message-ID: <2941b630-2514-4453-9d0f-a742a97c426f@broadcom.com>
Date: Mon, 14 Dec 2026 10:27:26 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 0/3] perf: Add Raspberry Pi AXI PMU driver
To: Ian Rogers <irogers@google.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>
Cc: Dom Cobley <popcornmix@gmail.com>,
 Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>,
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 bcm-kernel-feedback-list@broadcom.com, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261109080126.417161-1-irogers@google.com>
 <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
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
In-Reply-To: <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_102733_885995_AFDACAA1 
X-CRM114-Status: GOOD (  14.77  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ian,

On 12/13/26 17:38, Ian Rogers wrote:
> On Mon, Nov 9, 2026 at 12:01 AM Ian Rogers <irogers@google.com> wrote:
>>
>> Motivation & Background
>> =======================
>> Currently, Linux lacks a standard perf-API compatible driver for the
>> Broadcom AXI bus-watcher performance monitor blocks on Raspberry Pi
>> platforms (BCM2835, BCM2711, and BCM2712). Prior out-of-tree vendor
>> solutions relied on custom debugfs nodes and ad-hoc kthreads, preventing
>> integration with standard Linux perf tooling (`perf stat`, `perf list`,
>> etc.).
> 
> Hi,
> 
> Friendly ping on this v19 series after five weeks:
> https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-irogers@google.com/
> 
> Current status:
> - Patch 1 (dt-bindings) has Rob Herring's Reviewed-by.
> - All three patches passed Sashiko review with no issues.
> - Dom Cobley tested v19 across BCM2837 (Pi 3B+), BCM2711 (Pi 4),
>    BCM2712 C0 (Pi 5), and BCM2712 D0 (Pi 500) on the Raspberry Pi PR,
>    and another contributor independently reproduced the v18 multiplexing
>    timer starvation on BCM2712 D0 and verified the v19 fix restores the
>    100 ms polling cadence:
>    https://github.com/raspberrypi/linux/pull/7671
> 
> One note: looking at the list archives, Patch 2/3 (145 KB) did not make
> it through linux-arm-kernel (likely due to lists.infradead.org's 100 KB
> message limit), though it is archived on linux-perf-users/devicetree:
> https://lore.kernel.org/linux-perf-users/20261109080126.417161-3-irogers@google.com/

I am intending to give this a try on the Pi 4 and will let you know how 
it goes. Would appreciate if you could also submit the DTS patches at 
some point?
-- 
Florian

