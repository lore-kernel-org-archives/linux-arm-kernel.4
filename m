Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67ABC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sf4Ubcv+;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=D6+6gKAn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0/jMFkQZ0Q7scGzoB+0VyvsvFV0bx3/XdodJl8B0b3U=; b=sf4Ubcv+W2/NHHdFdRUeD0wYYo
	ISyLv1LR0dwNS9+NzvPVZgKYJ3D//klinwalnYkjHGWBotiKGCpUPxm+qAsfelT6H4ZTb159txnFk
	4nmRK/8eWEzTzqB1EILDJ/KjKkdEpTmK+PbxVddtYpNjnSOSG4eN8bG6ADvizB19xRml1QuxXVGPj
	mBPha8ZpwnhX3rKBcCa+/UhYWFM5659xK8Osujo+fFUBPDp8m7x7Inx02WDCalUbAw4GDvz/gadrh
	raLtdA7w9lnjzd32KZ3Lx6AvhcvBGuCTg5fIuyJ5Myvn6/67XXY7EekrLPc7sVwmxBifcVZVEP/sx
	6qlZIsiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHyo-00000006KmI-2TJq;
	Sun, 20 Dec 2026 14:33:42 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHyl-00000006Klg-1Hjn
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:33:40 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4ef23c94113so589122f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 06:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797777217; x=1798382017; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0/jMFkQZ0Q7scGzoB+0VyvsvFV0bx3/XdodJl8B0b3U=;
        b=D6+6gKAnbz05lO2w/ULvn5PKurhhOQovEvH82Vk74+2CRIJV76pRaEm6h8pZ8S9mZj
         nmqJ8xJmVfYt8wFVyx6yMmK65o21Ui5zkGe/lTLg9ki+WsOFjas8meXGFYO2XRfXZkqv
         eySTBv0RC3NbYJJFpN4fjsMADcdq6/L02d57juSF+reRTGWZ5tKyPGbtMaUsorVDslk6
         R0vkZm864C+o9DADqG4bR+MLVu1JKA8sCq10sVhfUL2t9If7vU+UqLzLJXLLu0g9B6xK
         R5ZcH0YuldMN8yl7Ash5RkArKeQ9kQPyGakW3YMUoKwZCnG6inZzfQHHfBWU9ktrjkE5
         ZEGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777217; x=1798382017;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0/jMFkQZ0Q7scGzoB+0VyvsvFV0bx3/XdodJl8B0b3U=;
        b=1yaN1ZtSmI9GSd8Lhu4SdDF/JDlrWMlV85dftgcoySxJ0MsAUOjm58RRvnXEQqwV6D
         M0AkbN6wVXVpSMX1swgNXDdZQfDI+ekp+onVrQ8BbeE2ejZLbws2j9pKIKn/gJaFA+6K
         iLghB2aitUfJq0qSAWTOZ2j+NmFQNz2XfYH/wnECSUChQaVzI5rrh5I0GKHwjjxSWfmX
         Z7lF9TfAETB4G33sSrx3apSs4xbLvTDpVsnNl7fDMA96yGNgzkvoPQjlwH+Qz+Gdq05m
         E51bCwsrbiq0HDrTZ8wafkFVm0q4XLu/BKAc4LYiwrhgpKnrZrnV1qgKIVD0K8R0Oja9
         9dJA==
X-Forwarded-Encrypted: i=1; AL+hErHx2Zj+n42BX8h0c9O8GF7/qe3Xy+EgJMQv+CkCl1ay25g3YSXGCamgswoa80ttc09HTqKGNzLslrjW9GuxSrTC@lists.infradead.org
X-Gm-Message-State: AB4q+uG4ZvjJIvWRfVr6IvcrhJvwzenVKHo6cm3Pm2q0SdxIJLKS/dPm
	NannX+TYjG/nncC1q9A5PtrlJ1v+5God41hlPlykel4SjLqxSGlSW00x9A8sPdfYy+Q=
X-Gm-Gg: AZFdTZc8gQzLn1n27DmxWlF9IZHnhXqLBHvnF73zPbalgGOaX/2sFMH+0echXRBDuvS
	7kNgMlpmOc3WHqe2ih8ij50xPge1NiHBp2JopkD5sVAYs/RwaJrp9BpASZyqYEQzseQZuOI3Rh+
	TrgpEBMrBMLU6qWV1OxKl3MzGPnAnmLAPFu5QXnacaHKVFkOwYVXZN7HnL++XRZkRVeLY9k5FEv
	S+5r7NSHd+KLKb6xif+LkBXzn7zIKE2byQxGqxybEDeLNUxWdLyy2ov0mNq19mDBAA1mGwDbGOr
	u4rLetqwB0hAYuZBpUwfTNMUzn8ePmBdJMVQu+878KC3KzNj6HLKebOF3iZQlwr0pCocc6tUWzJ
	UiaZbGgP+uZpOLsLHvMdUbZoTaX0opmWROBuD/U+ovqXv7PLgGACg8ozML9fvhkr1zxPlesdzRG
	ojPqTiLzUO2ATWU4VKyDy1Nw+WM08zNbTEuyatdBffhYJ5gqcwgnA4/LrVu7OUMbA6gHQUkB3C5
	kO5bWO0/Y67xNs0uIaOTBc8Z0IxxB3+b9gF4HwwI/ysuO3KipELYajSn2WxqN5BtRyftHaTheU3
	CHaWhOt3k9pEgsRvYCQb4GXrRHHLlQm+guyPLpwYImrJHUzBiIY9AoOqfYG7rRTuQHU6oQ==
X-Received: by 2002:a05:6000:4a0a:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4eee122b3c0mr7793628f8f.4.1797777217034;
        Sun, 20 Dec 2026 06:33:37 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm9683023f8f.20.2026.12.20.06.33.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:33:36 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: wens@kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] arm64: dts: allwinner: sun60i-a733: add spi support
In-Reply-To: <CAGb2v65p8kr5J9cR5chfedtdgxDJ_yOc9oymJsgWmBt3DQCYOA@mail.gmail.com>
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
 <20261217-a733-dma-spi-v1-2-6c4db198b44e@baylibre.com>
 <CAGb2v65p8kr5J9cR5chfedtdgxDJ_yOc9oymJsgWmBt3DQCYOA@mail.gmail.com>
Date: Sun, 20 Dec 2026 15:33:35 +0100
Message-ID: <1jtsk82f9c.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_063339_404067_F62ACBD2 
X-CRM114-Status: GOOD (  15.91  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun 20 Dec 2026 at 18:15, Chen-Yu Tsai <wens@kernel.org> wrote:

>
> This property comes after the common ones, so after drive-strength.
>
>> +                               drive-strength = <20>;
>
> Maybe the drive strength should be left to the board to set? Let me know
> what you think.

I'm not sure either. The drive strengh (and tolerable overshoot that
goes with it) depend on the function and the actual HW. I think it
makes sense to have a sane default. If another board needs somthing
different, it can be overriden.

I admit I've just picked the vendor value and checked that it worked.

>
>> +                       };
>> +
>> +                       /omit-if-no-ref/
>> +                       spi0_cs0_pins: spi0-cs0-pins {
>> +                               pins = "PC3";
>> +                               function = "spi0";
>> +                               allwinner,pinmux = <5>;
>> +                               drive-strength = <20>;
>> +                       };
>> +
>>                         uart0_pb_pins: uart0-pb-pins {
>>                                 pins = "PB9", "PB10";
>>                                 function = "uart0";
>> @@ -507,6 +523,67 @@ i2c12: i2c@251c000 {
>>                         status = "disabled";
>>                 };
>>
>> +               spi0: spi@2540000 {
>> +                       compatible = "allwinner,sun60i-a733-spi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x02540000 0x1000>;
>> +                       interrupts = <GIC_SPI 24 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&ccu CLK_BUS_SPI0>, <&ccu CLK_SPI0>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 23>, <&dma 23>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&ccu RST_BUS_SPI0>;
>> +                       status = "disabled";
>
> "status" is always the last property within the same node. (I know it's a
> bit weird since technically the two *-cells properties apply to child nodes.)
>
>
> The ordering issues are fixed when applying.
>

Thanks a lot for this. I'll pay attention to this next time.

>
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>> +
>> +               spi1: spi@2541000 {
>> +                       compatible = "allwinner,sun60i-a733-spi-dbi",
>> +                                    "allwinner,sun55i-a523-spi-dbi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x02541000 0x1000>;
>> +                       interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&ccu CLK_BUS_SPI1>, <&ccu CLK_SPI1>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 24>, <&dma 24>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&ccu RST_BUS_SPI1>;
>> +                       status = "disabled";
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>> +
>> +               spi2: spi@2542000 {
>> +                       compatible = "allwinner,sun60i-a733-spi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x02542000 0x1000>;
>> +                       interrupts = <GIC_SPI 26 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&ccu CLK_BUS_SPI2>, <&ccu CLK_SPI2>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 25>, <&dma 25>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&ccu RST_BUS_SPI2>;
>> +                       status = "disabled";
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>> +
>> +               spi3: spi@2543000 {
>> +                       compatible = "allwinner,sun60i-a733-spi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x02543000 0x1000>;
>> +                       interrupts = <GIC_SPI 27 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&ccu CLK_BUS_SPI3>, <&ccu CLK_SPI3>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 26>, <&dma 26>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&ccu RST_BUS_SPI3>;
>> +                       status = "disabled";
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>> +
>>                 gic: interrupt-controller@3400000 {
>>                         compatible = "arm,gic-v3";
>>                         reg = <0x03400000 0x10000>, <0x03460000 0x100000>;
>> @@ -736,5 +813,20 @@ rtc: rtc@7090000 {
>>                         clock-names = "bus", "hosc", "ahb";
>>                         #clock-cells = <1>;
>>                 };
>> +
>> +               r_spi: spi@7092000 {
>> +                       compatible = "allwinner,sun60i-a733-spi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x07092000 0x1000>;
>> +                       interrupts = <GIC_SPI 210 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&r_ccu CLK_BUS_R_SPI>, <&r_ccu CLK_R_SPI>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 53>, <&dma 53>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&r_ccu RST_BUS_R_SPI>;
>> +                       status = "disabled";
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>>         };
>>  };
>>
>> --
>> 2.53.0
>>

-- 
Jerome

