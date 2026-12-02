Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8935606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zBHXm3xZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyduIerc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mtbPh4OajuDENz9UypRrGaKyBfsRoGc2iypAYBzKoKI=; b=zBHXm3xZPNxLwx
	fdcenXYo1QUgVybk8vHnC4qPVjGMMSmPpHWFvJ76OQD//A7HnEbKHEto1hJdUwLDi6yltc6KRLY9H
	7IaJ1KpDTwJCy4FPM/Ejf7u0twl6lJTxSKQLkeTeus01tucLFeXvLyISQFQ83XTeGnE4zi9xc9Foy
	bvUMFKRVu7wjISMXl6c4TZkuDRja0IL3i9r2aUcIUOYH7ysDiF+S1VvCQ3uQC4+X7TP3GpS3c4Vm2
	AJyf+Y1GpakvOEVElV09aw7+lhFhiqEj2kSdYKt7+hbX0xrQesqPia6ECxrLoR2h5drMv4OBkhNrY
	Xrm3c9Xc1AqyGNJzEPlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgdR-0000000ApYn-09R6;
	Wed, 02 Dec 2026 09:28:21 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgdP-0000000ApYS-0sKB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:28:20 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso66280845e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 01:28:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203697; x=1796808497; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mtbPh4OajuDENz9UypRrGaKyBfsRoGc2iypAYBzKoKI=;
        b=uyduIerc5JL/yiVnKGe7QtE3aatGjGmNHyQvaN2ViXtmDV85lNgGh5007+aNvKtdC3
         1zgSv/I6S1SwNnJQZ3Y/wfdjNBeRaX4Wn/v2SFbUs+FOMZX5ZUkDurzQYhl2zQVlz4X+
         kR7+2JRA0qS9ZArP91w8kcSQqp1HcwAheZfncg1avGLKxZ4W0BUESVon9sPcXpvM6Ntt
         Et8Qn5dj1GEDnCCoQNvEMXskkcMSGknmRHqVMAU0VsFkJFtnxJP2mv0FZGSh8u7P9XRZ
         GSaFLAf6NcduGO2J50R6wzwkggoTVAayz8Y+htMaFWe+Gc4cfkcYEucgwnaNtmJMge0r
         CB6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203697; x=1796808497;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mtbPh4OajuDENz9UypRrGaKyBfsRoGc2iypAYBzKoKI=;
        b=2b3PSmpqCDbaXijH/9lNEPP42m4ZHHy9JTpytRtY1k0/EKs/Sss87qGRzWy9zI3vE+
         tRZTAAjkrQ7/Y/AxL6iuKBYNhWMUZYZGSEFbzO3+6aaGoBGbi0LQpQKZS0cL69JWoUQO
         eEpX2QKDbH8Rlg+/jzD9fIdgoy5JyjjZ+XJ3J0dhHOxmQYI9y7pBJWsgK3mj+yqitNiM
         mI2JVKBGsxGnVgzdxb2l2cxHGxxwne0unhgpmZVVd20flvtKsslz63rKJrTwQzghM84E
         iM9BYtW37RGAIyKRi+f+buUdDpQl1vRgdccJt673QOcUFVa4ErX+lOqZHZFF93hktCjw
         IBsg==
X-Forwarded-Encrypted: i=1; AL+hErG4v+EnqTn1uqJRdmZc4VzeORALG9ZeZeJ6oGHDA+sLuPyhOCZieznFoo0MmQ+QWpf0CHRdh5uHjwsaiSRnv8wT@lists.infradead.org
X-Gm-Message-State: APuU4Z8wx8fEk+E9sJgrtA8sgayrwh7sDwsl8jqBiEy5rAejDKCrWYuL
	YqYSBMrzVJHU9V32bLTTf2FYyaxV0QU2rWgc+BLnMgohxEOGzvsL6E6s
X-Gm-Gg: AZFdTZcWYxS1HL5n5f2+tnP0t5WsJ48O+0cmcWzS4rM7COM7OoAHPQ/5tJcrJqihzAv
	hQ0Ct93tEqAInqB6cQSnwNh5C7O4eMFHbi1lXtASM0AMvGtFNv0N7+pewGQOcv/D6mfm6KviWym
	MLBV+6q9Q7UP/WBAbjdgwMvCuwMz2dnQ79Y08ii3/Ve23YPcRORb+mqvphMVz2F4q0mqzB7bHyo
	LCbBLC7fCRJxfk8my7Xky+qEKPZcqOBrh0m1EB066+0g8ETXBmgEYgVnVuyJJ9inJdE/12zeN4B
	LU3pu+IK8hQ3PSiufkpy5lB73oTU7INJ6WB3CqZvHMI40pOcUgMYFq9uqTtdWhJ5uzuuaiQZzOK
	L1tlKD1DkKVLS9A0wPkv0BH4yrpzpN4V6I+BM8JEq8w+eg/76jLfu8S4T5NUBVQ5zRz28YfjCx+
	3CFJecIR5Op016WjhZjacuFs7u35neBCUNY8zTKKADN6birIbttpmnNheoQdGp7M80P6AIrLlz3
	tKyTl1MQH7hQDq5CepZALKF0xklvTKsDyIYRF/Gus3X20M1JrKD4aACbs0roDNBNmuH4+OI4FrU
	AzIYrPgo+JzTJbv1p6urnyvvOoF0hgAQKWne80NKBXFImwil3WdROCSN6dm5GUMMV6zBCtYpDQE
	dUIQWKoKXBeaJI2/j
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bb88810b39mr832641375e9.22.1796203696908;
        Wed, 02 Dec 2026 01:28:16 -0800 (PST)
Received: from [192.168.15.3] (83.8.143.7.ipv4.supernova.orange.pl. [83.8.143.7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm1083954355e9.2.2026.12.02.01.28.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:28:16 -0800 (PST)
Message-ID: <572992f1-4caa-45f6-8ad8-4e2c5112a924@gmail.com>
Date: Wed, 2 Dec 2026 10:28:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 22/22] ARM: dts: BCM5301X: enable GMACs in boards that
 use them
To: Rosen Penev <rosenp@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Hauke Mehrtens <hauke@hauke-m.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
 <20261121002603.25254-23-rosenp@gmail.com>
Content-Language: en-US
From: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
In-Reply-To: <20261121002603.25254-23-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_012819_291044_BEE85BDA 
X-CRM114-Status: GOOD (  11.40  )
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

W dniu 21.11.2026 o 01:26, Rosen Penev pisze:
> bcm-ns.dtsi enables all four GMACs, so every board probes and registers
> network interfaces for GMACs that are not connected to anything.
> 
> Disable them by default and enable them per board:
> 
> - Boards with a switch node enable the GMACs connected to the switch's
>    enabled CPU ports (port 5: gmac0, port 7: gmac1, port 8: gmac2).
> - Boards without a switch node keep gmac0, gmac1 and gmac2. Without the
>    switch node, b53 does not configure the switch and it stays as the
>    bootloader left it, so which GMAC carries the traffic is unknown.
> 
> gmac3 has no fixed-link and no board describes what it connects to, so
> it stays disabled everywhere.

You left a lot of disabled gmac-s just because you prefer Linux not to
use them. Don't disable interfaces that are on boards and are
functional.

