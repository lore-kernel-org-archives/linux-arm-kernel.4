Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839E4606A693
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 15:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s5GWahAO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGTEnfNC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7SAMB7wiFK/atdS7m+cpRNeXki1DH1ECosyFdSPwmJg=; b=s5GWahAOprVTuE+qDq++FmmxiC
	YjYkjHRf7HZnG9nI46MWaLVep0hcfhHL8yn51Luue3Ot2rfIeyegMEPnLMxDXHEyAJz1vw0Cehves
	UcrbJig9HBvV0Q9BkznC4fqeC4/M89/kkjoIdgBmsBFICOqywwijE2o+2gndZLiWJMHFdIQnYPxB0
	/RBRm5Uz+GgaAgE+bCazUuQFr0NlqWTblVmgA2xjFKvu6BgPSEbVi11HRVYP7i2uAxl957iro/MaD
	Y5qWfcAVxpOHfd8DEKWviCGRD6JW42jX2YYUoNq6MK9qZmc9F7lSQK7s3ZIBgUSBmBgRJ4jmgoNZv
	SfhSjWyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaYL-0000000699G-2FE8;
	Mon, 07 Dec 2026 15:22:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaYK-0000000698R-3JT8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 15:22:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F213340655;
	Mon,  7 Dec 2026 15:22:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A234D1F00A2E;
	Mon,  7 Dec 2026 15:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656975;
	bh=7SAMB7wiFK/atdS7m+cpRNeXki1DH1ECosyFdSPwmJg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cGTEnfNCLFzYk0lYfr+i9rZlOALHElujPLo1Nq4gViCWU0kUONqK6Bp3vD/nud1Kd
	 hPKP6ZxP8TKlk0LWiuW/ZaWsASL44PSw6F0bRT8jhMrbEogPB6m5lE3Fo/6OQmX8rM
	 Iyhio3pUaT0duYdJH8qyojaQ73l9lHnXZbat2DTD0+NDdaTjNk0rQuFp7JOCfwWk11
	 tVymEBxiF3ExwOMn/XfOhMn2AFqi8+FF6uwmi3NJ4/aXm1NpqJX6D4t+qBKAgEorWk
	 mnNjPHWeXfxIkYkKBRtr+8/nQeoJvck2nAkQoDyBMT7SR6XfnxNQ7HQ1LkFWfkOhn3
	 0woedi9eGCOtQ==
Date: Mon, 7 Dec 2026 09:22:53 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Brian Norris <briannorris@chromium.org>
Cc: linux-pm@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>,
	Jakub =?utf-8?B?R8WCb3dhY2tp?= <jglow@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	google-soc@lists.linux.dev, Brian Masney <bmasney+clk@redhat.com>,
	linux-kernel@vger.kernel.org,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Mariano Marciello <mmarciello@google.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Douglas Anderson <dianders@chromium.org>,
	Radu Rendec <radu@rendec.net>, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/9] dt-bindings: power: google: Add Google Tensor CPM
Message-ID: <179665697343.20393.2474874551668736529.robh@kernel.org>
References: <20261125000349.3385325-1-briannorris@chromium.org>
 <20261124160343.v2.1.Ib692ddd35c1dbea1757d9b1db6c1c7e938fc4ea6@changeid>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124160343.v2.1.Ib692ddd35c1dbea1757d9b1db6c1c7e938fc4ea6@changeid>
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


On Tue, 24 Nov 2026 16:03:35 -0800, Brian Norris wrote:
> The Central Power Manager (CPM) is a co-processor on the Google Tensor
> SoCs, as used on Pixel phones. CPM supports power-management and a
> number of other features.
> 
> The Application Processor communicates with CPM over a pair of mailbox
> channels. CPM provides clock, power-domain, reset, and interrupt
> services.
> 
> Notable features of this binding:
> 
>  * Resets and interrupts have a naive mapping to their underlying
>    resource on the remote (firmware) end, so they directly utilize the
>    firmware indexing (LPCM ID + reset ID, #reset-cells = <2>; and
>    interrupt ID, #interrupt-cells = <1>)
> 
>  * Clocks and power domains also map relatively directly to CPM firmware
>    IDs (LPCM ID and object ID), but they have a more complicated
>    hierarchy, non-uniform characteristics, and even covering multiple
>    service protocols (especially for power-domains). So these use a
>    1-cell identifier, leaving software to perform the DT-to-firmware
>    mapping.
> 
> Notably, CPM manages other services that are not yet included in this
> binding -- some attached PMICs, an RTC, and more. For simplicity, we
> don't try to describe and support all features all at once.
> 
> Because it may be useful both for reviewers familiar with the downstream
> Linux support for these devices, or for future developers looking at
> adapting/improving/adding further features later on, it's worth noting
> some major deviations from downstream bindings:
> 
>  * CPM does not sit on the soc bus, and does not have any IO/reg region
>    of its own. The downstream bindings included some not-quite-related
>    hardware resources in the same "device", to aid doing some similar
>    things in the same driver. For instance, some power domains
>    (specifically, the GPU) are not managed by CPM, and instead are left
>    for direct-register-access. Such a domain should be described
>    separately, and not within the CPM node.
> 
>  * Downstream bindings tended to describe every CPM-using service as its
>    own node, with a (fake) mailbox-phandle back to the CPM node. We try
>    as much as possible here to avoid separate nodes if we can help it.
>    And see the next point:
> 
>  * Downstream bindings tended to describe every individual clock, reset,
>    and power-domain as their own sub-node, with various
>    software-describing properties as part of each node. These properties
>    are inherent to the SoC, however, so we avoid sub-nodes and instead
>    just provide appropriate #{clock,power-domain,reset}-cells, and leave
>    the per-{power-domain,clock} properties to the driver.
> 
> Signed-off-by: Brian Norris <briannorris@chromium.org>
> ---
> 
> Changes in v2:
>  * Move bindings to power/, not soc/
>  * Make binding prefix/suffix pattern consistent (no LGA_*; put type
>    first (CLK_*, PD_*))
>  * Consistent naming for dt-bindings headers
>  * Drop unneeded IRQ number dt-binding header (these were simply naming
>    documentation, at best; I inline these into the DTS instead)
>  * Drop unneeded reset number dt-binding header (these were simply
>    naming documentation; I move the macro definitions directly into the
>    dts/ folder instead)
>  * List properties in alphabetical order
>  * Flatten clock IDs to 1 cell
> 
>  .../bindings/power/google,lga-cpm.yaml        |  68 +++++++
>  include/dt-bindings/clock/google,lga-cpm.h    | 173 ++++++++++++++++++
>  include/dt-bindings/power/google,lga-cpm.h    |  79 ++++++++
>  3 files changed, 320 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/power/google,lga-cpm.yaml
>  create mode 100644 include/dt-bindings/clock/google,lga-cpm.h
>  create mode 100644 include/dt-bindings/power/google,lga-cpm.h
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


