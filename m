Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47630606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 09:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FcK85Q5k;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=F/caz4hO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bvSh7ZVIr8T3LSDvMRv7XanqpGpVQiKdcgkmyNokpI4=; b=FcK85Q5kUBfjlq
	y7wyfTuSbxzMNFDnIg7AglKLVHtCJoR1EOxtWAdIVK1SSmkt84EfD1EFZWXjf8eYhVtn+dOivPC9t
	wp4R+VYFwF59MUSHP0M0/vbLVnYO92D9BcpXGC1plSbzKDldNK24p+xNlnh/3TwX3ZwfdTV18rZNb
	lK4oJeev2VfGr0PJDOfUdawBe38YA9o7epxnPMawuwVkiNiv84AqG1gl0khgTvgtdcHXDkVrXwGKf
	mXnj4PPXht482JMFc4fts68pM28DMqE4HO5F9Fd83XMYfeQ257jUdsHVrlDI78Ed1ANOEcYajEzrF
	rq5c3pb1YidqUkyfDYmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTic-00000003ktD-1Qyf;
	Tue, 29 Dec 2026 09:42:10 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTia-00000003ksm-1QwM
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 09:42:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=bvSh7ZVIr8T3LSDvMRv7XanqpGpVQiKdcgkmyNokpI4=; t=1798537328; x=1799746928; 
	b=F/caz4hOUTZZ37sGQMWdqhmPO5/tTdEU8gqJCAZHj9acUJYuK0Sc/vr2VD+TD9u+IktgOYovbR2
	MMuuOFq7Qr5gCVcmXp5Oh6C2zBFOWuDtTyr4iCuVL4d/AOxHoutf2xw3dZGyAOB5AtGDvkOdKcfbs
	cQpZ8AoGompQtDq9pXqTbe/xidLaTtvV3xXkHhR9PH+EP06PxfrV7CmYLoO56G6DOBXwF80QczXCb
	ZoAEl9BT9jc7o6EW0vlkfdj8JeCO07RfNi7AakzXyITBUZuav0kVol1iN1dxhHbqLvIo+5i1qFbNc
	5f7E+pGnGdOoL/vH7qbWNlysujo5nZypWysg==;
Date: Tue, 29 Dec 2026 10:42:00 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Jonathan =?UTF-8?B?TmV1c2Now6RmZXI=?=
 <j.neuschaefer@gmx.net>, Linus Walleij <linusw@kernel.org>,
 linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] mfd: ntxec: Register the restart handler after the
 subdevices
Message-ID: <20261229104200.339850af@kemnade.info>
In-Reply-To: <20261229060013.3907266-9-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
	<20261229060013.3907266-9-oss.patchbox@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_014208_386642_3411F9C3 
X-CRM114-Status: GOOD (  20.72  )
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 05:56:23 +0000
Yuho Choi <oss.patchbox@gmail.com> wrote:

> ntxec_probe() installs the power-off and restart handlers and then adds
> the subdevices. When adding them fails, the probe returns an error with
> the handlers still installed. They use the I2C client, and with a module
> also its code, which may both be gone when the system restarts.
> 
> Add the subdevices first. Nothing can fail after the handlers then.
> 
With your patch installed, the system might just power off without any
handlers called, if adding subdevices fails. Please add an explanation why
that is better.
 
> Fixes: eceae5839306 ("mfd: Add base driver for Netronix embedded controller")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> Tested with a test-only kprobe that makes adding the cells fail, and a
> second probe. Before, it finds the handlers of the first one:
> 
>   notifier callback ntxec_restart already registered
>   ntxec 0-0043: Failed to register restart handler: -17
> 
> With the patch neither message appears.
> 
>  drivers/mfd/ntxec.c | 18 ++++++++++--------
>  1 file changed, 10 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/mfd/ntxec.c b/drivers/mfd/ntxec.c
> index 4521f38ec256..32cc6c1cf26b 100644
> --- a/drivers/mfd/ntxec.c
> +++ b/drivers/mfd/ntxec.c
> @@ -199,6 +199,15 @@ static int ntxec_probe(struct i2c_client *client)
>  	dev_info(ec->dev,
>  		 "Netronix embedded controller version %04x detected.\n", version);
>  
> +	i2c_set_clientdata(client, ec);
> +
> +	res = devm_mfd_add_devices(ec->dev, PLATFORM_DEVID_NONE,
> +				   subdevs, n_subdevs, NULL, 0, NULL);
> +	if (res) {
> +		dev_err(ec->dev, "Failed to add subdevices: %d\n", res);
> +		return res;
> +	}
> +
>  	if (of_device_is_system_power_controller(ec->dev->of_node)) {
>  		/*
>  		 * Set the 'powerkeep' bit. This is necessary on some boards

And the following i2c transfer will not be executed if adding devices fails,
leading to system power off, making things harder to debug. Why do you prevent
executing it in such cases?

Regards,
Andreas

