Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F82606A329
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 03:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tVBGDrVm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Nv1cRF0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=reqEPGc9eeD5I/31zYKM3jdH+y0PTw0bjk0pxIfzsE0=; b=tVBGDrVm1sONac
	qkmYydGAiDXajGNtt1WKnb2MzRT3Z/d+bXzaMgXKocATB9AVeCMBVAD+lqBeNKzmYnV5sCsqOuBaU
	GBo0mPIyjIu0XLVYR63YCsj8gka4L1XbEwxyyyZYlowuOQy81745AscMnwwzMWOK+/dopxzq8V7Zr
	j0sMIykBK3pUlaDdm9FtKv/Kj4dSW7wBqeghiwqGEI6n8Sabu+I6X7SetPVQUcPKO7d3Jw/6GQLwp
	iezRhtIVr3wHlhQRaW8kbvTxtdJ5kj75RzNi2ODp2arQDF1sae/QxkZw8lHIGjmuh2KF9i7YxJjDv
	2x+yxa6FxZafIPBP+wAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYafF-0000000A3KJ-24Uk;
	Wed, 02 Dec 2026 03:05:49 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYafD-0000000A3Jx-2zp9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 03:05:48 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-cded3aee68bso2538596a12.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 19:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796180746; x=1796785546; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reqEPGc9eeD5I/31zYKM3jdH+y0PTw0bjk0pxIfzsE0=;
        b=0Nv1cRF0OOU7nOofMhh/QNTTcJ9R4SveH1N3EYyMJvFkLYE9BgJbZVWHUjb9d70XuQ
         fzKd9ooOX89ylEzWWa81ryOITMmHrbkNIQlUyyBZa20Drd/B6B5a4VPuUmPRL0FUNlPC
         Zx2phnKcbmX+WBX/xasTQ9wFwmwl61EH07vP1Dy2IfGKV0FMoI7KZHN56i93UTG00kT6
         96OkCn6a495FwZD2PjUxhYgALuaFekBWEOygK0KAGCXg4jE8VRVov7o2nC/7pkcDyZs3
         Ioyh3vp5Ymmf7HIQwDqBL9ZZmdJHb1IrZu76gXeIYH7m5iFn8zUX4fToZdjnU/I2kk32
         92rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180746; x=1796785546;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=reqEPGc9eeD5I/31zYKM3jdH+y0PTw0bjk0pxIfzsE0=;
        b=ArnpuWjsZfnH/Ciom8k/JIFhRKLOUeVp7JSOFl2zqIqfiu7VxYRAqZGxF0ZnrU4PbO
         NDAkupQpfAJnUqW6qpZz9uUe37PKQq6HJh5hByNMKIi3A1qc+Lj5acGMx3NYCIfK4ZDM
         yrkjugi8hVWbn2kp/rUvVmvfx3EhpfPy/qPZ4xut7AHHNGsaM/Z4KuzZAJwCCuxex1HN
         V/uf7Vetu922pd5y+zc5sKIC0eSdxBP4li/XE5uGcnBOPeY+CNqUgfZEkKyZnGQgFm55
         bBTFQSgGsdLrSbTp1FpkQevBNycDBgCEKkwOWYjPWTRPHGOwluP3B6ekP48awc/WMczf
         WBaQ==
X-Forwarded-Encrypted: i=1; AL+hErGXFl7oigS+JRv8uZ/aOKyivmA9ezpDIaY6C70d5BJFGe8+kqzhSo7XLZq87ZXaZQf76iOk6uHIsry8XHnhedkQ@lists.infradead.org
X-Gm-Message-State: APuU4Z8o3alt4bxM/47PUX+RwA+/O70dV69Mmz8C9edKhYQzc7BlFET8
	E+8fU9j+v+1zfdZwqMTYMVmnR7NZtBvIssz39Hf69/+E7wrq4upqZqIE
X-Gm-Gg: AZFdTZf7hs+OGmE8MozGOiEQlkcgfNpIRNydCO4wEPfY7kCpsL9Lhlvfv3nb5kUrlhx
	z6UkwCIGsfsgRdKWAOkk5+JNhmumnfEwbYjz/H8//mci5mOxkyeejsQ1ZxXizRv+wl0OuaB3uAV
	XJKUjH38VSWHDPIJ1FywsGeHWSuYMxZsNXSfX5OxRbQMYJ4bDdfYjl2y9Ye/c8q6K9vGzHW4QYh
	EP50yO7M//Oh5/aMrtGYOnre4yy9cmBB6IrjmKC0tApGXloT9rzemrCEFUKOtBWXUEVnqMbaGh+
	m0SsVd9z2jx+vpKPwjWWVNGA8K1+kGQImjOeMgheNIHvTgOLqvifInyOhFzF55/UHA+4+Vyjs0c
	R/H2BSAcrThINPpX8R/CV0PZtPfFavu2HFYcdkxShscRAGFOLEiOtXqziyUlTU036CgIzp8YH9o
	spwoC6FOOd9QoyMw1essVcUQJQ2rBAzZXYWlJlss+agJtvD9BE9tzZ7a0Zu74jfYsrMgqSXSHgf
	hkrAn/6nGh8efrNNPYtXO2Y/ZtCxi/t+2OOdgNA9WVY2SFv/CRv+5BHxmYQ2F4y8MlCv10Wuz5N
	QH312VlezjbSolcC9gEqGDFgX/GiTV1CBgNZhw7APv5fIdHW1yyV6byyWKLE8hzRw/RX7KUG9D0
	=
X-Received: by 2002:a17:90b:390b:b0:3b1:d40:2c4e with SMTP id 98e67ed59e1d1-3b41c56f34amr27231967a91.0.1796180746425;
        Tue, 01 Dec 2026 19:05:46 -0800 (PST)
Received: from [172.19.1.48] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm61139445a91.2.2026.12.01.19.05.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 19:05:46 -0800 (PST)
Message-ID: <543b7682-b18a-4fe3-be3a-53639c95e43e@gmail.com>
Date: Wed, 2 Dec 2026 11:05:42 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v12 2/3] i2c: ma35d1: Add Nuvoton MA35D1 I2C driver
 support
To: Philipp Zabel <p.zabel@pengutronix.de>, Andi Shyti
 <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Andrew Jeffery <andrew@codeconstruct.com.au>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
 <20261130032346.1720769-3-zychennvt@gmail.com>
 <bfa45b377cccdff79c4d739319c756dcf4b41a31.camel@pengutronix.de>
Content-Language: en-US
From: zychen <zychennvt@gmail.com>
In-Reply-To: <bfa45b377cccdff79c4d739319c756dcf4b41a31.camel@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_190547_773359_C73CDC02 
X-CRM114-Status: GOOD (  14.18  )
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Philipp Zabel 於 2026/12/1 下午 06:25 寫道:
> On Mo, 2026-11-30 at 11:23 +0800, Zi-Yu Chen wrote:
>> Add I2C support for Nuvoton MA35D1 SoC.
>> The controller supports standard, fast and fast-plus modes,
>> and provides controller/target functionality.
>>
>> Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
>> ---
>>  drivers/i2c/busses/Kconfig      |  13 +
>>  drivers/i2c/busses/Makefile     |   1 +
>>  drivers/i2c/busses/i2c-ma35d1.c | 800 ++++++++++++++++++++++++++++++++
>>  3 files changed, 814 insertions(+)
>>  create mode 100644 drivers/i2c/busses/i2c-ma35d1.c
>>
> [...]
>> diff --git a/drivers/i2c/busses/i2c-ma35d1.c b/drivers/i2c/busses/i2c-ma35d1.c
>> new file mode 100644
>> index 000000000000..29bed9eb28f6
>> --- /dev/null
>> +++ b/drivers/i2c/busses/i2c-ma35d1.c
>> @@ -0,0 +1,800 @@
> [...]
>> +static int ma35d1_i2c_probe(struct platform_device *pdev)
>> +{
> [...]
>> +	i2c->rst = devm_reset_control_get_exclusive(&pdev->dev, NULL);
>> +	if (IS_ERR(i2c->rst))
>> +		return dev_err_probe(dev, PTR_ERR(i2c->rst),
>> +				     "failed to get reset control\n");
>> +
>> +	ret = reset_control_deassert(i2c->rst);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret, "failed to deassert reset line\n");
> 
> No reset_control_assert() probe errors after this, or in remove().
> Is this on purpose?
> 
Not really. I can switch to devm_reset_control_get_exclusive_deasserted().

Best regards,
Zi-Yu

> regards
> Philipp


