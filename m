Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09592606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 14:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mT4MPF18;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SG0PPCag
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Rl8yCYypPdSSet1p8gxXHw+zUpIjm13sTe3wyxAR0ew=; b=mT4MPF18UY1L/y
	9xsAFvCx/6LAABT4gCzoG+HXQxW0RI9tWo+HI4Lw+jy0ioWeQVX8zwTa7Ost0PPC8sNu6pcNd4Tde
	/FHZSQub+Y0wd/VnKgdHpoAsXuRC/0akKt7JShUFpvKzniFx/7zETJMAB0NhH5kJnDpaTb38aJ4tM
	dpjjWmsQyacmhaIjJ6yd/5AmM5wYYbZe95d8hA2AsGxzCtoJXd/4NoZnUvLJ1YdLpJCRH1BoGduuG
	sLoN5AiW1KjQ4oJvH1SJqJYqGaN+p0r/KIq9GMHoHVUTGbrFzL+YIkYT+MyCYcgdy+wWb0gf/iJ8H
	NC2ku/OGRl+s8NY/JLdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpjs-0000000E0ZH-1P4v;
	Wed, 16 Dec 2026 14:12:17 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpjm-0000000E0Y9-1Tfe
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 14:12:12 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4a358881793so1261234f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 06:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797430328; x=1798035128; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rl8yCYypPdSSet1p8gxXHw+zUpIjm13sTe3wyxAR0ew=;
        b=SG0PPCagfrvKW3EE8/rkbsQDDLIQaA+4KyxSsBUAjVoBZZjfqcVtlSdWN1MgI4XO6H
         PhCdwHhQ0t2FQCMoj+bq83DGbKuvwHugk3R0X0I/GPLWiNrO4MbLh9HE+/NvbeaVFfxt
         XSkCbgMe8Yfc96QG9+oCDt6B7SyMc/DXGEQnh/zG+btG5067g0pWg2/hohzz/Y8+bPJu
         FtPMKI715TYcO+TfjJRkTS3JIQDf4m1m89/MfdGVwuutIccLvOSG7wO0v95O3JSHPEkn
         NvDa1ccwUxxCGOyzwxPdncKuOs7pOnKK1HJasdDagP9102Ab4IKLv/8YjFKlETwVfi0H
         NMNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430328; x=1798035128;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl8yCYypPdSSet1p8gxXHw+zUpIjm13sTe3wyxAR0ew=;
        b=sKCwsDgyX8B4e4mJl/51wGpxoI0IJF/tYuB3ZQpwtfyCAT0ll1dpLC2GZHYMzPUl63
         7tMImwSAjP6LbnFx8fw4F3kaZzrgPCrCl4h8VfkUKJSYpXlhLMK6t2ITiGmyKjb2Dt3d
         xHrmX2o0Vv5LWo7HMa4faAbwTL9r6FxbRQgruAmDZbL6HHpRWJKbkjpKnuLYAMfeznA6
         ymYJFSSiMGJd3Tf+Q1vaaOqMWNLKNNv2Q02kvZhfzzI6L+LtDvlfOvaAIEmt+WrY5fy/
         I+GQIiKUkD1ENHp2ZaHCLD5VaBEC8dRQFNcrdHMR4wew2EADoPCXGcHkPbAZvxe0CLxA
         aHtQ==
X-Forwarded-Encrypted: i=1; AL+hErHhB80jGfeb4NxnGFytwKxV055TmN3ODhJR9lM8x3LWr56TgMJ7M7XBFn+8NY3jikzXTnr2hfE9JLbUSgzBdv/O@lists.infradead.org
X-Gm-Message-State: AB4q+uH4dpSbZPqeY1wUMDxYaDGcVeRIVHC+HMn66wcJRFuNNdcA7teE
	Jrhv4YAVENoTqOtA/DMA583AD7oBU4D54rfGPi11ILakUBsFxrS0rvDjp8zZTjpt3HwH5hfZhpv
	PB4wiHLzPdg==
X-Gm-Gg: AZFdTZe58AquTHroTk48nZBQ/LDkonjRwik9/h+vboMoOmCbbS8hbA6S0SlsKFCD4R3
	Cjw4/Z32bXG+sTMRi1mXd40hyHby5f/OQyjWeCKRO0/lPl+CxYZhAVSHm5eNvBIVW4SBwjWi2fL
	OfHqplWCPgEW9AdMlP5f3WysvIQtu729BXUiyWOGkHrB5LQ6MFy8h0hr7sZIuWbafDAsX2Msdrb
	/3GwfY1RUU1aGZN31aHvsDcnCjmhfnKrMHUdaI9v2C5jc1yxqK69c9A3EcrdFP8VS1d29m1VwdB
	eQa7fpHh0eNzq0hqRSVc+mhlMp4lSU6vA0MLiBpKOBlRRe4BchSKio0fAje8BoE+WIS3YdpjKSy
	tIQXfBKIQQquyvStHXyy9cZ1O13tVbiw10s0+zxmNIdS/NVKaFQYuKoE/l/0OCotnxAZoAqxC9l
	+zS7wVghX42gVZmo4beVVfFt3IBCGUpzgtyRpnWWXoOYAbFQLkBeK2bt3xNZW0zpSKc1TzL1utE
	+XBZn1t8L0yADzWUMlLp5JnIzAoSbYFIehljD1uqK5oUxX/D4kblaAKV41vjGX3pRM2aEA1oMwb
	c0DvyVGdQ7wbOtknKy0rL19zwQUqhl3yJAl67G/Dj/MXKZ4CXXLf8WATd0c4+BFjJISakENVnA=
	=
X-Received: by 2002:a05:6000:220a:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4eb65e7b678mr1048156f8f.44.1797430328585;
        Wed, 16 Dec 2026 06:12:08 -0800 (PST)
Received: from [192.168.3.100] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm6143076f8f.8.2026.12.16.06.12.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:12:08 -0800 (PST)
Message-ID: <57d9c35a-bad8-4943-9aba-54d9a2eed65b@baylibre.com>
Date: Wed, 16 Dec 2026 15:12:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 0/7] ASoC: meson: gx: add base support for I2S audio
 input
Content-Language: en-US
To: Mark Brown <broonie@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Liam Girdwood
 <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
 <c18f254a-cdcb-4a1f-867c-0130a2003e70@sirena.org.uk>
From: Valerio Setti <vsetti@baylibre.com>
In-Reply-To: <c18f254a-cdcb-4a1f-867c-0130a2003e70@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_061210_964652_6F2203B0 
X-CRM114-Status: GOOD (  11.14  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 1:03 PM, Mark Brown wrote:
> On Wed, Dec 16, 2026 at 12:16:18PM +0100, Valerio Setti wrote:
>> This series is the 2nd part of the initial RFC [1] proposed to add audio
>> input support to the Meson GX SoCs. After the AIU reshaping series [2] that
>> has recently been merged, this one adds the audio input path itself.
> 
> This doesn't apply against current code, please check and resend.

Oh, I'm really sorry, I didn't noticed that you already applied the 
series to 'for-7.5' branch.
I will update the series and just send the difference.
Thanks for the notification.

-- 
Valerio


