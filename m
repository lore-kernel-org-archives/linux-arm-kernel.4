Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073B1606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 18:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H0xHbKP2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hw5IBcPK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pgPHlhv0pOKciX1us8AZEfQoM/9UguQz1wUUKzdSCLI=; b=H0xHbKP25NOmdK
	R5CR/zDt/asnR8M/QIxKN9Mp5PF/e3aKcY19S3XMeoBSWUCjChwugWZK37syUWscDotoGO0QLc/Xi
	6mcBWC7xCZ1lTlcxAhAYQ5Etl6hplSdjtqZnKbzJusJXdC7XHgFmTdWSOhYps5yYaS8T4vxqmvC2x
	iBzvibHecRjYxQ9tealAWjfXW/sH2yEHh1RbIK9ib8JtLx4sSKFo4UXQ/mUbiYA8Nzb82lYCqABfP
	tad9qxDn79FeEmm/a48pyl9kng5tX6iF0H08HCODbSyRILTe73pYLmICtbZ3b6JfuzhOnuLPEA/Ko
	nVs0PjAwC2wVa8L/EOLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBoK-0000000FcHn-2Pop;
	Thu, 03 Dec 2026 18:45:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBoG-0000000FcGt-3vo7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 18:45:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 63A2562059
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 18:45:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C6021F00923
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 18:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796323536;
	bh=pgPHlhv0pOKciX1us8AZEfQoM/9UguQz1wUUKzdSCLI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Hw5IBcPKXjPV5HSDtVyvErTC9ukN31O+Q0tFTfAf2H9h5HZFFyo88OwSCO5dQez5n
	 cAV0YtAeRJ7XA2OXW7ky6+SyPoXt9YaZ7lrqkj92t5KRezshg0pu0sMN4Bvi6f+0eV
	 Z0z/nDrLZ8V+zRSi/gYHCGxSE3xfQUTmB9L7ipZA9BdSVQi9Aqr/g8sH5UkXbH0lQY
	 etpAG9EPVoiY3+EZFEPk3q3nSTwf0UAumujhUnb2A5g6jhkMJuA3qYSRQy2Ew1voNo
	 YT/yBEgT8UNb06+n2YNzmuKxXc5zqMWDvtfxkIITETsNDoJttE81PVyte4+PeX19wB
	 atbpjd9fODJSA==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3afea669a82so576401fa.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 10:45:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHHvMU9Y0w2xSSl84U1zx57jEOhJ2AydYLRd4/3MCMSv9rN5ZMHpWKAp2sBU8WexzzbNHRk5Gf9wMbyB8G4clm9@lists.infradead.org
X-Gm-Message-State: APuU4Z+0PYsaa/QQvufhMds/8fOT21MCF9T05X6RAEftXTP9g07V/fDr
	TLJjkTtHiu7gMxRtn3Gq9C3fI6RLN5JecWYEuuc/D1dVsIEvoUq4HbZ8ORPWALKiI6Fhk+/UufL
	h8EY7+PTuxWqrzEZ99KMhFsjQL3ottBo=
X-Received: by 2002:a05:6512:3d9f:b0:5c1:ad16:2100 with SMTP id
 2adb3069b0e04-5c1bc6912a7mr12855168e87.8.1796323534513; Thu, 03 Dec 2026
 10:45:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203165132.455351-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261203165132.455351-1-ulf.hansson@oss.qualcomm.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 3 Dec 2026 19:45:21 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gUL67FTgpF4uSt+FhwwHrP9gKeHA=fht-MYU3iHDZ4cg@mail.gmail.com>
X-Gm-Features: Aa3M54phVzqNj0s9vLG1uM2D1kcESspgd4oUpuFZWJiGi7PZeR25U4Gfk6US64Y
Message-ID: <CAJZ5v0gUL67FTgpF4uSt+FhwwHrP9gKeHA=fht-MYU3iHDZ4cg@mail.gmail.com>
Subject: Re: [PATCH v2] driver core: Fix potential use-after-free for devs in
 deferred_sync list
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, driver-core@lists.linux.dev, 
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

On Thu, Dec 3, 2026 at 5:51=E2=80=AFPM Ulf Hansson <ulf.hansson@oss.qualcom=
m.com> wrote:
>
> In case sync_state has been temporarily paused, a supplier device may be =
put
> on the deferred_sync list to be handled when sync_state is resumed. The
> device could be removed before that happens, which would lead to a
> use-after-free.
>
> Fix this by holding a reference to the device while it's on deferred_sync
> list. Let's drop the reference when it's removed from the list in
> device_links_supplier_sync_state_resume() or from
> device_links_driver_cleanup().
>
> Now as dev->links.defer_sync is shared between deferred_sync and the
> transient lists used to call sync_state, the two cases can't easily be
> distinguished when deciding who owns the reference for the device. Let's
> therefore add a separate list node, links.sync_list, for the transient
> lists, so each node and its reference have a single owner.
>
> Note that, the put_device() calls are done outside device_links_lock to
> prevent a potential deadlock, in case it triggers the release path to run
> for the device.
>
> Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> ---
>
> Changes in v2:
>         - Move the calls to put_device() outside of device_links_lock. Sa=
shiko.

Now it complains about something else:

https://sashiko.dev/#/patchset/20261203165132.455351-1-ulf.hansson%40oss.qu=
alcomm.com

> ---
>  drivers/base/core.c    | 44 ++++++++++++++++++++++++++++--------------
>  include/linux/device.h |  2 ++
>  2 files changed, 31 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index 44f79f427b6b..1c394714d6b1 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c
> @@ -1219,11 +1219,11 @@ static void __device_links_queue_sync_state(struc=
t device *dev,
>          */
>         dev_set_state_synced(dev);
>
> -       if (WARN_ON(!list_empty(&dev->links.defer_sync)))
> +       if (WARN_ON(!list_empty(&dev->links.sync_list)))
>                 return;
>
>         get_device(dev);
> -       list_add_tail(&dev->links.defer_sync, list);
> +       list_add_tail(&dev->links.sync_list, list);
>  }
>
>  /**
> @@ -1241,8 +1241,8 @@ static void device_links_flush_sync_list(struct lis=
t_head *list,
>  {
>         struct device *dev, *tmp;
>
> -       list_for_each_entry_safe(dev, tmp, list, links.defer_sync) {
> -               list_del_init(&dev->links.defer_sync);
> +       list_for_each_entry_safe(dev, tmp, list, links.sync_list) {
> +               list_del_init(&dev->links.sync_list);
>
>                 if (dev !=3D dont_lock_dev)
>                         device_lock(dev);
> @@ -1265,7 +1265,7 @@ void device_links_supplier_sync_state_pause(void)
>
>  void device_links_supplier_sync_state_resume(void)
>  {
> -       struct device *dev, *tmp;
> +       struct device *dev;
>         LIST_HEAD(sync_list);
>
>         device_links_write_lock();
> @@ -1274,16 +1274,20 @@ void device_links_supplier_sync_state_resume(void=
)
>                 goto out;
>         }
>         defer_sync_state_count--;
> -       if (defer_sync_state_count)
> -               goto out;
>
> -       list_for_each_entry_safe(dev, tmp, &deferred_sync, links.defer_sy=
nc) {
> -               /*
> -                * Delete from deferred_sync list before queuing it to
> -                * sync_list because defer_sync is used for both lists.
> -                */
> +        /* Stop if sync_state got paused while unlocked. */
> +       while (!defer_sync_state_count) {
> +               dev =3D list_first_entry_or_null(&deferred_sync, struct d=
evice,
> +                                              links.defer_sync);
> +               if (!dev)
> +                       break;
> +
>                 list_del_init(&dev->links.defer_sync);
>                 __device_links_queue_sync_state(dev, &sync_list);
> +
> +               device_links_write_unlock();
> +               put_device(dev);
> +               device_links_write_lock();
>         }
>  out:
>         device_links_write_unlock();
> @@ -1300,8 +1304,10 @@ late_initcall(sync_state_resume_initcall);
>
>  static void __device_links_supplier_defer_sync(struct device *sup)
>  {
> -       if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup)=
)
> +       if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup)=
) {
> +               get_device(sup);
>                 list_add_tail(&sup->links.defer_sync, &deferred_sync);
> +       }
>  }
>
>  static void device_link_drop_managed(struct device_link *link)
> @@ -1565,6 +1571,7 @@ void device_links_no_driver(struct device *dev)
>  void device_links_driver_cleanup(struct device *dev)
>  {
>         struct device_link *link, *ln;
> +       bool put =3D false;
>
>         device_links_write_lock();
>
> @@ -1587,10 +1594,16 @@ void device_links_driver_cleanup(struct device *d=
ev)
>                 WRITE_ONCE(link->status, DL_STATE_DORMANT);
>         }
>
> -       list_del_init(&dev->links.defer_sync);
> +       if (!list_empty(&dev->links.defer_sync)) {
> +               list_del_init(&dev->links.defer_sync);
> +               put =3D true;
> +       }
>         __device_links_no_driver(dev);
>
>         device_links_write_unlock();
> +
> +       if (put)
> +               put_device(dev);
>  }
>
>  /**
> @@ -1867,7 +1880,7 @@ static int fw_devlink_dev_sync_state(struct device =
*dev, void *data)
>         dev_warn(sup, "Timed out. Forcing sync_state()\n");
>         dev_set_state_synced(sup);
>         get_device(sup);
> -       list_add_tail(&sup->links.defer_sync, data);
> +       list_add_tail(&sup->links.sync_list, data);
>
>         return 0;
>  }
> @@ -3249,6 +3262,7 @@ void device_initialize(struct device *dev)
>         INIT_LIST_HEAD(&dev->links.consumers);
>         INIT_LIST_HEAD(&dev->links.suppliers);
>         INIT_LIST_HEAD(&dev->links.defer_sync);
> +       INIT_LIST_HEAD(&dev->links.sync_list);
>         dev->links.status =3D DL_DEV_NO_DRIVER;
>         dev_assign_dma_coherent(dev, dma_default_coherent);
>         swiotlb_dev_init(dev);
> diff --git a/include/linux/device.h b/include/linux/device.h
> index 6b082c638d45..ba6879502b60 100644
> --- a/include/linux/device.h
> +++ b/include/linux/device.h
> @@ -485,12 +485,14 @@ enum device_removable {
>   * @suppliers: List of links to supplier devices.
>   * @consumers: List of links to consumer devices.
>   * @defer_sync: Hook to global list of devices that have deferred sync_s=
tate.
> + * @sync_list: Hook to a transient list of devices queued for sync_state=
.
>   * @status: Driver status information.
>   */
>  struct dev_links_info {
>         struct list_head suppliers;
>         struct list_head consumers;
>         struct list_head defer_sync;
> +       struct list_head sync_list;
>         enum dl_dev_state status;
>  };
>
> --
> 2.43.0
>
>

