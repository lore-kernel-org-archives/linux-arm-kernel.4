Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B0C5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 03:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gYkmbXlJ;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=dfLEZWrq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J3NX6GWbCgNFDX0QX0n1PkPSruWqVWrNOp8cBeQVZHE=; b=gYkmbXlJ9/avC2
	82fWo1LqG7pzgOrjwIOxvU5Es5Y2zwkri7Pc8FywBRSXSb29mhA42xVuQVkQ1N1u6nzFz/9p+6wht
	8+8rEp5iJUVq8Y9xcMGFw/GOt5KRWUT3eKgVT0OYFRcQEJC+XBnIQIuu4ZCX/hFATcZ3emHKjHYyO
	Z5jEirGmWAqH0nmK2webg7VVMvRuNALgqkG6ZcVUHTuK1bxTqRC4iElbxcPTi+HoPwCcS6arwXEqe
	Gxn4viNrwaPieFMzQqtUOAESnATdjH5pQMtNv58PhFA/ijo36YFIuzCbTYDVKbC2G776Ja8ZQxYJ/
	2gU206vepV2N0hLUGQYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7G6-00000006qbJ-0AEw;
	Thu, 31 Dec 2026 03:55:22 +0000
Received: from mx.nabladev.com ([178.251.229.89])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7Fx-00000006qYu-1bNC
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 03:55:20 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 315D410DD03;
	Thu, 31 Dec 2026 04:55:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798689307;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=J3NX6GWbCgNFDX0QX0n1PkPSruWqVWrNOp8cBeQVZHE=;
	b=dfLEZWrqBbhrDV3BLKl2AmwYPP+09o9RsLX3BY22nlPRDFyUFimKGef+VTu2X1Jnua1Tfo
	NNnToS9AQyC2fMVTJUM3xkOCBmx4BemZaDEpCIUQS4M3SM+OD/3tbMDMa7CQnnC5XfYQYL
	67ostgoSkXof9Z/DO97ltdxhLvfGxTKVZLUqHvU8z/fTRP9ODBU7nM88rZgNHhbSY6Fzil
	kpVHE2U3PiVXadcgWAzWfN0NAaJMBY24WuNVjMB44TVjfQTa+ybowoD2y9051jHQapnZbC
	/RwoklXMxDTgGsxFyJ0ZqTdq2+WdGxEXb6WE8w4qEU14hSpOBsrI9oL4/tZjPA==
Message-ID: <f1bc7217-3cef-4f9f-9c42-1f0cb90fdf97@nabladev.com>
Date: Thu, 31 Dec 2026 04:52:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document optional
 MDIO clock
To: Wei Fang <wei.fang@nxp.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Andrew Lunn <andrew@lunn.ch>,
 Clark Wang <xiaoning.wang@nxp.com>, Claudiu Manoil <claudiu.manoil@nxp.com>,
 Conor Dooley <conor+dt@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 Frank Li <frank.li@nxp.com>, Jakub Kicinski <kuba@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>,
 "UNGLinuxDriver@microchip.com" <UNGLinuxDriver@microchip.com>,
 Vladimir Oltean <olteanv@gmail.com>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "imx@lists.linux.dev" <imx@lists.linux.dev>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>
References: <20261230145707.213850-1-marex@nabladev.com>
 <AS4PR04MB93384A0C5F99B7495CD6A80B882FA@AS4PR04MB9338.eurprd04.prod.outlook.com>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <AS4PR04MB93384A0C5F99B7495CD6A80B882FA@AS4PR04MB9338.eurprd04.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_195513_642878_946ED18C 
X-CRM114-Status: GOOD (  12.46  )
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 2:59 AM, Wei Fang wrote:
>> +  clocks:
>> +    items:
>> +      - description: MDIO reference clock.
>> +
>> +  clock-names:
>> +    items:
>> +      - const: ref
> 
> We already have a 'ref' clock name in ethernet-port node. So, the
> name is a duplicate. See below
>           clocks:
>              items:
>                - description: MAC transmit/receive reference clock.
> 
>            clock-names:
>              items:
>                - const: ref
> 
> I would like to designate this clock as the NETC system clock-which,
> in fact, is what it actually is-rather than as an MDIO reference clock,
> given that it serves other purposes as well.
> 
> I already have some local patches that adds this support; however,
> since I have other patches currently under review, I haven't been able
> to send them for review yet. If you would like to implement this support
> yourself, you are welcome to refer to my patches.
Would it be possible to do what Andrew suggested -- add the clock into 
mdio.yaml itself ?

