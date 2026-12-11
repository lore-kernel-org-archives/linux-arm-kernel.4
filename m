Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEB8606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Idz4A5MU;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=W6PpHHGs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	MIME-Version:Message-ID:Date:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0R9Nlg/5JaDaQ9IDnCgC16Y86xJtrI1UpOtLUNTfYao=; b=Idz4A5MUMENrnsJSGyzs6s3UcQ
	6T8IQwZOvYPdbSrJe2rtsuPB59V5iDO4SNUNpm3/asop96EmPZ7aMT7V8g1qP9ILxK2R4VmtaoRf2
	GD6K574zRpK/Hi5D7Od82gZXF/tDce5rQ3DzY6e4IDHkdZ/ruVFfbheuA2VKqOivloAYL6yS+Qwi/
	kHGVhYRXo93xEquXopT42NRFx0YQ5svs5iw1n6Wb+ImtKZjjJQ3lI6w9na3Lc0Ur4BKgyXbeJuc8w
	MPEhjgUlyn3UapR4tk81TKTv86+Lk8yqQ66eUQripHWQ61Ar+QBed4QkE1fP1BmrFMj8sDRGl7uhe
	Rpl+3JbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1eu-00000000yXC-2RYm;
	Fri, 11 Dec 2026 14:31:40 +0000
Received: from mailout2.w1.samsung.com ([210.118.77.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1en-00000000ySN-1LsN
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:31:39 +0000
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261211143127euoutp0265e36b554d6b14e68c6fef428688723b~wOYNJrVwr0641306413euoutp021;
	Fri, 11 Dec 2026 14:31:27 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261211143127euoutp0265e36b554d6b14e68c6fef428688723b~wOYNJrVwr0641306413euoutp021
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796999487;
	bh=0R9Nlg/5JaDaQ9IDnCgC16Y86xJtrI1UpOtLUNTfYao=;
	h=From:To:Cc:Subject:In-Reply-To:Date:References:From;
	b=W6PpHHGsKE0nyFzqwATuPl/YS15mD76nyPemqhxn/pGVeY2j8T2hCFrbHCKazCD1d
	 fAx9KSUeddR4Jdc5XeMn3+HOVytlZLVK9vQCzpDXDGY3IbkgMyvLe1IG9xUKYTTGCx
	 sOKMjwHaVYiShrzOBdSO9MJv92ramtUyDeKXxQkw=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261211143126eucas1p1033ef1986b8287edb12eb7974ec852fd~wOYMXnQK62529925299eucas1p1V;
	Fri, 11 Dec 2026 14:31:26 +0000 (GMT)
Received: from localhost (unknown [106.120.51.111]) by eusmtip2.samsung.com
	(KnoxPortal) with ESMTPA id
	20261211143126eusmtip265870693c00ebef4813d7b685c3c4576~wOYMURS5B0705907059eusmtip22;
	Fri, 11 Dec 2026 14:31:26 +0000 (GMT)
From: Lukasz Stelmach <l.stelmach@samsung.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-media@vger.kernel.org,  linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,  stable@vger.kernel.org
Subject: Re: [PATCH] media: samsung: s5p-g2d: set drvdata before
 video_register_device()
In-Reply-To: <8C96B5ED-AAF9-4711-972B-D041CA6CC522@stu.pku.edu.cn> (Yuanfu
	Xie's message of "Tue, 8 Dec 2026 20:31:25 +0800")
Date: Fri, 11 Dec 2026 15:31:21 +0100
Message-ID: <oypijdo6arkhxi.fsf%l.stelmach@samsung.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-="; micalg="pgp-sha256";
	protocol="application/pgp-signature"
X-CMS-MailID: 20261211143126eucas1p1033ef1986b8287edb12eb7974ec852fd
X-Msg-Generator: CA
X-RootMTR: 20261211143126eucas1p1033ef1986b8287edb12eb7974ec852fd
X-EPHeader: CA
X-CMS-RootMailID: 20261211143126eucas1p1033ef1986b8287edb12eb7974ec852fd
References: <8C96B5ED-AAF9-4711-972B-D041CA6CC522@stu.pku.edu.cn>
	<CGME20261211143126eucas1p1033ef1986b8287edb12eb7974ec852fd@eucas1p1.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_063134_763793_855BC518 
X-CRM114-Status: GOOD (  36.41  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--=-=-=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

It was 2026-12-08 wto 20:31, when Yuanfu Xie wrote:
> g2d_probe() registers the video device before it stores the driver data:
> video_register_device() is at
> drivers/media/platform/samsung/s5p-g2d/g2d.c:709, video_set_drvdata() at
> :714 and dev->vfd =3D vfd at :715 (master 292ac9b693fa).
>
> Once video_register_device() has returned, /dev/video0 can be opened and
> g2d_open() runs with video_drvdata(file) still NULL.  It stores that
> NULL in ctx->dev (:243) and the first dereference is
> mutex_lock_interruptible(&dev->mutex) (:248), which takes the lock
> address from the NULL pointer.
>
> Trace from a v7.3 KASAN test kernel with an unmodified s5p_g2d module.
> The open() came from a second CPU while the probe thread was held for 3
> s right after __video_register_device() by a kretprobe test module:
>
>  BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
>  Read of size 8 at addr 0000000000000120 by task cat/85
>  CPU: 1 UID: 0 PID: 85 Comm: cat Tainted: G           O        7.3.0 #1 P=
REEMPT(lazy)
>  Call Trace:
>   <TASK>
>   __mutex_lock+0x109/0x1500
>   g2d_open+0x154/0x360 [s5p_g2d]
>   v4l2_open+0x11a/0x250
>   chrdev_open+0x159/0x370
>   do_dentry_open+0x253/0x850
>   vfs_open+0x5a/0x1b0
>   path_openat+0x96d/0xe40
>   do_file_open+0x17c/0x2a0
>   do_sys_openat2+0xbe/0x160
>   __x64_sys_openat+0xd0/0x140
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000120
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>
> The lock is dev->mutex, the mutex mutex_init() sets up in g2d_probe()
> (drivers/media/platform/samsung/s5p-g2d/g2d.c:630) that vfd->lock points
> at as well (:688).  dev is NULL, so the lock address is 0xc8,
> offsetof(struct g2d_dev, mutex)
> (drivers/media/platform/samsung/s5p-g2d/g2d.h:17-30): what gets locked
> is the zero page, memory that was never initialized as a mutex.  On the
> test kernel CONFIG_DEBUG_MUTEXES makes __mutex_lock() first read
> lock->magic (kernel/locking/mutex.c:625), 0x58 bytes into struct mutex
> on that kernel: 0xc8 + 0x58 =3D 0x120, the faulting address.  Without
> CONFIG_DEBUG_MUTEXES the check is not compiled in
> (kernel/locking/mutex.c:43) and the same call faults on lock->owner at
> 0xc8; either way the opening task is killed by the NULL pointer
> dereference.
>
> Store the driver data before the video device is registered, so that an
> open() always finds the set up g2d_dev.  video_set_drvdata() and
> dev->vfd =3D vfd only depend on vfd
> (drivers/media/platform/samsung/s5p-g2d/g2d.c:680) and dev (:625), both
> allocated earlier in the probe.  No error-path changes are needed: a
> video_register_device() failure still releases the m2m device and the
> video device (:721-724), and the probe then returns the error with dev
> freed by devm.
>
> Fixes: 918847341af0 ("[media] v4l: add G2D driver for s5p device family")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/media/platform/samsung/s5p-g2d/g2d.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
> CONFIG_VIDEO_SAMSUNG_S5P_G2D=3Dm enabled and the s5p_g2d module built from
> unmodified v7.3 source: an open() of /dev/video0 from a second CPU while
> the probe thread was held for 3 s right after __video_register_device()
> by a kretprobe test module produced the report above in 3/3 runs.  With
> this patch applied the same test gave no KASAN report or Oops in 1/1 run
> and the device registered normally once the probe continued.  checkpatch
> --strict is clean; the probe order is the same on master 292ac9b693fa,
> where the patch applies.
>
> A reproducer is available privately on request.
>

Reviewed-by: Lukasz Stelmach <l.stelmach@samsung.com>

> diff --git a/drivers/media/platform/samsung/s5p-g2d/g2d.c b/drivers/media=
/platform/samsung/s5p-g2d/g2d.c
> index a18b13db19d5..2a213eb51475 100644
> --- a/drivers/media/platform/samsung/s5p-g2d/g2d.c
> +++ b/drivers/media/platform/samsung/s5p-g2d/g2d.c
> @@ -706,13 +706,14 @@ static int g2d_probe(struct platform_device *pdev)
>  	}
>  	dev->variant =3D (struct g2d_variant *)of_id->data;
>=20=20
> +	video_set_drvdata(vfd, dev);
> +	dev->vfd =3D vfd;
> +
>  	ret =3D video_register_device(vfd, VFL_TYPE_VIDEO, 0);
>  	if (ret) {
>  		v4l2_err(&dev->v4l2_dev, "Failed to register video device\n");
>  		goto free_m2m;
>  	}
> -	video_set_drvdata(vfd, dev);
> -	dev->vfd =3D vfd;
>  	v4l2_info(&dev->v4l2_dev, "device registered as /dev/video%d\n",
>  		  vfd->num);
>=20=20
>
>
>

=2D-=20
=C5=81ukasz Stelmach
Samsung R&D Institute Poland
Samsung Electronics

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCAAdFiEEXpuyqjq9kGEVr9UQsK4enJilgBAFAmscCTkACgkQsK4enJil
gBBdUgf/ci+TSliFHjvKucpERbKrhgPdtCnrqq2JHpHKG9CDNo8d5cjXmPFDhn6N
fLHqRt1q8liPUmqjPre9DOZ03lHNXWlKsXZwycf2DX6B+w+FqjiLCGFDlTMOZLcM
wcTkBdg/SvkEViqgkyHkdiYCIseK+Rr6yVxB6jCGX2ahND7AmsyNfV2Jq46kmlzU
ExUfOYdrkhEqLgoY/UbCgp10SgIayx0OODCeng/oCVMRSA/qpSpTFbgDAjNTe3xr
9/wmK3oFYSzn73vUmENMy2PwEQxZSajuVi+Tl9GyQ+EPbeyb5u7VQ4veFh9oUvjG
2okA9fLkCAv8xIQbheuOk4JRHNBRQA==
=BHvs
-----END PGP SIGNATURE-----
--=-=-=--

