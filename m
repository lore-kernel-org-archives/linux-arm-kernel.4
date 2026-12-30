Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03628606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 16:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n6J5vJxB;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=c0r3201t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A5UNmocZfKP/fcT4sqXTX42qkzu9iqwMzpeQ3WWk71E=; b=n6J5vJxBxxaOff
	4DjKWWFllJ+HCHzafEW2JSWb1iqJcZtTtHsfrYP4DPBRIcou2tZiKanClY+sAcAV4uCzQXjiZ0Bso
	IDtErfcLucAlOJ5X1UC5MAWjQVC3PSvPJ9byIYnjsV4B/Qd8jU7eXbfjTNcBWia6TxWZrea3ProeD
	2M00byHjUxPfWUueEBOVb9g5VkKSp/B5buWqOVJz4eydUUdGM+KZZnXnax6/kMtthDW2ShUlR7Wre
	+NUKvrBW6ZbOKwO9tq7iKgEf61ydxHDxl4LyZZjzTetNRnthWMCRU7TaXX6m6vSyiU2QR55dVmjbZ
	v0d2XNAcJPQWXPPjMlhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwiC-000000063Xv-1MR3;
	Wed, 30 Dec 2026 16:39:40 +0000
Received: from mx.nabladev.com ([178.251.229.89])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwi9-000000063XV-3Fb2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 16:39:39 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6021010C6BA;
	Wed, 30 Dec 2026 17:39:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798648771;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=A5UNmocZfKP/fcT4sqXTX42qkzu9iqwMzpeQ3WWk71E=;
	b=c0r3201t1OPdWPC+peTu1YjTvhkgzIlSiJZCL6anJTl8ZKENDF3CePufmPx8jv7IcQaYhD
	hMgofI9qXqYqrANx2PlrZ7z0WEcz8PlfA2khWTNZ5cAjNDbl1otGrWT4P3SaAKzNp1AzBS
	Nj3LTqAgmH+BofSkZEJ5IMT4vmaXFq/iheeAFVOLd/ewouYrZ/5tYVEDPCLV/qu+EpDt2D
	tMHbNi+m1J9VWgWQBKPolj8zSWwbCfX3+68JbBZqBqsLCY5VfyWCURxXk2YYJqB/fdnBDP
	zS0wkIcpWf0/mO293Shun0onHx5R+ejrQdGp7pNs33zdk5rlH2QemWNCOvwN7A==
Message-ID: <c146c8d1-12d0-43f6-a903-5c1e573898f8@nabladev.com>
Date: Wed, 30 Dec 2026 17:39:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document optional
 MDIO clock
To: Andrew Lunn <andrew@lunn.ch>
Cc: netdev@vger.kernel.org, "Christophe Leroy (CS GROUP)"
 <chleroy@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Clark Wang <xiaoning.wang@nxp.com>, Claudiu Manoil <claudiu.manoil@nxp.com>,
 Conor Dooley <conor+dt@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 Frank Li <Frank.Li@nxp.com>, Jakub Kicinski <kuba@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, UNGLinuxDriver@microchip.com,
 Vladimir Oltean <olteanv@gmail.com>, Wei Fang <wei.fang@nxp.com>,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org
References: <20261230145707.213850-1-marex@nabladev.com>
 <113e9340-f8ca-44fd-b437-87e74b9380d5@lunn.ch>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <113e9340-f8ca-44fd-b437-87e74b9380d5@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_083938_040478_797D8DA2 
X-CRM114-Status: UNSURE (   8.63  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/26 5:05 PM, Andrew Lunn wrote:
>> +  clocks:
>> +    items:
>> +      - description: MDIO reference clock.
>> +
>> +  clock-names:
>> +    items:
>> +      - const: ref
>> +
>> +  clock-frequency:
>> +    description: MDIO MDC output frequency.
>> +
> 
> mdio.yaml has:
> 
>    clock-frequency:
>      description:
>        Desired MDIO bus clock frequency in Hz. Values greater than IEEE 802.3
>        defined 2.5MHz should only be used when all devices on the bus support
>        the given clock speed.
> 
> Why is that not sufficient?

It is, I missed that.

> Maybe add clocks and clock-names to mdio.yaml? They are generic
> properties which other MDIO bus drivers might need in the future.
I will do so in V3.

Thank you !

