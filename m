Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D50560A260C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sQsQoOho;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FlBhniUS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wp87O8Lbjz0sSA7Dn2eeECUDDcs6XvuSlaLknyjim9U=; b=sQsQoOhoG4RG+X3xaTIhkNJvxH
	DzSCfIMvs+IwP43pcquDuGHGRvHIapmjz+I5Y3HpHPhfLOVMCfjKFQu74FWD9qWm8U1itCjdFL0g3
	5bOq8fQl0Bj77DLFv0zYeA27x59K2OLmRklYxi2ymnQviH01iXojdHqZyB3jAPBhSmq9//MQfkXxH
	yMsyi8ULWXd0vwtnXe+bb1HQbG9+UR89cojSnQSLxgM5buPDRUGcxsyxS93ZyktRMFUixCXqzxG9e
	xMH2Q4HGml/lgOsp3VfXdbres2PjjkXlYKMlS41XrBESKWBc/+yW5TA4iBEU6f96bupJlam6eavpQ
	xtgSQgeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkKV-0000000GTPT-3Vh5;
	Thu, 10 Dec 2026 20:01:27 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkKS-0000000GTOy-3SBv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:01:26 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-387609bc451so1263744eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796932883; x=1797537683; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wp87O8Lbjz0sSA7Dn2eeECUDDcs6XvuSlaLknyjim9U=;
        b=FlBhniUSVSS5Q4QPC1HRYN78fwM1MEno8haKqQKDG1SdZtPg/4x1vAacARYHPL3qPM
         5nlOWgJS3hE5G7+qokT/o30H/RyJAQJRnPyrBjHc8lZ7oNSEzS9E3CENdSxpUkahDTet
         14+fbNxRhzSXHUk6hZzrJZXScmsXPh8j7vMz4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932883; x=1797537683;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wp87O8Lbjz0sSA7Dn2eeECUDDcs6XvuSlaLknyjim9U=;
        b=LLuyKMQs9HEQH1u9hjJDhgcC4CD0gSe/WdROIloBascckM0aTFZ803DHbu+6Jnnxqc
         ycDubWyA2NMEwiFT+PXWXnyDZjO4K3kODvxC4lk9R7tB8068Y+d6tmUXFM7o0vqq9bIm
         HZ3fjeAj9VKe74xX8R2oN5tsOP1xl8oWcFv0LKiALqDcXFGOkHM8QuR6/MrykQgEHjNc
         uCBW9Mo4fZa/4wC31BiNLn0+CmWhnCTlEEj+JnIodZcLP5Q6pznkVlDmDHXX1LN59LtQ
         OKCiJ0dMgJNkn86ujM1faVd74PSBD4KaWrwosKw5UnGsGJuIn9+ygQsKraRgXZbyKyI9
         E6Lg==
X-Forwarded-Encrypted: i=1; AL+hErHtOhsnYHHzVX5jWUd8H2IQWXXdvPqVWK7x6YJvJ+s72uDg/4n4MwX5AjXaV3Q0rXJfcyESQLoSVgr071bmXDEX@lists.infradead.org
X-Gm-Message-State: AB4q+uGIXXE0sXRAEEl1OSwva1YJjyp7L12zsdPVwgfh8LYE//G2d2PI
	AlvU1czolvH110th6U/XupLGHNcsn1NeDeQhK0pjguerAjWoLD2RV5s4hxJo4RuUAw==
X-Gm-Gg: AZFdTZfyNL4T3H9Cw/rOujhAy1Lh0DtwBe8oQ+6WL63K9QTBBvFr+C3jDR3mAOtXY3Q
	D/90sb5xalQ4wI0DYhdfh9a+U4gwWb3TyQZJDV8Ots+x+N6b/cphslc/9Alh0tFxXTGKx0gHNY5
	LDMYF1ddhIq967ztn39becN7foSlsyzcvZzuxmH5fA3qgw84Tv2430gx3qI8ExOjVObQRbfnBX0
	lPo6IC27B2vko3ePvr5T7JZyJFud0fTbSmlzp57KBaECJ0vUrm7uWCBipNGRLMNmBgP3LaE7rZJ
	Cfdtg72gvgGO51rU+yDYxYsLMFssp4tA7LAXwHkLjk813TOOnRLgejTu/ax9AQ9ZRDL4nD5aWbq
	uNqFPq/axFrEBYvJxMwdasfYmQyVCGOghkYO9neOz6lq1G+PCNJ2t0MKDQpJA2pAKPvDQRPrnAy
	Fa8jVKh5Hwi99HaDH69P2rG8s1kkZfgJG9Z27gxQ1vNfHkffga2iE7/6RKv7rjYy4FDv8b0kPBB
	sR6sbreBzBbUXAOgkilQEM6PKqGt7n+OeZla8Z5yfOo632zqxcKbhPuejIvDufH5qwcNhmpBEvG
	vpBcLV6sGHfe3z3XLNoTf0aTa9RFlnEDX6YOCz9w7xVnpbgyRHHX0AxrVH63kdlaYeQ=
X-Received: by 2002:a05:7300:e9d7:20b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389e39d6331mr104863eec.6.1796932883087;
        Thu, 10 Dec 2026 12:01:23 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:d84b:4b09:234b:50f])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-389e3589289sm379396eec.18.2026.12.10.12.01.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 12:01:22 -0800 (PST)
Date: Thu, 10 Dec 2026 12:01:20 -0800
From: Brian Norris <briannorris@chromium.org>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thomas Gleixner <tglx@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Radu Rendec <radu@rendec.net>,
	Jakub =?utf-8?B?R8WCb3dhY2tp?= <jglow@google.com>,
	linux-clk@vger.kernel.org, Douglas Anderson <dianders@chromium.org>,
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
	Mariano Marciello <mmarciello@google.com>,
	google-soc@lists.linux.dev
Subject: Re: [PATCH v2 3/9] pmdomain: google: Add CPM power-domain driver
Message-ID: <axsFEJe0WMpfkRtH@google.com>
References: <20261125000349.3385325-1-briannorris@chromium.org>
 <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
 <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_120124_915460_C48C5D80 
X-CRM114-Status: GOOD (  48.72  )
X-Spam-Score: -2.9 (--)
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

Hi Ulf,

On Thu, Dec 10, 2026 at 03:58:20PM +0100, Ulf Hansson wrote:
> On Wed, Nov 25, 2026 at 1:07 AM Brian Norris <briannorris@chromium.org> wrote:
> >
> > The Central Power Manager (CPM) is a co-processor on the Google Tensor
> > SoCs, as used on Pixel phones. Among other features, CPM manages most of
> > the power domains on these SoCs. We talk to the CPM over a pair of
> > mailboxes, and we hide many of these details beneath a
> > cpm_send_message() API.
> >
> > Tensor SoCs consist of various regions called Subsystem Wrappers
> > (SSWRP). SSWRPs and their sub-domains can be powered on and off by
> > interfacing with the Local Power and Clock Manager (LPCM) associated
> > with each SSWRP. Thus, the power-domain mapping tends to consist of a
> > "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings are
> > complicated enough we simply expose a single "power domain ID" in the
> > device tree binding, and figure out the rest of the details by per-SoC
> > tables.
> >
> > Most of the complexity in this driver is in the hardware tables, and the
> > mappings between domains.
> >
> > Because it may be useful both for reviewers familiar with the downstream
> > Linux support for these devices, or for future developers looking at
> > adapting/improving/adding further features later on, it's worth noting
> > some major deviations from the downstream drivers:
> >
> >  * Use auxiliary_bus. The whole CPM-interface structure was reworked for
> >    upstream Linux, so rather than a bunch of DT nodes and platform
> >    devices, most/all CPM services are simply instantiated as auxiliary
> >    devices from the CPM driver, and share the same CPM DT node.
> >
> >  * As a corollary to the DT restructuring: we eliminate the use of
> >    per-domain DT nodes. Downstream DTs would describe each power domain
> >    as its own node (with #power-domain-cells = <0>), and a variety of
> >    custom DT properties ("irq-safe", "always-on"). These are all encoded
> >    in the driver's per-SoC tables instead, and devices simply use a
> >    single cell (power domain ID) to refer to which domain they use.
> >
> >  * Use devm more heavily
> >
> >  * Drop 'no-auto-resume' feature. This was a Pixel optimization to avoid
> >    excessive power-on latency during system resume. It required unsound
> >    overrides to basic genpd functionality. I assume it should be
> >    replaced by more aggressive use of direct-complete eventually.
> >
> >  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
> >    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
> >    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually used
> >    downstream.
> >
> >  * Drop debugfs test helpers
> >
> >  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during system
> >    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP to the
> >    SSWRP_AOC domain. This domain is for an "Always On Compute" subsystem
> >    on the SoC, but it also can be powered off temporarily for reset or
> >    similar. Any drivers for this component should simply manage its
> >    wakeup status properly, to ensure it stays "on" in the appropriate
> >    system suspend states.
> >
> > Signed-off-by: Brian Norris <briannorris@chromium.org>
> > ---
> >
> > Changes in v2:
> >  * Move pmdomain per-SoC info from .h to .c file
> >  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
> >  * Restructure pmdomain SoC tables for simplicity and readability
> >  * adapt to cpm_* interface changes (devm_cpm_register_rx_callback(),
> >    ...)


> > diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pmdomain/google/cpm-power-lga.c
> > new file mode 100644
> 
> [...]
> 
> > +static const struct cpm_power_domain_desc lga_pm_domains[] = {
> > +       [PD_SSWRP_AOC] = {
> > +               .name = "sswrp-aoc-pd",
> > +               .type = CPM_PD_LPB,
> > +               .lpb_id = LPB_ID_AOC,
> > +               .flags = GENPD_FLAG_ACTIVE_WAKEUP,
> > +               .on_at_init = true,
> > +       },
> > +       [PD_AOC_CORE] = {
> > +               .name = "aoc-core-pd",
> > +               .type = CPM_PD_LPCM,
> > +               .lpcm_id = LPCM_GENPD_SSWRP_AOC,
> > +               .subdomain_id = SUB_AOC_CORE,
> > +               .on_at_init = true,
> > +               .parent_id = PD_SSWRP_AOC,
> 
> I think it's better to model the PM domain hierarchy properly with
> separate PM domains/genpds.

To be clear, I think I'm already doing this? See how cpm-power.c
registers all domains (pm_genpd_init()) and then for those with
.parent_id, locates the proper parent and calls
pm_genpd_add_subdomain().

> Moreover, we have generic power domain DT
> bindings to use to describe parent/childs domains, I think it would be
> better to use them rather than hard coding them here.

May I ask: why? It feels like this complicates things (see below), and
I'm not sure where it really reduces hard coding or makes things more
flexible -- we need fairly large tables of fixed per-SoC details in
either case, but now we need to split them across DT and driver, and
avoid any mismatches.

Is the main advantage in utilizing shared registration code (at the
expense of a more complex DT binding)?

> Please see the power-domains-child-ids DT property along with the
> genpd of helper function of_genpd_add_child_ids().

I'm not sure if I understand your full suggestion, so I'd like to map
out what I'm interpreting, and see whether the implications make sense.

For the DT: it currently looks like:

	cpm: power-controller {
		compatible = "google,lga-cpm";
		#power-domain-cells = <1>;
		#clock-cells = <1>;
		...
		// potentially future additions, where CPM may control
		// an external PMIC or other components:
		pmic {
			...
			regulators { ... };
			...
		};
	};

I think you're essentially requesting:

	cpm: system-controller {
		compatible = "google,lga-cpm";
		#clock-cells = <1>;
		...
		cpm_pd: power-controller {
			// does this need its own 'compatible' ?

			#power-domain-cells = <1>;
			power-domains = <&cpm_pd PD_SSWRP_AOC>, /* ~21 more entries */ ...;
			power-domains-child-ids = <PD_AOC_CORE>, /* ~21 more entries */ ...;
		};

		// potentially future additions, where CPM may control
		// an external PMIC or other components:
		pmic {
			...
		};
	};

Notably, this requires a new node because I do not want 'cpm' to have
its own 'power-domains' property -- doing so would create ambiguity for
the other functions within this multi-device (i.e., it would appear to
be describing domains that should also attach to the clock controller,
reset controller, irqchip, ...).

Is this structure what you're looking for?

If so:

This adds a little complication to clock handling. CPM clocks have a
dependency on power domains. This is easily expressed today, where
clocks come from the same 'cpm' node and can simply look up their known
firmware-ID -> PD-ID mapping directly on the same node. Now, they need
to find the 'cpm_pd' subnode for this. Doable, but would require
teaching multiple drivers to memorize the 'power-controller' subnode
name or some similar scheme. Is this what you'd like to see?

(Or alternatives that seem worse: expose each clock as its own node,
solely to attach 'power-domains' properties to them.)

For of_genpd_add_child_ids(): because these will be self-referential /
intra-provider children, it requires that we expose PDs
(of_genpd_add_provider_onecell()) before linking the parents properly
(of_genpd_add_child_ids()). That seems dangerous, and a regression from
the current driver proposal. (We could possibly special-case
'parent_args.np == np', but this gets messy if you start assuming
genpd_xlate_onecell()... If I'm going this route, I'll see if I can fix
this.)

Let me know your thoughts, and I can try to prep v3.

Regards,
Brian

