Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E73606A684
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 15:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rPs1TX7N;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=JFdBjZti
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:To:Cc:From:
	Subject:References:In-Reply-To:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7qPiQsiqNhIQVSR62CSCJTYIbdL5ZiVt74NBlXuHQQw=; b=rPs1TX7NgbcDkx
	zpcAUmQXT6UEXvPuTjoEjtvKFKGZNUB16QvgPrrXLJOgjSZB/zNsGVcI0diUUcLK195R0lSIfjyTp
	y0pHD1jII2Z8FF9jrcm1ZUKtnqelrWdw4Mb8R94Uac6IsanHn55BR8aba1TcEGDMHC94hLFCYisT1
	VklfSGJuqYOQO5hc+XPF+S1EjbgsX2Nrx0W31hRh1IVktZVXnH6/9od7tufkpttI+ePqKH87yGsOB
	Ey3aSx0tL0fBMxPdxS7WAJ0p6HbgvNjb9wPagz8T+Mw/IDRccQ17SsD7BtQ50LqjI3xq1SO+mOr0V
	7xozf9sjSr8DgYy8FTIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivPO-00000005x43-3gFR;
	Wed, 30 Dec 2026 15:16:10 +0000
Received: from [213.167.242.64] (helo=perceval.ideasonboard.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivPM-00000005x3V-0WAv;
	Wed, 30 Dec 2026 15:16:10 +0000
Received: from monstersaurus.ideasonboard.com (cpc89244-aztw30-2-0-cust6594.18-1.cable.virginm.net [86.31.185.195])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id B61FDC0F;
	Wed, 30 Dec 2026 16:12:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798643572;
	bh=CLbDQZsXofvGgJl/ehT0vJMxbV1xx3qdFCceGP3pq/E=;
	h=In-Reply-To:References:Subject:From:Cc:To:Date:From;
	b=JFdBjZtiXsWLb3VkFJL7CMfw+O5mNeYHcSZye9puHVoRo0p6RmiT3GVwrudsIBdWI
	 q/vnVYAeaOUH/19r6fuRNaXxiB9YVxi0HKTIOVDYRMzTWo0HxNGA/fjvEWiR66rGf4
	 kdfuKQfDdXjF8t6mLRBH/Wsqo3kQBzPI9MPCqo7Q=
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <azT9Uymkkv3X-TzW@stanley.mountain>
References: <azT9Uymkkv3X-TzW@stanley.mountain>
Subject: Re: [PATCH] platform/raspberrypi: vc-sm-cma: fix error checking for kthread_create()
From: Kieran Bingham <kieran.bingham@ideasonboard.com>
Cc: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Florian Fainelli <florian.fainelli@broadcom.com>, Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Juerg Haefliger <juerg.haefliger@canonical.com>, Dom Cobley <popcornmix@gmail.com>, linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org
To: Dan Carpenter <dan@pereq.eu>, Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Wed, 30 Dec 2026 15:15:50 +0000
Message-ID: <179864375009.2788969.13258041125561278970@ping.linuxembedded.co.uk>
User-Agent: alot/0.9.1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_071608_610965_5D165B4E 
X-CRM114-Status: GOOD (  12.90  )
X-Spam-Score: -1.3 (-)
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Quoting Dan Carpenter (2026-12-30 12:47:15)
> The kthread_create() function returns error pointers on failure.  It
> never returns NULL.  Fix the check so that we don't pass an error
> pointer to set_user_nice() and wake_up_process().
>=20
> Fixes: b67867ec7ed5 ("platform/raspberrypi: Add VideoCore shared memory s=
upport")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
>  drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c b/dr=
ivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
> index 77a9b81de8e16..25564bdd4f1a2 100644
> --- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
> +++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
> @@ -349,7 +349,7 @@ struct sm_instance *vc_sm_cma_vchi_init(struct vchiq_=
instance *vchiq_instance,
>         /* Create the thread which takes care of all io to/from videocore=
. */
>         instance->io_thread =3D kthread_create(&vc_sm_cma_vchi_videocore_=
io,
>                                              (void *)instance, "vc-sm-cma=
-io");



#define kthread_create(threadfn, data, namefmt, arg...) \
	kthread_create_on_node(threadfn, data, NUMA_NO_NODE, namefmt, ##arg)
...
 * kthread_create_on_node - create a kthread.
...
 * Returns a task_struct or ERR_PTR(-ENOMEM) or ERR_PTR(-EINTR).


Looks correct to me.

Reviewed-by: Kieran Bingham <kieran.bingham@ideasonboard.com>


> -       if (!instance->io_thread) {
> +       if (IS_ERR(instance->io_thread)) {
>                 dev_err(vchiq_instance->state->dev,
>                         "%s: failed to create SMIO thread", __func__);
> =20
> --=20
> 2.55.0
>

