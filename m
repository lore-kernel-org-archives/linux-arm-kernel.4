Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24AF606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 18:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oYtL2VPr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0XD8sVm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XGEmIQoRMuuFt4Bk0SpoELG15cvThr6gHcmMdevSbwA=; b=oYtL2VPras8PQW
	zpwMZrm9UCLVhb8SDvEa8ZQrJy9LMzFGvFCYHYpDlLDgXhhz7OymRHwkNGCcQ277gsoVnv9QStoOK
	FEnYn0Oq3j+NM7IJ12gAnd3cSJDLM1qEei56J1OmShbT/aU3yuCkkIXyoh/DoFbz4NWwFFmQ+U8Tp
	pe14ti94foy1jp4bjiyDbA8+CBlQ8FuLRlUNoxEux8k8hCJS2GlSMxT0e9RGxnOLUUD1QwrRIrt3F
	hyAHgI58fybzD6R9ehiMdTt2gpWCnMC9JFQBuy3qd0Ld96+y0U0IoKLoMGRkGJ2OVESjg/mS+3t97
	ugal7AjNBx1SYd7yPsRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZY9P-00000001BSb-3M2M;
	Fri, 04 Dec 2026 18:36:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZY8L-00000001BMO-3avX
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 18:36:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4323B46248
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 18:35:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 220C81F00A20
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 18:35:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796409349;
	bh=XGEmIQoRMuuFt4Bk0SpoELG15cvThr6gHcmMdevSbwA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Y0XD8sVme6Curtcjz/ycvRreNsn9yjuzgd2ssLXdm2ghgTFdNjx4JF2sUXu9R83C7
	 P7l+jkFPkYGV+MS+478C6fTJCCxTZj4o35m66z7d2HmL86AQgUzx6XWcPxVBzbazDg
	 mPxkGo2ZSnEmrQSbeQP+MCiT6V9G3alFGWPtl8GHDPX/KVe0xs3DjxQjSbwDjRwuGr
	 xvRQe0QjCSTwQBE7gCXJmJOkRctBmqAY1pOxTiC09DHna8/kJd37oqSmo06kzprfjU
	 QhQmVvHej8eFCl6WjU+RKm5eObKz0s6OPVboZ2KAoqYBsE9jMW9B9ZTAh7mgtb/niF
	 nK3C88/Z44sxQ==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c10dc41270so1360612e87.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 10:35:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGqjG0XW21chCROwKP5jGz8AirxMIuha0sCiN3RwzMhfzE7iXCg/0yV6gs4KmvSUIjcsLuwak9im66dYaxS+LfJ@lists.infradead.org
X-Gm-Message-State: APuU4Z/YEssW3qGBSwsC/oFyX6yyGmK+m/JjhMzJyGj8GEmjBNKwsSdP
	wMiCOXX83uWvQezuJJj2UDITc4qXU6ULM9gEo6xaJ1OOlLVAqR+TcG+cGKj9lF1oPd9TQV8A2z6
	zhxyEu5XQywGXYRusr0g2V0/YuKh1UUU=
X-Received: by 2002:a05:6512:3b23:b0:5c3:182f:bac9 with SMTP id
 2adb3069b0e04-5c385ee868dmr787456e87.0.1796409347574; Fri, 04 Dec 2026
 10:35:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-2-7e854fe7aecd@kernel.org>
In-Reply-To: <20261130-acpi-static-table-irq-probe-defer-v2-2-7e854fe7aecd@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 19:35:34 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0j1CumCEoMUFzo6YJA2R_fO1TRxRg2d==JmYY7z9fBafA@mail.gmail.com>
X-Gm-Features: Aa3M54o3STvVJ5pOOY4VT55rx9Tsyd34ByU4feRihlNdWQJ7BqTCo7v9ZF-nvrM
Message-ID: <CAJZ5v0j1CumCEoMUFzo6YJA2R_fO1TRxRg2d==JmYY7z9fBafA@mail.gmail.com>
Subject: Re: [PATCH RFC v2 2/9] ACPI: Introduce IRQ methods for static fwnodes
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Danilo Krummrich <dakr@kernel.org>, Hanjun Guo <guohanjun@huawei.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Leo Yan <leo.yan@arm.com>, linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev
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

On Mon, Nov 30, 2026 at 9:55=E2=80=AFAM Lorenzo Pieralisi <lpieralisi@kerne=
l.org> wrote:
>
> To describe and map GSIs for firmware nodes created out of ACPI static
> table entries in a uniform way later than at static tables parsing time,
> it is required to store GSI data (number, trigger/polarity and name) in
> the ACPI static fwnode for late retrieval.
>
> Define an ACPI static fwnode structure and add to it data that can store
> GSI number/flag/names to describe GSIs and their trigger mode/polarity,
> and implement irq_get()/property_read_string_array() callbacks for static
> fwnodes so that core code can retrieve and map IRQs for ACPI static fwnod=
es
> in standard manner.
>
> Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> ---
> Cc: Bartosz Golaszewski <brgl@kernel.org>
> Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> Cc: "Rafael J. Wysocki" <rafael@kernel.org>
> ---
>  drivers/acpi/property.c | 41 ++++++++++++++++++++++++++++-
>  include/linux/acpi.h    | 68 +++++++++++++++++++++++++++++++++++++++++++=
------
>  2 files changed, 100 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/acpi/property.c b/drivers/acpi/property.c
> index 8ee5a1f0eb48..4df29c725e44 100644
> --- a/drivers/acpi/property.c
> +++ b/drivers/acpi/property.c
> @@ -1766,7 +1766,46 @@ static int acpi_fwnode_irq_get(const struct fwnode=
_handle *fwnode,
>
>  DECLARE_ACPI_FWNODE_OPS(acpi_device_fwnode_ops);
>  DECLARE_ACPI_FWNODE_OPS(acpi_data_fwnode_ops);
> -const struct fwnode_operations acpi_static_fwnode_ops;
> +
> +static int acpi_static_fwnode_read_string_array(const struct fwnode_hand=
le *fwnode,
> +                                               const char *propname,
> +                                               const char **val, size_t =
nval)
> +{
> +       const struct acpi_static_fwnode *node =3D container_of(fwnode,
> +                                               struct acpi_static_fwnode=
, fwnode);
> +       unsigned int i;
> +
> +       if (strcmp(propname, "interrupt-names") || !node->irq_count || !n=
ode->irqs[0].name)
> +               return -EINVAL;
> +
> +       if (!val)
> +               return node->irq_count;
> +
> +       nval =3D min_t(size_t, nval, node->irq_count);
> +
> +       for (i =3D 0; i < nval; i++)
> +               val[i] =3D node->irqs[i].name;
> +
> +       return nval;
> +}
> +
> +int acpi_static_fwnode_irq_get(const struct fwnode_handle *fwnode, unsig=
ned int index)
> +{
> +       const struct acpi_static_fwnode *node =3D container_of(fwnode,
> +                                               struct acpi_static_fwnode=
, fwnode);
> +       const struct acpi_static_irq *irq;
> +
> +       if (index >=3D node->irq_count)
> +               return -ENXIO;
> +
> +       irq =3D &node->irqs[index];
> +       return acpi_register_gsi(NULL, irq->gsi, irq->trigger, irq->polar=
ity);
> +}
> +
> +const struct fwnode_operations acpi_static_fwnode_ops =3D {
> +       .property_read_string_array =3D acpi_static_fwnode_read_string_ar=
ray,
> +       .irq_get =3D acpi_static_fwnode_irq_get,
> +};
>
>  bool is_acpi_device_node(const struct fwnode_handle *fwnode)
>  {
> diff --git a/include/linux/acpi.h b/include/linux/acpi.h
> index 9d3f039ebd94..8a4d218841c2 100644
> --- a/include/linux/acpi.h
> +++ b/include/linux/acpi.h
> @@ -64,17 +64,58 @@ static inline acpi_handle acpi_device_handle(struct a=
cpi_device *adev)
>  #define ACPI_HANDLE_FWNODE(fwnode)     \
>                                 acpi_device_handle(to_acpi_device_node(fw=
node))
>
> -static inline struct fwnode_handle *acpi_alloc_fwnode_static(void)
> -{
> -       struct fwnode_handle *fwnode;
>
> -       fwnode =3D kzalloc_obj(struct fwnode_handle);
> -       if (!fwnode)
> +struct acpi_static_irq {
> +       u32 gsi;
> +       u8 trigger;
> +       u8 polarity;
> +       const char *name;
> +};
> +
> +struct acpi_static_fwnode {
> +       struct fwnode_handle fwnode;
> +       unsigned int irq_count;
> +       unsigned int nr_irqs;

Or irqs_size.

> +       struct acpi_static_irq irqs[];

And is a __counted_by annotation missing?

> +};
> +
> +int acpi_static_fwnode_irq_get(const struct fwnode_handle *fwnode,
> +                              unsigned int index);
> +
> +static inline struct fwnode_handle *acpi_alloc_fwnode_static_irqs(unsign=
ed int nr_irqs)
> +{
> +       struct acpi_static_fwnode *node;
> +
> +       node =3D kzalloc(struct_size(node, irqs, nr_irqs), GFP_KERNEL);
> +       if (!node)
>                 return NULL;
>
> -       fwnode_init(fwnode, &acpi_static_fwnode_ops);
> +       fwnode_init(&node->fwnode, &acpi_static_fwnode_ops);
> +       node->nr_irqs =3D nr_irqs;
>
> -       return fwnode;
> +       return &node->fwnode;
> +}
> +
> +static inline struct fwnode_handle *acpi_alloc_fwnode_static(void)
> +{
> +       return acpi_alloc_fwnode_static_irqs(0);
> +}
> +
> +static inline void acpi_static_fwnode_add_irq(struct fwnode_handle *fwno=
de,
> +                                             u32 gsi, u8 trigger, u8 pol=
arity,
> +                                             const char *name)
> +{
> +       struct acpi_static_fwnode *node =3D container_of(fwnode,
> +                                         struct acpi_static_fwnode, fwno=
de);
> +       struct acpi_static_irq *irq;
> +
> +       if (WARN_ON(node->irq_count >=3D node->nr_irqs))
> +               return;
> +       irq =3D &node->irqs[node->irq_count++];
> +       irq->gsi =3D gsi;
> +       irq->trigger =3D trigger;
> +       irq->polarity =3D polarity;
> +       irq->name =3D name;
>  }
>
>  static inline void acpi_free_fwnode_static(struct fwnode_handle *fwnode)
> @@ -82,7 +123,7 @@ static inline void acpi_free_fwnode_static(struct fwno=
de_handle *fwnode)
>         if (WARN_ON(!is_acpi_static_node(fwnode)))
>                 return;
>
> -       kfree(fwnode);
> +       kfree(container_of(fwnode, struct acpi_static_fwnode, fwnode));
>  }
>
>  static inline bool has_acpi_companion(struct device *dev)
> @@ -890,6 +931,17 @@ static inline bool is_acpi_device_node(const struct =
fwnode_handle *fwnode)
>         return false;
>  }
>
> +static inline bool is_acpi_static_node(const struct fwnode_handle *fwnod=
e)
> +{
> +       return false;
> +}
> +
> +static inline int acpi_static_fwnode_irq_get(const struct fwnode_handle =
*fwnode,
> +                                            unsigned int index)
> +{
> +       return -ENXIO;
> +}
> +
>  static inline struct acpi_device *to_acpi_device_node(const struct fwnod=
e_handle *fwnode)
>  {
>         return NULL;
>
> --
> 2.53.0
>

