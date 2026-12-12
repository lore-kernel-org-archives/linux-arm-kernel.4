Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34925606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 00:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hbQcrzSJ;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GcDDjeg0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hOx+dM1+/U8TZbktRgg1wL5nTUJ8R8/4fwklhYIWtvc=; b=hbQcrzSJXl1CBq71pCWE2/WhEG
	TcsN/vMrmmCTDF4nbm1+e9h0D6K3aNSaaBwDy8O9njEMnWd5b2tmR2ehoUoKHYneD/eY0F9S6AeNu
	gp708e4rs8jYeUX3cOqr12AS8RBWIkBtYCwh18BgISwsM/W6cuzCOHEkAPolrRnL9J2vNEP4rk6x8
	xd6mQpb5Aa/eN/+NWaslajkL84RhpXZwrB5k/upBRELpE81PHpFhQBPk/n2LsPJ84gATbRIDHgl6H
	luRoRMUWhhpNmsIsF8uE7zhYtKfDMWFunCZo2LHYXYtJXsN0EJL3p28vppgV3vRSpFEd0ba7orRe+
	0ih9cIuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcApG-00000002EqF-1Fqa;
	Sat, 12 Dec 2026 00:18:58 +0000
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcApD-00000002Epq-2TP5
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 00:18:57 +0000
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3029464c88.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 16:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797034734; x=1797639534; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hOx+dM1+/U8TZbktRgg1wL5nTUJ8R8/4fwklhYIWtvc=;
        b=GcDDjeg07hhLFO+vhXxp9bVCvUbJuv/hSu0lY0uCFPXZZXaRjavwWH//RCyzIkF4Ei
         PxgPamdP9pIxK1pV9O7Ts/AdQx/KJMPQ/DYkstUv7E6esoj4O4R4zScPMPQgvK0Zl93m
         AsZVdI1xWorpTaeewF3Iu9ObFN11NetMQPZzQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034734; x=1797639534;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hOx+dM1+/U8TZbktRgg1wL5nTUJ8R8/4fwklhYIWtvc=;
        b=KaNaybIc1+Tqjap/sXpJ6GTaITj7+67VrjBixBsh1OksHwKhrMjHrjk3633FalQaSZ
         l/o4kKjnaiObpJqAsYx/inPHhikUuq19MsAW7XMkkQv21YqdBk417eZmljZtAF5j1cue
         TuZKwsaHrnGez5ehM0VuKeqGTgYmC1IEfJcGtHvyQ3RwawxPKkShcnEXXbdAwBTMDCy4
         eXvEaUos2s+WIYyCvdpfkWIX6MEVuyHRyduB8EK/5rS33dfKflrIrQkZ7FEl/jvblNGJ
         VnIuTQ3fSnuNNjzBpqbUr4NpT7UzvdFI96BAaEF/C2o2Q4AR+I269y91tk3VuE6Dbz6V
         wLFA==
X-Forwarded-Encrypted: i=1; AL+hErHxkilQwmIDYxpjbCpF8iJU+lPsVZLKB7XYUN+d1dOs02uLicrpCqbq4TUeptstU9JCTl/hBhq5rKmCrC6I8kq5@lists.infradead.org
X-Gm-Message-State: APuU4Z9yFwTNmdx/k8bQQ96q/Q+XOXcbKwykCb2axll3cFA3lAobsJbq
	UNSGGd3IdjSMv7EsvMpaz9APo3R+jjtq8OmRt24swO5wZ0uDGoUkeJ7RTl1+47q9Vw==
X-Gm-Gg: AZFdTZfAw6Q9bA2+mPmU0AECDbCqlsd7tE02FEGfeYiXpoMbG1xJ4z5GXZNJBdH0Z6l
	hH2C4Ni6Jjuu6B8XvjgW6JO+PXO8KvIFGSiLWDx2PNz4/JGIz/tVG9Ms8CDaa7GsZQ+JKc1yda6
	jyVV528aRLMzVVsmZOjAAo/VKKZDFZQpK/0c2TIf5TFGFcNuYCGx3ja2jvMERxqZSL3oQym8TFs
	PuY+KW7Nfx+IgdW9bL3HB6BQS6qSz8gVoUfNlb8I4UYqP65c1scoWFpyJWFw2AvvihE48W+/6u3
	9AN6Xs83Gn1R4/hlwDbNAVHjrGBB2N6igIyiwqPWFjB+Zof5adGAah4iSpacD5acsABhzQgq6tK
	YiCOIi9LeZvH3lXfdTR2WhUhui+cgGJed+MLRsCf1ktCG44zdWsGdUxvynepD8FPaYU6mm8rWuI
	xATCMmJ9j11IN15pCK1d3kRuginAabzeuen/mr3G0ipeILuq23vRi+MksqN1ouPnrBfPSfo8lSO
	7WJ+K6Z0RIbz5VvFcIxd7Fj5BSXbguFhZ5wKMj7zVnfjuKtuzWFPm/0d745X94rGcbVvm6Vg7A4
	q3dBPW4at9i8zeEmqI4xPbfN0A7hs+AUuEbcLvSfukQU3OowQi08IJGzaMZXg/izxeWl2XdWSpo
	F0+2BFtelEAcKOQ==
X-Received: by 2002:a05:701b:2406:b0:1b2:559b:67ed with SMTP id a92af1059eb24-1b621bd190emr256146c88.26.1797034734065;
        Fri, 11 Dec 2026 16:18:54 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:216c:74e7:c388:89e3])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1b622068077sm707194c88.2.2026.12.11.16.18.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 16:18:53 -0800 (PST)
Date: Fri, 11 Dec 2026 16:18:51 -0800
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
Message-ID: <axyS6z5thLT99u0h@google.com>
References: <20261125000349.3385325-1-briannorris@chromium.org>
 <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
 <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com>
 <axsFEJe0WMpfkRtH@google.com>
 <CAPx+jO_n4JfHynP982fyUNq32m=HFnzo-6biweDZtCnkPWqc8w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPx+jO_n4JfHynP982fyUNq32m=HFnzo-6biweDZtCnkPWqc8w@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_161855_786844_96CBB257 
X-CRM114-Status: GOOD (  70.19  )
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

On Fri, Dec 11, 2026 at 11:55:19AM +0100, Ulf Hansson wrote:
> On Thu, Dec 10, 2026 at 9:01 PM Brian Norris <briannorris@chromium.org> wrote:
> >
> > Hi Ulf,
> >
> > On Thu, Dec 10, 2026 at 03:58:20PM +0100, Ulf Hansson wrote:
> > > On Wed, Nov 25, 2026 at 1:07 AM Brian Norris <briannorris@chromium.org> wrote:
> > > >
> > > > The Central Power Manager (CPM) is a co-processor on the Google Tensor
> > > > SoCs, as used on Pixel phones. Among other features, CPM manages most of
> > > > the power domains on these SoCs. We talk to the CPM over a pair of
> > > > mailboxes, and we hide many of these details beneath a
> > > > cpm_send_message() API.
> > > >
> > > > Tensor SoCs consist of various regions called Subsystem Wrappers
> > > > (SSWRP). SSWRPs and their sub-domains can be powered on and off by
> > > > interfacing with the Local Power and Clock Manager (LPCM) associated
> > > > with each SSWRP. Thus, the power-domain mapping tends to consist of a
> > > > "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings are
> > > > complicated enough we simply expose a single "power domain ID" in the
> > > > device tree binding, and figure out the rest of the details by per-SoC
> > > > tables.
> > > >
> > > > Most of the complexity in this driver is in the hardware tables, and the
> > > > mappings between domains.
> > > >
> > > > Because it may be useful both for reviewers familiar with the downstream
> > > > Linux support for these devices, or for future developers looking at
> > > > adapting/improving/adding further features later on, it's worth noting
> > > > some major deviations from the downstream drivers:
> > > >
> > > >  * Use auxiliary_bus. The whole CPM-interface structure was reworked for
> > > >    upstream Linux, so rather than a bunch of DT nodes and platform
> > > >    devices, most/all CPM services are simply instantiated as auxiliary
> > > >    devices from the CPM driver, and share the same CPM DT node.
> > > >
> > > >  * As a corollary to the DT restructuring: we eliminate the use of
> > > >    per-domain DT nodes. Downstream DTs would describe each power domain
> > > >    as its own node (with #power-domain-cells = <0>), and a variety of
> > > >    custom DT properties ("irq-safe", "always-on"). These are all encoded
> > > >    in the driver's per-SoC tables instead, and devices simply use a
> > > >    single cell (power domain ID) to refer to which domain they use.
> > > >
> > > >  * Use devm more heavily
> > > >
> > > >  * Drop 'no-auto-resume' feature. This was a Pixel optimization to avoid
> > > >    excessive power-on latency during system resume. It required unsound
> > > >    overrides to basic genpd functionality. I assume it should be
> > > >    replaced by more aggressive use of direct-complete eventually.
> > > >
> > > >  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
> > > >    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
> > > >    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually used
> > > >    downstream.
> > > >
> > > >  * Drop debugfs test helpers
> > > >
> > > >  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during system
> > > >    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP to the
> > > >    SSWRP_AOC domain. This domain is for an "Always On Compute" subsystem
> > > >    on the SoC, but it also can be powered off temporarily for reset or
> > > >    similar. Any drivers for this component should simply manage its
> > > >    wakeup status properly, to ensure it stays "on" in the appropriate
> > > >    system suspend states.
> > > >
> > > > Signed-off-by: Brian Norris <briannorris@chromium.org>
> > > > ---
> > > >
> > > > Changes in v2:
> > > >  * Move pmdomain per-SoC info from .h to .c file
> > > >  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
> > > >  * Restructure pmdomain SoC tables for simplicity and readability
> > > >  * adapt to cpm_* interface changes (devm_cpm_register_rx_callback(),
> > > >    ...)
> >
> >
> > > > diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pmdomain/google/cpm-power-lga.c
> > > > new file mode 100644
> > >
> > > [...]
> > >
> > > > +static const struct cpm_power_domain_desc lga_pm_domains[] = {
> > > > +       [PD_SSWRP_AOC] = {
> > > > +               .name = "sswrp-aoc-pd",
> > > > +               .type = CPM_PD_LPB,
> > > > +               .lpb_id = LPB_ID_AOC,
> > > > +               .flags = GENPD_FLAG_ACTIVE_WAKEUP,
> > > > +               .on_at_init = true,
> > > > +       },
> > > > +       [PD_AOC_CORE] = {
> > > > +               .name = "aoc-core-pd",
> > > > +               .type = CPM_PD_LPCM,
> > > > +               .lpcm_id = LPCM_GENPD_SSWRP_AOC,
> > > > +               .subdomain_id = SUB_AOC_CORE,
> > > > +               .on_at_init = true,
> > > > +               .parent_id = PD_SSWRP_AOC,
> > >
> > > I think it's better to model the PM domain hierarchy properly with
> > > separate PM domains/genpds.
> >
> > To be clear, I think I'm already doing this? See how cpm-power.c
> > registers all domains (pm_genpd_init()) and then for those with
> > .parent_id, locates the proper parent and calls
> > pm_genpd_add_subdomain().
> >
> > > Moreover, we have generic power domain DT
> > > bindings to use to describe parent/childs domains, I think it would be
> > > better to use them rather than hard coding them here.
> >
> > May I ask: why? It feels like this complicates things (see below), and
> > I'm not sure where it really reduces hard coding or makes things more
> > flexible -- we need fairly large tables of fixed per-SoC details in
> > either case, but now we need to split them across DT and driver, and
> > avoid any mismatches.
> >
> > Is the main advantage in utilizing shared registration code (at the
> > expense of a more complex DT binding)?
> 
> By describing them in DT, we can allow fw_devlink to see them and all
> that comes with it.

What are those benefits? Notably, I think you're not actually suggesting
a new 'struct device' in here, and fw_devlink only operates at that
level. So I don't think there are any new devlinks here that didn't
already exist.

> > > Please see the power-domains-child-ids DT property along with the
> > > genpd of helper function of_genpd_add_child_ids().
> >
> > I'm not sure if I understand your full suggestion, so I'd like to map
> > out what I'm interpreting, and see whether the implications make sense.
> >
> > For the DT: it currently looks like:
> >
> >         cpm: power-controller {
> >                 compatible = "google,lga-cpm";
> >                 #power-domain-cells = <1>;
> >                 #clock-cells = <1>;
> >                 ...
> >                 // potentially future additions, where CPM may control
> >                 // an external PMIC or other components:
> >                 pmic {
> >                         ...
> >                         regulators { ... };
> >                         ...
> >                 };
> >         };
> >
> > I think you're essentially requesting:
> >
> >         cpm: system-controller {
> >                 compatible = "google,lga-cpm";
> >                 #clock-cells = <1>;
> >                 ...
> >                 cpm_pd: power-controller {
> >                         // does this need its own 'compatible' ?
> >
> >                         #power-domain-cells = <1>;
> >                         power-domains = <&cpm_pd PD_SSWRP_AOC>, /* ~21 more entries */ ...;
> >                         power-domains-child-ids = <PD_AOC_CORE>, /* ~21 more entries */ ...;
> >                 };
> 
> No, this looks awkward. The node has a cyclic dependency to itself.

Notably, the only current DTS user (commit d6ee7c681427 ("ARM: dts:
ux500: Add power domains"), in linux-next) also has cyclic
dependencies...

> Instead, the "cpm: system-controller" is probably the correct place to
> specify the parent domain with a #power-domain-cells = <1>.
> 
> Then for the child power domains, a child node in DT should be used.
> Along the lines of:
> 
> cpm_pd_child: power-controller {
>       #power-domain-cells = <1>;
>       power-domains = <&cpm PD_SSWRP_AOC>, /* ~21 more entries */ ...;
>       power-domains-child-ids = <PD_AOC_CORE>, /* ~21 more entries */ ...;
> };

Hmm, I'm still not sure how that one will turn out. The hierarchy here
is up to 4 levels deep, so that's a lot of new artificial
power-controller nodes. And it means my genpd driver now has to
dynamically walk its descendants to create a bunch of providers.

And it again makes it even harder for the clock driver to find the
correct power controller node. (Or, perhaps I'm doing it all wrong in
patch 4?)

All in all, it feels like power-domains-child-ids is most relevant for a
cross-provider hierarchy, and not necessarily for an intra-provider
hierarchy.

> >
> >                 // potentially future additions, where CPM may control
> >                 // an external PMIC or other components:
> >                 pmic {
> >                         ...
> >                 };
> >         };
> >
> > Notably, this requires a new node because I do not want 'cpm' to have
> > its own 'power-domains' property -- doing so would create ambiguity for
> > the other functions within this multi-device (i.e., it would appear to
> > be describing domains that should also attach to the clock controller,
> > reset controller, irqchip, ...).
> 
> Not sure what the problem is with that. We have plenty of cases where
> a device node represents a provider of multiple types (clks,
> power-domain, reset, etc).

I was specifically talking about the 'power-domains' property, as placed
on the same node as the clock controller.

In such a case auxiliary_bus_probe() -> dev_pm_domain_attach() would
(try to) attach those domains to all of the above devices, which is
semantically wrong (even though it will fail, as there is likely more
than 1 domain entry).

But I see you were suggesting inventing new DT nodes for these
sub-power-controllers. So that concern is not relevant.

> In many of those case, it also make sense to spin of an auxiliary
> device/driver per provider type from the parent platform driver.
> Except that it makes sense from high level point of view, it also
> allows us to put the clock driver in the clock subsystem and the
> power-domain driver in pmdomain subsystem, for example. You should
> probably do that here as well, if it makes sense of course.

To be clear, this series already uses auxiliary devices for its genpd
provider, clock, irqchip, and reset drivers.

> > Is this structure what you're looking for?
> >
> > If so:
> >
> > This adds a little complication to clock handling. CPM clocks have a
> > dependency on power domains. This is easily expressed today, where
> > clocks come from the same 'cpm' node and can simply look up their known
> > firmware-ID -> PD-ID mapping directly on the same node. Now, they need
> > to find the 'cpm_pd' subnode for this. Doable, but would require
> > teaching multiple drivers to memorize the 'power-controller' subnode
> > name or some similar scheme. Is this what you'd like to see?

I don't think you addressed this point. Specifically, see
cpm_clk_attach_pd() in patch 4. This is much more difficult to do with
your suggested DT structure.

Brian

> > (Or alternatives that seem worse: expose each clock as its own node,
> > solely to attach 'power-domains' properties to them.)
> >
> > For of_genpd_add_child_ids(): because these will be self-referential /
> > intra-provider children, it requires that we expose PDs
> > (of_genpd_add_provider_onecell()) before linking the parents properly
> > (of_genpd_add_child_ids()). That seems dangerous, and a regression from
> > the current driver proposal. (We could possibly special-case
> > 'parent_args.np == np', but this gets messy if you start assuming
> > genpd_xlate_onecell()... If I'm going this route, I'll see if I can fix
> > this.)
> >
> > Let me know your thoughts, and I can try to prep v3.
> 
> See above.
> 
> Kind regards
> Uffe

