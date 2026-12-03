Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4384606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FN0UxXqv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckcJgSba
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2rjFM9OF7wYPlFmxyEusUgFcfDF+gE2jIz04lLyTkhs=; b=FN0UxXqvXuO5MwZd+/MqpoZ8g5
	O0+gOa9watvroTiPcnfinfukEpnstgC2oDkSRyug5B2JjiAOAR0wZQqlXZpXPwoYjVLcDvlAub1Sj
	agZLtd31kMZo5IWX2FXD/FdRdFBvCWer4bO1RAKDtWtGZCqq/TRqYUxMPNOdatj3lfaZIXz10yvz8
	vwyOxyYb8Jnre98VZzFihBjOQErNUQJZ8LL+5GQ/5o5I190jCX8R7I2UUBF1twmpGrjHgbZ/U0tL4
	qnVWRXocy6/Izx6tubjwRIqHjtgvwxgYlmV/On+pkEpmfPKSI/VqXhbw0IVDoqzJ1U/R1ah/F1tFb
	5//uYUPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4cA-0000000ELAe-10rf;
	Thu, 03 Dec 2026 11:04:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4c8-0000000ELAO-36d7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:04:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B887D42435;
	Thu,  3 Dec 2026 11:04:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A50A1F00893;
	Thu,  3 Dec 2026 11:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295875;
	bh=2rjFM9OF7wYPlFmxyEusUgFcfDF+gE2jIz04lLyTkhs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ckcJgSbaH6Q5o8BAyXBJLGYn3L+2tCcuONuTxMQLvvOnQk8jG9NSlLy8dVwRA4ck8
	 PFo9aRaIQmk7OPPQGdDjcDWNar0hrXiFO7mg2lFExwy/qAvi/+1evBoux+w8wqNRmL
	 rSonDx3Vs7MS5grNf2oQsEKphTVCCEBMRYCCzTmn4fcIb6zgkWpMsFRvQ2K3YT9ML7
	 CqMVnBeehElJ1J69E19zvYR61TAgw7o/bUKiCiKvUETORApmNrDzRU6EDzkMVLIxQQ
	 bJX6xr37sFiuhsjuhV9wTmqArHxOeyj/1Vitj9wmAL87PKfsWyuuxzmNU0DqlI+gBC
	 NrOKD3JJUhxJg==
Date: Thu, 3 Dec 2026 11:04:32 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Kevin Hilman <khilman@baylibre.com>
Subject: Re: [PATCH RESEND 1/2] pmdomain: arm_scmi: Skip domains that fail
 initialization
Message-ID: <20261203-rare-exceptional-chipmunk-0d1f11@sudeepholla>
References: <20261109155332.1686594-1-sudeep.holla@kernel.org>
 <20261111-busy-silent-whale-950f5d@sudeepholla>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261111-busy-silent-whale-950f5d@sudeepholla>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 11, 2026 at 12:11:06PM +0000, Sudeep Holla wrote:
> On Mon, Nov 09, 2026 at 03:53:31PM +0000, Sudeep Holla wrote:
> > pm_genpd_init() can fail while allocating generic power-domain state.
> > The SCMI driver ignores that error and stores the partially initialized
> > domain in the onecell array. Provider registration then fails because that
> > domain was never added to the global genpd list.
> > 
> > Preserve support for partially available SCMI power domains. Log the
> > failure and leave the corresponding onecell entry NULL so the other
> > initialized domains remain available. Explicitly skip empty slots when
> > unwinding provider registration failures.
> > 
> > Fixes: 898216c97ed2 ("firmware: arm_scmi: add device power domain support using genpd")
> > Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
> > ---
> >  drivers/pmdomain/arm/scmi_pm_domain.c | 14 +++++++++++---
> >  1 file changed, 11 insertions(+), 3 deletions(-)
> > 
> > Resending
> > https://lore.kernel.org/all/20260923101608.4180057-1-sudeep.holla@kernel.org/
> > 
> 
> Hi Ulf,
> 
> Gentle ping, not sure if it is landing somewhere else in you mailbox,
> just putting your address in To: now and trying.
> 

Another ping!

-- 
Regards,
Sudeep

