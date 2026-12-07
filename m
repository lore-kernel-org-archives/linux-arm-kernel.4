Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9F2606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Iv5W7FsR;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LuD6osaM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+AvqaqsExYUQGIPDBiU+ZI0lINggwo108sFWFYQKE9w=; b=Iv5W7FsRkH9Q2E
	vdqbog3Fxet3UH6KT3atzSwfonOnDH9Vw13OkRGCTy05mJujBCHtkhXIKfZfQ1E1d6oCShLwSjv4C
	uQi6WRT6Lu+EN8lXoLb/JMOj4DqBfAjnabflJ+hqMC+BjYwiD4ubqyDam+ORYeaUPO4ZuIxjpRW0U
	pnnArM60RiCqoyOqA41mTTDbCy7x0plITm+J7mmrYWZPxGp023eck6/PkZLOTz0QYYcKpoG//IaA0
	my5NnbfQCU6pDgrW8fZ3qv5SCih5CBiZ/6I2hUimDEwN0Uk/CGDOaEnjwf0u3IPTlchETk88omDTL
	k9kdSAQ+vXcq92L0pSYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacOI-00000006f89-09Xe;
	Mon, 07 Dec 2026 17:20:42 +0000
Received: from mail-pf1-x461.google.com ([2607:f8b0:4864:20::461])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacOF-00000006f7B-03km
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:20:40 +0000
Received: by mail-pf1-x461.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so1533864b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:20:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664036; x=1797268836;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+AvqaqsExYUQGIPDBiU+ZI0lINggwo108sFWFYQKE9w=;
        b=KDdGXOOKMVqRmXlaXnotEfMJq9FRUj94qntajHg2JjIlOoyCPN5rndsqFpkBltyzx4
         koVzDKXQm3O5ob11h7RvML2wTFHaUvr5q4ILG8nF/dYc0PKnS5Tkv1xpeBzHLiZYGCdM
         DdNc6a70Dm8+x4J7LkOk2wf3kk6oSgpxL6Jt6Lz8UzCvit/1NBZgK4CtxVDv3aQxwiQM
         gY6dZxXPulmQH2VUKSMuPe4j6nc03Hc+Qt/iGaaZ48vCzPUzLbpvWRHjZXvlsDHX0yjt
         s+eoDarEgzXuDmNOrOBeqCv8BCCLxPRlcflSazyOfR4R7EhXUy9kPMxFrdVWO9NqmHwa
         h0oQ==
X-Forwarded-Encrypted: i=1; AL+hErGBZbewxr1C+f5JwtwM7Tqgz3rEwFamhsDTxWWgR7loUZsRCnCDEOlZwqFWVS78bAlk9p8nHcSnJIuCUTjvl8yY@lists.infradead.org
X-Gm-Message-State: AB4q+uFxtTVLoRnNhtQyZPEJvsvM+6gw5QJNK0aWYKO9g7d4LoJ4kXL/
	w2+ddR9t1GIymvCE8vM3qECNcyZoR+1IMXo42UiBBOLCWoRrSePRIRXQ2te/rADSNUW/N/J8wuF
	Q6IjNVV8t3o8pYzeR4s37l4ggWehsr60LvlsSvIZ5bQxW7kmZ6lnum+JG9DXZ0P9fx8rN5NQWNM
	1NuhGS9kT0x6ldvGqKRSwMvm3cGQoirSpsvkxtwT2NniG5YY9ucil/j5QepNqr/do9VnwzecBfU
	Amc+IEfGDEBC2rV093GRSU9NNLzB/TqIcQ=
X-Gm-Gg: AZFdTZfXk6qG4d/AeUTx0f+D0zV15om+Mie7O0Dvpz89pAIdZ6FRDEEgg8XDqfuAjJz
	ik3pIVzsPq/MwmgLaxbnPL4azPtdwzDww51vLAVIEVqtlQOCpBtcdIqkjYHY1rjq55PgctQkUQo
	ytS9QrkrrVg/E2o/+ZNk0D+spW8twxODMmVTkRVLU6iBOH4KTt42NyDLEUHQ0tg8TxTm/71mfKb
	S2wXfhG780IuqEDD3/AkaJ9c6nB9uarW3vkKHXwI0U08MFlYqQLVAa6HfCHGL9GekchC8FFp7Aa
	i1fcHFpM9nlwxVPRqdOdidQFc/iUwaD5SAUiO+BOI1Iilxybg53uS5NSCaKSYVVC7psECIDhPk8
	Tt1GFPlggN9wrb70mQ71BaUn21ihDzBVrnW9lWJ/45ZUqgELDjMke8aldVr3Xx5kS5vs8e8+Zgr
	ONSHXFu70X40Ocd1fsY/KZMAHOD1TEjCADegir/xzF
X-Received: by 2002:a17:90b:4a46:b0:3a8:a98c:ea07 with SMTP id 98e67ed59e1d1-3b5e06238cemr8334171a91.13.1796664036098;
        Mon, 07 Dec 2026 09:20:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bda420dsm61490a91.4.2026.12.07.09.20.34
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:20:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so2321326a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796664033; x=1797268833; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+AvqaqsExYUQGIPDBiU+ZI0lINggwo108sFWFYQKE9w=;
        b=LuD6osaMIaIe6vNRI6tTLjDLPmf3zKjfZhPjkg+WJo6qBHs0EyKWrbm4QqvEOsdStr
         WGM2oLkM1KaCU/DuGWSv8cgC1L1aEYRQ44gE5E5JuA9OcFVC2q5AvM7Ne43Z8ua+h95N
         sy8S/UQcF4GcKPLXxXhk0whNDLNHnA+myV8As=
X-Forwarded-Encrypted: i=1; AL+hErGwIa0Mn/W5qY2a5WmCK4RztomwLKw0lCAyT6sNCwwphSAUOGe+jT5Ys1qsuenO9P0xhjemLUqgRJJEJMQf4xNE@lists.infradead.org
X-Received: by 2002:a17:90b:1650:b0:3ac:a521:953 with SMTP id 98e67ed59e1d1-3b5e068df59mr9889479a91.46.1796664033380;
        Mon, 07 Dec 2026 09:20:33 -0800 (PST)
X-Received: by 2002:a17:90b:1650:b0:3ac:a521:953 with SMTP id 98e67ed59e1d1-3b5e068df59mr9889453a91.46.1796664032867;
        Mon, 07 Dec 2026 09:20:32 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm144630a91.12.2026.12.07.09.20.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:20:32 -0800 (PST)
Message-ID: <47584289-f102-4a5e-a5fa-10da40434da2@broadcom.com>
Date: Mon, 7 Dec 2026 09:20:28 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] pinctrl: bcm4908: Set .owner = THIS_MODULE in
 bcm4908_pinctrl_desc
To: Ian Rogers <irogers@google.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>,
 Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>,
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
References: <20261206172052.3906812-1-irogers@google.com>
 <20261206172052.3906812-4-irogers@google.com>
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
In-Reply-To: <20261206172052.3906812-4-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_092039_233524_E1DB1F32 
X-CRM114-Status: UNSURE (   9.45  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/6/26 09:20, 'Ian Rogers' via BCM-KERNEL-FEEDBACK-LIST,PDL wrote:
> pinctrl_init_controller() copies pctldesc->owner into pctldev->owner,
> and pin_request() / pin_free() in drivers/pinctrl/pinmux.c call
> try_module_get(pctldev->owner) / module_put(pctldev->owner) to keep the
> pin controller module pinned while consumers hold pinmux reservations.
> 
> Because bcm4908_pinctrl_desc omits .owner (and bcm4908_pinctrl_probe()
> copies it verbatim before calling devm_pinctrl_register()),
> pctldev->owner remains NULL and try_module_get(NULL) silently succeeds
> without taking a module reference. When built as a module
> (CONFIG_PINCTRL_BCM4908=m), the driver can be unloaded while consumers
> are actively using its pins.
> 
> Set .owner = THIS_MODULE in bcm4908_pinctrl_desc.
> 
> Fixes: f7e322d99f11 ("pinctrl: bcm: add driver for BCM4908 pinmux")
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

