Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9733606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mOSaEIc8;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=LhLKLHSj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gV0KDl4gfvN7umYMPJ62Ng6R6wmiFgp/EsapaGRAOTc=; b=mOSaEIc80PI57y/X3/8VNyjI+w
	b5swKlD1kqncWQpUxQyV5WQtYHrpJl5jlI763SNOhMlMBxE9fh21qzbpzgBtomDnsLNTJePK6AvfB
	pxMdfnh6yMacLQbVXIV8T7I/f9h4q1vgK+YfLDYfRv2LVH+w3Ni163AMmvPDKiGoSyizvqVTtiHJD
	fKFN1Iq7BTLK7M+2j/WmmrraYCnMMz89Cc9Pwas5m14UVH7wgjFwCmeKsIrCvbRkzfT03ZxY7IySK
	UR5+pI2voLDArL6YYCqfeCUVmEE+zqiLTvUulcnWsOncRn9yXo7F6i3ZfQzL9asAYwBnCyg2ApbRb
	JzeTNkbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjji-0000000BVvR-0hDK;
	Wed, 02 Dec 2026 12:47:02 +0000
Received: from mail11.truemail.it ([217.194.8.81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjjd-0000000BVv4-3cVw
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 12:47:00 +0000
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id D57E6201AD;
	Wed,  2 Dec 2026 13:46:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796215611;
	bh=gV0KDl4gfvN7umYMPJ62Ng6R6wmiFgp/EsapaGRAOTc=; h=From:To:Subject;
	b=LhLKLHSj0XHN9z28Pgf7/n+c7GMLNLYzsWAaNnNB+1+3VVQgh/1avDjtyD1UBJa+T
	 Oaui+2Q8Wdmq6K7Pe2RxKrlxzceaAKSXXJZDyR1OH0efQAKhmM1cqfIzq0qvdaaZmK
	 zY3DOVbn8lMLtejUMeH0taW1xc8XcMeme9aj18IPZst6ZozZ8dwxc4T6ucHWgtxrP5
	 O8PqmV6zo1ju4MTGjgkqJwRCHH07atNFjQgUY7OLAbYJfNS9GDSxE4uqm8ewqZUJDZ
	 MmZYoiXphNdCxC2Aj5KvRxGP382hOv7a4HZFXHCJJavLvdJKVe3m3E+GizeIiswwxA
	 TdBluGX0IAl2g==
Date: Wed, 2 Dec 2026 13:46:47 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Peng Fan <peng.fan@linux.dev>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Peng Fan <peng.fan@oss.nxp.com>, Peng Fan <peng.fan@nxp.com>,
	linux-remoteproc@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	Bjorn Andersson <andersson@kernel.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: Re: [PATCH v3 00/10] mailbox: imx: Use threaded handler to avoid
 kworker in imx's remoteproc
Message-ID: <20261202124647.GA59686@francesco-nb>
References: <av6Wc+kHFKqwFHAR@shlinux89>
 <20261116102331.K8Sc86V9@linutronix.de>
 <20261119114041.GA166708@francesco-nb>
 <av8H7l6C8fmiHdbV@fedora>
 <av8LQa77SbshHmZD@francesco-nb>
 <awfqyvcwtK5Hi8j0@fedora>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awfqyvcwtK5Hi8j0@fedora>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_044659_156126_E4AB9A69 
X-CRM114-Status: GOOD (  37.53  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Peng,

On Thu, Nov 26, 2026 at 04:16:10PM +0800, Peng Fan wrote:
> On Thu, Nov 19, 2026 at 03:44:17PM +0100, Francesco Dolcini wrote:
> >On Thu, Nov 19, 2026 at 10:30:06PM +0800, Peng Fan wrote:
> >> On Thu, Nov 19, 2026 at 12:40:41PM +0100, Francesco Dolcini wrote:
> >> >Hello Peng, Sebastian
> >> >
> >> >On Mon, Nov 16, 2026 at 11:23:31AM +0100, Sebastian Andrzej Siewior wrote:
> >> >> On 2026-11-16 10:23:41 [+0100], Francesco Dolcini wrote:
> >> >> > Our CI shows a ~10-15% eMMC sequential read throughput drop on i.MX8QXP
> >> >> > and i.MX8DX (Colibri iMX8X, Cortex-A35), starting with v7.2-rc1 and
> >> >> > still present in v7.4-rc3 (hdparm --direct -t: ~129 MB/s -> 105-120
> >> >> > MB/s on i.MX8DX). i.MX8QM, i.MX8M and i.MX9 are not affected.
> >> >> > 
> >> >> > 5d1c0000.mailbox interrupt count before the test went from ~8k on v6.18
> >> >> > to 60k+ on v7.3/v7.4.
> >> >> > 
> >> >> > Peng: any idea/suggestion? Does it makes any sense to you?
> >> >> 
> >> >> Can you pin point it to a patch in this series? My guess is that
> >> >> something with the masking/ unmasking went wrong. The increase might be
> >> >> result of the interrupt keeping firing while the threaded interrupt did
> >> >> not have a chance to run.
> >> >
> >> >Reverting 36cac4b5101f, 3225a745f517, e55bea377d49 and 692e1bc96a5d
> >> >restores 149 MB/s with schedutil.
> >> >
> >> >
> >> >On Thu, Nov 19, 2026 at 02:25:55PM +0800, Peng Fan wrote:
> >> >> On Mon, Nov 16, 2026 at 10:23:41AM +0100, Francesco Dolcini wrote:
> >> >> >Peng: any idea/suggestion? Does it makes any sense to you?
> >> >> 
> >> >> Please help test whether this helps:
> >> >> 
> >> >> diff --git a/drivers/mailbox/imx-mailbox.c b/drivers/mailbox/imx-mailbox.c
> >> >> index 683ccea6f2ba..e29044cf4b92 100644
> >> >> --- a/drivers/mailbox/imx-mailbox.c
> >> >> +++ b/drivers/mailbox/imx-mailbox.c
> >> >> @@ -635,7 +635,7 @@ static int imx_mu_startup(struct mbox_chan *chan)
> >> >>  {
> >> >>         struct imx_mu_priv *priv = to_imx_mu_priv(chan->mbox);
> >> >>         struct imx_mu_con_priv *cp = chan->con_priv;
> >> >> -       unsigned long irq_flag = IRQF_NO_THREAD;
> >> >> +       unsigned long irq_flag = IRQF_NO_THREAD | IRQF_ONESHOT;
> >> >>         int ret;
> >> >> 
> >> >>         pm_runtime_get_sync(priv->dev);
> >> >
> >> >It does not help.
> >> >	
> >> >The analysis below was done with Claude help, on measurements I took on a
> >> >Colibri iMX8QXP. I hope you can pick it up from there, this is not my
> >> >area of expertise, and the best I can do is to send a revert for those 4
> >> >commits.
> >> >
> >> >Every SCU RPC now wakes the SCHED_FIFO irq thread (TX done and RX), and
> >> >while an RT task is runnable schedutil requests the maximum CPU frequency.
> >> >The A35 clock is CLK_GET_RATE_NOCACHE, so each frequency change is
> >> >followed by an SCU RPC reading the rate back, which wakes the irq thread
> >> >again. The loop never settles, even when idle, and the transitions (ATF +
> >> >SCU) are what costs the eMMC throughput (and I assume there is more
> >> >impact on performance than just this).
> >> 
> >> Not sure whether this is root cause, per my understanding, cpu freq update
> >> is not that high frequency call.
> >
> >Moving to `performance` from `schedutil` or reverting those 4 patches
> >solve the issue. And the significant increase on ctx switches and irq
> >count is real even on idle without any emmc test running.
> >
> >> Let me setup a i.MX8QXP board and see what's going on there.
> >Thanks!
> >
> >> BTW, i.MX8QM should
> >> also have same issue, but seems not impact in your report, a bit werid,
> >> might be because i.MX8QM has more cores :)
> >
> >I agree, I did not run any kind of extensive performance test. What
> >happened is just that our emmc test started to fail, and this lead to
> >this series. 
> >
> >> Have you tried pin your emmc test thread to core3, or core2, just not core0.
> >
> >It was never pinned to any core, so the scheduler decided on its own.
> >And multiple runs of the test all lead to the same results.
> 
> My test on i.MX8QXP-MEK does not show interrupt increasing a lot, ignore the rootfs name.

Thanks a lot for testing, appreciated.

No idea what's going on, there were some scheduler related changes at
some point, maybe you tested with a later version that includes those
changes.

I'll try to get some more data in the next days, running on the upcoming
7.4-rc6, on QXP and also on the dual variant, and I'll update this
thread with my findings.

Francesco



