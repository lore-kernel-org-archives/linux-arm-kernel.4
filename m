Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587C3606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 12:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Eqx8ShAy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJ4kqt/+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OOPO8Z8V89os1qPVt7VsNfxBdTN2pZBfAEX4rTIdIQY=; b=Eqx8ShAyIJlleP
	j4dekXzT6UU2x16gcTErt7Smh2NVOODBlI2T11bmHu8rcDBSgHp/ii2QFZUqlyMctYbepqWsAM5K8
	aC13D+QYBhQanynwBJp7sTKSs8Q8CZYNV9hTfZoPdn50/cKXRnsBWM/uANWmTswTHLj30gXIDaCDV
	DYyEa2txZivCU0QLQ0GyCrn3iJ6IhnYEbFvQyG8X80L9Tfzp7jAP9hYdHfLyyNtmRzRyUyjKJbRu1
	KXBG5nHdO2hpXBSy1nF0O3wcZSIsrC/Wk9PyinYxruTQJpOioYjkYBNPVngLOAS+zxtMy6YGKDTd1
	pddyi8oZkD8Nd63wzG4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5yp-0000000EbAB-1vgY;
	Thu, 03 Dec 2026 12:32:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5yn-0000000Eb9V-3gm0
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 12:32:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0FAF6440BA
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 12:32:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAF6C1F0089F
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 12:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796301125;
	bh=OOPO8Z8V89os1qPVt7VsNfxBdTN2pZBfAEX4rTIdIQY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aJ4kqt/+7g72MmC7D+aroESZe8ZSMvW3ghSU1V1uoXj9+l3f3nn1iQPNhtrM93BZD
	 xcL8otV1hLPAb06KPt1qrkxB0HOvXnKnKBu9yrGNsfN+8pK244pq7X7zNDFykRB/lK
	 iq6vwfaXXEAOsyjJn7kV9830r1eKs5zROnzYX92fb0499fHb5plyQQFiPtgxFJUAmP
	 sIaJae8PGL3Sc3BORSERJxFDKAB1KV9vlIaOZ8VIPifmtMjeCSlViTXXm14mxkY49W
	 EHcEkQLS9O9mLupBqONwCPRb1wU8CUzlakz2bLyRjYPa+DuZkvMn0GaJQzQGZ31p+k
	 rr76ctbJsGOhg==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ab4354db11so137644551fa.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 04:32:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFt9+Al/wtu+vUYjD/N72PQC/KQ60HmnXRqDvR2m3Rvn3I5qmIZ1aOq/yT6GQGoZW1r3vPdX5qOssOpAfGd8Pof@lists.infradead.org
X-Gm-Message-State: APuU4Z/SAIKsmVF0xoe3VQDZkcsZVo7D8DUbmdEQR2spil2vUUGQ5fxT
	JhsB3dE9PF4a6Fh0NIngu3hgjNME0r8yENHs0DgFXWukPcsukBlOUjtmREWLQOXSTrFh7nGtXAl
	yYUwj6a/mjFx74rR+ydM+d91uJaWs0R8=
X-Received: by 2002:a05:6512:b1d:b0:5c3:3af7:6d86 with SMTP id
 2adb3069b0e04-5c33af76d9amr6625844e87.11.1796301123395; Thu, 03 Dec 2026
 04:32:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203115053.300760-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261203115053.300760-1-ulf.hansson@oss.qualcomm.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 3 Dec 2026 13:31:50 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iNyhmnDFfXUWU2h7xQorGGj+u9hru81BPAmduKRD_Vcw@mail.gmail.com>
X-Gm-Features: Aa3M54p5XeUc9UETRgkorFRdfNLq1E1clRIQPJTkKgpKzcqkbBr95kPuzMwWpXg
Message-ID: <CAJZ5v0iNyhmnDFfXUWU2h7xQorGGj+u9hru81BPAmduKRD_Vcw@mail.gmail.com>
Subject: Re: [PATCH] driver core: Fix potential use-after-free for devs in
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

On Thu, Dec 3, 2026 at 12:51=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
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
> Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> ---
>  drivers/base/core.c    | 25 ++++++++++++++-----------
>  include/linux/device.h |  2 ++
>  2 files changed, 16 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index 44f79f427b6b..693c5d645f83 100644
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
> @@ -1278,12 +1278,9 @@ void device_links_supplier_sync_state_resume(void)
>                 goto out;
>
>         list_for_each_entry_safe(dev, tmp, &deferred_sync, links.defer_sy=
nc) {
> -               /*
> -                * Delete from deferred_sync list before queuing it to
> -                * sync_list because defer_sync is used for both lists.
> -                */
>                 list_del_init(&dev->links.defer_sync);
>                 __device_links_queue_sync_state(dev, &sync_list);
> +               put_device(dev);

Sashiko has feedback on this change:

https://sashiko.dev/#/patchset/20261203115053.300760-1-ulf.hansson%40oss.qu=
alcomm.com

>         }
>  out:
>         device_links_write_unlock();
> @@ -1300,8 +1297,10 @@ late_initcall(sync_state_resume_initcall);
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
> @@ -1587,7 +1586,10 @@ void device_links_driver_cleanup(struct device *de=
v)
>                 WRITE_ONCE(link->status, DL_STATE_DORMANT);
>         }
>
> -       list_del_init(&dev->links.defer_sync);
> +       if (!list_empty(&dev->links.defer_sync)) {
> +               list_del_init(&dev->links.defer_sync);
> +               put_device(dev);
> +       }
>         __device_links_no_driver(dev);
>
>         device_links_write_unlock();
> @@ -1867,7 +1869,7 @@ static int fw_devlink_dev_sync_state(struct device =
*dev, void *data)
>         dev_warn(sup, "Timed out. Forcing sync_state()\n");
>         dev_set_state_synced(sup);
>         get_device(sup);
> -       list_add_tail(&sup->links.defer_sync, data);
> +       list_add_tail(&sup->links.sync_list, data);
>
>         return 0;
>  }
> @@ -3249,6 +3251,7 @@ void device_initialize(struct device *dev)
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

