Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CF2606A691
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 13:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WSTSY1qr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXsTUoAt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4TTrQbTS4b2bNmd9CAMABDqrvcUjOYKZht/HQp7YyFA=; b=WSTSY1qrJihHca5sYDmVIlAFLA
	ChbNNViROYKvx5DynB6l5iwSlZzOBeEJSRiN3zjC8jSbPitZys+w4RFvoW2EUq73o7B6lh1G00Bx5
	Z43oPWPlZaV6T1cThV1f30aT2vCztY3Fwf/gg5Vqh9KhyMI6SxCN1XR3XYMBhxmZl/ka7tHwydn+K
	DBwqGX1UQrusexi80750ZGEKPLVIV5DVWBK+27/2iylrVEIlcjS2rQ2zUNt9bj30J+bgqUVPLtTFh
	xD82H6/HG0Z3Srrp0LQQcQVfSNfIFbbhHuWDO6ju3j/xcXwnEtEGarPTr852PElMI2VPH7qObVIwl
	nZJnlloQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGGg-000000008KP-0l1r;
	Thu, 31 Dec 2026 13:32:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGGf-000000008KH-01k9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 13:32:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2426B41788;
	Thu, 31 Dec 2026 13:32:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827D01F000DA;
	Thu, 31 Dec 2026 13:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798723952;
	bh=4TTrQbTS4b2bNmd9CAMABDqrvcUjOYKZht/HQp7YyFA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gXsTUoAty7ekXytI3YNl0hx+hc8Ca7DPSujhc4D62IA2qJmRS+7y5eFsy15SS/2Um
	 stSeo0jgx6QUCqO6MFC31aYZUDDkosvHeJqTql0/PvxVnjqp3Z27vyk6RIq6rAnbCn
	 C+NvUeq1ICf3xDiBWcmHEmAVZN66RzQ2VJjpjMIio5k+JrT18RrHGZ3HfmNE8Uio36
	 XV6G+cwads3Cpc20KbIfwZZtj3EW1TMRC6B1x0kD0xCvdtkgublDirzXWrLbS3YC21
	 dst5Z8Ybx/naaY86yfFgk+wisVoVjF4UoIta5tt6PXa2wKz2Ad+FFpjAtGHQKTBVAG
	 XcbKdmPJ8tAyQ==
Date: Thu, 31 Dec 2026 13:32:28 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: Marc Zyngier <maz@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/5] firmware/irqchip: Add FF-A DT interrupt support for
 donated NS SGIs
Message-ID: <20261231-satisfied-whale-of-enhancement-ab5d65@sudeepholla>
References: <20260412-b4-ffa_ns_sgi_gicv3-v1-0-af61243eb405@kernel.org>
 <86cxzr1coz.wl-maz@kernel.org>
 <fee6a6d9-1d28-4531-ab1a-94a95ac8b065@oss.qualcomm.com>
 <20261208-premium-faithful-dog-13ecbb@sudeepholla>
 <20261208-tested-amorphous-lemur-bbef60@sudeepholla>
 <db016d2b-dc77-4a73-b6e4-7f1901da1864@oss.qualcomm.com>
 <95835b6a-1445-4b94-a6c9-622d80bcdaf9@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <95835b6a-1445-4b94-a6c9-622d80bcdaf9@oss.qualcomm.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 01:13:41PM +0530, Kuldeep Singh wrote:
> >>>> I would like to reinitiate this discussion on supporting FFA
> >>>> notification atleast on the Qualcomm platforms where this feature is
> >>>> prerequisite for multiple upcoming features like qcomtee doorbell etc.
> >>>>
> >>>>>
> >>>>> I haven't looked at this in any detail, but these are the additional
> >>>>> issues someone needs to address:
> >>>>>
> >>>>> - The GIC(v3) is dead, long live the GIC(v5)! SGIs don't exist in the
> >>>>>   brave new world, so FFA needs to find new ways to signal interrupts.
> >>>>
> >>>> There are atleast few Qualcomm platforms which are implementing GIC v3.
> >>>>
> >>>>>
> >>>>> - FFA doesn't necessarily live in secure world, and could be
> >>>>>   implemented by a hypervisor. In the context of a single security
> >>>>>   domain machine (that's what a VM is), the guest *owns* all SGIs. So
> >>>>>   there is absolutely nothing to donate, and this doesn't work. FFA
> >>>>>   also needs fixing here.
> >>>>>
> >>>>> - All of the above should work with the other firmware description
> >>>>>   (Avoid Critical Periodic Interrupts). But maybe FFA is not a thing
> >>>>>   on these machines? If not, it should be made explicit.
> >>>>>
> >>>>> Overall, it only indicates that FFA should behave as a device, and
> >>>>> use interrupts that are valid for a device.
> >>>> Any recommendation to proceed?
> >>>> I am willing to pursue this effort further.
> >>>>
> >>>
> >>> I did post GICv3 DT part[1] and ACPI needs to be addressed as well which is
> >>> in progress.
> >>>
> >>
> >> Sorry, my bad I pointed back to the same thread, I assumed it was much older
> >> thread.
> >>
> > 
> > Thanks for following up. As there was no communication on this series so
> > I thought the thread became abandoned ;)
> > It's better if you can continue.
> >

It is not abandoned, it is still incomplete to merge.

> > For the series, seems Marc argument is to have generic infra to signal
> > interrupt rather than focusing mainly on Gic v3 based SGI donation.
> > 

Yes.

> > Instead of SGI donation, a target with a reserved interrupt number(be
> > SGI or PPI) be read by arm-ffa driver and can do
> > platform_get_irq_optional + devm_request_irq?
> > 

No, the SGI donation must be handled at the GIC so that GIC is aware of
such IRQ and sets up the domains so that any consumer pointed to it from
the firmware(DT or ACPI) can use it.

> > This makes more generic across Gic v5 and Gic v3 both?
> > Or do you have other plans in mind?
> > 
> 

GICv5 may need to multiplex the only one SW PPI it supports, so need more
work there.

> Sudeep, do you have more suggestions here?
> 

Sorry, seem to have missed the last 2 emails.

-- 
Regards,
Sudeep

