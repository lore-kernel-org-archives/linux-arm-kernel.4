Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAFFC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zwpMxHtG;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vYUU2FPf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=; b=zwpMxHtG9WvkqZDqFXRFjSl0uF
	gcDeoZjNtAHmqwyCBiRmk02aNoNhsCdyW7MIBrWfAJh8zuiGKJC9Uy2N29qip9m+R8o7kZY9KcX52
	Q1VS7Lbqf58W1TCQY/wlD/47DFNDqEggov4xJnZ6DtLss8PnHLqqhe+74XjoU8brBjB6fXyepcgun
	natNPvbTRF2CzdFK2IsoqpCD07+XDUQHHof/KpWWXIW0LNd/YlwnnglzhzPFMxldYc4YTJtR0Y8AO
	62QPqY0tEKZQZZOOaXomrfOTE35q5VGhKjEdm7l/WYHQ+PnJy0+BBq/d4LhUz3PBldpYaLNNwqN78
	jzjA5UqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9jL-0000000GaIT-2rVU;
	Thu, 17 Dec 2026 11:33:03 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9jK-0000000GaHw-014U
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:33:03 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-491971ac844so489076f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 03:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797507179; x=1798111979; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
        b=vYUU2FPfJUvhZAaBeSgKujApssvy+otl1AIG/8rp1YwINCt56SIfJQV885bWp43j0x
         l1hToPiQ3PDfsAJ97UaiBrzTvIBjbF21ASoeBkYBKS+4r/x/YUOd25BAZA2u5+ZErVrK
         rlp7N3m5+2f4v7wsYlo3d8rpVptxPeSC39m46N7H3/f3myoOoqQwSQY+nOg/OTuTYDL1
         0oz9NTMojfy/wfpaQHCwNCpfT4kh6odeIEqGLUKq8p/uUXJuc5s9S3MXSE2wcKV2YG5x
         4jh4E0IANWewzMD2f8wixeTnMavCf8428OHVayZoXZHjEYQxd0Yj8Ria7W2yfK7RxGFG
         SYew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507179; x=1798111979;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
        b=zzT5wotGj1nYk9BK0l4C6U3APtDSTrFFR0gS9husCTy0usK72lMVrs6SE51DT5pzpb
         quZkAspyEpA2R6pEt1SNxewSCQ6cFoszA/8QJQnDGEHGga8kiRuSinDbGTE0bgS2xfRY
         IGJWAZP9VGHa9x/6va1sTBRw2pyjyoXV2y2YtKbAAul4l6OR7ZDn155f5SKbkjJ0CHVA
         wa0li7O4dotsO3x8iFBc1u4uM0rththeMuQxIVlpbYsJsKLWukfn7SZnz0+cNlBqj8xM
         Qf9/m17dMHK5DcXE/0tEvJiCf4mo0FLX1AH+Zr005TqS/X7p3To7BvV8iwalSOdwiBjS
         BEMQ==
X-Forwarded-Encrypted: i=1; AL+hErHlJpE3cNKv59WqYBh88UNHi5HRvWi+AF2rfxe7vgn/BB5utaFO1mrp6Z77VFgHdCp/IUwFF79ufPLJgIW4M0KG@lists.infradead.org
X-Gm-Message-State: AB4q+uGyd9Zq2QeKsPT/bxZnF2gXECzynivTcnvUSTnk37KFRfkqNfkK
	QkBJV4kqjb9Qu3aQ6y038HrSThQW9AZwL6I6mJs9MM7PpjkaA1YkCNVx+ITjyrRMyPk=
X-Gm-Gg: AZFdTZdsvTg2NcA6w30SZAy+nuIkUeP8Ai8tMUbp1wN8zIF29Hp+TtQlCcKHsW6PT2S
	dG6NVOrLEg6+eLVAM4BZT6UBSb5Q8KBrL7pTHKmo6x2OA2SfoxM/sjgMhJVn9EtsCHXknze6i2U
	rvCwVfR7UydOVQsaYd4GBJboWttEHzJ0DRQs11Z7lr5362XEB/ch3mmZLJ1o1sMLfvCtr55ov3+
	0HMbbjkkYmCh3oxyHYbVJZ3f1IXRvLPrBdWY2UHc4pI4bT7STfK8X+c8vb5bLYtEA3H3+A7wSl1
	5VJOd11ZNa65WNtB1L6bErWdF6huI1Y8mT3u/+YiS82HxaYUCKgO3mSFEqZDXbDI7HlaNufmoj2
	GlbVE79LPqB4EyB1ejZjJKKWiPzBae71/SlmhQYJcA03tRPYlEcnugTtb+cnXyVR+QdKZzGstOZ
	UrNfOxW3KhfWRz4M5i5bu+nmOHE3mcOVOGYGjqrpGxeTFLnCmy/PqxLae6vgPl42kLz/UjhxGuK
	q2myGLhJv19ESi0JSWNjUWtob1J68AybLdd8uB/ATtb445yQgdU7x2ueCVGnsIqsb+OUBiO4FnZ
	5W6Bmcy1/s6OhCYiAF996j8lDULqs0FQ7qyu5siLQP4UxuvoNEIjXvk58va6nkTLLfiWMAXCnvr
	p1w==
X-Received: by 2002:adf:e197:0:b0:4e9:c425:3c9f with SMTP id ffacd0b85a97d-4ec20baf48cmr2722186f8f.57.1797507178866;
        Thu, 17 Dec 2026 03:32:58 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm13389489f8f.4.2026.12.17.03.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:32:58 -0800 (PST)
Message-ID: <d977902083e66f2c33960e7ae6f8b7f7767c7992.camel@linaro.org>
Subject: Re: [PATCH 02/11] dt-bindings: iio: adc: add samsung,s2mpg10-meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Conor Dooley <conor@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>, Andy Shevchenko	 <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin	 <peter.griffin@linaro.org>, Tudor
 Ambarus <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Vincent
 Guittot <vincent.guittot@linaro.org>
Date: Thu, 17 Dec 2026 11:33:37 +0000
In-Reply-To: <20261215-bring-brisket-683fb5f88e6b@spud>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
	 <20261215-s2mpg1x-odpm-v1-2-4e28d6b77caf@linaro.org>
	 <20261215-bring-brisket-683fb5f88e6b@spud>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_033302_071101_1394A04E 
X-CRM114-Status: GOOD (  24.29  )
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

Hi Conor,

Thanks for your review.

On Tue, 2026-12-15 at 19:11 +0000, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 03:44:12PM +0000, Andr=C3=A9 Draszik wrote:
> > The Samsung S2MPG10 and S2MPG11 PMICs contain a power meter that
> > measures current and power using a multiplexed 12-bit ADC. Its inputs
> > are the outputs of the PMIC's buck converters and LDOs, and three
> > external rails per PMIC, each sensed across a shunt resistor. The power
> > meter also measures the voltage on the VSEN_P pin of each external rail
> > and the battery voltage. Up to eight inputs can be measured at a time.
> >=20
> > Add a binding and specifier header for the power meter covering optiona=
l
> > channel labels, shunt resistors on external sense inputs, and consumer
> > references. All outputs of the PMIC's regulators can be measured
> > without further description. A channel node gives an internal rail a
> > label, or describes an external rail's label and the value of its
> > shunt resistor. Consumers refer to a measurement of an input using two
> > cells.
> >=20
>=20
> Please note in your commit message why a fallback compatible is not
> suitable, or use one.

Done in v2:

    samsung,s2mpg11-meter does not use samsung,s2mpg10-meter as a fallback
    compatible because S2MPG11 has a shifted meter register map (an extra
    control register shifts BUCKEN, MUXSEL and LPF registers, and moves
    LPF_MODE from CTRL4 to CTRL5), a different set of internal regulators
    with different current and power scales, and lacks S2MPG10's DSM offset
    trim registers.

Cheers,
A.

> > diff --git a/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-=
meter.yaml
> > b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
> > new file mode 100644
> > index 000000000000..9533915acd57
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.y=
aml
> > [...]
> > +=C2=A0=C2=A0=C2=A0 properties:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 reg:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 description: |
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 The regulator m=
eter input (S2MPG10_METER_BUCK* / S2MPG10_METER_LDO*):
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 4 .=
. 13=C2=A0 - buck1m .. buck10m (S2MPG10), buck1s .. buck10s (S2MPG11)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 14 =
.. 16 - buckd, bucka, buckboost (S2MPG11 only)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 17 =
.. 31 - ldo1m .. ldo15m (S2MPG10), ldo1s .. ldo15s (S2MPG11)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 32 =
.. 47 - ldo16m .. ldo31m (S2MPG10 only)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 minimum: 4
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 maximum: 47
>=20
> I think this should be presented in hex, to match the node address.
> Otherwise this is going to be a massive source of confusion I think.

Makes sense. I've changed this as well as the defines to hex for v2

Cheers,
Andre

