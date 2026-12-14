Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A324606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mcRO+KZy;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=dQ/q3gHo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yVsohu5fdEP5wyyKaXIwVw04TBHW30/YSPXsgf/UIfM=; b=mcRO+KZyJzj86R
	MQMFGvvN+jVj6M4HYz2X8P0N/H44xQ2H3nY6CInf89RsHD+e258Ud9NePbdh4xpMfHeJ0u9lkn7+b
	RWOG0ql5Oxcspdt9Sq4OGBBRsv/7LpRYNXWPclGkWqL3Rvon3OmDu1gIufm9zhCnKDASACSzCfpfe
	1T/TGfKq7u2hw6oV5+9GYNVS9NuGdwX4a48vkN+U8LmCd8PuzEfO05YhAKAqQ9NLgqc6f0WOaZq+g
	j/0AlvTWRQbPKDYLodCxZD4/7zwqIEuM81AJkh33fsKmQZGJ9iq6HaaeAXYe65ZyVcw9VN2VW5afn
	JGlZLOxY3xmNBbMfZ4dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdClZ-00000008rIj-0iVr;
	Mon, 14 Dec 2026 20:35:25 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdClW-00000008rHr-1pNg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:35:23 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-48e47347279so7577f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 12:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797280520; x=1797885320; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yVsohu5fdEP5wyyKaXIwVw04TBHW30/YSPXsgf/UIfM=;
        b=dQ/q3gHo3zO/f4pe68ZjJJJ3JXE8ZhGplKpGKIuBOwA1mUXCbkBefSMRE2LKoxYujj
         zZGNf9EnWXG+KfUmoDvR5Wpk8qhwhGfQXWnOsuF5HUR4AjuXZoTovaesbxtC1r20T5Tr
         R0g6IjvK5UW3jRhTje+tAmlFjNUeFCfBreGoOEjsAdwDzA/xmcy0QObre3xo1hQbMFLi
         J/1WBBdRm9RnMP4Ypbumb1sXN+sQi6L2886FCVmAIKaNsxeTnMgCg1Sf+GE9LIj/WPKS
         khqnwCzL9tmlnGumwwsBr2z03j9DJLneyUK+XPUP7Hw6CG7l1iqyrFQLkqKAbviZsAwv
         z8hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280520; x=1797885320;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVsohu5fdEP5wyyKaXIwVw04TBHW30/YSPXsgf/UIfM=;
        b=cJuAzgKa4juUpqC09WjuSMPCWl7lNtg3rp6fpMzmodEdCDWgWRcSBXUw64bGxToAp5
         EqzMazw9upt3ZGoCCjwMhWdAF3JsiM3PP8YsL8cQGqiae65IbS1fW9wRFi90RM9hTBUi
         1DlLxti+KbcudeHIEfPklUQyyGSKoavSANkRCUJaHuo4lahOZxJa5DSzXxIwxI1Kg2gU
         TwueP6A9Up2yog5KcCUt4b49xTCEOebRj9vFNULHgntknaZJpiC7/rVvip5ew8HuBid2
         VU6Vo4nMPfdDo554zMHFY0JiHbxGLyKEmeESfNU0i54ZcsmhMlkLcr4ZvVIizVzaUoOi
         WgJg==
X-Forwarded-Encrypted: i=1; AL+hErFkogl2Gq1gdEjZ90PVPl/MtFMd3jJH2i4NziKuKBd+WuJ5AInljK5lCIQdhiM1W0ffI6bzY9a3l4F18A6EWVQw@lists.infradead.org
X-Gm-Message-State: AB4q+uEZIQJIaNR8DEtZMjp3tD25nGtn4kQwAstd6zLcDhqZnt2S12Nc
	nuCMpal2CK8IDH7ue9r/vBoa76yWNT+Ps/xMziISPl36/35WOE03JBhnU2JhjMDBc5M=
X-Gm-Gg: AZFdTZc2E7ajYa158qj0MSSrPUmtzK3oPhQe0eN7UadQvYf9FnPcLPM8Yo+tczZnq8q
	JB5tFhHNHCPWNj5mfUucD8woeqqffvMPljGf9h2eJ3x5T8/S98TxJgMvvu+cC0dYIU6RL0Iq9SK
	KNqPaFUCoapR5+Gr7gmkfs3KhT+xjlXerSpoMwFYy1VCX6yzTYBJUTZeW60wCHnu7TqAbn7TgO3
	loOIRwdSPAw4B3DRWs1+sCyr2n/3ZK2FrWzzM6vtSbeTC6rMTdkHAQUrk+uX4EIWnCWsZ5hivPF
	8IEYgh2P6Hourmdu+RmbB/J33TwrcPLbB9EI+BvHK3DCIe+AcFGSb3oWsPjYllqHti4EZm3aI0H
	E6QUUmmSrNYCj7SLZ44gccgFvTKu1mMqXLa15Slbhqk1SssbDgjpCQZRZR8RVb3h21MgOcbGlmW
	4kOmVMig4cNPljBoqBYtbez5XOIZUXW4lD1kneMbg+Xf6e4+iUhwBpv+tc9CnQCY1zhI8FB5c4P
	C/zSMy4jGSYNbAgTwFdobSXf3u1GjSj4ortewBV9tF9SUrMlb25MtDptoKuC0v8ZcLGptaZeXq6
	QVny61OUJVnWcVIjf2rnd5wAIGIE+VW4zF8vhg==
X-Received: by 2002:a05:6000:1869:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4e557100690mr13185302f8f.6.1797280520460;
        Mon, 14 Dec 2026 12:35:20 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9041c2f2dsm258962f8f.33.2026.12.14.12.35.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:35:19 -0800 (PST)
Message-ID: <6ac56f32-d118-49ee-94f4-cf3ed1bdd9ae@tuxon.dev>
Date: Mon, 14 Dec 2026 22:35:18 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 14/16] ARM: dts: microchip: sam9x60: Add OTPC node
To: Alexander Dahl <ada@thorsis.com>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Ryan Wanner <ryan.wanner@microchip.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>,
 "moderated list:ARM/Microchip (AT91) SoC support"
 <linux-arm-kernel@lists.infradead.org>,
 open list <linux-kernel@vger.kernel.org>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-15-ada@thorsis.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261207091603.37152-15-ada@thorsis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_123522_523578_E2C90D8A 
X-CRM114-Status: UNSURE (   8.65  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 11:15, Alexander Dahl wrote:
> The One-Time Programmable (OTP) Memory Controller (OTPC) is the secure
> interface between the system and the OTP memory.  It also features the
> Unique Product ID (UID) registers containing a unique serial number.
> 
> See datasheet (DS60001579G) sections "7. Memories" and "23. OTP Memory
> Controller (OTPC)" for reference.
> 
> Node disabled, because not critical for normal operation of the SoC.
> Can be enabled on demand by board dts.
> 
> Signed-off-by: Alexander Dahl<ada@thorsis.com>

Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>

