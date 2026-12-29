Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08046606A69C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 19:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x5hCdDPq;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UDPlGhJu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WppIX4jPuUtTDBgHMBaNC0HtBmms/oKhc1gBAeucEe8=; b=x5hCdDPqiTaAd7
	WXCDHvebryKTc9nCQFNQAqVoZjsYgKFinsl8uUhcersdJGnmzjZ0ovSbXjpvImahB2gvSrBiB+McB
	CVW1wElT3dNrIl5h6Syu6nKNDo7urQ9/3OyQ/bY0CG7ZlRHYLTz7xM9jaf5+tvpsM/GpJeBn8D0PI
	oTcENVHXdz3Us/oPeNOZjoUqqrV2zWuUC93KJ+mQGm8lLKqRRtEA9vJrJdhjbh7v00iB3Npqt7DO6
	bpQ0hI7iO/5heHhSQCIiFka0+44NavOC1Plb/MRSApK26n5tJNiXy/Z3bYf5MiPb4BZUKMu+UgK0D
	JDK0YfzP/8CmAlSWRvxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xice9-00000004SjM-3zlX;
	Tue, 29 Dec 2026 19:14:09 +0000
Received: from mail-pg1-x561.google.com ([2607:f8b0:4864:20::561])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xice7-00000004Sid-0a2q
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 19:14:08 +0000
Received: by mail-pg1-x561.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso4491861a12.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 11:14:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571646; x=1799176446;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WppIX4jPuUtTDBgHMBaNC0HtBmms/oKhc1gBAeucEe8=;
        b=qzqE+gMkLhDX77JCar5oY1lOwkRew+58n5Hi1PXjMMXDNJhX6pfCpgtTv45/5eOaX/
         4oZfu3OEwOKCHmgfGM9hVXP/Xqbj2YEWW2eYPmF/CWeBqJnN5oQDBDPRx5dNVFFRnNTI
         NBwEnJ6O2AKvsDNjpcVktt39WMfFdaH8f0gMmcpCykHGwGFRxkbRMr47EfozrMHqh1hh
         2MxcUryw4R0f7zM8lveS84FAPtHfE0uMF69FS6dqU+JDyQpGloFVYE5g4NtHvDpJvt+3
         qoRMKWLM7ZuRKQDkHmaF53Iid4J5fahwYVuc/6CzD1Exn52UXTNkJ54Qqpv7wbeROYMF
         Q5nQ==
X-Forwarded-Encrypted: i=1; AL+hErG1s6HTB6jTZYZsVWk26tU4VNiU1G3CP/cbdDhf8/YV5gY2+W/hlHS+7JkwENXSBoEJ6abiY8GXsJYmns+hXSbg@lists.infradead.org
X-Gm-Message-State: AB4q+uE5aIPJacWJaOq0GaPtgJKkIHaoVCnDnOUB9t5wPmPuAvl8SZ6H
	+XypGMSr5aiEoqPb2U7O7YQe9otivStTl5T2azhruNUpE87OW4gfNJJKeE1DwpFhoj67sdCtQN3
	S+GFrCgsN65vB3vy4h7ehGlL06Y2GR9dy3nimNILV++hSyJ9b6f3cP5IXHueJ92OGbfb0AptuTr
	fcN9205gWz/vYgi7VKZfm8JUh5XHvMBvi2he8iVaZJgjOr+wO3KPD7LlmIukHTzx9HhCq69ZxVR
	Nm+vMWe1YRHz7/kBGCScPmhDro8IAWTA+8=
X-Gm-Gg: AZFdTZdIx9jTH7LNPgg+leNM2n49OxdSlVwqlQTlZuXdiIIGiB1FWzMpBU+i4fGpUIw
	d1wL/76BbRbnT4Yvs6JXRuH699iuzCRVVu1JA2qKQb64JC7jIF9tFQnAQeu8dSvyIDSXYZNBakI
	eoEi1dcfdhPnmWzYeAEHN6LiKs2mYJCSnWXSwnXqrk0sTROlRHPdGQiQ6FmxqM11g1w7oxVYP9u
	Nm28FAGUtA8/7WlF7A9LWSF59A3i+6QFf0cI2PNEWyr2TupRxNo3LkKNYcfi3nu4Ip5e2Q7QGfc
	cW1TzDUscdo+32O8fZHTEi0Qq8yzV46R0iSzGGS8hrcX4fMbkBa6bQJZGW6zqRFkpy1QXB/308H
	DM4HeVONhevAIQTDOFFaakZF0hRCeHFcSXBfpWndyiqDVRCx/XrkdPvR+Wj0JDOZYVVey9ep1Cd
	AVVAHbbrBHqx+5cbCZCCbUFDNUwOuUQ0fjDHyjFDXBo5myVaTECSg=
X-Received: by 2002:a17:90b:4403:b0:3b9:c279:8b64 with SMTP id 98e67ed59e1d1-3bbbb7c79cbmr19543759a91.50.1798571646010;
        Tue, 29 Dec 2026 11:14:06 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbed7689f8sm14627907a91.2.2026.12.29.11.14.05
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 11:14:06 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so8379609eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 11:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798571644; x=1799176444; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WppIX4jPuUtTDBgHMBaNC0HtBmms/oKhc1gBAeucEe8=;
        b=UDPlGhJuCfatlgrrYcdH8Mrnb7Kn2BDpkWw0EGUYODhrXLcVoW32eEZgmN5nXJZRrE
         hstl00EG42xKseP4Xcp49jLUnAFpKr5DPtdcugS7Orssj3DGZYKaXmE1I+0RhKJhLZZL
         mJ+t4NDW5W2GN0CZpCcF9nsROnm+H6HZZ6BBw=
X-Forwarded-Encrypted: i=1; AL+hErG1++3nVbCoBz26HrJer3iRMKlzlVqewWQoRrjq65xusteHORO58qRj6sO0vxgbADQYieddCzgD8jbjLDyA+3bX@lists.infradead.org
X-Received: by 2002:a05:7022:b198:10b0:1c8:9a66:c458 with SMTP id a92af1059eb24-1c9b7f9cd82mr20547621c88.16.1798571644353;
        Tue, 29 Dec 2026 11:14:04 -0800 (PST)
X-Received: by 2002:a05:7022:b198:10b0:1c8:9a66:c458 with SMTP id a92af1059eb24-1c9b7f9cd82mr20547602c88.16.1798571643661;
        Tue, 29 Dec 2026 11:14:03 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm92265987c88.14.2026.12.29.11.14.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 11:14:03 -0800 (PST)
Message-ID: <d31045cf-389e-42f3-b894-e2458e39ee64@broadcom.com>
Date: Tue, 29 Dec 2026 11:13:59 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] firmware: raspberrypi: Register PMIC hwmon driver
 on Pi 5
To: Sander Speetjens <sander.speetjens@gmail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
References: <20261119-hwmon-da9091-v2-0-d6c624272a9e@gmail.com>
 <20261119-hwmon-da9091-v2-2-d6c624272a9e@gmail.com>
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
In-Reply-To: <20261119-hwmon-da9091-v2-2-d6c624272a9e@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_111407_216802_CB18AD86 
X-CRM114-Status: GOOD (  11.51  )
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



On 11/19/2026 11:02 AM, Sander Speetjens wrote:
> Register the raspberrypi-pmic-hwmon platform device
> on BCM2712-based Raspberry Pi 5 systems,
> including the BCM2712 D0 revision.
> 
> Store the registered device in the firmware state
> and unregister it during driver removal
> to ensure proper resource cleanup.
> 
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>

Acked-by: Florian Fainelli <florian.fainelli@broadcom.com>

if we want to get this change through the hwmon tree, otherwise I am 
happy to take patch #1 through the Broadcom tree.
-- 
Florian


