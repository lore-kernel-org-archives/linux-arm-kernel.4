Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97BE606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 11:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=40A1131P;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NfBzsfPt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tS1CFGaq7SakJFqF5Qy+ul1IREmKCuSz0M8ImuuAuR8=; b=40A1131PUq9L8Glh5e52pZmk9E
	h5NBanf6Fp8stQjbOdtPEjFVUF8jQdv5EXpxTKbcuAqvR5LXnkXueYxY5V6OyBo8Cs5f+DbaYsBuw
	CgNCdOVR/QRQgvLq7mZqbjkk2XcgbMQG5UzsTCpz02wBYr+B0OwKv1pJ3eWLXy1taj5c8X7a3zXdh
	badqLsQUJ1/SqfV+YiVxB2N5XxGO7IFtbdVPj4eHeegq983XDlZSKTYiH5yRwgWezYFn0MGQ+sRWU
	FtMnXKk6vpoQiZN+yFGxksAOjhHuYsULc0hGt/Lbo9trE5k8Vn4FRoMyhjNs2kqrKvwQtIqHbtvvQ
	nVOQ5D7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatjn-00000008tfR-2kVF;
	Tue, 08 Dec 2026 11:52:03 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatjl-00000008teb-2BD9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 11:52:03 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 84CFD1476;
	Tue,  8 Dec 2026 03:51:55 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CA54E3F86F;
	Tue,  8 Dec 2026 03:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796730718; bh=+fXIjYEwz+wTpxfCfJjZ53kIMgkd4YoiMuQ7SM1FzVk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NfBzsfPtRpJF+M+ye9ZkWb9dG9Kxf7XoYCPYwqf1+HVoc7nSySH0fR2TiMKRXnQt6
	 +L3R5P57ljstmTJitAGNNqpeBabrnJa1UZ2gLzcvsyPjOCSoQH1HU2rZg6iK4VxHUc
	 oiduF03SOe2V3Y4wCnUpu3WjU6WdBZuP22Ej45vc=
Date: Tue, 8 Dec 2026 11:51:49 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Nicolas Belin <nbelin@baylibre.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Jonathan Cameron <jic23@kernel.org>, arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, clegoffic@baylibre.com
Subject: Re: [PATCH] firmware: arm: scmi: Mark the mailbox P2A channel free
 at setup
Message-ID: <axfvVUdsGCdCSnA-@pluto>
References: <20261208-nbelin-scmi-p2a-free-v1-1-030e1cbdf4de@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-nbelin-scmi-p2a-free-v1-1-030e1cbdf4de@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_035201_635463_AAA734CC 
X-CRM114-Status: GOOD (  31.28  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 11:42:06AM +0100, Nicolas Belin wrote:
> The platform only writes to a free P2A (platform to agent) channel, and
> the agent frees it after reading each message. Nothing sets a channel's
> initial state, so it can start busy, for instance when its memory is
> left uninitialised. Such a channel is never freed, so every message
> sent on it is dropped.

Hi Nicolas,

Correct, but the SCMI Platform server, which would have been up an running
before the Linux Agent, and which DOES own the P2A channel initially, should
have initialized that bits to zero right ? since the platform is definitely
the initial P2A owner at the end of boot.

Moreover the P2A channel is unidirectional so the channel busy bit could
only have been set previously by the platform, thing that is not possible
if the platform has just boooted, so it SHOULD be safe for the platform to
just zero initialize that bit on start...

Having said that, this is clearly the best way for the Agent to setup
things properly workarounding FW BUGS...

BUT...

... what if there was really an initial Notification sent by the
platform BEFORE the Linux Agent booted and that notification is now
pending in the P2A buffers ?

This patch solves the issue on a non-INITIALIZED channel with spurious
bits BUT kills any early pending notification delivery, or am I missing
something ?

> The agent owns the P2A channel while it is busy, so free it at setup,
> before its mailbox is requested.
> 
> Fixes: 4d09852b6f01 ("firmware: arm_scmi: Add support for notifications message processing")
> Signed-off-by: Nicolas Belin <nbelin@baylibre.com>
> ---
>  drivers/firmware/arm/scmi/transports/mailbox.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/firmware/arm/scmi/transports/mailbox.c b/drivers/firmware/arm/scmi/transports/mailbox.c
> index b12bd07c2867..2c2c904236e0 100644
> --- a/drivers/firmware/arm/scmi/transports/mailbox.c
> +++ b/drivers/firmware/arm/scmi/transports/mailbox.c
> @@ -212,6 +212,9 @@ static int mailbox_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
>  		return ret;
>  	}
>  
> +	if (!tx)
> +		core->shmem->clear_channel(smbox->shmem);
> +

Indeed, here you are clearing that bit even BEFORE requesting the channel
so before any possible P2A Notification related IRQ is served (in the hyp it
was a real pending Notification)...

...but in turn this opens a can of worms I think because the SCMI core
initializes all the available channels BEFORE allocating the pool of free
xfers...so any such early pending notification would be lost anyway O_o
(in that case a clear channel is issued from the core before bailing out)

And having a look at that logic, it seems apparrent that indeed the
channels needs to be created BEFORE scmi_xfer_info_init() is called to
allocate xfers (like it is now) BUT at the same time those channels
should NOT be activated until after xfers are allocated...logic that is
currently not existent...

So, on one side your patch kills a possible early pending notification
while trying to fix a FW BUG where the platform did not properly clear
those bits, while on the other side we would fail to process such first
early initialization anyway. (but clearing the channel)

Am I overthinking ? :P

Last but not least, this patch workarounds the problem at the transport
layer in the mailbox transport driver, while this bug would affect any
SHMEM based transport, so if we decide to proceed on this path and have
the agent clearing those bits at channel setup time while ignoring any
possible killing of real early notifs, I'd say that would be better to
for this clear-ops to be done at least somewhere in the core, after
channels_setup is performed for all transport, by using scmi_clear_channel()

...and I would also throw a nice FW_BUG printout whenever that bit is
found set on agent initialization before clearing it...

Thanks,
Cristian

