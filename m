Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94883606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oJJ19HtJ;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=e2aVs46S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+OGzRhKDmZgUEY0voiBxcLn1mOuGqfVcJeowqb14w7I=; b=oJJ19HtJtSSkro
	KPAzprw3K8rNJLLBjQXwKUf4BUTErOKKx6BY8PWxTzohIM5B6TksvMBNiGSVt6hHzftywur3kRLcg
	aYn+AckaCyfKRMjg9dFe+UzBGz3PqvsFhkIB4yPVILOn9D2WrwfOIuGdaiNrFJpwQxXkK75mrmJKL
	/u8NJ6Z7aHpg9zwvf1kYsLTtAqkW/UCK0LeP8ZTz88Svp8jEZHMy8wPHxJ8RyZ7gmvifrLqQJ3x2C
	YdtZ8WEocObHjmdU9YXZ4trWrUK/MzMcqJeNJrDbZIz5TlGG8EhniIAK1rW1CsSorMqemixt3KZkN
	2TltPl7RKztLADW75OGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxhV-00000009XPr-1aDX;
	Tue, 08 Dec 2026 16:05:57 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxhR-00000009XOr-2kCg
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:05:55 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso54966385e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 08:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796745949; x=1797350749; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+OGzRhKDmZgUEY0voiBxcLn1mOuGqfVcJeowqb14w7I=;
        b=e2aVs46SD90AvA4kepQBHj4HT2O2AoVxs++pDtWo/lp2NhuXceetAgF7gcPKHkPSUM
         ZuMiVgCMCiOWonQjk9JaAhzSdyxsOTK6NhnmpDUYe7LFQyOplfyw0uvfOCBE42q996lB
         ArCUqI4iYmScbxtBCoHCkuRgbbTQOlxqJjFxdEz835W/XcBjO+P1DcSUUK8ZrRpvXNSf
         MLcQ/pIOROYsTl6rOscB/LKJAslMd+kLFx4XwQU/fVJCvazlEwqDy6fwHT9YH9c77Cut
         63MMQMRtT4j6YYBtvXfIBuuScD0qY5wu+Mz8iDgr0P4maFj9U1Fem2LM3SEzIuMlaLpt
         +bIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745949; x=1797350749;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+OGzRhKDmZgUEY0voiBxcLn1mOuGqfVcJeowqb14w7I=;
        b=tYiHeRt4P5Z2l+QBf4FcO9EUxaL6cqXLj3umlDNON33nWHzmuAT2iD9B6OMfjHdqTX
         IU92Rpb577PAs5i0XfOijVmCpeSY2uNoe0br04QyAI27sF6LssibgGwY+w6FQD2xg+jl
         /uRUm9lNPR+Z2axPKfCtFZGaXZUwjbWPHO+A6c9e0hMWmoJITW3ESM1gAPUnQ6jRrCbf
         rtMNBzTukZ+6y36fEGcjwqwAYAJw3NnAxgPQbP1pqjdFstx+1y6C6TGXhzk+2vD5j3cg
         YTN6zAU0EA0khpPTv5vR19KA+xL6m2eF3Y+aHJ3taJWy3Mi3uken1DodF7LFsNvcWjP6
         CKQw==
X-Forwarded-Encrypted: i=1; AL+hErE7bJthXguq4qF0v43+PlwnJNG6w0Gul3o5m9gBUhYV5hOmOZyxJ5vsKe10UM9MB5kwY0fYnhxwboMvXOT4Mhtp@lists.infradead.org
X-Gm-Message-State: APuU4Z+H54LJhZ6OAGNZuTNWg8ghzMeh/5fQi9RjiRvG/IX4IK7Nm1wP
	AdCpxaCBd5p2O3DWjWtVlVo9fqnD9ZMxM/huPYahrO7zh4+CKbqYAEpEwr00922sTlk=
X-Gm-Gg: AZFdTZct36kPNzJ/P4EKoy1WgNV6TgO1Ns4n6c1q0Iun6lBNAbwQOwAc33KwOMyeBlB
	vCrZVtUbp1wV+KKagbzzKpDPW29pmqCHR79zcmZ+hiK5nZxi3XU1PTvjZ6LWHgKjWiaOotBgcsn
	J0iZdUsfmjc5yXbAHpRVy45grcjR5d5kSp09Cc5icnA2u6yeXhxDWkkOsawd8F46LZbQyFbCHsW
	hECDZ1HKMsyq753KYFTA02NdZ+N5XEEjykLXp1PvNN+HHtaqUaAcNyPK3TQ6KlsWhAzmBvbueTW
	H3e6CPpSCl80gRDQQlG68KboZbRigJImsIV78rs7InWutBetzeT/llIAno9U1cC0m7BmQxkGmQX
	Um8kFJCTS0MLqG7Jdn+C37xYYSVcnSCM5LK6sy5jsYqPQpqBjSR7rN2ew+4Q9qqTqYOk6dPbvau
	iZwI5qDM+8kaN/lkK97nIUqMN+fWygZF0LumM2gMyz0rNz3tUZmsqYaLC31Q4dERB+10lee23v/
	geJvm2tenrXdrGXrQKeYbgRJOmdsHRJLjWXkXpdgHcT+NQG1gZm5Z4KYm/pq/eD/WAcbutKjwhc
	LRHscVt35NQZtrK7p7Zc+mFtErsBDbhkPvZn
X-Received: by 2002:a05:600c:4f84:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bbeb84cd78mr285443565e9.7.1796745948811;
        Tue, 08 Dec 2026 08:05:48 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5206bsm82717095e9.13.2026.12.08.08.05.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:05:48 -0800 (PST)
Message-ID: <14ece239-497a-49ce-8d95-d789432aa142@linaro.org>
Date: Tue, 8 Dec 2026 18:05:44 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/4] dt-bindings: mailbox: goog-mba: Add goog-mba
 mailbox bindings
To: Douglas Anderson <dianders@chromium.org>,
 Jassi Brar <jassisinghbrar@gmail.com>
Cc: Lucas Wei <lucaswei@google.com>, Joonwon Kang <joonwonkang@google.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Subhash Jadavani <sjadavani@google.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Brian Norris <briannorris@chromium.org>, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 Juan Yescas <jyescas@google.com>
References: <20261207221902.1761867-1-dianders@chromium.org>
 <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_080553_850125_30326EEE 
X-CRM114-Status: GOOD (  20.80  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Douglas,

> +  The "host" of an MBA instance has full access to everything in the MBA
> +  instance. It can access its own private set of "host" MBA registers, the
> +  "global" MBA registers, and all of the "client" MBA registers.

would it worth to specify that the global registers are read only?

cut
> +
> +properties:
> +  compatible:
> +    const: google,lga-mailbox-array
> +
> +  reg:
> +    items:
> +      - description: Host registers (not accessible to client)

why an AP-inaccessible host region is described?

> +      - description: Global registers

if both items stay, maybe add reg-names too?

> +
> +  ranges: true

ranges: true allows any number of entries. A maxItems: 1 would document the
single client region

> +
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1
> +
> +patternProperties:
> +  "^mailbox@[0-9a-f]+$":
> +    type: object
> +    description:
> +      Each sub-node is a single-channel mailbox in the array. Mailboxes in
> +      the array are spaced 0x1000 bytes apart starting at offset 0x0 of the
> +      client register region mapped by `ranges`, so a mailbox at offset
> +      `index * 0x1000` corresponds to entry `index` in the global registers.
> +
> +    properties:
> +      reg:
> +        maxItems: 1
> +        description:
> +          Offset and size of this mailbox's client register window within
> +          the region mapped by `ranges`. Must be a 0x1000-byte aligned

can we make the dt schema check this constraint?

> +          offset matching the mailbox's index in the array.
> +
> +      interrupts:
> +        maxItems: 1
> +
> +      "#mbox-cells":
> +        const: 0
> +
> +      google,rx-payload-words:
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        maximum: 256
> +        default: 0
> +        description:
> +          The number of 32-bit words in each mailbox message from the remote
> +          processor. May be 0 for doorbell-only. If not specified this is
> +          assumed to be 0.

("If not specified this is assumed to be 0"); default: 0 already says that

> +
> +      google,tx-payload-words:
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        minimum: 1
> +        maximum: 256
> +        description:
> +          For queue-mode only, the number of 32-bit words in each message we
> +          send to the remote processor. This is only for queue mode where we
> +          need to divide up the message buffer into chunks.
> +
> +      google,mba-queue-mode:

so google,tx-payload-word implies google,mba-queue-mode but
google,rx-payload-word doesn't.

Would it be cleared to encode the convention directly, e.g.
google,tx-queue-payload-words,
google,rx-queue-payload-words,
google,rx-payload-words

Or maybe have a single convention property, e.g.
google,mailbox-mode = "rx", "tx", "half-duplex", "rx-queue", "tx-queue",
and google,payload-words.

cut

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    soc {
> +        #address-cells = <2>;
> +        #size-cells = <2>;
> +
> +        mailbox-array@5240000 {

mailbox-array isn't a generic node name. Shall we use mailbox?


> +            compatible = "google,lga-mailbox-array";
> +            reg = <0x0 0x05240000 0x0 0x00010000>,
> +                  <0x0 0x05250000 0x0 0x00010000>;
> +            ranges = <0x0 0x0 0x05260000 0x00020000>;

if host, global and client regions are always contiguous within
an instance, we could have a single reg covering the whole block.
Is the layout fixed?

> +
> +            #address-cells = <1>;
> +            #size-cells = <1>;
> +
> +            mailbox@0 {
> +                reg = <0x0000 0x1000>;
> +                interrupts = <GIC_SPI 250 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +                #mbox-cells = <0>;
> +
> +                google,tx-payload-words = <4>;
> +                google,mba-queue-mode;
> +            };
> +
> +            mailbox@1000 {
> +                reg = <0x1000 0x1000>;
> +                interrupts = <GIC_SPI 251 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +                #mbox-cells = <0>;
> +
> +                google,rx-payload-words = <4>;
> +                google,mba-queue-mode;
> +            };
> +
> +            /*
> +             * Mailboxes at 0x2000 and 0x3000 are allocated to another
> +             * processor, so they are omitted here.
> +             */
> +
> +            mailbox@4000 {
> +                reg = <0x4000 0x1000>;
> +                interrupts = <GIC_SPI 254 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +                #mbox-cells = <0>;
> +
> +                google,rx-payload-words = <8>;
> +            };
> +
> +            mailbox@5000 {
> +                reg = <0x5000 0x1000>;
> +                interrupts = <GIC_SPI 255 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +                #mbox-cells = <0>;

direction isn't described for non-queue mailboxes. This could be
doorbell-only, variable size TX or half duplex.
google,mailbox-mode and google,payload-words would work here too.

Cheers,
ta


