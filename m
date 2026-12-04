Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00212606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 20:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gsr1XWJl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdcrppD0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QHG8iUzQ4YYfNMwfClEehOQTRWS1ui7b2bekw/qRHns=; b=Gsr1XWJltjB/rE
	p6e3rbXmfIEgH9DaAr0gKlRFcodq6g9jvTM9w4+g3O71Xjete1sNZeeNn5dtMeic5UVJVd0BsiOp9
	G6cpZd9OSUqS+CnITQRnFJW0WcfV3lFg4iGlSG5EAWjczCEyLvh4OIy57J8jlHbiNgr1ShU6GWcS9
	Ame4VAocoJmLOFZ2/GPXqrun9KiTR2h9UEXe5egqdfgCzExMs23siU5mHqfhODQwM/YZM5srOS8E0
	p6FfbhJ/dhJYF69EP/qD0pRpUib0A/DkpNh6PDK1FrIbyncrB3lWaavPq3dBu/1l1FGWQ/m1mMYaC
	CdvjklaZrgyYFQfNJPag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZSm-00000001O5v-2jvn;
	Fri, 04 Dec 2026 20:01:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZSj-00000001O4q-0JPp
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 20:00:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4754A62103;
	Fri,  4 Dec 2026 20:00:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66BEC1F00936;
	Fri,  4 Dec 2026 20:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796414456;
	bh=QHG8iUzQ4YYfNMwfClEehOQTRWS1ui7b2bekw/qRHns=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DdcrppD0wHTA2twZs5O1++qb2UrbUwmRO4eZBjM9081wkD1m2hFYCN+LBp6z/mcT4
	 +s10/cB4Kirk3UOzAvowRgZaLhJvD2RxsQyNDrZDmfNgjRrB196MdpUKrBbNKA/3Vf
	 T0DWA5+re0tspysPBphsPjnyd7tgKdmbaLnCEEEvN+HRKAUG3BFr/okxgD1n82yX1N
	 fV7OTwsb38bjju+4t0qMKyir5sByposyL1BTGNvjibTuZUwL5qVL0G9D2ID2XeaIfu
	 7ECVK5EJSPAJ+OicWaU+BOuU0tHX+kBSnuMaI5bUF7JKuXYR6kiSyYL5A0HJZvcUYW
	 WDVrGRKo3KgRQ==
Date: Fri, 4 Dec 2026 20:00:47 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: <Varshini.Rajendran@microchip.com>
Cc: <ehristev@kernel.org>, <dlechner@baylibre.com>, <nuno.sa@analog.com>,
 <andy@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
 <conor+dt@kernel.org>, <Nicolas.Ferre@microchip.com>,
 <alexandre.belloni@bootlin.com>, <claudiu.beznea@tuxon.dev>,
 <srini@kernel.org>, <marcelo.schmitt@analog.com>, <radu.sabau@analog.com>,
 <joshua.crofts1@gmail.com>, <jorge.marques@analog.com>,
 <Jonathan.Santos@analog.com>, <jishnu.prakash@oss.qualcomm.com>,
 <antoniu.miclaus@analog.com>, <duje@dujemihanovic.xyz>,
 <mazziesaccount@gmail.com>, <linux-iio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v6 07/17] iio: adc: at91-sama5d2_adc: adapt the driver
 for sama7d65
Message-ID: <20261204200047.3d021cff@jic23-hlaptop>
In-Reply-To: <ba5925c3-4f08-4acb-bc1b-8e79bd74ad7a@microchip.com>
References: <20260806074024.531259-1-varshini.rajendran@microchip.com>
	<20260806074024.531259-8-varshini.rajendran@microchip.com>
	<20260815212113.65e60919@jic23-huawei>
	<20260907031716.0e5ceb9a@jic23-huawei>
	<ba5925c3-4f08-4acb-bc1b-8e79bd74ad7a@microchip.com>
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 06:29:10 +0000
<Varshini.Rajendran@microchip.com> wrote:

> Hi Jonathan,
> 
> On 9/7/26 7:47 AM, Jonathan Cameron wrote:
> > EXTERNAL EMAIL: Do not click links or open attachments unless you know the content is safe
> > 
> > On Sat, 15 Aug 2026 21:21:13 +0100
> > Jonathan Cameron <jic23@kernel.org> wrote:
> >   
> >> On Thu, 6 Aug 2026 13:10:14 +0530
> >> Varshini Rajendran <varshini.rajendran@microchip.com> wrote:
> >>  
> >>> Add support for sama7d65 ADC. The differences are highlighted with the
> >>> compatible. The calibration data layout is the main difference.
> >>>
> >>> Update Kconfig help text to mention SAMA7 SoC family support.
> >>>
> >>> Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>  
> >>
> >> The Sashiko feedback on this one is interesting.
> >>
> >> https://sashiko.dev/#/patchset/20260806074024.531259-1-varshini.rajendran%40microchip.com
> >>
> >> The timestamp in the chan_spec array isn't the last one - the
> >> timestamp comes after it which is going to break in various
> >> unhelpful ways - as iio_push_to_buffers_with_timestamp() requires
> >> the timestamp to be the last scan index.
> >>
> >> in at91_adc_trigger_handler_nodma() there is a comment saying
> >> that it can only be used with voltage channels. That's fine but
> >> if they aren't useful, why are the scan_index values not -1
> >> which is how we hide those interfaces for channels for which
> >> buffered capture is not supported.
> >>
> >> Given you have the hardware set up, can you check if the
> >> scan_elements/*_en is there for the temp channel and
> >> that for cases where it is enabled, we get an error in the
> >> buffer preenable callback?
> >>
> >> So I think it's a false positive but fair enough given the
> >> current user interfaces seems likely to be rather odd.
> >>
> >> Please sanity check all this.  
> > This is still open.  I'm going to mark the series as expecting
> > a new version in patchwork as it's been sitting a while without
> > activity and loose track of status after a week or two!
> > 
> > Jonathan  
> 
> Apologies for the delay in response.
> 
> I did the sanity testing you asked for and below are the findings.
> 
>   - scan_elements & in_temp_en entries are present. in_temp_index = 31,
>     in_timestamp_index = 24.
>   - temp only: enabling the buffer fails with -EINVAL, but from the IIO
>     core, not from the driver. The temp channel has no scan_type
>     (storagebits = 0), so the scan is 0 bytes and the kfifo rejects it.

>   - temp + voltage1: also -EINVAL, for the same reason (the 0-byte
>     element makes the whole scan size 0).
>   - temp + timestamp: accepted, but every sample contains only the
>     timestamp. The trigger handler walks active_scan_mask up to
>     num_channels (26), so scan index 31 is never even looked at.
> 
> So I agree it is a false positive: the temperature channel can never
> deliver data in a buffer, so the timestamp is never misplaced. The 
> interface is odd though, since in_temp_en is offered at all. If you 
> would like it hidden (scan_index = -1), I can send that as a separate 
> cleanup patch. It needs the DT lookup to change too, because the thermal 
> sensor refers to the channel as <&adc 31> and at91_adc_fwnode_xlate() 
> matches on scan_index. It is the same on sama7g5.

I would like the scan_index = -1. As to the use of scan_index in xlate:
Can we special case that one channel in the of_xlate() with suitable
descriptive comment so we remember why this is being done?

Jonathan



> 
> >>
> >> One other thing inline.
> >>
> >> Jonathan
> >>
> >>  
> >>> ---
> >>>   drivers/iio/adc/Kconfig            |  2 +-
> >>>   drivers/iio/adc/at91-sama5d2_adc.c | 30 ++++++++++++++++++++++++++++++
> >>>   2 files changed, 31 insertions(+), 1 deletion(-)
> >>>
> >>> diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
> >>> index 3755a81c1efd..85b443853a08 100644
> >>> --- a/drivers/iio/adc/Kconfig
> >>> +++ b/drivers/iio/adc/Kconfig
> >>> @@ -647,7 +647,7 @@ config AT91_SAMA5D2_ADC
> >>>      select IIO_TRIGGERED_BUFFER
> >>>      help
> >>>        Say yes here to build support for Atmel SAMA5D2 ADC which is
> >>> -     available on SAMA5D2 SoC family.
> >>> +     available on SAMA5D2 and SAMA7 SoC families.
> >>>
> >>>        To compile this driver as a module, choose M here: the module will be
> >>>        called at91-sama5d2_adc.
> >>> diff --git a/drivers/iio/adc/at91-sama5d2_adc.c b/drivers/iio/adc/at91-sama5d2_adc.c
> >>> index 3e9feb824a66..c1e5139a058c 100644
> >>> --- a/drivers/iio/adc/at91-sama5d2_adc.c
> >>> +++ b/drivers/iio/adc/at91-sama5d2_adc.c
> >>> @@ -528,6 +528,15 @@ static const struct at91_adc_temp_calib_layout sama7g5_temp_calib = {
> >>>      .p1_scale = { .numerator = 1000, .denominator = 1 },
> >>>   };
> >>>
> >>> +static const struct at91_adc_temp_calib_layout sama7d65_temp_calib = {
> >>> +   .tag_idx = 1,
> >>> +   .p1_idx = 3,
> >>> +   .p4_idx = 2,
> >>> +   .p6_idx = 5,
> >>> +   .min_len = 11,
> >>> +   .p1_scale = { .numerator = 1, .denominator = 1000 },
> >>> +};
> >>> +
> >>>   /* Temperature sensor calibration - Vtemp voltage sensitivity to temperature. */
> >>>   #define AT91_ADC_TS_VTEMP_DT               (2080U)
> >>>
> >>> @@ -766,6 +775,24 @@ static const struct at91_adc_platform sama7g5_platform = {
> >>>      .temp_calib_layout = &sama7g5_temp_calib,
> >>>   };
> >>>
> >>> +static const struct at91_adc_platform sama7d65_platform = {
> >>> +   .layout = &sama7g5_layout,
> >>> +   .adc_channels = &at91_sama7g5_adc_channels,
> >>> +   .nr_channels = AT91_SAMA7G5_SINGLE_CHAN_CNT +
> >>> +                  AT91_SAMA7G5_DIFF_CHAN_CNT +
> >>> +                  AT91_SAMA7G5_TEMP_CHAN_CNT,
> >>> +   .max_channels = ARRAY_SIZE(at91_sama7g5_adc_channels),
> >>> +   .max_index = AT91_SAMA7G5_MAX_CHAN_IDX,
> >>> +   .hw_trig_cnt = AT91_SAMA7G5_HW_TRIG_CNT,
> >>> +   .osr_mask = GENMASK(18, 16),
> >>> +   .oversampling_avail = { 1, 4, 16, 64, 256 },
> >>> +   .oversampling_avail_no = 5,
> >>> +   .chan_realbits = 16,
> >>> +   .temp_sensor = true,
> >>> +   .temp_chan = AT91_SAMA7G5_ADC_TEMP_CHANNEL,  
> >> Is this ever used?  
> 
> No this is not used anywhere. v7 will have this dropped.
> 
> >>  
> >>> +   .temp_calib_layout = &sama7d65_temp_calib,
> >>> +};
> >>> +
> >>>   static int at91_adc_chan_xlate(struct iio_dev *indio_dev, int chan)
> >>>   {
> >>>      int i;
> >>> @@ -2632,6 +2659,9 @@ static const struct of_device_id at91_adc_dt_match[] = {
> >>>      }, {
> >>>              .compatible = "microchip,sama7g5-adc",
> >>>              .data = &sama7g5_platform,
> >>> +   }, {
> >>> +           .compatible = "microchip,sama7d65-adc",
> >>> +           .data = &sama7d65_platform,
> >>>      }, {
> >>>              /* sentinel */
> >>>      }  
> >>
> >>  
> >   
> 
> 


