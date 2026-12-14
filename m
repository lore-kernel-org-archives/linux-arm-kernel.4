Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EB0606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5ACAGaiF;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MwqU74pT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x+uCB36VQfZkAN4k9139NgKeRivFqr+77+M/1XQRFjY=; b=5ACAGaiFFXW5P7iRdLH8sacB9s
	9Prrzxt8PnBVKXzl5ouk1LGI/x2Qq6obXXEh+XRC2A/tezhHSMUIPzBjJvegKC6YV3Fs5D7a70Hxb
	HRnb9F7L2Eyh+LgeYiIUUTqaJ2SR19KEs57PmhDv4JOLeD6H3k3OF9bJkC0+qWzYaXo8+jx0egsaM
	Zf/0CjILyIktSHF1CEjJKYgyd6FC5gDxN6tDpU73dIAmjmAqWGw4TlEuMOPYnfp0VTIgsqXNIYu+T
	mOZ1vuT5UwFzJqAfIZwCf+bzkVPIHFWfUPSSyf7fupohFmbD1381+w8x67kD/ixs44bA39Pdeja/M
	1tcClV2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8Yy-000000088Mn-2HUR;
	Mon, 14 Dec 2026 16:06:08 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8Yv-000000088MH-2lvd
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:06:07 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-ce1b586179dso129207a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797264364; x=1797869164; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x+uCB36VQfZkAN4k9139NgKeRivFqr+77+M/1XQRFjY=;
        b=MwqU74pTCHRsQhaxPfumkZ2qFQPYjZeLUlH1EuLcybrmAH4J6PlOwIpm4rBRyhSvYI
         rJxKg/6+BWtXmccmk/CH8KsuR1OG/nItxB65tXC+bHPUceKVsDTbwLhR5D9f/X3MkO+9
         +V78LslubshUgvJ1xh/X2a6P3xIc+S8yClrLFRosRSz1P4Yx+7vxgIOojGFw4kvD6qZ8
         Oi/nrtsgFI0FyZeAIyngOQq8GRBilFWsSjEJUU6uuh5/0hCaPz5uXfjZ+OOxrU6xs/Q2
         MYw3W3dy7sUAzvKQQ2ogGUI5TRUq0naHiC50XCKpCouABBOIOMq1HA2o2by3g6Pyt4Av
         Dvyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264364; x=1797869164;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+uCB36VQfZkAN4k9139NgKeRivFqr+77+M/1XQRFjY=;
        b=J6eBi6qpZdyT4GeI85tnGPp8bIrJEU9GwdCNIMwfnsxCW0kU+iUDouODu9FBBYpe3w
         WmmTsOtKO7guciwcEKi0tqk/aIXBg3QXdZn5JiUPTjc2catv1BoqN99jAih5i4GepoQg
         6Q0/BHASzwJ6Zy0AbsTv1qekTwvN3nntJeTpuUo6Rjr4NG2EkWJJGPh4gHmqftrEXYyC
         KwBLFmLCdhsPhDEoYWm8Q1O+HsvfY/lphf1ty+Vls4yvWfMQXDVWzr5lRVb/fzNZbFnm
         0SKGJFbm+LY0WDD3sqQis1A4EyPIOhp57Tdc+JmE5cafzP36fSNIWvurW/DUF7ZAbWpX
         yfgw==
X-Forwarded-Encrypted: i=1; AL+hErGLEe7wjdS0Oai6YNPGLhZFtkx2jN3FMGSwcXcC9QEbIMd3jW7R9eKWH5Pe8GQxWWTkGYgaUCY/NkHt5Dqvp3qk@lists.infradead.org
X-Gm-Message-State: AB4q+uEP1mUQMlwYwjmNFaAiM5eYOuwG2T0Gypr2IR+9cyIc4PMtM06C
	uGSUrIToSvYq7uypPxYrLpMiQmt/Lx9KXv6uXSOBLs0XFyqzYapwWVZuvblWS9C3xOc=
X-Gm-Gg: AZFdTZcEkCHOxGt1TUS2QqRw2Ep2bbWmSl/u07Ktfn6j6jJLE8zg0S1lzAPP4b8ssHN
	xCrJlrqgLR6rFvQgbHwiCxrFaGt7WcIRjwSd+fdY+YvAIhHbHFQbjYDyS4ozzJ1BRNK1Kyj3Mz2
	gzXTnJP2wilFXhtw6qNwp3soQPYUuwhuFtfKOJ2T7WjXrLSIW8bTQMG4PXWCE5g0wfG7O1tNhzN
	34Kb35lE4mKW5GHsw/TkCq+v/oMMCvey1uus6eyoUCjJlROK9SvV0aGjEj1Lef6SjI9uw0oTE+K
	TmLmuP6UnJCrKkHFQBx8pB/o2EPOFRdgQFUhtk8PvsG1oESDXDXwKw34wtZOs0NHiK4BZDZr23K
	Ig3afcJ+A1BtF3dw5AKavXta4sH8Xc+XCIp/DCjcLeLLU9qECVlmlArLM8SMz1jpjmTSODMPItM
	yY0uE7qCnTH1/Z5m/5JWs3aAtPnIk+/ejoiL3xU9ve/2QBG2unkf19SeiXL6QAV++o3nXIV2dSF
	CFG3T77nH+i0DvUXpspKXy4fh6WYqy3JhSmvv2qLrGETuCW1g7UhJ872yYmRTpo1UWtsTQMARUv
	8GZDZp0EdgXXOqo4VkYmfE1oyKTvz32m
X-Received: by 2002:a17:903:3b8b:b0:2f3:fcc0:24e2 with SMTP id d9443c01a7336-2f4faf02ae7mr4433725ad.9.1797264364062;
        Mon, 14 Dec 2026 08:06:04 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:6523:4b9e:279c:9993])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b2e7asm49295575ad.28.2026.12.14.08.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:06:03 -0800 (PST)
Date: Mon, 14 Dec 2026 10:06:01 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Richard Leitner <richard.leitner@linux.dev>
Cc: Peng Fan <peng.fan@oss.nxp.com>, Bjorn Andersson <andersson@kernel.org>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Peng Fan <peng.fan@nxp.com>,
	linux-remoteproc@vger.kernel.org, Lee Jones <lee@kernel.org>,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, weinshec@holodeck2.de,
	stable@vger.kernel.org
Subject: Re: [PATCH] remoteproc: imx_rproc: revert channel freeing order in
 imx_rproc_free_mbox
Message-ID: <ayAT6R38EzWzJ0kk@p14s>
References: <20261110-imx-rproc-free-mbox-v1-1-3e33ff98570d@linux.dev>
 <avMgJNyGez2Eyr3a@nxa18884-linux-1.ap.freescale.net>
 <awPmc_4VFkcpW0C_@bombadil>
 <CANLsYkx=M_TXN10qAcQC0be065TYnzfOae6E8ss-9DTj9MzogA@mail.gmail.com>
 <awaAMLAk8HJz9T7W@bombadil>
 <ax-xZk8uih_LITbm@bombadil>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax-xZk8uih_LITbm@bombadil>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_080605_737935_8A2C23D6 
X-CRM114-Status: GOOD (  30.80  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:07:56AM +0100, Richard Leitner wrote:
> Hi
> 
> Just a friendly reminder for this fix. Maybe we could still fit it in the 7.4
> release?
> 
> Or is there something still blocking this to get merged?

I missed your reply from November 25th and was still waiting on a V2.

I have applied your patch.

Thanks,
Mathieu

> 
> Thanks & regards;rl
> 
> On Wed, Nov 25, 2026 at 07:32:58AM +0100, Richard Leitner wrote:
> > On Mon, Nov 23, 2026 at 08:11:04AM -0600, Mathieu Poirier wrote:
> > > On Mon, 23 Nov 2026 at 01:09, Richard Leitner <richard.leitner@linux.dev> wrote:
> > > >
> > > > On Tue, Nov 10, 2026 at 09:46:12PM +0800, Peng Fan wrote:
> > > > > On Tue, Nov 10, 2026 at 01:29:08PM +0100, Richard Leitner wrote:
> > > > > >The imx_rproc driver is affected by a race condition in the shutdown
> > > > > >ordering in imx_rproc_free_mbox(). A received message might cause a
> > > > > >virtqueue_kick resulting in tx_ch access. When imx_rproc_free_mbox() is
> > > > > >triggered between the if (!priv->tx_ch) check and the mbox_send_message()
> > > > > >call in the imx_rproc_kick() function the mbox_send_message() then tries
> > > > > >to dereference a NULL pointer on the tx_ch (as seen in the call trace
> > > > > >below).
> > > > > >
> > > > > >Therefore fix this behaviour by first freeing the rx channel, so no new
> > > > > >messages are received and therefore no kicking on tx_ch can happen.
> > > > > >Afterwards release the tx channel.
> > > > > >
> > > > > >This problem was encountered on a fleet of i.MX8MP devices on about 1 in
> > > > > >500 system shutdowns, resulting in Oops below. This Oops was recorded
> > > > > >from a v7.3.0 kernel before the work-queue removal.
> > > > > >
> > > > > >    remoteproc remoteproc0: stopped remote processor imx8mp-cm7
> > > > > >    Unable to handle kernel NULL pointer dereference at virtual address 0000000000000008
> > > > > >    Internal error: Oops: 0000000096000004 [#1]  SMP
> > > > > >    CPU: 0 UID: 0 PID: 32710 Comm: kworker/0:1 Not tainted 7.3.0-XXX #1 PREEMPT
> > > > > >    Hardware name: XXX (DT)
> > > > > >    Workqueue: imx8mp-cm7 imx_rproc_vq_work [imx_rproc]
> > > > > >    pstate: 40000005 (nZcv daif -PAN -UAO -TCO -DIT -SSBS BTYPE=--)
> > > > > >    pc : mbox_send_message+0x8c/0x178
> > > > > >    lr : mbox_send_message+0x88/0x178
> > > > > >    sp : ffff8000897f3b70
> > > > > >    x29: ffff8000897f3b70 x28: ffff80007a07b248 x27: ffff0000d90e1a20
> > > > > >    x26: ffff80007a07b328 x25: ffff0000c1d31300 x24: ffff0000d90e1a40
> > > > > >    x23: 0000000000000001 x22: 0000000000000005 x21: ffff8000897f3ba4
> > > > > >    x20: 000000000000000b x19: ffff0000c1b24240 x18: 0000000000000000
> > > > > >    x17: ffff80006a453000 x16: ffff800081ac8000 x15: 0000000000000000
> > > > > >    x14: 0000000000000040 x13: 0000000000000228 x12: ffff0000c115a3e8
> > > > > >    x11: 0000000000000000 x10: 0000000000000001 x9 : ffff800080cd6570
> > > > > >    x8 : ffff8000897f3ba0 x7 : 0000000000000002 x6 : 0000000000000000
> > > > > >    x5 : 000000000000000c x4 : 0000000004400000 x3 : 0000000000000000
> > > > > >    x2 : 0000000000000000 x1 : ffff0000cb268000 x0 : 0000000000000000
> > > > > >    Call trace:
> > > > > >     mbox_send_message+0x8c/0x178 (P)
> > > > > >     imx_rproc_kick+0x50/0xc0 [imx_rproc]
> > > > > >     rproc_virtio_notify+0x3c/0xa0
> > > > > >     virtqueue_kick+0x4c/0x68
> > > > > >     rpmsg_recv_done+0x224/0x658 [virtio_rpmsg_bus]
> > > > > >     vring_interrupt+0xbc/0x158
> > > > > >     rproc_vq_interrupt+0x40/0xb0
> > > > > >     imx_rproc_notified_idr_cb+0x20/0x40 [imx_rproc]
> > > > > >     idr_for_each+0x74/0x100
> > > > > >     imx_rproc_vq_work+0x2c/0x40 [imx_rproc]
> > > > > >     process_one_work+0x194/0x520
> > > > > >     worker_thread+0x19c/0x320
> > > > > >     kthread+0x134/0x148
> > > > > >     ret_from_fork+0x10/0x20
> > > > > >    Code: 37f80574 aa1303e0 97ffff39 f9400a60 (39402001)
> > > > > >
> > > > > >Fixes: 99b142cf7191 ("remoteproc: imx_rproc: Request mbox channel later")
> > > > > >Cc: stable@vger.kernel.org
> > > > > >Signed-off-by: Richard Leitner <richard.leitner@linux.dev>
> > > > >
> > > > > LGTM:
> > > > >
> > > > > Reviewed-by: Peng Fan <peng.fan@nxp.com>
> > > > >
> > > > > BTW: would you plan to fix the other issue that sashiko reported
> > > > > regarding imx_rproc_xtr_mbox_init()?
> > > >
> > > > Thanks for the review and sorry for the late reply.
> > > >
> > > > Sure. Should this be a separate patch or added to a v2 of this series?
> > > >
> > > 
> > > Please send another revision with the fix.
> > 
> > As Peng pointed out, the sashiko finding is handled by a series from Lee.
> > 
> > See: https://lore.kernel.org/lkml/20261123172140.3547896-6-lee@kernel.org/
> > 
> > Therefore I will not send a v2 of this one. Please pick this patch (v1),
> > ideally as a fix for the next 7.4-rc. Thanks! :-)
> > 
> > regards;rl
> > 
> > > 
> > > > regards;rl
> > > >
> > > > >
> > > > > Regards
> > > > > Peng

