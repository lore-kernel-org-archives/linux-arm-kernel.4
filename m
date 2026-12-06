Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B15606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 02:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ELoQ3kpG;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=tWGhKUM1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qA7LHjIPNQnEV49v2KWBhCjoXiJfLGpag32rhrsaceE=; b=ELoQ3kpGEjPP5TCcjDMSrDN5ch
	XmZU+LjJmG3a7Ji1iteL/qsgBY5wiS/YqF8o4K7d2onyQUTJ+nYAu8SHEzvtaN5JnKHrqMU57Dn1e
	FGAKeyYC5uJcQHYzeNKPoBm95/XJeLfrY2/daiaJrpT4CZ8WHp48lqoVlCHMmNTBnyJiEpbM50ea+
	Lx/tQzCvQYKL9l5Bi9mmO6qVV6XfFK5pie55ovfAUUFmWLz9aJ+pEVvudNPn08stbrY2hJ+EmlWdH
	NOM0F7gAa2p9zy9qevMP2Vdfi9+yf0rtP7GyoI7SSo+Km/Dt5tX5y+KOPu8Qxjnsiw4RTnLweUL6M
	4SWOHhhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2H3-000000038yk-21fG;
	Sun, 06 Dec 2026 02:46:49 +0000
Received: from xs1.mindbit.ro ([80.86.107.70] helo=mail.mindbit.ro)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2Gz-000000038yB-3hXN
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 02:46:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796525198;
	bh=jUHpcopyChQZuMO1/BsgOLaNdvnwS104Ysy9ZunXuP0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=tWGhKUM15IbKZmT1ZyFMobHzPofXD48tOWrKARditzIOfe3AyXN/lReUTyz40X9hj
	 WFjgI8mIqXxjvlTnXgs6RFQdL963U3JkpTSU5SuNdLaIcX3/pyLzQ9Xc9aG1iXgZtF
	 L3CNx/TQi9BllIJ44BWCN48hV04UoUjVVgp7nkM2hrOcO62lTA6FAoNC4lR+i0wr5p
	 QqnhSEzg/gOxyB/LwV51DpN3XQD87J9ebZF96AKeSDIQZCzE60unPeCx5v32u5xEM0
	 /07ym72Ofkeui5AuHYaNPQxIpGg0D3eXoU4hTVn9Y3B6z2S76U1P1WYuPGQNNS6rjK
	 pT4TNLb2I4J8g==
Received: from [172.16.1.1] (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 256901C00FA;
	Sun, 06 Dec 2026 04:46:37 +0200 (EET)
Message-ID: <c9a846f8146ac412f1c3033bd3f6b5be6f04023a.camel@rendec.net>
Subject: Re: [PATCH] irqchip/bcm7038-l1: Fix potential stale handlers on
 probe failure
From: Radu Rendec <radu@rendec.net>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
 florian.fainelli@broadcom.com, 	tglx@kernel.org
Cc: bcm-kernel-feedback-list@broadcom.com, cernekee@gmail.com, 
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Date: Sat, 05 Dec 2026 21:46:35 -0500
In-Reply-To: <20261202-85cdeb22ca-irqchip-bcm7038@mail.sdu.edu.cn>
References: <20261202-85cdeb22ca-irqchip-bcm7038@mail.sdu.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_184646_120169_AC2D8E76 
X-CRM114-Status: GOOD (  13.53  )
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-02 at 19:29 +0800, Guangshuo Li wrote:
> IRQ-domain creation can fail after the per-CPU parent handlers have been
> installed. Freeing the controller without clearing those handlers leaves
> them referencing freed storage.
>=20
> Track each installed parent IRQ and detach its handler before releasing
> the controller. Also unwind partially initialized CPU resources.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: 5f7f0317ed28 ("IRQCHIP: Add new driver for BCM7038-style level 1 i=
nterrupt controllers")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
> =C2=A0drivers/irqchip/irq-bcm7038-l1.c | 12 ++++++++++--
> =C2=A01 file changed, 10 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/irqchip/irq-bcm7038-l1.c b/drivers/irqchip/irq-bcm70=
38-l1.c
> index 54a8557ef557..5cf1fd8e8b3b 100644
> --- a/drivers/irqchip/irq-bcm7038-l1.c
> +++ b/drivers/irqchip/irq-bcm7038-l1.c
> @@ -48,6 +48,7 @@ struct bcm7038_l1_chip {
> =C2=A0};
> =C2=A0
> =C2=A0struct bcm7038_l1_cpu {
> +	unsigned int		parent_irq;
> =C2=A0	void __iomem		*map_base;
> =C2=A0	u32			mask_cache[];
> =C2=A0};
> @@ -267,6 +268,7 @@ static int bcm7038_l1_init_one(struct device_node *dn=
, unsigned int idx,
> =C2=A0	if (of_property_read_bool(dn, "brcm,irq-can-wake"))
> =C2=A0		enable_irq_wake(parent_irq);
> =C2=A0
> +	cpu->parent_irq =3D parent_irq;
> =C2=A0	irq_set_chained_handler_and_data(parent_irq, bcm7038_l1_irq_handle=
,
> =C2=A0					 intc);
> =C2=A0
> @@ -408,7 +410,7 @@ static int bcm7038_l1_probe(struct platform_device *p=
dev, struct device_node *pa
> =C2=A0			if (idx)
> =C2=A0				break;
> =C2=A0			pr_err("failed to remap intc L1 registers\n");
> -			goto out_free;
> +			goto out_unmap;
> =C2=A0		}
> =C2=A0	}
> =C2=A0
> @@ -440,12 +442,18 @@ static int bcm7038_l1_probe(struct platform_device =
*pdev, struct device_node *pa
> =C2=A0		struct bcm7038_l1_cpu *cpu =3D intc->cpus[idx];
> =C2=A0
> =C2=A0		if (cpu) {
> +			if (cpu->parent_irq) {
> +				irq_set_chained_handler_and_data(cpu->parent_irq, NULL, NULL);
> +				synchronize_irq(cpu->parent_irq);
> +				if (of_property_read_bool(dn, "brcm,irq-can-wake"))
> +					disable_irq_wake(cpu->parent_irq);
> +				irq_dispose_mapping(cpu->parent_irq);
> +			}
> =C2=A0			if (cpu->map_base)
> =C2=A0				iounmap(cpu->map_base);
> =C2=A0			kfree(cpu);
> =C2=A0		}
> =C2=A0	}
> -out_free:
> =C2=A0	kfree(intc);
> =C2=A0	return ret;
> =C2=A0}
>=20
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

Reviewed-by: Radu Rendec <radu@rendec.net>

