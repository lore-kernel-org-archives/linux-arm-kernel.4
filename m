Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6521606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PCPbDnc1;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iwjMNCnl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a9fAMQxEBap89wXIClGmXiNO4afUYamgfT7ciLBrUU8=; b=PCPbDnc18pXSBf1dIT8QyA7UXD
	M3E4zO9JSzE9pjsaSG9kyXufBWRqhasoCO/5EAO6jzl8/kGJPIqr0mOx94XXNMEKOZeFvd0ywkbYD
	TIM1PZjNfGuAXmV5LDRLElGCM5KtYs7dtOWqeb6qNug96YWZ7lNFXAef3KS6s/IcAjCrE7SL5K+m5
	/JpxPzepxZAWxPddihZT3M4iAkfDvV5W+GAf3S9oZMO3v8bDKvFtS02WZ6Bw1xwBeBEuhC8JYnLtV
	+PwqEEweGjsuOMFmq34XaCGOwpaTz2fQBWyBpo9OSv+tT0JZWK7GMMq/+dVnuzWFC8ssIP+bhc5qR
	5Ak4/zSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrqD-0000000ENvG-2ZgO;
	Wed, 16 Dec 2026 16:26:57 +0000
Received: from out-96.mta1.migadu.com ([2001:41d0:203:375::60] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrq8-0000000ENtH-2op4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:26:55 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=bTs7ZzBFWxQOYD7WZl32anShzukhit69R64+ZzSbs+U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797438410; v=1; x=1798043210;
 b=iwjMNCnloSnjtEay+BqdsNyXp4VWSlIh3jM58EpAjaIljNB7UDuUQGKRCZK8/CX0p0I2lPpT
 TWP/kaA4Xu73yoTQm2Vl5YhgcOaZh5HM5BWGNxh42mCrHXIc1kyWUGGaKigiQ/45xI1gLHheDK8
 A1SHd/m3JYunb21sY/AwgE0A=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 2ed36a82ae5edfc0;
	Wed, 16 Dec 2026 16:26:50 +0000
X-Mizu-Trace-ID: 2ed36a82ae5edfc0
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 00:26:40 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Stefan Wahren <wahrenst@gmx.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Stanimir Varbanov <svarbanov@suse.de>, 
	Andrea della Porta <andrea.porta@suse.com>, Phil Elwell <phil@raspberrypi.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com, 
	Jonathan Bell <jonathan@raspberrypi.com>
Subject: Re: [PATCH v2 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Message-ID: <20261217001506.fa77@ccyhp.duckdns.org>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171954.86438-1-cheng-yang.chou@linux.dev>
 <717559ee-36eb-49ef-a670-c5367b73aca1@gmx.net>
 <20261214155220.1137@ccyhp.duckdns.org>
 <f4651a65-cd71-49da-9a17-b23ef9d6dd29@gmx.net>
 <d77a3995-f0c2-46f1-8598-1a5a7723e37c@roeck-us.net>
 <73c687a9-ea4d-4cc8-a2c1-7ed1e4a3b594@gmx.net>
 <cf292867-0549-4469-bd56-f19f38e57176@roeck-us.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cf292867-0549-4469-bd56-f19f38e57176@roeck-us.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_082653_198406_2E22E4EA 
X-CRM114-Status: GOOD (  37.13  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guenter, Stefan,

On Mon, Dec 14, 2026 at 03:20:50PM -0800, Guenter Roeck wrote:
[...]
> > > > > > > +Description
> > > > > > > +-----------
> > > > > > > +
> > > > > > > +The RP1 I/O controller contains a successive-approximation ADC with 12-bit
> > > > > > > +resolution (ENOB 9.5 bits) at 500 kSPS. It has four external inputs and an
> > > > > > > +internal temperature sensor. Each reading starts a single conversion, scaled
> > > > > > > +by the voltage of the vref supply.
> > > > > > > +
> > > > > > > +Sysfs entries
> > > > > > > +-------------
> > > > > > > +
> > > > > > > +======================= ======================================================
> > > > > > > +in[0-3]_input        Voltage of ADC input ain0 to ain3 in millivolts
> > > > > > > +in[0-3]_label        "ain0" to "ain3"
> > > > > > It would be nice to document somewhere if and to which signal ain0 ... 3 is
> > > > > > connected on a Raspberry Pi 5.
> > > > > Well, i couldn't find this in any public document. On my rpi5, ain0 and
> > > > > ain1 read steady values (about 1.47V and 2.59V), and ain2 and ain3 drift
> > > > > as if they were not connected.
> > > > > 
> > > > > Phil, or other rpi folks, do you know what ain0 and ain1 are connected
> > > > > to? If that can be shared, i will add it to doc, thanks.
> > > > please slow down before sending a new series, I don't think the new series has a chance to hit v7.5. We should give them a realistic amount of time to answer.

Sorry for sending v3 so soon. No rush for v7.5, I just had time to work
on it. I'll wait for Phil's answer on ain0-ain3 before sending v4.

> > > > 
> > > > Since ain2 and ain3 are not connected, I think this driver should be an IIO ADC driver and we should map the really wired channels in the board device tree:
> > > > 
> > > >      iio-hwmon {
> > > >          compatible = "iio-hwmon";
> > > >          io-channels = <&rp1_adc 0>, ...
> > > >      };
> > > > 
> > > > AFAIU a hwmon driver should know about the function of its channels. This doesn't seem to be the case here. This also refers to this older discussion [1].
> > > > 
> > > 
> > > Does it ? Why ? Many hwmon drivers are chip drivers, and the driver
> > > has no clue what its sensor pins are connected to. The question is
> > > if a chip is typically used for hardware monitoring, not what
> > > specifically it is connected to.
> > > 
> > > There may be reasons for making this an iio driver if it is known
> > > that the ADC inputs are (or may be) not associated with hardware
> > > monitoring, but your argument, without context, is just bogus, sorry.
> > Okay, I'm sorry for the confusion; I misunderstood. From my understanding the chip is used for hardware monitoring and the 4 analog channels are not general purpose.
> > 
> > But shouldn't the driver avoid exposing unconnected ADC channels?
> > 
> > I'm not aware, how to achieve this without io-channels.
> > 
> 
> I hwmon drivers it is usually done with per-channel sub-nodes which
> would be disabled or not provided in devicetree if a channel is disabled
> (and could provide a label if the use is known for a given hardware).


If some of ain0-ain3 are not connected on the RPi 5, v4 can add channel@0
to channel@3 sub-nodes with reg and label, like ti,tmp421.yaml, and the
rpi-5 dts can disable the unconnected ones. Would that work for both of you?

Thanks.

> 
> Either case, if you prefer drivers to be implemented as iio drivers and
> not as hardware monitoring drivers, I'd suggest to feed the driver/patch
> into a recent AI model and ask it to provide a list of reasons why this
> driver (or any driver, really) should be implemented as IIO driver.
> I played with it, just for fun, and found that it is really powerful. It
> it will (very likely) provide you with a list of strong sounding arguments.

-- 
Cheers,
Cheng-Yang

