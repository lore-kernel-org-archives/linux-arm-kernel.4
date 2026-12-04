Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE57606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 07:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NGfxdsnG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coh9OXVc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rVPKVITEiqeFd8N3WHYT1CMPhU9U57MnyxwtMfbm65w=; b=NGfxdsnGLk9Ot0
	ANvwjck9hOZNPXK466zF4tlUG/Tsj89BrcjyWi33nauCrM7hdKr0BDtZD/mmDchd7FzfFwXXqJxRH
	WgiOfWp1mO3koL0QcOMRpU/Iqm2JUgFrIivJQFCMS+yRTR6uAYVgu8Xn8bcdyyNs6sis4MVkqwPPV
	1Jpvg4+sQ4xZ/1mbWF6ISYGI2n9kuTvhFtt1pYE+ypw80d1gwwlE65fzpu8fLP8ETH0Ifm9fSCagl
	ykK52fvnSAG79LHi4BLO50iV5JyQfzngR0v3DkqcAvzucKlA+1vn1l1XPz+fas3plpQCbEN8mI9NZ
	wAkkFfRcKYaaKSihNVng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZO0Z-0000000H0qz-0jNE;
	Fri, 04 Dec 2026 07:47:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZO0N-0000000H0px-3TY6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 07:47:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BFED261385
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 07:46:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7822F1F00935
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 07:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796370414;
	bh=rVPKVITEiqeFd8N3WHYT1CMPhU9U57MnyxwtMfbm65w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=coh9OXVcSwgci+VWCo+LlRB19R0kw1/VWJrNAtYtTJeNKPoVAeSFDi/bCN7Dt5UcX
	 aNx6feDUc02Zf81/4Lw5tIG892kiE0h0DAdas4Ka0nOvOBR/08Fais0uhYJhbhtT8L
	 gyhzXuXq3iLlPgjju0mYCW46vkhmIGIGZ71xeF7pejXlx53CuUnCSzBam3q3V14nBZ
	 qA6nJ85uJCSJnpchsIUCs0Y+pzo86inAmOL8FcD8o4zESoUued9T8dIUIHzvP8I1HY
	 V4v47FA2Fbz3p6E6gUk5aKgXcFLKBqD1/hdMlPaA8hmsb7GX/MDBdfmuAS/NTvVBQJ
	 YYJ7BnIiceUvg==
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso744267a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 23:46:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFXgKhmcL08RLa/KEhobNcuSmT2n/u8IYC4VtxCsLVZU1J20y7tu+qM+7/BlKZW9TkkxWFht3YsZFPbpy65Ak6A@lists.infradead.org
X-Gm-Message-State: APuU4Z/cyI2H79rrXDN4n1qa0w5lSyJf5EmB8GkAkjj6bOkaTu8ZUN/i
	Wz0lLz4wrKjCnJZDT/Wv1M9JgTRVCsDyZXDZg9xdfPdxQllzPYgPJAAm6rQvIafeNhNabsAlhKM
	nuL9iVMcKUcdRxfKIQGMtUgomJMvgXW8=
X-Received: by 2002:a05:6402:4598:b0:6bc:a904:b39f with SMTP id
 4fb4d7f45d1cf-6bcbf046dc1mr630215a12.0.1796370413360; Thu, 03 Dec 2026
 23:46:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203165132.455351-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261203165132.455351-1-ulf.hansson@oss.qualcomm.com>
From: Saravana Kannan <saravanak@kernel.org>
Date: Thu, 3 Dec 2026 23:46:42 -0800
X-Gmail-Original-Message-ID: <CACRMN=dfhsRqcyxgpHNr6ftS_-qRjE2=hWg0LU1AhotAUnktXg@mail.gmail.com>
X-Gm-Features: Aa3M54oi7V8b4yH40XbHnNrVX_O2ze0n5HAVZPe6XXOiSCHd1_5pQHhgvJk1Lqg
Message-ID: <CACRMN=dfhsRqcyxgpHNr6ftS_-qRjE2=hWg0LU1AhotAUnktXg@mail.gmail.com>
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 8:51=E2=80=AFAM Ulf Hansson <ulf.hansson@oss.qualcom=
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

Can't we just delete the device from the deferred_sync list in
device_del()? Wouldn't that be a much simpler change?

-Saravana

>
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

