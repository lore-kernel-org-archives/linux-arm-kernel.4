Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAA6606A6A2
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cEH8+8Qq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hoqg77Ip
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vJtJ6tklazZM687T7KFSaYPedtdquosK5RMknINvsQo=; b=cEH8+8QqH2m6GA
	SXQpKn4QqYhiAP+6LD6zKj5lGPOC0A4QapijDaM5tVrAtiYFHD/CPfIB7C+7tI9izsD6q62Dsi/CT
	aoA4lbF6PWHrJILOFob0aGEJY5/F9PGRvzYYAhBTE8alZAF1Ygy/UYz8nUVql5goGNPJRqmtjziyl
	TGEscIbZZ6Pfy7gO3gEMjM61RCMY/HaOgeGsOy8A4Vu1fIX89RcEw7NrHQgAza6COoBu8f29tW3wr
	IaAoYAOv8LmSMzFeGTDrkmvHRFCeFrDeeoJRODMgn+AsbvSpWg6B74gi2Rkb6EI99dLP0mQ5eFvqn
	TFE9jnQj5kXjD8NWV7MA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawSy-00000009HMR-2pnJ;
	Tue, 08 Dec 2026 14:46:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawSx-00000009HM3-1VGF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:46:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CBBDD405A4;
	Tue,  8 Dec 2026 14:46:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 382ED1F00936;
	Tue,  8 Dec 2026 14:46:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741210;
	bh=vJtJ6tklazZM687T7KFSaYPedtdquosK5RMknINvsQo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hoqg77IpZeSTd5NaoR/0N1L6/rHdWfxVDwQ9DaGHvErS2DJjcZP25ytG9ZY01i6VL
	 FOrvI3CIjvspaJdByLqtRDehRO7AoibWGvlKCvwn9VJ2eMYb5RsH29JCo9cC7CnhT4
	 35+IH+2Gm13hkSPyZqSD6nDGlBbyaxzKcG8xglKQVw0nwbJjzrr5OePwtONyRHfwYu
	 qc0HkAS/ael3/7qUWUqEp0ONWK8qGSfSDyPrzS5bnHV3O8Ladihp5JBbhsC64Q/7J+
	 QBVHd001OyAbha9e7+XQXuE6udeBAMBPbk+FVdJtyuypcEpjskxUaE6ocvREVCZBGD
	 qz8E2cb9DMf4w==
Message-ID: <e6e55850-ac73-48ee-ab2c-2d9595ffb309@kernel.org>
Date: Tue, 8 Dec 2026 15:46:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] soc: fsl: qbman: fix OF node leak in
 qbman_init_private_mem()
To: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>, Li Yang <leoyang.li@nxp.com>
Cc: Roy Pledge <Roy.Pledge@nxp.com>, linuxppc-dev@lists.ozlabs.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261130042454.1862-1-zhaofeng2@cmss.chinamobile.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261130042454.1862-1-zhaofeng2@cmss.chinamobile.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Le 30/11/2026 à 05:24, zhaofeng2 a écrit :

> From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
> 
> qbman_init_private_mem() obtains a reference to the reserved-memory
> node via of_parse_phandle() (falling back to
> of_find_compatible_node()), but never releases it: the
> of_reserved_mem_lookup() failure path, all the reg-property
> insertion error paths and the successful return all leak the
> reference.
> 
> Converge the failure paths on a common out_put label that drops the
> reference, and let the successful path fall through to the same
> cleanup.
> 
> Fixes: 42d0349784c7 ("soc/fsl/qbman: Add common routine for QBMan private allocations")
> Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

This patch doesn't apply on v7.4-rc1. If your patch is still needed 
please rebase and resend.

$b4 shazam -l 20261130042454.1862-1-zhaofeng2@cmss.chinamobile.com
Grabbing thread from 
lore.kernel.org/all/20261130042454.1862-1-zhaofeng2@cmss.chinamobile.com/t.mbox.gz
Checking for newer revisions
Grabbing search results from lore.kernel.org
Analyzing 1 messages in the thread
Checking attestation on all messages, may take a moment...
---
   ✗ [PATCH] soc: fsl: qbman: fix OF node leak in qbman_init_private_mem()
     + Link: 
https://lore.kernel.org/r/20261130042454.1862-1-zhaofeng2@cmss.chinamobile.com
   ---
   ✗ BADSIG: DKIM/cmss.chinamobile.com
---
Total patches: 1
---
Applying: soc: fsl: qbman: fix OF node leak in qbman_init_private_mem()
Patch failed at 0001 soc: fsl: qbman: fix OF node leak in 
qbman_init_private_mem()
error: patch failed: drivers/soc/fsl/qbman/dpaa_sys.c:70
error: drivers/soc/fsl/qbman/dpaa_sys.c: patch does not apply



> ---
> Verified against current upstream master.  Leak found by code
> inspection (OF reference-counting audit of qbman_init_private_mem()).
> 
>   drivers/soc/fsl/qbman/dpaa_sys.c | 29 ++++++++++++++++++++---------
>   1 file changed, 19 insertions(+), 10 deletions(-)
> 
> --- a/drivers/soc/fsl/qbman/dpaa_sys.c
> +++ b/drivers/soc/fsl/qbman/dpaa_sys.c
> @@ -39,7 +39,7 @@
>   {
>          struct device_node *mem_node;
>          struct reserved_mem *rmem;
> -       int err;
> +       int err = 0;
>          __be32 *res_array;
> 
>          mem_node = of_parse_phandle(dev->of_node, "memory-region", idx);
> @@ -55,7 +55,8 @@
>          rmem = of_reserved_mem_lookup(mem_node);
>          if (!rmem) {
>                  dev_err(dev, "of_reserved_mem_lookup() returned NULL\n");
> -               return -ENODEV;
> +               err = -ENODEV;
> +               goto out_put;
>          }
>          *addr = rmem->base;
>          *size = rmem->size;
> @@ -70,24 +71,32 @@
>                  struct property *prop;
> 
>                  prop = devm_kzalloc_obj(dev, *prop);
> -               if (!prop)
> -                       return -ENOMEM;
> +               if (!prop) {
> +                       err = -ENOMEM;
> +                       goto out_put;
> +               }
>                  prop->value = res_array = devm_kzalloc(dev, sizeof(__be32) * 4,
>                                                         GFP_KERNEL);
> -               if (!prop->value)
> -                       return -ENOMEM;
> +               if (!prop->value) {
> +                       err = -ENOMEM;
> +                       goto out_put;
> +               }
>                  res_array[0] = cpu_to_be32(upper_32_bits(*addr));
>                  res_array[1] = cpu_to_be32(lower_32_bits(*addr));
>                  res_array[2] = cpu_to_be32(upper_32_bits(*size));
>                  res_array[3] = cpu_to_be32(lower_32_bits(*size));
>                  prop->length = sizeof(__be32) * 4;
>                  prop->name = devm_kstrdup(dev, "reg", GFP_KERNEL);
> -               if (!prop->name)
> -                       return -ENOMEM;
> +               if (!prop->name) {
> +                       err = -ENOMEM;
> +                       goto out_put;
> +               }
>                  err = of_add_property(mem_node, prop);
>                  if (err)
> -                       return err;
> +                       goto out_put;
>          }
> 
> -       return 0;
> +out_put:
> +       of_node_put(mem_node);
> +       return err;
>   }
> 
> 
> 


