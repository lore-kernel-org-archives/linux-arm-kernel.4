Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BAE606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 00:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MEq+uv9N;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fe1uHX3S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kMkkLi/jVHrtTw5cmGARtAJtOds4vIyD/XY2GkrYQpU=; b=MEq+uv9NLRlrtD
	LvU8CNUlagPNjHDZsMdC4cuJ2q5jtDUbKLhs7dO1VzyGFveo7K5rbuO6ubEOn3jwcdLsMp5MFOb1B
	p9A6/0HxInMUgPzkvDBN01U7aSDwm63Ido5jCGX+CHXKi4FdE5UORLouCtY8UUGdziUiY8UdN2EkZ
	S+MTgQnkEZz8TYdbd4yAspdLDc34V128CEgSGVmE5MXKFZoK2h4l+DpKvuSMh7Khiv2HZ/8kr2Ji1
	g9oOnnrMeFGs0bjlWk4fducT+I6a52yyUauuiQ/G6jv21wHZU3BaDaW/jkcWVi/dajByyac08wV6w
	J2s4i+tfVSM1i7VwTRdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYv0L-0000000D6Rc-0Khn;
	Thu, 03 Dec 2026 00:48:57 +0000
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYv0I-0000000D6RH-2aya
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 00:48:56 +0000
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3b0ae87069dso5736344a91.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 16:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796258934; x=1796863734; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kMkkLi/jVHrtTw5cmGARtAJtOds4vIyD/XY2GkrYQpU=;
        b=fe1uHX3S46pBlsRrLvVolyA84QY7C0j8yvKCa+MMHe0AZ0lkVtdyRt/3GC5ZEXRBX4
         xkZRIGp7SaIfGzsShgE344/efJyYRZ3hX3hVJnhHlLTeQg+N+EC9flijyNJbxa1SoEuo
         wQgtYWkJeDaTQGVsQyJvKVuDTnnVruVfCDEtrsW9ffIqrFGgnqvD4sKUOpY9XjDRFYrC
         tyia78tfl7T0xixJD/Udef8cNJbDjoV8k7fEjo/d4xanUvCCVL5fhRTDHjmQsyLt+eLU
         Vm2vhUUcHAnugOL+0ZTxsJ67ct/oVgeEKvpVA5DCtMAA64wRg5/TisuQrBW7e5ocuDOo
         UhQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258934; x=1796863734;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kMkkLi/jVHrtTw5cmGARtAJtOds4vIyD/XY2GkrYQpU=;
        b=tl/Sc5Dd1m5ykymV959r8Zi5Rfwo96HSQdXWdZrhnqcQWhoKrO/L4TrK5+6NmnwgLz
         SsBjS6CPXFFbAnh2g/xGO+yiD/xOxkOV8R6LRLNlHmXiUDpHmbm/VGrQPNaQIxQmSu+U
         1gSWzpSA1gUpu+KPtYgSTpgRcqxjub47JVkHVjPiPHWxi48/gW8ix1Bqx4z7ar0B8W5t
         Ks5Jm9XYkcLfy68rM0/eJ/Ru7PstJtXLgxiasc7J6LoUs09ah6Fj6v85BofunaVCCTmd
         JLzuHSHR8Hpu36qN7gX/1YDiymhV2j2+1d6SLga6Xshrp46s+j9F2HEuNy+Emd+c+N+K
         AQ2w==
X-Forwarded-Encrypted: i=1; AL+hErGnwCEqR/wUQ/pC3/1mR21JLSEH+bs3Bceib5vmWd+/59BZJxI6atkpndViWmxNBi0nKUNTDtUPGAV8Y/Zx8CQJ@lists.infradead.org
X-Gm-Message-State: APuU4Z+eAbMB1uQikqoFnG5L7+2yzYCRylFv07DvnQFgOoqBiXDZeJzY
	q4GgweWP4VfiI+7tshBJmumzWxpfdd/tngt9uNjfgNumsOuIxnS1+fq9
X-Gm-Gg: AZFdTZcPiDuPstVMNz1kcz3eE91hXvAlS7q0EibSAyRjr/4vyKMZNUTU5Ga5JhAg1Ru
	CYTyt023dQlU88UtRRNZi7xiwbmxITsi5uVT23OqJ20RqjjevZoDZtzZG/Vbo6+FGa0Wj45+1rA
	pOWHlRMJGtDFZypj5kRKnaO3ZiPCc1NBdbxLrbBtB+JjkT13ODBFeeUImig78XiIYwT+4FLyJhH
	pzYFJtui4BFvjfjuU5F+yXT5fhV2yAx7NkplZlkl9CrKdYFPTv9BE/KNk9MQ4DGoMCgW/LotaCE
	VxyuepE4WwaMYxJFzWBfMrq8MfOUnHYSCP5Z/vFE7miJSc9ZilkCAj3t18K8kAptkKa/ZUqZnZI
	ioAv2wfaLE6ZyrYKgJi7+jRcJXvbrxDTj4HqULjMPWY7abQE+H3IYlZaaRrhg1OdCXhazccyM5g
	oJ/FAks1lW/CQj/yeN43gpSk+x2+7UFDfM+IxvnmXK6dSx81bZcPccbR13QZTDOgyPrAtHx3Urs
	YFxo0QcimqcZF71LG80RzP0TNnFii2vFy+JXCtJ8HnfQ94Rddt4QBnT8Ws583yvc7qUzDo53msi
	brR2rrctE8XwFitP05IpwbsDB30/td6VDUni+DR83CrSjSFioNFot8srNlGsloIO1pj0V9228r6
	G
X-Received: by 2002:a17:90b:4cd0:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b41c925a85mr43768792a91.24.1796258933559;
        Wed, 02 Dec 2026 16:48:53 -0800 (PST)
Received: from [172.19.1.48] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784e6d1sm1482778a91.5.2026.12.02.16.48.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 16:48:53 -0800 (PST)
Message-ID: <ac11805c-241a-4740-abcd-86423573e518@gmail.com>
Date: Thu, 3 Dec 2026 08:48:48 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v12 2/3] i2c: ma35d1: Add Nuvoton MA35D1 I2C driver
 support
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Andrew Jeffery <andrew@codeconstruct.com.au>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
 <20261130032346.1720769-3-zychennvt@gmail.com>
 <axAxYeQGI5HEZ-yi@zenone.zhora.eu>
Content-Language: en-US
From: zychen <zychennvt@gmail.com>
In-Reply-To: <axAxYeQGI5HEZ-yi@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_164854_664810_582AAB9C 
X-CRM114-Status: GOOD (  10.30  )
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Andi Shyti 於 2026/12/2 下午 11:09 寫道:
> Hi Zi-Yu,
> 
> ...
> 
>> +	if (!device_property_read_u32(dev, "clock-frequency", &val)) {
>> +		if (val != 0 && val <= MEGA)
>> +			busfreq = val;
>> +	}
>> +	/* Calculate divider based on the current peripheral clock rate */
>> +	clkdiv = DIV_ROUND_CLOSEST(clk_get_rate(i2c->clk), busfreq * 4) - 1;
> 
> I would use DIV_ROUND_UP() here: rounding the divisor to the
> nearest integer can make SCL exceed the requested bus frequency.
> 
> Andi
> 
Agreed. DIV_ROUND_UP() is more appropriate here.

Thanks,
Zi-Yu

>> +	if (clkdiv < 0 || clkdiv > 0x3ff)
>> +		return dev_err_probe(dev, -EINVAL, "invalid clkdiv value: %d\n",
>> +				     clkdiv);


