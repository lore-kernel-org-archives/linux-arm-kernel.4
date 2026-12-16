Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5E1606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GEO3012C;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sgnAbUco
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L3qkJllZdVOGQrJIbH5aP3xl8XvJtCmzCOkdSAdBp6w=; b=GEO3012CNzoHN6I5dCrkX9OUhz
	stMkntmBvY4Yz2i9DSF2UOKnY3iPKejthxPTQaQTzvAimh2EIquFb4SKaq4QC2IeiH5jd46cz8gWM
	qVPf0G3Sn3l7XfpAy0PvycwDTJMJ5y1/SOO3qb75WTj+yxtNoN5VlXmfLDEoZs6Bz89/69v5b5AiO
	/MX42wafDKpqRtKo50NdCEPiPYqcKmdgIIzmCxcQaNTqwh+4/kb0Nh6Jf9f/k8gG2OnMmoBwPldpU
	K4dic2VrNqQMIdXP1uroDUM70YINjUyGMpxGeYVMUnPCrG1eupj1AIudGNWlXeSWUuo1XPvmgrQpE
	/v1sCV1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmNj-0000000DPoa-2ruX;
	Wed, 16 Dec 2026 10:37:11 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmNh-0000000DPnp-2DfO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:37:10 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B4ED5143D;
	Wed, 16 Dec 2026 02:37:03 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 241BB3F628;
	Wed, 16 Dec 2026 02:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797417426; bh=yijBdOW57MToOdLghjNpHq+4NLoFo8FCT0quNhbi03U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=sgnAbUcoGJDqCeGb9/xg36yksT29KUuhXS2TO0sNmpexcUOEdaj/sNdOiSZ8OYEFa
	 FeU78+IUnYITyptZiXSb3E1658eDcDWtFIL+7aZiSAUbWBknIju1uTvAgjmSWMECnG
	 cZibXpx7wPFzQYhOGFF2lJKMoE/TZHw2k/dV/sdY=
Date: Wed, 16 Dec 2026 10:36:54 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Cristian Marussi <cristian.marussi@arm.com>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org, sudeep.holla@kernel.org,
	philip.radford@arm.com, tanure@linux.com
Subject: Re: [RFC PATCH v2] firmware: arm_scmi: quirk: Allow CLOCK_ATTRIBUTES
 with missing latency
Message-ID: <ayJpubixCgRua4qx@pluto>
References: <20261129193702.3730319-1-cristian.marussi@arm.com>
 <CAMuHMdXhDwE+SA6g5PLpb_CJT=g_0vLPiYGES0TZcMGTqnCkeQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMuHMdXhDwE+SA6g5PLpb_CJT=g_0vLPiYGES0TZcMGTqnCkeQ@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_023709_611335_59209AAE 
X-CRM114-Status: GOOD (  18.28  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 02:32:59PM +0100, Geert Uytterhoeven wrote:
> Hi Cristian,
> 
> On Sun, 29 Nov 2026 at 20:38, Cristian Marussi <cristian.marussi@arm.com> wrote:
> > Allow for out-of-spec CLOCK_ATTRIBUTES replies with missing latency field.
> >
> > Reported-by: Lucas Tanure <tanure@linux.com>
> > Closes: https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/
> > Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>
> 
> Thanks for your patch, which is now commit 37032253839ac81f ("firmware:
> arm: scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency")
> in scmi/for-linux-next.
> 
> > --- a/drivers/firmware/arm/scmi/quirks.c
> > +++ b/drivers/firmware/arm/scmi/quirks.c
> > @@ -172,6 +172,7 @@ struct scmi_quirk {
> >  /* Global Quirks Definitions */
> >  DEFINE_SCMI_QUIRK(clock_rates_triplet_out_of_spec, NULL, NULL, NULL);
> >  DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
> > +DEFINE_SCMI_QUIRK(clock_attributes_latency_missing, "AMLOGIC", NULL, "0x0");
> >
> >  /*
> >   * Quirks Pointers Array
> > @@ -182,6 +183,7 @@ DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
> >  static struct scmi_quirk *scmi_quirks_table[] = {
> >         __DECLARE_SCMI_QUIRK_ENTRY(clock_rates_triplet_out_of_spec),
> >         __DECLARE_SCMI_QUIRK_ENTRY(perf_level_get_fc_force),
> > +       __DECLARE_SCMI_QUIRK_ENTRY(clock_attributes_latency_missing),
> >         NULL
> >  };
> >
> > diff --git a/drivers/firmware/arm/scmi/quirks.h b/drivers/firmware/arm/scmi/quirks.h
> > index d8ba60b95652..11b57ffb2d4d 100644
> > --- a/drivers/firmware/arm/scmi/quirks.h
> > +++ b/drivers/firmware/arm/scmi/quirks.h
> > @@ -48,5 +48,6 @@ static inline void scmi_quirks_enable(struct device *dev, const char *vend,
> >  /* Quirk delarations */
> >  DECLARE_SCMI_QUIRK(clock_rates_triplet_out_of_spec);
> >  DECLARE_SCMI_QUIRK(perf_level_get_fc_force);
> > +DECLARE_SCMI_QUIRK(clock_attributes_latency_missing);
> >
> >  #endif /* _SCMI_QUIRKS_H */
> 
> Is there any sorting policy w.r.t. adding new entries?
> E.g. imposing alphabetical sort order can avoid the typical conflicts
> arising from always appending at the end.

That is a good point and would have been a nice review feedback to have :D,
but now I think we will fix this ordering style when the next quirk will come in...

Thanks,
Cristian

