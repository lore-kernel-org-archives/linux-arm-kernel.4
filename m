Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBE4606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4djkZwY5;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xJJETVpB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2z4JfhnkaNuRTuZ1P+kKdGcVnP5o+uq6Z4MR4JWV0Fo=; b=4djkZwY5/1tldN
	gFdqeFOqSVIQNMG/A+ScYNm2rdNHr0PBp0SDjW/jUovzEvX7y+m7aFAZZzUwA9bS4jsfm6DwEygWg
	OhMpU/FuoRplsiBcbfOi/yIa0R8+JQ7Sae2sh9v096sEIXQDGUBVYVpXWMw1O40Y6ywRLi/QsQjES
	bRMkbTiEnvDfL6+Lw5y+gNw87syCThrHsRUU6ppy6vEY6kz0z+HS+Vu7SM6ApRhlgnrnCOLlSDEq9
	212+6qc9ltwtD4AonAX+KapHhBThbOrO3VFvl/E2f+V77U+kKx8y41NUeEr0whN2Wc1oxQ/UzRf26
	1aIRSeCbwiCHR4l8ZVTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG78-0000000Bu1v-2ZQR;
	Wed, 09 Dec 2026 11:45:38 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG70-0000000BtzY-23OQ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 11:45:36 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so6795635e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 03:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796816726; x=1797421526; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2z4JfhnkaNuRTuZ1P+kKdGcVnP5o+uq6Z4MR4JWV0Fo=;
        b=xJJETVpBfqYSimu3KeQd1cZ3MnVGfZ+wZuOaK2H/9orxyTTFxHCdINv53WzP2HR/+8
         bpeNGRwXlNGaPRWP0F6apxF2ylEDESCcwEZTsTtfi8oW431qN1D7gVsdudOHWX3GnWeB
         KAZn7wPXV/BSHt/nJUeKkSvLBymCWC6nDuHjE108dONi2WNDL+hNQ3cOMioghL7+Wb9i
         4of48RuYhnGkrseL1WQ8/C9APulVZz/el1V0XLiSHEmnFE7nZFdAcXg6zAjyFPJnyvlR
         rxWumXa9RI6ixGdbLYMVKJUH+9Xp+NczdHW7pGnYZyQEuU5m5hckwzC8TQvWxcpr2F15
         iOQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816726; x=1797421526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2z4JfhnkaNuRTuZ1P+kKdGcVnP5o+uq6Z4MR4JWV0Fo=;
        b=uehACpAJ9oDOBBOFsV8sE58HZ8uTL7cPmB+rPRWclZ0wdJlrGdYjbfNrjwvJbIUTkM
         /e18CdJKSTNgNrU5t4mr3PI2PnNFIYtxgIJCqAKWb35DYc8NDjRMOFF6cv8Tgwl9KXeH
         pBLK4CPv9AbW6zv086t7J+IBP8P+PsOXOL2eD0hk605wvsifHjaxi+4NfNl8UMLfUD9z
         ZZI8qXmZ1aNk3bGQzauystGS5vkWAbPlBoW8YC30uN5WlWGWVzErKydn9N0k2m6wUS+K
         ayiyn3ir1Go3MDQvLk1R43APoUZgZNHcsfAm3xyaLzRrWTCOP8PX8EW0CQlak9eiZew3
         aB1Q==
X-Forwarded-Encrypted: i=1; AL+hErFRluWIEz2X96cgageRv1pP+EjNWu/dpLxXoT0a7HUwjroyXr9VTh/tpq4Y80iDnpoWPfnAqLjBptSLXpuSJcPU@lists.infradead.org
X-Gm-Message-State: APuU4Z8fCN8KZB9C3wd/Q5UIUUWiSpFTV6/TsW4E5GlSUBFURXOdvH0u
	HlAcHL6c4VUfhS4mpN0kTIJPntVOHGyNh3VIPOBpfNAnOT24CUk5PMyF+pmW4s09kXg=
X-Gm-Gg: AZFdTZfgTapPrxuU1ejbDXknaVVRFsWEpspc66WYIZHxWou+ZxGA7I+ZGx+eLM8OTOb
	q0cMmEw/FyslyybGsFIvCqcyCtneNkgXpePq5iTBNJ+wL8xZyJ/GswRaI8YXM/NYjoWke2Y9J71
	7heH6PM6tQDilTcS+MdJwh8RprTNx5igXOl0ceo/RyPNKQFKWk4IbGt0k+PsTuQpTI0W+JvEgYo
	fVpxS4VwS8mDGJREXogvHc7xKEqnugHFzDaLCKNld6+LE668Hk6rOX8QOuDqs0BGlE4s13AMF26
	DgDvo8UCoPutZXQZeeeMvYvwlouZzdXUaoDSNEzMNYW3gMsoDQpVlATWxP6yrZ9goQDf9kQSEfN
	4UMFU7Pd0EJuuvCv0gracFIZUi9R/aXd1ab1aJy4HEimTAIMrekJCJHlSmXbC5KnVK4/hVFKc/y
	YZ9enINnFMIft3A7gQGpmBpGSyglgRqwOcR8blGfc/SKYuEjv2lht9e6belzodvV4LwSY1nytp4
	QYlbbHmJXlyL0I2k1YqnNqBK3x935oQxigae8cCeQX5yND/aCKu+oCudqYrfYV20sNiDP0fWZiB
	3/adQwz1W+uYxPvhyMzi8vj/i169F3EqOyA9OA==
X-Received: by 2002:a05:600c:8b56:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bc0ed447dfmr47821955e9.30.1796816725945;
        Wed, 09 Dec 2026 03:45:25 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm5804481f8f.43.2026.12.09.03.45.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 03:45:25 -0800 (PST)
Message-ID: <cdf3ffa9-7981-4286-bb5f-78914bdca1ef@linaro.org>
Date: Wed, 9 Dec 2026 13:45:22 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/4] dt-bindings: mailbox: goog-mba: Add goog-mba
 mailbox bindings
To: Doug Anderson <dianders@chromium.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Lucas Wei <lucaswei@google.com>,
 Joonwon Kang <joonwonkang@google.com>, Krzysztof Kozlowski
 <krzk@kernel.org>, Subhash Jadavani <sjadavani@google.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Brian Norris <briannorris@chromium.org>, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 Juan Yescas <jyescas@google.com>
References: <20261207221902.1761867-1-dianders@chromium.org>
 <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
 <14ece239-497a-49ce-8d95-d789432aa142@linaro.org>
 <CAD=FV=UNvwncoGxBEAk4SXw7oFhDSOCGV0UvbVihZd4e1EH7RQ@mail.gmail.com>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <CAD=FV=UNvwncoGxBEAk4SXw7oFhDSOCGV0UvbVihZd4e1EH7RQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_034535_409126_399188BF 
X-CRM114-Status: GOOD (  32.43  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 7:07 PM, Doug Anderson wrote:
> Hi,

Hi!

> 
> On Tue, Dec 8, 2026 at 8:05 AM Tudor Ambarus <tudor.ambarus@linaro.org> wrote:
>>
>>> +  The "host" of an MBA instance has full access to everything in the MBA
>>> +  instance. It can access its own private set of "host" MBA registers, the
>>> +  "global" MBA registers, and all of the "client" MBA registers.
>>
>> would it worth to specify that the global registers are read only?
> 
> Yes, clarifying that makes sense. In hardware, almost all of the global
> registers are read-only identification and configuration registers
> (version, mailbox count, per-mailbox buffer sizes, etc.); there is a

Can configuration like google,{tx, rx}-queue-payload-words and
google,rx-payload-words be discovered by querying the global registers?

cut

> 
>>> +properties:
>>> +  compatible:
>>> +    const: google,lga-mailbox-array
>>> +
>>> +  reg:
>>> +    items:
>>> +      - description: Host registers (not accessible to client)
>>
>> why an AP-inaccessible host region is described?
> 
cut
> 
> Since these bindings explicitly describe the MBA from a single client's
> point of view, I'll drop the host region from `reg` in v4 so `reg` only
> describes the global registers.

sounds good

cut

>>> +      google,mba-queue-mode:
>>
>> so google,tx-payload-word implies google,mba-queue-mode but
>> google,rx-payload-word doesn't.
>>
>> Would it be cleared to encode the convention directly, e.g.

cut

> Does going with `google,tx-queue-payload-words`,
> `google,rx-queue-payload-words`, and `google,rx-payload-words` sound
> good to you?
yes. Unless these properties can be discovered via the global registers.
 
> 
>>> +        mailbox-array@5240000 {
>>
>> mailbox-array isn't a generic node name. Shall we use mailbox?
> 
> I guess? I don't feel super strongly about it, but to me it feels
> weird to call this a "mailbox" since it isn't a mailbox itself.
> It's just the overall container of a bunch of mailboxes.
> 
> Do any DT maintainer folks have any opinion here? I guess if I
> don't hear anything I'll change this to mailbox@ as suggested.
> 

yeah, I'd keep mailbox and mention in the commit message that the
parent isn't itself a mailbox provider.

> 
>>> +            reg = <0x0 0x05240000 0x0 0x00010000>,
>>> +                  <0x0 0x05250000 0x0 0x00010000>;
>>> +            ranges = <0x0 0x0 0x05260000 0x00020000>;
>>
>> if host, global and client regions are always contiguous within
>> an instance, we could have a single reg covering the whole block.
>> Is the layout fixed?
> 
> Two reasons to keep the parent `reg` separate from the client `ranges`:
> 1. As noted above, the host region is not always mapped into the AP's
>    address space (for GSA on Laguna, the AP only sees global and
>    client).
> 2. On Laguna the global (64 KiB) and client (4 KiB per mailbox) regions
>    are contiguous, but individual 4 KiB client slots are
>    firewall-protected and may belong to other processors or security
>    realms (such as TF-A, GDMC, or AOC). Keeping the client space in
>    `ranges` and giving each AP-accessible sub-node its own `reg` means
>    Linux only describes and maps the slots it actually owns, and avoids
>    overlapping parent and child `reg` windows (which would conflict with
>    `devm_of_iomap()` claiming each child's resource).
> 
> With the host region dropped, the parent's `reg` will just cover the
> global registers (`0x10000` bytes) and `ranges` will map the client
> region.
sounds good
> 
>>> +            mailbox@5000 {
>>> +                reg = <0x5000 0x1000>;
>>> +                interrupts = <GIC_SPI 255 IRQ_TYPE_LEVEL_HIGH 0>;
>>> +
>>> +                #mbox-cells = <0>;
>>
>> direction isn't described for non-queue mailboxes. This could be
>> doorbell-only, variable size TX or half duplex.
>> google,mailbox-mode and google,payload-words would work here too.
> 
> That's intentional for non-queue mailboxes. Unlike queue mode (where TX
> vs RX changes how the controller sets up virtual channels, queue
> tracking, and IRQ masks), in non-queue mode the hardware is symmetric
> and the controller driver doesn't need to distinguish between
> doorbell-only, variable-size TX, and half-duplex with 0-word RX. The
> client driver passes the TX payload size on each transfer, so the only
> thing the controller needs from DT is how many words to read on an RX
> interrupt (0 by default).
> 
> I can add brief comments in the example above `mailbox@4000` and
> `mailbox@5000` to make it clearer what conventions they illustrate.

sounds good, thanks!
ta


 


