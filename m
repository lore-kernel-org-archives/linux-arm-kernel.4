Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3169C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J+wUK3eT;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=K+XXmsAI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XT/Su7PVIRp2MNclAynypho73a4stluDO3FaEJMUko4=; b=J+wUK3eTDUGt79
	aTtzN6w2ZiC3esK6eiSLCrg2go1HKZv+D+LJ6eXel6sEMvkWEe0+ar8ln4dgVx7MoAQ7PlYSaNLWe
	78nf54Xy5gA/QDERqkphKtZlBIbLg9cw78X6yDhVhbJpRScBcgoD0+AyMdOtDTOwLeLbJHIE5cke9
	pS2czuDTffJyZgPC2VxNVl2Zc4pAtQbbdiufJ3ZwDKCfV+izu/miTIuwS0XFlCu5PDFq9vcwywrkg
	0tRQz7rSwOLns9ogAF7Wn73XZ/CquJyBN+yEooshF7w6v6O4Zk0fyk9pDmdoTaTjaa0cBFfP+hvsW
	q9wG5t8C5hUW5pHRlSNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawlT-00000009LIg-0tgO;
	Tue, 08 Dec 2026 15:05:59 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawlQ-00000009LHc-2HXr
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:05:58 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7587044c88.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:05:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796742356; cv=none;
        d=google.com; s=arc-20260327;
        b=LrLO790ByOMfmkhYqLAfzKg+EGxA63NZSTcfLcbOXldW9Spyrdtzmh9ONFMt5rzPAu
         0je5O2wGBp4GHCdtgfaeNKtXv3pAdpk+cnUKVyooV6SFcuFv4Pu8xwJJjBxphKLTJcIv
         4zgSOTpeAFc2wfRW+pGYjLtEYgkkRGaiDJL7IanTfifhwgZm/IxJhL8IQvdLVfUluvjW
         1pkOhoWS9EMggZqXKAToQCTG74Xt5yV0458B/5/0Dz0bzPeDF5hNyto3MnE0q54fXjgJ
         ed1qTerkVhl7Kywt0oI1loe49lscM9UrjPgsgopPclKcPCIn0TWylPqidPaSNEZzl6cZ
         Buhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XT/Su7PVIRp2MNclAynypho73a4stluDO3FaEJMUko4=;
        fh=mz0j0ZglFq0VTask8UoZkMAjOPc+Vm8wyl4ujJKuk68=;
        b=mZpPoVx6V1S8UEcc/f98uJmQT4CklvzpvH6q3GVuibJ3Dl2nFk1kOZwaSfwinku7o4
         SJWmHBaI9ptMEUMUV4/8CS0jgmz026nas2k4QC/fPXo7J6lkmc3SC+/tREgY15FHt7EO
         4aYVrrGeh/hJg30eqzxT6B4zcEpsT6N+BAokjNmseoOcLVi1rUhtESZJkFXMAS8Jga23
         jMaEMGVhVE2tPfGh95dA7ZSKa7c2DH/buzxguhIFM3FFvzU/k2k1D1dTfcA5gP5zIzdB
         UMO5PqI16AzR/SjJvIC/j+S4IN9zfuun01eZGrgB1N4saql/EIZ6Lhlv1lPgTUOc2w7j
         M+TA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796742356; x=1797347156; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XT/Su7PVIRp2MNclAynypho73a4stluDO3FaEJMUko4=;
        b=K+XXmsAIjt1yGVdJ36CZWUhyLuuseXoIRNaLw2tm7TzETjVkHAZqF3VYu3XoE4f57Z
         bB2XRYUdYZKjWEYIoYOk9zHkX0Xmoyl8Q0dssYNrgJAKcgLJvHwyRL4MIVfRBFShlf81
         7p7JQrSzrbtDbgGG3gs3DoJTt7acnJRf6QdtDyNks61QuhsDOuPHrub+7Lk//aD1tOVo
         0kI8SehJGA8PTIADcpiG8q8h+rJXSidOE7ZNQkN/i0VpV50bJLMepf0l6OqXew6p3O2E
         w34xZvf3AdNuigng3TQXcHhvQBC1//OZt42rcgkeE4lsNmF7YWpE9L8CLLv5GqWnNdpB
         JULA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742356; x=1797347156;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XT/Su7PVIRp2MNclAynypho73a4stluDO3FaEJMUko4=;
        b=QuIOdauOqJSCDZmFDQd6yJD+C8Jy6i+8jzrSZ4FGdIsZkz2W0FYCCP8tEcttyDG0fX
         0+Sd0PHPPHCZP+RuSZWSpNhsTFdM/ueIqd793DksdkH47qPOIorJPZYhpmtb0PTUEWwn
         Db4IzpP26a4vVDcHDtdvasseYXwlPfA2NpyYf8AynugPx0pRsIRVIhqjY9+Gk1bJlzpG
         6xnPURxJHYuOVzWpGEC7H7ASeRFpYxdeopTtEXR3NwI6e+AroIf70lxRRw+1+jS9FqUL
         H/k6Zr90RrTa+zszgyFSw7/H6G7lDOLWzCQCdxgOrztAhSj9vIv+3n6JZwgK8cj3BmlX
         Vr4Q==
X-Forwarded-Encrypted: i=1; AL+hErEtF34Ins4Nf8plMxbuex2rOZw4m/cfY97h0sYjsTxw26rx3VK3NreSjlgfOYfgFP5NZ/Ic73QZAs06eqz7mrFl@lists.infradead.org
X-Gm-Message-State: APuU4Z93mceu9NrYs4AiPEkDJzyhiayHnKGw3dcDDbjoexrRTnzDTU8e
	DDMNzS1MgSM/C90a/2JZEKmPPlnuO0OdMvxRhhBPAqrm9wtV5B+DjazYkjsoKUsJsLmZ8RvhQ7q
	JQX3Tlun5xVpC3mp/d99VbxAXZOdOqTuSGRv5zz00Jw==
X-Gm-Gg: AZFdTZdE4Hh/EE/dbB5mNghCLmmo7MWYBKYu20eq3mSKBXsz5xYI9kTvRgbJxYkVgGk
	H37vxyQ4LCe6T5VDSQdLV/QTd4n4dbLJgJECuRgcAnetRmaBGbPMLOeb5Fo1Qz38Z93tl7g4LwD
	fa2s4LXp0hGFCaHHoxSrXIdmKG2V7ulsC1i5cnBjsRvvMhUkIeSuGo7lSYx6XkIEDOmWQxgTf4Z
	mahU+JEiNh/miwx+LWkYmouJgx30EKeT/9LZbW8yDDfvbDPrxgj7CPjusOwUyx4s2UfMrVsZtpp
	uCutWiGb7Bs/Ywi4J3UXCsiE0WcHe9yD1UWg+EoscmukjGHtIdxfsWMvptCM9QREt21VhuhW118
	SpporGbSWCRXBXUn4nstrvfrSZrTGCXxZcoXwEDZIFRLxsOfPABXV8ieQH9okaHZ21CR02qLehZ
	etmGqkhwpZOZ+Mo2ZHzIL91sTz
X-Received: by 2002:a05:701a:845d:10b0:15e:6541:3099 with SMTP id
 a92af1059eb24-1b5d70c485fmr15656500c88.7.1796742355416; Tue, 08 Dec 2026
 07:05:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-nbelin-scmi-p2a-free-v1-1-030e1cbdf4de@baylibre.com> <axfvVUdsGCdCSnA-@pluto>
In-Reply-To: <axfvVUdsGCdCSnA-@pluto>
From: Nicolas Belin <nbelin@baylibre.com>
Date: Tue, 8 Dec 2026 16:05:43 +0100
X-Gm-Features: Aa3M54rCIZj8Ter2sjKV7V5ak0wlZL8RFoxIcgb9iTjBujb-MQr4NRLzV9MenHM
Message-ID: <CAJZgTGFCHvsfWwh+_PLc3O8LX+Ay+U_FNSsc--40BNqLRycQ8A@mail.gmail.com>
Subject: Re: [PATCH] firmware: arm: scmi: Mark the mailbox P2A channel free at setup
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>, Jonathan Cameron <jic23@kernel.org>, arm-scmi@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, clegoffic@baylibre.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_070556_586735_6EB70882 
X-CRM114-Status: GOOD (  48.64  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cristian,

Thanks for the review,

Le mar. 8 d=C3=A9c. 2026 =C3=A0 12:51, Cristian Marussi
<cristian.marussi@arm.com> a =C3=A9crit :
>
> On Tue, Dec 08, 2026 at 11:42:06AM +0100, Nicolas Belin wrote:
> > The platform only writes to a free P2A (platform to agent) channel, and
> > the agent frees it after reading each message. Nothing sets a channel's
> > initial state, so it can start busy, for instance when its memory is
> > left uninitialised. Such a channel is never freed, so every message
> > sent on it is dropped.
>
> Hi Nicolas,
>
> Correct, but the SCMI Platform server, which would have been up an runnin=
g
> before the Linux Agent, and which DOES own the P2A channel initially, sho=
uld
> have initialized that bits to zero right ? since the platform is definite=
ly
> the initial P2A owner at the end of boot.

Zero is actually the problem: bit 0 of the channel status is "Channel
free" (4.1.2), so 0 means busy. On our platform the boot loader zeroes
the SCP memory before starting it, and SCP-firmware only initialises the
channels it completes, so the agent finds its P2A channel at 0, busy. To
leave it free, the platform would have to write 1.

The spec does not say who initialises the channel status, only that a
busy channel is owned by the callee and that the callee marks it free
(4.1). Could this be settled in the spec, with the role of the platform
and of the agent before the first message?

>
> Moreover the P2A channel is unidirectional so the channel busy bit could
> only have been set previously by the platform, thing that is not possible
> if the platform has just boooted, so it SHOULD be safe for the platform t=
o
> just zero initialize that bit on start...
>
> Having said that, this is clearly the best way for the Agent to setup
> things properly workarounding FW BUGS...
>
> BUT...
>
> ... what if there was really an initial Notification sent by the
> platform BEFORE the Linux Agent booted and that notification is now
> pending in the P2A buffers ?
>
> This patch solves the issue on a non-INITIALIZED channel with spurious
> bits BUT kills any early pending notification delivery, or am I missing
> something ?

Notifications are disabled by default on initial boot of an agent (e.g.
3.4.2.7, "On initial boot of an agent, these notifications must be
disabled by default to that agent"), so the platform has nothing to send
to a starting agent.

>
> > The agent owns the P2A channel while it is busy, so free it at setup,
> > before its mailbox is requested.
> >
> > Fixes: 4d09852b6f01 ("firmware: arm_scmi: Add support for notifications=
 message processing")
> > Signed-off-by: Nicolas Belin <nbelin@baylibre.com>
> > ---
> >  drivers/firmware/arm/scmi/transports/mailbox.c | 3 +++
> >  1 file changed, 3 insertions(+)
> >
> > diff --git a/drivers/firmware/arm/scmi/transports/mailbox.c b/drivers/f=
irmware/arm/scmi/transports/mailbox.c
> > index b12bd07c2867..2c2c904236e0 100644
> > --- a/drivers/firmware/arm/scmi/transports/mailbox.c
> > +++ b/drivers/firmware/arm/scmi/transports/mailbox.c
> > @@ -212,6 +212,9 @@ static int mailbox_chan_setup(struct scmi_chan_info=
 *cinfo, struct device *dev,
> >               return ret;
> >       }
> >
> > +     if (!tx)
> > +             core->shmem->clear_channel(smbox->shmem);
> > +
>
> Indeed, here you are clearing that bit even BEFORE requesting the channel
> so before any possible P2A Notification related IRQ is served (in the hyp=
 it
> was a real pending Notification)...
>
> ...but in turn this opens a can of worms I think because the SCMI core
> initializes all the available channels BEFORE allocating the pool of free
> xfers...so any such early pending notification would be lost anyway O_o
> (in that case a clear channel is issued from the core before bailing out)
>
> And having a look at that logic, it seems apparrent that indeed the
> channels needs to be created BEFORE scmi_xfer_info_init() is called to
> allocate xfers (like it is now) BUT at the same time those channels
> should NOT be activated until after xfers are allocated...logic that is
> currently not existent...
>
> So, on one side your patch kills a possible early pending notification
> while trying to fix a FW BUG where the platform did not properly clear
> those bits, while on the other side we would fail to process such first
> early initialization anyway. (but clearing the channel)
>
> Am I overthinking ? :P
>
> Last but not least, this patch workarounds the problem at the transport
> layer in the mailbox transport driver, while this bug would affect any
> SHMEM based transport, so if we decide to proceed on this path and have
> the agent clearing those bits at channel setup time while ignoring any
> possible killing of real early notifs, I'd say that would be better to
> for this clear-ops to be done at least somewhere in the core, after
> channels_setup is performed for all transport, by using scmi_clear_channe=
l()
>
> ...and I would also throw a nice FW_BUG printout whenever that bit is
> found set on agent initialization before clearing it...
>
> Thanks,
> Cristian

Agreed, I will move it to the core in v2.

I would rather not print a FW_BUG, as the channel is busy at every boot
on our platform. What do you think about that?

The channels being active before the xfers are allocated looks like a
separate issue to me, so I would leave it out of this patch.

Would that be fine with you?

Thanks,
Nicolas

