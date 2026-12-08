Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E45606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CKpnsP/f;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIwJJOTq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LCsI2Flv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=; b=CKpnsP/f1Jlq/B
	skamq65C0yBOIKFajrZaiz5o90DDYgLKP2bdxs3A5hjUbbWBD4Hq5A/FYbDNGt4He1tJ9w2dEN2tt
	qUuJZj+BIfkbkkwEvQFQVmE6BAN8Tqud0T7loMRqZX+KH6oFlkXz2KYrGslqQ+fxAqYBrEviBeFny
	4juB/Er+MEaImmydYZhvENtFM/PkvGdT5cRJWEAMyMQZrxvesytJcJd1yvSnziuTh+6BKTBFRROZ9
	MEdiD9qzI1ZzbW1TMsVM2+Ej4vQqJ7ZmbH2yP/h/iYqmK3F/UCHP1dF7RkAnkTGejDlHhO0zMQH5r
	nP9+W8CVzB+z0+0NNeUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazED-00000009rgp-3UE5;
	Tue, 08 Dec 2026 17:43:50 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazDq-00000009raV-30wh
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:43:42 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HM3I02997799
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 17:43:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=; b=JIwJJOTqh8F6Zz/V
	kGpiGoW28vyIoYRKEZmd7iAvXOo5esVvWn3nRb12xNTMyqBX30QVmzeqI4skpGoJ
	JmT4SmF9/bg7TS+UghzJtwXd3C5OR1g8EWim0mA0k5tgN5pxq7+3D20tUSdaw3lL
	21vQUFCbswXm6JFLE3xedXibTL6PrqqDBELwEPQ8bi+9qum9T37BG/MLZCbM5NND
	IB3DcBqkrZqhWegrYiHRnxZL3b9Oz1F28uROX0uP/6+J6g5BrfW03q5LZwbdsfAf
	ti2B3XV4PVf8aUsri4CYCzvGZjnnvOz1T4f5Frf8nITtVwq9hQAD/S/8TkAfwSeW
	Md+0tQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3et7uj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 17:43:25 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso70642a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:43:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796751804; cv=none;
        d=google.com; s=arc-20260327;
        b=TvbuWn+0Vf9dpHGGAeCkASQ+Y1KjnnV+xiMornEsTRT1j/hb8wRlIwNWIPujr1Bz29
         dFTRDE8t1jRf1h/whlJtBbl2tnDmJoWDAPthZlJiqaXAR0Y7iuvyinjRtoNTivOmFEiZ
         Aw4chV7MeHsGEwSzg3yw+zRJd/1KuB+ZgD8jRrHbuciF+efKmvIbyqIJEydcacwldLBV
         kOWf/ViSdPTpbOAP7D0EaOrqaoGYBYmlP6yMZz+VyFKwUdh57jXQG9fbSF8hoWlfHzfu
         zOYU2MsQeZcwsfVvXIVtB4aBkYQUr1Os9icWVf2tvjWl6TooErHPOAqZCu8dDicwv3fL
         zdFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
        fh=HcC/gvP3L0Ai7Pj5sUHGjEussLru+3DRllqm+NSOI68=;
        b=kwsPgKVeccEbs3tjIQYwg0rkitCZU3uZUnP+PX5hcpLIYfWb+1gkfOH/aXFBt+liJb
         YDgsktOJPieqIFS/TgMMlTZb9VKVeJqs5XcYNECHX1v1us6dyYJiNg54UMp+0oO+L+qs
         jJro0t/1j7FpdNQdqxf0TBb2ZaAC8wkBfKDohz1y27TrlTef7NRsXVuUKFHdBz1/GEVV
         2RFhKL88834gTZ+doqd0FKhLAKFPcbMTfjQUQjg6TX7VkM2y+OssSO0BDOVbXhIba7Cj
         mUgU+eeMHcSb52YlF5HUmkibHtanDpOQ5LBlY+eiLknmBUyzYG77dl7a11PKy86n7vnJ
         8UdQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796751804; x=1797356604; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
        b=LCsI2FlvETUaSx3wKG0TuVUcyBsB94ljrsw+9kzPAoE6N3VlwLIikOW6XwiFH2LEdR
         tnIx7NXMUdYrTw/Ug/p9Pxo3yA6BY+c71qW04yH+mzkee/a0FH6aKkGIS6MwfY49KWov
         eN5e/4FGoRYAEDNJE0/Fgb8O9VjeBYNjy8xIMQQdB3gRzy/HjhLUJMXebsU3w9EJp2s+
         9z2ckexJh+jb2IvQbUySrSUOurXKIMtOJoNAbka2ttBjoINj3kDB7D4qKSYniG6TGBcK
         rx9WRY1UB7vlrewr9IgcMUGy1Sg8ABcwI/jRmKoMdhaDccAyLfpreFCD9tAuLYpxav2T
         0WMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751804; x=1797356604;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
        b=BVmDXJ3O9OXGwTWgiq/kIESts7k551f162IbB0wsbzqy+DSIFXdBlveo27J3ebNR6e
         ExpGinSz7Rgj42InhlR08BwgLil7zgpDUO5gTKwHcXY9oMJNAiTW34rf/WfrD49GfXPr
         JzQxV4/8Oe7goePCNlsYq4zQJmiZ4L7xU/ljyK228XuvIndvIAJSIWH9wmcLVLG0WZUt
         S2lr4hokEV9PtOENTlZugnkaZTXigp4sJKFeEuApb6rs/Vm0z+XADdNL0H30jRDkV19N
         SWsobejgGRHo6vKkWkVOK+NXjfojFBtGAOL0kkjgNNvlODo5M5si2yFfbUomjmqCHTDu
         JB5A==
X-Forwarded-Encrypted: i=1; AL+hErGKeXarnUEXm9zpxNLbxXu5oOuztq8zDUDnBs7Od2aHQh3SD0WUGm63+QTlorev+5C5WvlR578I230MaRmrPuyk@lists.infradead.org
X-Gm-Message-State: AB4q+uHVHXif6FjUWY1WVpUTlGmehdXhZtsd4zx8zObLKsg1QuP6z7L6
	Wf/cmto0EcVPKsw0Sv3ocH7IFuTbiID6041tnEfdYgN0WiYA6GlZ/zpW52v9dWUOsnccD3jChky
	rGdIJNUSpQaHIeVNRQe/hGeVNbKZnGmxAh8ttahh+ua0UjtpQBNMrNxusSdLH6zHGKjGxltp9Rj
	NpfqdPMikv9ABOQtOuxEl0XSjo1z5uSezM+8cR4br9ITwVjC/aTVQZ
X-Gm-Gg: AZFdTZeT7kGckikkoFb4p1ilEwY3vaAbuQxDYdB3PJ26kDnvb3iWbkuBiKdZlulg54a
	KIJ+URs3C4iBv3FTV8RJPIel5AoUqf1nnXZ/8zjT4YQgQ/ew2rC+PmEICiZDt4Vkgky9+Z136Z+
	rKf6r4BwXKrcvAFvCUWfuV3ELzexX/82n5XacIsHZpIbbtb7c44qfO2U6GSw==
X-Received: by 2002:a17:90b:448c:b0:3b1:96fe:f5d2 with SMTP id 98e67ed59e1d1-3b86f527300mr299731a91.65.1796751804124;
        Tue, 08 Dec 2026 09:43:24 -0800 (PST)
X-Received: by 2002:a17:90b:448c:b0:3b1:96fe:f5d2 with SMTP id
 98e67ed59e1d1-3b86f527300mr299695a91.65.1796751803529; Tue, 08 Dec 2026
 09:43:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203165132.455351-1-ulf.hansson@oss.qualcomm.com> <CACRMN=dfhsRqcyxgpHNr6ftS_-qRjE2=hWg0LU1AhotAUnktXg@mail.gmail.com>
In-Reply-To: <CACRMN=dfhsRqcyxgpHNr6ftS_-qRjE2=hWg0LU1AhotAUnktXg@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 18:43:12 +0100
X-Gm-Features: Aa3M54oJ0wMzpA-B0hYC5WgDTxtnTmaHx_-ZNgCr4r6u-TLGS7a7W5dW15LN4eE
Message-ID: <CAPx+jO_ktCEunQsBNjMxEm17Up+upt983Fi-rgn+xQDL4afkag@mail.gmail.com>
Subject: Re: [PATCH v2] driver core: Fix potential use-after-free for devs in
 deferred_sync list
To: Saravana Kannan <saravanak@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 7hKUv2kvTprlwrNPxgbK-Q6ukaShcvKD
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b1841bd cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=fU2uJDA1RCCsL1ONBLcA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfX/0hQ8phI+y7/
 gLwSQcUmkSlR6Lx2Mnp5x/T93d+ogS8VxwuPQtcd270uJLRnlqbnAfyV/SxT6Xy2o6kNmhDjNkQ
 GhdxL6Bbcu4uAO3jwulVRAimdW53w8s=
X-Proofpoint-ORIG-GUID: 7hKUv2kvTprlwrNPxgbK-Q6ukaShcvKD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfX6IGICbHyd0RI
 CRkA1I1qdPlVOZUZjKo+pYMdVx4i7FC8Z3agDNdQAELJMruPVdKt7bvgOLhlgmO1yhyaZJ185U2
 egQsWZ9R/gziCml0qJ1uWxVesf8cOdGR3daYHxDBWcjYnGtGOdAkpWSU1BxqmRKFg83+jOnv2xD
 RNbWQSYsbUd0HMfT9ddFwL6VYUH1tBTvfq8lB3l+hFhNmul5xW17ph5fJYRiKbEugJkqTvL70dA
 /yJZZNwNMR8WNMApoBZ0r1T269wOkeUDdQensrIgjr6w5yCAd2xOoBgsuxpxKXdpJmie4ujBbFK
 D6GIC6VzWFMC4e+lWWxqlARaHtCbiruUVE/dEycAZ/hKWfAdpCDsunOSziMI5UDW3liFHwTTRQ7
 e+9ZSQUuW/l802ThOijYSwhVrN3V9/Y+ycc4S3lRmrWPRDN6dX4hRDzHRn3fszevc32mVUc8KBD
 JLng65bxnQcnHMoRAow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080063
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_094340_773734_7A2A5942 
X-CRM114-Status: GOOD (  39.94  )
X-Spam-Score: -2.8 (--)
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

On Fri, Dec 4, 2026 at 8:46=E2=80=AFAM Saravana Kannan <saravanak@kernel.or=
g> wrote:
>
> On Thu, Dec 3, 2026 at 8:51=E2=80=AFAM Ulf Hansson <ulf.hansson@oss.qualc=
omm.com> wrote:
> >
> > In case sync_state has been temporarily paused, a supplier device may b=
e put
> > on the deferred_sync list to be handled when sync_state is resumed. The
> > device could be removed before that happens, which would lead to a
> > use-after-free.
> >
> > Fix this by holding a reference to the device while it's on deferred_sy=
nc
> > list. Let's drop the reference when it's removed from the list in
> > device_links_supplier_sync_state_resume() or from
> > device_links_driver_cleanup().
> >
> > Now as dev->links.defer_sync is shared between deferred_sync and the
> > transient lists used to call sync_state, the two cases can't easily be
> > distinguished when deciding who owns the reference for the device. Let'=
s
> > therefore add a separate list node, links.sync_list, for the transient
> > lists, so each node and its reference have a single owner.
> >
> > Note that, the put_device() calls are done outside device_links_lock to
> > prevent a potential deadlock, in case it triggers the release path to r=
un
> > for the device.
> >
> > Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> > ---
> >
> > Changes in v2:
> >         - Move the calls to put_device() outside of device_links_lock. =
Sashiko.
>
> Can't we just delete the device from the deferred_sync list in
> device_del()? Wouldn't that be a much simpler change?
>
> -Saravana

Thanks for the suggestion, let me have another closer look in this
regard to see if I can simplify things.

I think there are some related problems with the transient sync_list
as well, but in those cases I am more concerned about leaking device
references instead of use-after-free.

Kind regards
Uffe

>
> >
> > ---
> >  drivers/base/core.c    | 44 ++++++++++++++++++++++++++++--------------
> >  include/linux/device.h |  2 ++
> >  2 files changed, 31 insertions(+), 15 deletions(-)
> >
> > diff --git a/drivers/base/core.c b/drivers/base/core.c
> > index 44f79f427b6b..1c394714d6b1 100644
> > --- a/drivers/base/core.c
> > +++ b/drivers/base/core.c
> > @@ -1219,11 +1219,11 @@ static void __device_links_queue_sync_state(str=
uct device *dev,
> >          */
> >         dev_set_state_synced(dev);
> >
> > -       if (WARN_ON(!list_empty(&dev->links.defer_sync)))
> > +       if (WARN_ON(!list_empty(&dev->links.sync_list)))
> >                 return;
> >
> >         get_device(dev);
> > -       list_add_tail(&dev->links.defer_sync, list);
> > +       list_add_tail(&dev->links.sync_list, list);
> >  }
> >
> >  /**
> > @@ -1241,8 +1241,8 @@ static void device_links_flush_sync_list(struct l=
ist_head *list,
> >  {
> >         struct device *dev, *tmp;
> >
> > -       list_for_each_entry_safe(dev, tmp, list, links.defer_sync) {
> > -               list_del_init(&dev->links.defer_sync);
> > +       list_for_each_entry_safe(dev, tmp, list, links.sync_list) {
> > +               list_del_init(&dev->links.sync_list);
> >
> >                 if (dev !=3D dont_lock_dev)
> >                         device_lock(dev);
> > @@ -1265,7 +1265,7 @@ void device_links_supplier_sync_state_pause(void)
> >
> >  void device_links_supplier_sync_state_resume(void)
> >  {
> > -       struct device *dev, *tmp;
> > +       struct device *dev;
> >         LIST_HEAD(sync_list);
> >
> >         device_links_write_lock();
> > @@ -1274,16 +1274,20 @@ void device_links_supplier_sync_state_resume(vo=
id)
> >                 goto out;
> >         }
> >         defer_sync_state_count--;
> > -       if (defer_sync_state_count)
> > -               goto out;
> >
> > -       list_for_each_entry_safe(dev, tmp, &deferred_sync, links.defer_=
sync) {
> > -               /*
> > -                * Delete from deferred_sync list before queuing it to
> > -                * sync_list because defer_sync is used for both lists.
> > -                */
> > +        /* Stop if sync_state got paused while unlocked. */
> > +       while (!defer_sync_state_count) {
> > +               dev =3D list_first_entry_or_null(&deferred_sync, struct=
 device,
> > +                                              links.defer_sync);
> > +               if (!dev)
> > +                       break;
> > +
> >                 list_del_init(&dev->links.defer_sync);
> >                 __device_links_queue_sync_state(dev, &sync_list);
> > +
> > +               device_links_write_unlock();
> > +               put_device(dev);
> > +               device_links_write_lock();
> >         }
> >  out:
> >         device_links_write_unlock();
> > @@ -1300,8 +1304,10 @@ late_initcall(sync_state_resume_initcall);
> >
> >  static void __device_links_supplier_defer_sync(struct device *sup)
> >  {
> > -       if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(su=
p))
> > +       if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(su=
p)) {
> > +               get_device(sup);
> >                 list_add_tail(&sup->links.defer_sync, &deferred_sync);
> > +       }
> >  }
> >
> >  static void device_link_drop_managed(struct device_link *link)
> > @@ -1565,6 +1571,7 @@ void device_links_no_driver(struct device *dev)
> >  void device_links_driver_cleanup(struct device *dev)
> >  {
> >         struct device_link *link, *ln;
> > +       bool put =3D false;
> >
> >         device_links_write_lock();
> >
> > @@ -1587,10 +1594,16 @@ void device_links_driver_cleanup(struct device =
*dev)
> >                 WRITE_ONCE(link->status, DL_STATE_DORMANT);
> >         }
> >
> > -       list_del_init(&dev->links.defer_sync);
> > +       if (!list_empty(&dev->links.defer_sync)) {
> > +               list_del_init(&dev->links.defer_sync);
> > +               put =3D true;
> > +       }
> >         __device_links_no_driver(dev);
> >
> >         device_links_write_unlock();
> > +
> > +       if (put)
> > +               put_device(dev);
> >  }
> >
> >  /**
> > @@ -1867,7 +1880,7 @@ static int fw_devlink_dev_sync_state(struct devic=
e *dev, void *data)
> >         dev_warn(sup, "Timed out. Forcing sync_state()\n");
> >         dev_set_state_synced(sup);
> >         get_device(sup);
> > -       list_add_tail(&sup->links.defer_sync, data);
> > +       list_add_tail(&sup->links.sync_list, data);
> >
> >         return 0;
> >  }
> > @@ -3249,6 +3262,7 @@ void device_initialize(struct device *dev)
> >         INIT_LIST_HEAD(&dev->links.consumers);
> >         INIT_LIST_HEAD(&dev->links.suppliers);
> >         INIT_LIST_HEAD(&dev->links.defer_sync);
> > +       INIT_LIST_HEAD(&dev->links.sync_list);
> >         dev->links.status =3D DL_DEV_NO_DRIVER;
> >         dev_assign_dma_coherent(dev, dma_default_coherent);
> >         swiotlb_dev_init(dev);
> > diff --git a/include/linux/device.h b/include/linux/device.h
> > index 6b082c638d45..ba6879502b60 100644
> > --- a/include/linux/device.h
> > +++ b/include/linux/device.h
> > @@ -485,12 +485,14 @@ enum device_removable {
> >   * @suppliers: List of links to supplier devices.
> >   * @consumers: List of links to consumer devices.
> >   * @defer_sync: Hook to global list of devices that have deferred sync=
_state.
> > + * @sync_list: Hook to a transient list of devices queued for sync_sta=
te.
> >   * @status: Driver status information.
> >   */
> >  struct dev_links_info {
> >         struct list_head suppliers;
> >         struct list_head consumers;
> >         struct list_head defer_sync;
> > +       struct list_head sync_list;
> >         enum dl_dev_state status;
> >  };
> >
> > --
> > 2.43.0
> >

