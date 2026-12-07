Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407F2606A324
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YB3q43ZL;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=T4ttz0uM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k6ay5iwvKKOVD7N6KrrYeD9gXNge4RgrbYSKPMCyzRA=; b=YB3q43ZLSzeZ9JJQjuFN6PiU/h
	Hmv+Gh0taIB9SMsjJumBJ4hX3VEQHS8sET9zbmyVFiESCKhl+lbqBnpp+AdXSUJ7jGhhsoEEk4pLV
	p464vgO9dnLncTNq5B8IPH/BOpF1hfuyBEXysB0Wq7y/pC6wXzQS0AJXT3Epcp4QkM2axLzXTFn61
	2eKRl9nKRHvRpssh+1ha+mNurr1ov8zS+Vbi5+W2o3fuzpXVx/G0hznzCcZ67mkWuHKJH4aQYStuh
	IZnOfUPIg+JlCV4tQDljvQmoWVJAjUL1CcBS5firxd5ZiPPSqGns/ppTOSgZwbs273Fvm0RRmnAK6
	VFRcO4JQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZPk-00000005v5k-3ii3;
	Mon, 07 Dec 2026 14:10:00 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZPh-00000005v3Y-0iSM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:09:59 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1457007f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 06:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796652595; x=1797257395; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k6ay5iwvKKOVD7N6KrrYeD9gXNge4RgrbYSKPMCyzRA=;
        b=T4ttz0uMVj7Chzyj5jcBXnIG/VdhjIUCL52U4gpNum+ivbzbYqSS73PNNdTx3yJcAd
         Uo2uMpskdcVUGajkK8JloZvH928JyS2VPmZwOItt6hEBkq5+gMd7LsKaSDq77lOaWFAo
         b9bQyKsaB0jKvPC3EXU6t2GxP/kYpLSXnQUJ8GquVDWZh1oZkHS0lLcqxl9FRxjrZbkF
         Hl5EQmr4ATgpRshhLMYw6t2OeDtOIjdk7GLCWC38jmHrL9W6Rz1+700g/9iEkYnXSmMe
         aKvshe474vbBg9g1CdXGAyhU2hmPA043ojYP0OmPvQLKyMpB4kKsna5UtgrvfrfBSfUk
         I3Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652595; x=1797257395;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k6ay5iwvKKOVD7N6KrrYeD9gXNge4RgrbYSKPMCyzRA=;
        b=DE6a5ikF6ybCVqA+7rWrMuR5Sgjp26QOhFWwd0tfbajSYa9PSPxQ+oeA1HT3Ee58+P
         zwd93Vw83f1tehNM1TUg9GbodUrE831g8/OpS3MsNvzLluNZ8eCe7pa68Fy5XErYC7Io
         tNumBevsGKhG8RQQq/ktD9O5KgHhNiOgUq6aj0MUGyJCh6EBo3I5cuKSsD6UNlkuLsAQ
         3ybEKw35Vy71zKVBhZqyeTQCVpEfsLZIHdEXkHw84lcRcpFZtup/H23Y/zDjsTfYATm3
         lOX/I0JM6fhkIcAEP+oNbps4X7iw0lBj7jbetREnpA/g4+HRKTpLiull6vXlGkDzM9x6
         ze1g==
X-Forwarded-Encrypted: i=1; AL+hErGkrCrXw4xICAOuXl6d+eD/7gJewdWAP3rvapv/lhKFngcmxOjgKkrbdgIoWmA/jGbmJqamK2uff5FsgO8d+67S@lists.infradead.org
X-Gm-Message-State: AB4q+uFCWreLma8NteOOv+uEqavKNTw5UmaVx5SMbDIASrvwu2Bgjq3k
	UyISBNMUtPwJBwC8v5Hp2tl5N/JXRL3bb+IxEjYNXXzAIN2fNFXU2QmzLrvlqPaUzkc=
X-Gm-Gg: AZFdTZdDCDXDimnZWvrq7rTTfi2XNPhXtudeqbKceoeCzWC/EElNU4D21XbtW+yDdaO
	0NAwOGltQ+Z2b1i3Kc/KuZ+duD6ghdDZuOTZe/jQYct3YFKA+/5Bxr3d5NMmZzg6I/DI9219ymb
	9lIF6dgRWphD5SbD+z2A9n5Qumgl6VG93Am0H3f2ytbuOuNdMPyxunSCzkD+lLpLAYVhXgEt2RG
	M2aa9cYk5WyEQXMGQnnpaeruFb29N5Ec8zWk0Ucv1koOpxM2C4IZ4A2qmIL0+eC4e7ponclFMI2
	ocn83fZul9tB0xcqqFM0DxIa91ZQuQkngUrNP8kWUANT7NCypNJ85apZFF4Df7ek2ijkKfZ0m0f
	gDfsdIMu+/kP0l1VR+8j3JIGJMPmH8URThVRaICpEBlk0ugBENbeiyM3kapfcWvnbfIIt0uAOz1
	i0xcKDz59ZOKD70Jlq7bHw7qsXs/IqknfFWZ1j77fSdVxkHGO1G/xCoB0ymlCsu0OZ8keflGR9G
	uzVFs1cidvT01N+Yo5FwsU+9xBXty/xekFaYyPi2d+1m0Pyr4s81bVLs4Er9muqbVIy1q82XzdL
	h21Hba/o6ybOMalFwSEYjRC8jXpqTUU4G+r732anwdyf03fT5A==
X-Received: by 2002:a5d:64c9:0:b0:4a5:a777:b5d5 with SMTP id ffacd0b85a97d-4d1eb8ccbe9mr21535752f8f.55.1796652595124;
        Mon, 07 Dec 2026 06:09:55 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm26852038f8f.41.2026.12.07.06.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:09:54 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Mon, 7 Dec 2026 15:13:57 +0100
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 06/28] dt-bindings: dma: brcm,bcm2835-dma: Document
 dma-channel-mask and DREQ flags
Message-ID: <axa_JW8F6yQPeZHX@apocalypse>
References: <20261123145728.29082-1-andrea.porta@suse.com>
 <20261123145728.29082-7-andrea.porta@suse.com>
 <e2d27b2e-db69-4fac-b7f3-28961a9e094c@gmx.net>
 <awhL0itLEAIsK4HR@apocalypse>
 <ba983cd0-68d7-4184-ab75-d79f2666520c@gmx.net>
 <awnSy5BOabcnj73I@apocalypse>
 <95404e33-369c-4cf3-b9ad-75d6ea8dff18@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <95404e33-369c-4cf3-b9ad-75d6ea8dff18@gmx.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_060957_276193_73F5520A 
X-CRM114-Status: GOOD (  34.85  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefan,

On 22:31 Fri 27 Nov     , Stefan Wahren wrote:
> Hi Andrea,
> 
> Am 27.11.26 um 19:58 schrieb Andrea della Porta:
> > Hi Stefan,
> > 
> > On 19:23 Fri 27 Nov     , Stefan Wahren wrote:
> > > Hi Andrea,
> > > 
> > > Am 26.11.26 um 16:10 schrieb Andrea della Porta:
> > > > Hi Stefan,
> > > > 
> > > > On 18:49 Mon 23 Nov     , Stefan Wahren wrote:
> > > > > Hi Andrea,
> > > > > 
> > > > > Am 23.11.26 um 15:56 schrieb Andrea della Porta:
> > > > > > The available channels are currently described by the vendor specific
> > > > > > brcm,dma-channel-mask property, while the generic dma-channel-mask
> > > > > > property from dma-common.yaml carries exactly the same information.
> > > > > > Allow the generic property and mark the vendor one as deprecated,
> > > > > > requiring at least one of them, so that device trees can provide both
> > > > > > for compatibility with older kernels.
> > > > > > 
> > > > > > The single specifier cell is also not limited to the DREQ number: the
> > > > > > driver interprets some of the upper bits as per-channel flags (AXI
> > > > > > priorities, wide accesses, burst and write-response handling). Document
> > > > > > the meaning of those bits.
> > > > > > 
> > > > > > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > > > > this patch should before the bcm2835-dma patches which modify the dma-cell
> > > > > behavior.
> > > > Ack.
> > > > 
> > > > > > ---
> > > > > >     .../bindings/dma/brcm,bcm2835-dma.yaml        | 26 ++++++++++++++++---
> > > > > >     1 file changed, 23 insertions(+), 3 deletions(-)
> > > > > > 
> > > > > > diff --git a/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml b/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> > > > > > index c9b9a5490826..f619e395cf0d 100644
> > > > > > --- a/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> > > > > > +++ b/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> > > > > > @@ -37,15 +37,30 @@ properties:
> > > > > >         maxItems: 16
> > > > > >       '#dma-cells':
> > > > > > -    description: The single cell represents the DREQ number.
> > > > > > +    description: |
> > > > > > +      The single cell contains the DREQ number in bits 0-4, optionally
> > > > > > +      combined with the following per-channel flags:
> > > > > > +        bits 16-19: AXI priority
> > > > > > +        bits 20-23: AXI panic priority
> > > > > > +        bit 24: use wide (128-bit) source reads
> > > > > > +        bit 25: use wide (128-bit) destination writes
> > > > > > +        bit 27: do not wait for AXI write responses
> > > > > > +        bit 28: wait for outstanding writes before signalling completion
> > > > > > +        bit 29: do not pause the channel when the debug signal is asserted
> > > > > > +        bit 30: use multi-beat bursts
> > > > > No strong opinion, but mixing DREQ number with per-channel flags is ugly
> > > > I agree it isn't pretty, but it is the encoding the downstream DTBs have been
> > > > using for years. Switching to #dma-cells = <2> (or introducing new exotic properties)
> > > > would mean supporting both formats in the driver: I'm trying to play nice here in
> > > > order to not break compatibility with downstream DTBs, which I think should be wise.
> > > > The header I'll add in v4 with the definitions for these flags at least makes the
> > > > device trees readable.
> > > as I said I don't have strong opinion about this.
> > > 
> > > Imho adding these configuration bits to the DREQ number was a downstream
> > > hack. Furthermore providing some kind of compatibility with downstream was
> > > never intended and cannot be guaranteed.
> > Fine then, let's move those flags to teh second dma cell.
> since I'm not a maintainer, maybe we should wait for at least one of them.

Agreed. Let's wait for an authoritative feedback.

Thanks,
Andrea

> 
> Best regards
> > 
> > Thanks,
> > Andrea
> > 
> > > Best regards
> > > > > >         const: 1
> > > > > > +  dma-channel-mask:
> > > > > > +    maxItems: 1
> > > > > > +
> > > > > I think, the dma-channel-mask stuff should be a separate change.
> > > > Ack.
> > > > 
> > > > Regards,
> > > > Andrea
> > > > 
> > > > > Best regards
> > > > > >       brcm,dma-channel-mask:
> > > > > >         $ref: /schemas/types.yaml#/definitions/uint32
> > > > > > +    deprecated: true
> > > > > >         description:
> > > > > >           Bitmask of available DMA channels in ascending order that are
> > > > > >           not reserved by firmware and are available to the
> > > > > >           kernel. i.e. first channel corresponds to LSB.
> > > > > > +      Use the generic dma-channel-mask property instead.
> > > > > >     unevaluatedProperties: false
> > > > > > @@ -54,7 +69,12 @@ required:
> > > > > >       - reg
> > > > > >       - interrupts
> > > > > >       - "#dma-cells"
> > > > > > -  - brcm,dma-channel-mask
> > > > > > +
> > > > > > +anyOf:
> > > > > > +  - required:
> > > > > > +      - dma-channel-mask
> > > > > > +  - required:
> > > > > > +      - brcm,dma-channel-mask
> > > > > >     examples:
> > > > > >       - |
> > > > > > @@ -96,7 +116,7 @@ examples:
> > > > > >                             "dma14",
> > > > > >                             "dma-shared-all";
> > > > > >             #dma-cells = <1>;
> > > > > > -        brcm,dma-channel-mask = <0x7f35>;
> > > > > > +        dma-channel-mask = <0x7f35>;
> > > > > >         };
> > > > > >     ...
> 

