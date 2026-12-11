Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAC6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=McxHtQcz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wd0dH6t/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n04k5CE2vpTyATnFwg3BwSC0KSoygt4zRiC4ZrSNveY=; b=McxHtQczb7KFJn
	wnF+6PTgeNYB8v5Eb1JJBdbFYIXMHwP7JSjCYknTkC38TJ8xrVtdJv/ZUm2W1l0EdfVpjyUrWI+pt
	38brNqwXblwU/w+7VtuAUXl+MNPb924p5c4tZHzTl3vNotg/lSc4AHt7G4apeKu4PGEW3LwKVd6hW
	2ROJKJyS+wwa3b0voOBOlwAlZRVsaNESDkTyXDNBZ/lqcRa4PTeRXdmEXxr8M9HPW/Wf65SvD4fS1
	7BmQ+oQoNVgOqYtV0lhGZ8kiL3FUv4Oxc7d4LO+3cCkStZtWNTtGKONxM4DQ++WFpQ0TGOpyQBiCZ
	U5LYzhD+5Yf3RWqvyHrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwpC-00000000D20-08Hv;
	Fri, 11 Dec 2026 09:21:58 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwpA-00000000D1D-0x5S
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:21:57 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so301297b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 01:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980915; x=1797585715; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n04k5CE2vpTyATnFwg3BwSC0KSoygt4zRiC4ZrSNveY=;
        b=wd0dH6t/+Nnn1ExG1Jm/hfqKnNkUCRYUUciPdTP0o6gg9nxCoLj6zwnQlaO2un6+JH
         jD8h80yF9GwNu8rnX8lVHCS+mh9QVVvIp08MXyt4xaYwFbQGrrY1YhihWa2jSeAXIm6M
         FsuVpEUBkZogEtJA88nHQfJ8q+x4nluBe/HWqJ+Aa1wlhAeZIahY/B/mAL8xnJQRX2Ab
         /hjmP9xPKU2sKrjQwwvgpw0cPudEP9odOIBuwSrzZG4xmf6jsKQBMDQ/BQHHZgfqfFS8
         CIoQCo2oyvaBk5bbEPEIabyefEDognJLQAi3ZCxELR5zIdH4M+cW8aHFWM9+ffZ9Ioua
         iQyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980915; x=1797585715;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n04k5CE2vpTyATnFwg3BwSC0KSoygt4zRiC4ZrSNveY=;
        b=ckezBMfAkQNQV9N+0ZYjWws4MYdTdXbx65Uezeg6fwJbAcdEEV/UjEjUrrRpzNlKwT
         SSYeQFitNJhomAK4E/YhReQBh62DxeSzQO/bPvUEaFbrabSckKgCBE6DDVvSUD4MCP/7
         YozHwje3WoodGe7ZRNjLJ/l0h6Om5XXa/Hl2kDKEFJNxfl42+bYJkd92H8A6Tv0llS7k
         7rngV/14qOlvYXmHo6gbwmCFq5VG9GiF4ri34oJGCLTJ75t00cKjx8Yof7WRFZGkgzbK
         aRHf1kG1hWLYP7P6LPYptKF7YaRiYokEeID6/8+giOsSxpBjbd+qXhtBycpWkWzY5IKa
         /F6Q==
X-Forwarded-Encrypted: i=1; AL+hErGpS+iKl0/3oevO441FhvIA8FkisFWvUshB2gyM6rUnklSn1WsssDmcwuT7DYqj7ChNle/blLPkHc3q+HwqxwSY@lists.infradead.org
X-Gm-Message-State: AB4q+uHIt7QCydfLNnBBNgM3KqfIniTtAD78mKxcn37GRG8va1qwsMD2
	R+hnsBJKOEWtDVpLzBlHwWIeWDb+zyi5mMTVfCqdMAvZX3E6c1uLbrtnK22acg==
X-Gm-Gg: AZFdTZe1p62FzbTMnLfMHvaKqpgDiByeoohvfnZjKp1cdbbDuUB+27EodjpeUE+oNyy
	wrKEQag2ISeypsMPbLI2Qk76R5J5NTMztN9ocKAMU3KOk2MPisr3ZE3hC5iYZQKdGS97MrVhnOx
	ulhyzbiFQ6rLrd0jyTM+lDWzOAI5Rf85pXxMuEJi2K0vCMKCftSFntIkCE8NtWvLLkqNAlJf6CS
	KY8IObC206E7Q1Hv0RxRrRCygBsp/1LKFTbPJHjA2EyUM9lC6WrS8mM8a6kT31RB78LVPXsFc6+
	8Lzg3CueUiqqIRfYyg3iAPr/bFvm0lssLIFM0EdKBGkeOZ5zlyjA7t4czkOm7ga73fxVxQ43XQ2
	jLPYd7eK0jf1k5rhxPVpYfAzdSwcKEZro9R8Ek4Cm7Qlf+jRQVganRMlXliaZbBtaA2h8IeDn6z
	0xs2cItTvvJUkjpyOpnJG5vn3gCUxAKDgFDgSN5Bej53BAEB6sObyLEfqHGzkW9zNxWcZ0M232B
	o+JGFH4f7B4JCFjX3+EG6yTK52Bo0RWenoFVGpVxgWtqPuhrltzMl9m7r3jilWZUBvTuVRDbxj/
	j7hqaULTmfpn5UbAwmo7KLfktwDJhn6MijEn
X-Received: by 2002:a05:6a00:4b4a:b0:8e0:6d07:f113 with SMTP id d2e1a72fcca58-8e7c8862644mr2505607b3a.56.1796980915094;
        Fri, 11 Dec 2026 01:21:55 -0800 (PST)
Received: from [192.168.33.222] ([2001:19f0:ac01:8bd:5400:4ff:fe0f:a5ed])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e8be0859casm124240b3a.27.2026.12.11.01.21.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:21:54 -0800 (PST)
Message-ID: <9faf4fea-acce-4fb0-b8d7-03f11c6901c3@gmail.com>
Date: Fri, 11 Dec 2026 17:21:50 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 3/3] net: airoha: npu: release PPE statistics mapping
 on deinit
To: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, netdev@vger.kernel.org
References: <20261211014852.2956651-1-yyh94306@gmail.com>
 <20261211014852.2956651-4-yyh94306@gmail.com> <axu5cMW6a1Hm2N8n@lore-desk>
From: yyh94306@gmail.com
In-Reply-To: <axu5cMW6a1Hm2N8n@lore-desk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_012156_270353_B8587DAA 
X-CRM114-Status: GOOD (  16.11  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

That ordering holds when unbinding the NPU supplier itself (since the
device link unbinds airoha-eth first, and then npu->dev releases its
devres).

However, airoha-eth and airoha-npu are separate platform drivers/modules
and airoha-eth implements .remove = airoha_remove(). If only airoha-eth
is unbound/rebound (or rmmod/modprobe'd) while airoha-npu remains bound
(for example, when NPU is built-in or still loaded/shared with WLAN):

1. airoha_remove() -> airoha_ppe_deinit() -> airoha_npu_ppe_deinit()
    runs and drops the NPU reference via airoha_npu_put(), but npu->dev
    stays bound, so devres_release_all(npu->dev) does not run.
2. On the next airoha-eth bind + TC flowtable offload setup (on EN7581
    with CONFIG_NET_AIROHA_FLOW_STATS), airoha_npu_ppe_stats_setup()
    calls devm_ioremap(npu->dev, ...) again and overwrites npu->stats,
    leaking the previous mapping and devres entry on npu->dev until the
    NPU device eventually detaches.

Calling devm_iounmap(npu->dev, npu->stats) and clearing npu->stats in
airoha_npu_ppe_deinit() balances the mapping lifetime for consumer-only
unbind/rebind as well, while remaining safe on supplier unbind because
devm_iounmap() removes the devres entry before devres_release_all() runs
on npu->dev.

Best regards,
Yanghan Ye

在 2026/12/11 16:50, Lorenzo Bianconi 写道:
>> airoha_npu_ppe_stats_setup() maps the NPU PPE flow-statistics region
>> with devm_ioremap() on npu->dev and stores the pointer in npu->stats,
>> but airoha_npu_ppe_deinit() never unmaps it. Because the mapping is
>> tied to npu->dev, tearing down and reprobing Ethernet while the NPU
>> supplier stays bound leaves the old mapping behind.
>>
>> In airoha_ppe_deinit(), callers already clear eth->npu and wait for RCU
>> readers before invoking airoha_npu_ppe_deinit(). Release npu->stats
>> with devm_iounmap() and clear the pointer at the start of
>> airoha_npu_ppe_deinit() before mailbox allocation can fail.
>>
>> Fixes: b81e0f2b58be ("net: airoha: Add FLOW_CLS_STATS callback support")
>> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
> I guess this is not necessary since the mapping will be released during npu
> device unloading and airoha_npu_ppe_deinit() runs just before it, right?
>
> Regards,
> Lorenzo
>
>> ---
>>   drivers/net/ethernet/airoha/airoha_npu.c | 5 +++++
>>   1 file changed, 5 insertions(+)
>>
>> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
>> index 2aea420bc..c3dd252b8 100644
>> --- a/drivers/net/ethernet/airoha/airoha_npu.c
>> +++ b/drivers/net/ethernet/airoha/airoha_npu.c
>> @@ -357,6 +357,11 @@ static int airoha_npu_ppe_deinit(struct airoha_npu *npu)
>>   	struct ppe_mbox_data *ppe_data;
>>   	int err;
>>   
>> +	if (npu->stats) {
>> +		devm_iounmap(npu->dev, npu->stats);
>> +		npu->stats = NULL;
>> +	}
>> +
>>   	ppe_data = kzalloc_obj(*ppe_data);
>>   	if (!ppe_data)
>>   		return -ENOMEM;
>> -- 
>> 2.43.0
>>

