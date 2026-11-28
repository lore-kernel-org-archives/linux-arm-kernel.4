Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED51606A326
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 19:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ppTRR0di;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROE97GQU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=E/Z7vLOiulS1AOlrjslz9Tbw3PQWl8nplq6RRoM9Ev0=; b=ppTRR0dinLJspR
	XsJz+wcX2PrfZ2YSg5AoQd8qlrSC9dF/aIXLJkPK9EYIT+oTHZcsMQnmHcJDuAoFX7DVixxixjxNh
	m3/S6bPD11hBrcOzbGyhuVcRdQaRv3R4gXC/LYh/aSkh1kWIwXfH3vipRy7PMEs9L7xDuorHdfJio
	3laEhGB090z8DhxcU00DfyJOay7C88BEfE7lFHAFYljQase5f8tzgVlG7WMgF+p8qleVqZKpLR6nb
	jqaz83I2l9fvFk46j3Q6jMX8Fj1c3AHmixeg4ZHC0C8EPOPJ64Qb58ylvuW8R6drgN6So6nLGPlLV
	l3Oxy+64U7EhCaH5r76g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXOVI-000000019ZH-0SIB;
	Sat, 28 Nov 2026 19:54:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXOVG-000000019ZB-1Oww
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 19:54:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ADF80405F3;
	Sat, 28 Nov 2026 19:54:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F05261F00893;
	Sat, 28 Nov 2026 19:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795895673;
	bh=E/Z7vLOiulS1AOlrjslz9Tbw3PQWl8nplq6RRoM9Ev0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ROE97GQU1j5JTt4/VTxrcPxfYHA//SL+Ix0A+8fsURcrmrxJskiB3egVPkHdVGZ3K
	 zQ7bOMT+7vZZzs6FQ7jCDCldkmfIpu94IFZccSJ7wB+Dqs9H3t0czOrltPWWjhuX7r
	 G/bFmXUBldPHzhVN+yA7AaF32BSZ2HIihjfj4N0jDAPAb2/+Zy448viuapb3C2HXsu
	 x7CTgdwSXvAm+eQWZFCwL9n3HRS2j5nVmWwmOo21rsTRG/Xbyuvgi0eeR1FJG8QTCD
	 QF6N2Bh7zIRKlBmNnvSEb0WCBG/EN+z6xUrTEAv3AokBZj2Urj6WC/MhwbALU4BVCq
	 5KSOx7YAvXyiA==
Date: Sat, 28 Nov 2026 19:54:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Cc: Gerard Marull-Paretas <gerard@teslabs.com>, Andy Shevchenko
 <andriy.shevchenko@intel.com>, <robh@kernel.org>, <conor+dt@kernel.org>,
 <mcoquelin.stm32@gmail.com>, <alexandre.torgue@foss.st.com>,
 <dlechner@baylibre.com>, <nuno.sa@analog.com>, <linux-iio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-arm-kernel@lists.infradead.org>, <andy@kernel.org>,
 <krzk+dt@kernel.org>
Subject: Re: [PATCH 0/2] iio: adc: stm32: describe the STM32H7 temperature
 sensor calibration
Message-ID: <20261128195430.4560b9ff@jic23-hlaptop>
In-Reply-To: <40e3077d-8562-4340-804a-43691b62a9cb@foss.st.com>
References: <20261124202220.23721-1-gerard@teslabs.com>
	<89f43760-01c7-43e8-9682-b7363ffc931f@foss.st.com>
	<20261125135500.5306-1-gerard@teslabs.com>
	<40e3077d-8562-4340-804a-43691b62a9cb@foss.st.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 17:13:35 +0100
Fabrice Gasnier <fabrice.gasnier@foss.st.com> wrote:

> On 11/25/26 14:55, Gerard Marull-Paretas wrote:
> > On 11/25/26 13:56, Fabrice Gasnier wrote:  
> >> The DT is deprecated and are going to be removed [1].
> >>
> >> [1] https://lore.kernel.org/linux-arm-kernel/2afd5f78-0174-4955-8c1b-be18aea3800b@app.fastmail.com/
> >>
> >> So I'm not sure the dt-bindings update is useful.  
> > 
> > Hi Fabrice,
> > 
> > Thanks, I wasn't aware of the removal. I'll drop the dtsi patch then.
> > 
> > The binding itself stays, as it covers the STM32MP1 ADCs too, and it is  
> 
> Hi Gerard,
> 
> Yes,
> 
> Well, on STM32MP1x, there's a dedicated "Digital temperature sensor (DTS)", used
> in Linux for thermal protection. Hence the ADC based temperature sensor has not
> been pushed/supported here, as ADCs are usually kept for other usage. I don't know
> of usage for it in Linux currently, I think it's quite unlikely.
> 
> That why I wonder on this is useful or not, w.r.t. stm32h7 dts removal.
> 
> > used outside Linux: PebbleOS describes the STM32H747 with it, so the  
> 
> I don't know PebbleOS. Just for my own understanding, I guess you're using kernel dt-bindings
> to validate the external h7 dts ?
> 
> > temperature sensor calibration cells would still be useful there. Would
> > you be fine taking patch 1 alone? If so I'll send a v2 with just the
> > binding.  
> 
> The binding (patch 1) seems correct to me, also regarding STM32MP1x.
> Just as mentioned above, I think it's unlikely going to be used here.
> 
> I hope others can comment, on taking patch 1 ?
> 
I'm fine with carrying that. Perhaps a little bit more info from this
discussion is useful though.  So send a v2 with just that and the additional
background and we'll see what dt maintainers think.

Jonathan

> Best Regards,
> Fabrice
> 
> > 
> > Best regards,
> > Gerard  
> 
> 


