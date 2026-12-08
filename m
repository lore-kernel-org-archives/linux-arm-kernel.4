Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ABE2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E0rptHtJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbvaI32J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JzSjFw0/E3rljhu37+HtKOBtcGlPJ8DlSzOE0DReWws=; b=E0rptHtJdpC0n6gh+9aQgoSrBC
	lzkURY0q3NbmhZBCk2JIsZknUlRp1GVQ0Kx26vjms7pxx1WrfT6/zMInZH0m9jib7kc/w4Y+Nnd5/
	wO7TkhOJ4nnCHLyzmVfdEu5UQ1JehsJN2XQ4reYn3dDzrmcd/5UXTJXuxH4SOF+WgMakF13nYlQ19
	0U7J+1On7DCSs8gOfE3aWLMU6NMPjo0Oldk7waT/GdG6YMHhYHw96+4JPI92/kL4nj82P3Tw7YXaG
	ah7j04zci5nlTVhWI5pkGaK0E77poYQq9k7jHNygVzkoEDkUoneT1jXXg6b4GlZTmsGm2uCHzx19E
	jobYhwqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xas4f-00000008iTf-0Do6;
	Tue, 08 Dec 2026 10:05:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xas4d-00000008iTR-313c
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:05:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4BAEC418F0;
	Tue,  8 Dec 2026 10:05:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFDE51F0092B;
	Tue,  8 Dec 2026 10:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724327;
	bh=JzSjFw0/E3rljhu37+HtKOBtcGlPJ8DlSzOE0DReWws=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gbvaI32JDg8j+LeQP2IUYozBwMMuWz141ntnMtGWSKKset1P10jtzsLr83QqjpT9F
	 QJIo9BRlG9SagzSIioRFdj7peFb/YSYq69+i5Arc+bF5YwOWSthwcAeFeZayYVoOE6
	 8ns6YY4FzFlXP257HMT2r0n4XRy8euOZFTpDJe/TNqzDrtVwJdMjkuNb3Xa9TbyztF
	 OweWxwqdKGQwPM00X1d7QnAM9+1gEpsdgZdXQ/IC7LAXie/HNyc/3sgka9prIKyYTU
	 vY3+gRwdo9lIv4L9h2CjEY9ZKM2S9tixFX4gSmNoCwNsy83UsJmrm4Ar1wHhfXlHyp
	 hTEBxrUhig2yg==
Date: Tue, 8 Dec 2026 10:05:23 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: Marc Zyngier <maz@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/5] firmware/irqchip: Add FF-A DT interrupt support for
 donated NS SGIs
Message-ID: <20261208-tested-amorphous-lemur-bbef60@sudeepholla>
References: <20260412-b4-ffa_ns_sgi_gicv3-v1-0-af61243eb405@kernel.org>
 <86cxzr1coz.wl-maz@kernel.org>
 <fee6a6d9-1d28-4531-ab1a-94a95ac8b065@oss.qualcomm.com>
 <20261208-premium-faithful-dog-13ecbb@sudeepholla>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261208-premium-faithful-dog-13ecbb@sudeepholla>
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 09:53:38AM +0000, Sudeep Holla wrote:
> On Tue, Dec 08, 2026 at 02:02:19AM +0530, Kuldeep Singh wrote:
> > On 22-04-2026 16:31, Marc Zyngier wrote:
> > > On Sun, 12 Apr 2026 18:04:36 +0100,
> > > Sudeep Holla <sudeep.holla@kernel.org> wrote:
> > >>
> > >> Hi all,
> > >>
> > >> This series wires FF-A notification interrupts up through DT using the
> > >> standard interrupts property on the arm,ffa node and adds the
> > >> required GICv3 and binding support for secure-donated non-secure SGIs.
> > >>
> > >> This has been long pending after the discussions here[1][2]. I have been
> > >> waiting for some ACPI story to shape up for almost an year now, but no
> > >> progress there. So posting this for now to start discussion on the approach
> > >> taken here instead of waiting for another year to sort out ACPI 😉.
> > >>
> > >> It:
> > >>
> > >> - documents secure-donated NS SGIs in the GIC DT binding
> > >> - teaches the GICv3 driver to accept and map those SGIs
> > >> - adds a DT binding for the arm,ffa firmware node
> > >> - updates the FF-A driver to use the arm,ffa node interrupt instead of
> > >>   synthesizing its own GIC mapping
> > >> - adds an FVP DT node using SGI 8 as the FF-A notification interrupt
> > >>
> > >> The FF-A DT lookup expects a single interrupt entry, verifies that it is
> > >> a per-CPU interrupt via the reported affinity mask, and cross-checks the
> > >> resolved Linux IRQ hwirq against the interrupt ID returned by
> > >> FFA_FEATURES.
> > 
> > I would like to reinitiate this discussion on supporting FFA
> > notification atleast on the Qualcomm platforms where this feature is
> > prerequisite for multiple upcoming features like qcomtee doorbell etc.
> > 
> > > 
> > > I haven't looked at this in any detail, but these are the additional
> > > issues someone needs to address:
> > > 
> > > - The GIC(v3) is dead, long live the GIC(v5)! SGIs don't exist in the
> > >   brave new world, so FFA needs to find new ways to signal interrupts.
> > 
> > There are atleast few Qualcomm platforms which are implementing GIC v3.
> > 
> > > 
> > > - FFA doesn't necessarily live in secure world, and could be
> > >   implemented by a hypervisor. In the context of a single security
> > >   domain machine (that's what a VM is), the guest *owns* all SGIs. So
> > >   there is absolutely nothing to donate, and this doesn't work. FFA
> > >   also needs fixing here.
> > > 
> > > - All of the above should work with the other firmware description
> > >   (Avoid Critical Periodic Interrupts). But maybe FFA is not a thing
> > >   on these machines? If not, it should be made explicit.
> > > 
> > > Overall, it only indicates that FFA should behave as a device, and
> > > use interrupts that are valid for a device.
> > Any recommendation to proceed?
> > I am willing to pursue this effort further.
> > 
> 
> I did post GICv3 DT part[1] and ACPI needs to be addressed as well which is
> in progress.
> 

Sorry, my bad I pointed back to the same thread, I assumed it was much older
thread.

-- 
Regards,
Sudeep

