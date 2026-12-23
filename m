Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B1A606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 14:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BvFIMIOZ;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=t7Il+WHS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oML6TTpfvF6F1bcB1qn2K3QunbI9F7/BOWiC4Ty0cSs=; b=BvFIMIOZVk3lDZN1gaKTy97lq9
	yw9y6N4heIlpG5Oq7kxSWIE8arY9TIYFCII1hKIszAoTC7pBI149AXDtujsd0gvSWcPOoOin8rZ+H
	5cZ/Fja7JcgcMcon9Oy/drA1+PhLqzPQ3Ep9D44XpSA1uB5sL1Epb1UIhytSvNrySNVXeoIkaz4dJ
	beNaJ/FRvmeENhE0IdRcqJJju8wwwcPr8zSjxDRuOmvOqQOjSFdZTBDWgJNYaEcDIORf0soJt2Q64
	lsGPpvLkXzVHbsSrM5vm3nJAw9WdlXrXJl8zQgMNhG9uw5juP330Y9NjDnZ1+DOFbeCZV1O6p4jP4
	V3PrIKyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNMl-0000000Ddku-1GYO;
	Wed, 23 Dec 2026 14:30:55 +0000
Received: from out-93.mta0.migadu.com ([2001:41d0:1004:224b::5d] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNMh-0000000Ddk8-40un
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 14:30:53 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=0cMBPpcDPIOG1JudqXKoa7CZAdKncXwAoWEOP4Euy8s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798036246; v=1; x=1798641046;
 b=t7Il+WHS4pF5IZHgZ0FL2IMTFNXilAdYeIgN6tokczN72qVOE9qjLEe4kFIFj3DF27xAMpWx
 +Hp+RB5gq4EvJehzBByBtqbjHG/xoRvq/tlol3Q2mLt8JQNkT2iukQMhT2PtDv9G4qCeClI3n/0
 4C39Q/2AkalGOgX/G+Ua8iV8=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 4ff864d1b3c72c27;
	Wed, 23 Dec 2026 14:30:38 +0000
X-Mizu-Trace-ID: 4ff864d1b3c72c27
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 22:30:24 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Guenter Roeck <linux@roeck-us.net>, Stefan Wahren <wahrenst@gmx.net>, 
	Phil Elwell <phil@raspberrypi.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Stanimir Varbanov <svarbanov@suse.de>, 
	Andrea della Porta <andrea.porta@suse.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com, 
	Jonathan Bell <jonathan@raspberrypi.com>
Subject: Re: [PATCH v2 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Message-ID: <20261223222405.d56e@ccyhp.duckdns.org>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171954.86438-1-cheng-yang.chou@linux.dev>
 <717559ee-36eb-49ef-a670-c5367b73aca1@gmx.net>
 <20261214155220.1137@ccyhp.duckdns.org>
 <f4651a65-cd71-49da-9a17-b23ef9d6dd29@gmx.net>
 <d77a3995-f0c2-46f1-8598-1a5a7723e37c@roeck-us.net>
 <73c687a9-ea4d-4cc8-a2c1-7ed1e4a3b594@gmx.net>
 <cf292867-0549-4469-bd56-f19f38e57176@roeck-us.net>
 <20261217001506.fa77@ccyhp.duckdns.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217001506.fa77@ccyhp.duckdns.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_063052_127746_8A0C57FF 
X-CRM114-Status: GOOD (  39.82  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Phil, Guenter, Stefan,

On Thu, Dec 17, 2026 at 12:26:50AM +0800, Cheng-Yang Chou wrote:
> > > > > > > > +======================= ======================================================
> > > > > > > > +in[0-3]_input        Voltage of ADC input ain0 to ain3 in millivolts
> > > > > > > > +in[0-3]_label        "ain0" to "ain3"
> > > > > > > It would be nice to document somewhere if and to which signal ain0 ... 3 is
> > > > > > > connected on a Raspberry Pi 5.
> > > > > > Well, i couldn't find this in any public document. On my rpi5, ain0 and
> > > > > > ain1 read steady values (about 1.47V and 2.59V), and ain2 and ain3 drift
> > > > > > as if they were not connected.
> > > > > > 
> > > > > > Phil, or other rpi folks, do you know what ain0 and ain1 are connected
> > > > > > to? If that can be shared, i will add it to doc, thanks.
> > > > > please slow down before sending a new series, I don't think the new series has a chance to hit v7.5. We should give them a realistic amount of time to answer.
> 
> Sorry for sending v3 so soon. No rush for v7.5, I just had time to work
> on it. I'll wait for Phil's answer on ain0-ain3 before sending v4.
> 
> > > > > 
> > > > > Since ain2 and ain3 are not connected, I think this driver should be an IIO ADC driver and we should map the really wired channels in the board device tree:
> > > > > 
> > > > >      iio-hwmon {
> > > > >          compatible = "iio-hwmon";
> > > > >          io-channels = <&rp1_adc 0>, ...
> > > > >      };
> > > > > 
> > > > > AFAIU a hwmon driver should know about the function of its channels. This doesn't seem to be the case here. This also refers to this older discussion [1].
> > > > > 
> > > > 
> > > > Does it ? Why ? Many hwmon drivers are chip drivers, and the driver
> > > > has no clue what its sensor pins are connected to. The question is
> > > > if a chip is typically used for hardware monitoring, not what
> > > > specifically it is connected to.
> > > > 
> > > > There may be reasons for making this an iio driver if it is known
> > > > that the ADC inputs are (or may be) not associated with hardware
> > > > monitoring, but your argument, without context, is just bogus, sorry.
> > > Okay, I'm sorry for the confusion; I misunderstood. From my understanding the chip is used for hardware monitoring and the 4 analog channels are not general purpose.
> > > 
> > > But shouldn't the driver avoid exposing unconnected ADC channels?
> > > 
> > > I'm not aware, how to achieve this without io-channels.
> > > 
> > 
> > I hwmon drivers it is usually done with per-channel sub-nodes which
> > would be disabled or not provided in devicetree if a channel is disabled
> > (and could provide a label if the use is known for a given hardware).
> 
> 
> If some of ain0-ain3 are not connected on the RPi 5, v4 can add channel@0
> to channel@3 sub-nodes with reg and label, like ti,tmp421.yaml, and the
> rpi-5 dts can disable the unconnected ones. Would that work for both of you?
>

I looked into what ain0 - ain3 are on my RPi 5 (8 GB):

- ain0: steady at 1.467 V. That matches a 10K pull-up to 3.3 V and an
  8K resistor to ground. A reverse engineered CM5 schematic [1] uses 8K
  to mark 8 GB of RAM, so I think this is the RAM size resistor.
- ain1: steady at 2.59 V. Probably another configuration resistor, but
  not sure.
- ain2, ain3: drift between about 1.4 V and 0.9 V, depending on how
  often they are read. The CM5 schematic only has two ADC inputs wired,
  so I think these two are not connected.

Phil, does this look right to you? No worries if you can't share the
details.

From what I see, only the die temperature is useful for monitoring on
this board. I would keep the hwmon driver, add the channel sub-nodes,
and disable all four inputs in the rpi-5 dts.

Guenter, Stefan, does that sound good to you, or would you prefer an
IIO driver? I'll hold v4 until this is settled.

[1] https://github.com/schlae/cm5-reveng/blob/7fe61ca84dcf674cf672bb0abd472722dad6702e/CM5RevEng.pdf (page 11, top left)

Thanks

-- 
Cheers,
Cheng-Yang

