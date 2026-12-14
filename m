Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A857B606A6A9
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hOATdk9H;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fx1JssD7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1Mv0u0cwtYWVcHJFFo2yz1VEmLOR+V10j3JU3jlXatg=; b=hOATdk9HfoNwkpcLNz+n96BxXK
	0chA4CWjociSjT06SQKmJv0r6J1UdcvLPP37FKSRbIKcRLpkPgeIflMr0UYIGIKLPeTmMQQO3OcG4
	qurqHoaU47xL/SZxRvW3QGdXB4I/+vZInaMWGjKmcF9LY8wAdsxqM/NFixVhkwH2/s2k1Uc59jyY8
	J8lSSaqBXPnSWA+K3KME3QzbuqqTn3eckCE+RlZGBJ1+VHGZdcTZxnlmw+6Z1n1SCCwZXQkLocjwe
	wQK9YdYDsWzqBbeT3Nh3yFfh/sEeMpayqPqFwnoKfVTa5tgblG897Q7bYw6O4qKMY8FppdoKkaZdT
	7bsiWGww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1RB-00000006gpZ-0W28;
	Mon, 14 Dec 2026 08:29:37 +0000
Received: from out-199.mta1.migadu.com ([2001:41d0:203:375::c7] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1R7-00000006giL-0XBs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:29:35 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Ve0XA4aLTj+a2Em63av76w/cBYX5jE9i5RbVN4ANr1c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797236970; v=1; x=1797841770;
 b=fx1JssD7Vw3/gpMHul41Stabt+N+iW1GqwWLnMxsGzGs0zt2vWuXf4bWxnpj8j9vOaDMh2q4
 ItBTOP7lcC6mNCn2mRBtQMhdSPFJLDWQ8o32DSM/6HvHW3j4IYLGn2rp2CUDPsjPI+xrY8LE3CX
 z9TTSj4uLjM2C8E/yVfSX7fE=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id ea57a5266dce6115;
	Mon, 14 Dec 2026 08:29:30 +0000
X-Mizu-Trace-ID: ea57a5266dce6115
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 16:29:19 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Stanimir Varbanov <svarbanov@suse.de>, 
	Andrea della Porta <andrea.porta@suse.com>, Phil Elwell <phil@raspberrypi.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com
Subject: Re: [PATCH v2 4/4] arm64: dts: broadcom: rpi-5: Enable RP1 ADC
Message-ID: <20261214162332.baf5@ccyhp.duckdns.org>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171954.86438-3-cheng-yang.chou@linux.dev>
 <0529c9b1-7fbb-414f-85f3-92c9529ef52b@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0529c9b1-7fbb-414f-85f3-92c9529ef52b@gmx.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_002933_376639_A6170FAC 
X-CRM114-Status: GOOD (  21.33  )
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefan,

On Sun, Dec 13, 2026 at 09:30:49PM +0100, Stefan Wahren wrote:
> Hi,
> 
> Am 13.12.26 um 18:19 schrieb Cheng-Yang Chou:
> > From: Stanimir Varbanov <svarbanov@suse.de>
> > 
> > The RP1 ADC on the Raspberry Pi 5 takes its reference from the 3.3V
> > rail. Describe that rail as a fixed regulator and enable the ADC.
> according to [1] & [2] there are multiple 3.3V rails on the Raspberry Pi 5
> PMIC. So we better use the exact name VREF_3V3. AFAIK the reason why we need
> to use a fixed regulator is that the PMIC is controlled by the VideoCore
> firmware. Please add this reason to the commit log or maybe even better as a
> comment in the devicetree.

I'll rename it to VREF_3V3 and add the comment in v3. Thanks for the
review.

> > 
> > Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
> > Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
> > ---
> >   arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts | 13 +++++++++++++
> >   1 file changed, 13 insertions(+)
> > 
> > diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
> > index 75b262e292cd..e387d6df3d9b 100644
> > --- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
> > +++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
> > @@ -16,6 +16,14 @@ / {
> >   	aliases {
> >   		ethernet0 = &rp1_eth;
> >   	};
> > +
> > +	rp1_vdd_3v3: regulator-rp1-vdd-3v3 {
> > +		compatible = "regulator-fixed";
> > +		regulator-name = "vdd-3v3";
> Please adjust the name (see above)
> 
> Thanks

Ack.

> 
> [1] -
> https://github.com/schlae/cm5-reveng/blob/7fe61ca8/README.md?plain=1#L124
> [2] - https://rpi.dpetzel.info/pi5/pmic/
> > +		regulator-min-microvolt = <3300000>;
> > +		regulator-max-microvolt = <3300000>;
> > +		regulator-always-on;
> > +	};
> >   };
> >   &pcie2 {
> > @@ -41,6 +49,11 @@ dev@0,0 {
> >   	};
> >   };
> > +&rp1_adc {
> > +	vref-supply = <&rp1_vdd_3v3>;
> > +	status = "okay";
> > +};
> > +
> >   &rp1_eth {
> >   	assigned-clocks = <&rp1_clocks RP1_CLK_ETH_TSU>,
> >   			  <&rp1_clocks RP1_CLK_ETH>;
> 

-- 
Cheers,
Cheng-Yang

