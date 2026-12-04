Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358E5606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 07:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aCF7U73h;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmp8DYd4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5Y9rnHahapqeXytgd75tFY/ImRHr8YeFOFIUu8q1AKc=; b=aCF7U73hRmzU5x
	F5rwAj3V+1cY9l8RCD+iBQDyzeUeoL9g9ACR3V9v3gsOU2JixnVuc1RXkOwu0VXUIfzFS8hiIAh/D
	F1CIx8tVbZaQw/RQAHqxbrnDt9jUyutTjTTnEYkc5ThwUt1pj3lfqHS0lAqCbeY+n6Mjk4SHfxumy
	6HeY3XqAy+vkXfiz/BjueKe1A2nEnCYN3hpSVOPpzf4cBlsO4v2mahhT/d20jZ+hmWvtkDDVbylxl
	4mjCNZZ1DiAaDuv/+JDHtsAYPdS3ki/CnsrQiQeuBnXAVA930R8LVld/Q9F31pEadbSTLr6jou1gK
	N9j+zhIy9SOI85/bfeTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNtB-0000000GzON-29Ej;
	Fri, 04 Dec 2026 07:39:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNt8-0000000GzMv-1rN3
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 07:39:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 86440622D0
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 07:39:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FA4C1F00935
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 07:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369965;
	bh=5Y9rnHahapqeXytgd75tFY/ImRHr8YeFOFIUu8q1AKc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cmp8DYd4IT1lfsBZWFC7vit7Gc4k0mrO7zlij4L2W6oh+kDWsN10BB3ntzPImZJXv
	 ERJcXgfeHE+cqYzfu+ljH3b60rnchYXBgpvcZKcOh94GL8xbZ33YonZYmF/RrTbWY1
	 Rv82uuUNrFO/gCHxKMY6wetG1NoftPVWk2nNVGZYCREksBnSWvL8l8NgMkzELCK0TX
	 E3Fgfq5CqAQmbZWuXrVJ/QsyihyY/iC780UeT3T1feJBtgjFYRa+tMMazapOTXUEeH
	 PTUyIyteV+980bv4vVUPctMMr5Z3xdb/w6icxUgGNFDUf/MExN+cBl0dyVi42gg0ps
	 7crq2iqqBvdHA==
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso736933a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 23:39:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEf3HC/MU5BCQ6Ru3YHdZz9AOtMDPAT0yLBE7+FeTbdXclr7OBnVjAAtt6PeE+a859PVLsRUTotgkVmNtiNpeE4@lists.infradead.org
X-Gm-Message-State: APuU4Z+J8pPIoEpQfbeqXtvRo9eLjlhXdldoaNLu0ufouYeGH/+1ygyv
	3+VUwSRKyHPvimLQtE0Ko7u0VZuO+4HhkblovMwSpzT6TVDv6EO9hLAfiyv+EzekufQCJLqxMWa
	qROH6/RlM0ct691G4pyhNWF3TbNEuhyI=
X-Received: by 2002:a05:6402:1ec8:b0:6b4:86e1:cc67 with SMTP id
 4fb4d7f45d1cf-6bcc1c0cd66mr601674a12.27.1796369964135; Thu, 03 Dec 2026
 23:39:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
From: Saravana Kannan <saravanak@kernel.org>
Date: Thu, 3 Dec 2026 23:39:12 -0800
X-Gmail-Original-Message-ID: <CACRMN=d7x2jO28Z+96jxtNkB_MGA2-76=C+XUPDi=X3zJhJvJA@mail.gmail.com>
X-Gm-Features: Aa3M54q9qqImRXPdO6jA6_E32YAFimJ5AZrSLN9k4_puGJqnYoHfZcv3IQ8yJF0
Message-ID: <CACRMN=d7x2jO28Z+96jxtNkB_MGA2-76=C+XUPDi=X3zJhJvJA@mail.gmail.com>
Subject: Re: [PATCH] driver core: fw_devlink: Print supplier's OF node for a
 pending sync_state
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, driver-core@lists.linux.dev, 
	Geert Uytterhoeven <geert@kernel.org>, linux-pm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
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

On Thu, Dec 3, 2026 at 9:04=E2=80=AFAM Ulf Hansson <ulf.hansson@oss.qualcom=
m.com> wrote:
>
> The current message that is printed when a supplier is waiting for a
> pending consumer may in some cases be misleading. More precisely, when a
> supplier represents multiple providers that share the same OF node, one
> expects that it's the provider's device name that is printed, rather than
> the supplier's device name.
>
> Unfortunately fixing this accordingly isn't straightforward, as we don't
> have access to the provider's device at this point. Instead, let's improv=
e
> the situation by printing the name and the unit address for the supplier'=
s
> OF node, as it's a better indication for where the consumer belongs to.
>
> Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> ---
>  drivers/base/core.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index 44f79f427b6b..4737a6b2de86 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c
> @@ -1856,8 +1856,12 @@ static int fw_devlink_dev_sync_state(struct device=
 *dev, void *data)
>                 return 0;
>
>         if (fw_devlink_sync_state =3D=3D FW_DEVLINK_SYNC_STATE_STRICT) {
> -               dev_info(sup, "sync_state() pending due to %s\n",
> -                        dev_name(link->consumer));
> +               if (sup->of_node)
> +                       pr_info("%pOFP: sync_state() pending due to %s\n"=
,
> +                               sup->of_node, dev_name(link->consumer));

Can you please check for fwnode instead and use the corresponding %p
printk format?

Once that's fixed:
Reviewed-by: Saravana Kannan <saravanak@kernel.org>

Thanks,
Saravana


> +               else
> +                       dev_info(sup, "sync_state() pending due to %s\n",
> +                                dev_name(link->consumer));
>                 return 0;
>         }
>
> --
> 2.43.0
>

