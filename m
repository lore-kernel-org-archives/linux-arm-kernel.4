Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C846D606A6B8
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w1jsDQKY;
	dkim=pass (2048-bit key) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=GvWk8KWq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=79pvYwUM4T85fryZ5JSEqPEJx1jvv9zOnYbZQn2u77I=; b=w1jsDQKYWdmREiehg+X3iLFdyJ
	M16o+6ZmKa3HPaYDHPPnnFBtsuBPkcjw1P8bGMixiQcvAhKlTQQM9rX3UURW8XX0wjmBnNz1Wmiv9
	Bp/JBQfbqecQs7i6wHe13SZDJFLra6YeJmOV6O7uczVAxP2C22xMP5EUlepK4Y2O1YDcA/TzR2E2k
	/jAfQx+ok7fxGQQtw/ZLsjKV5PJo1DMSI6E3SoqgVsEzo8UfpvXG+/Qk6UbE2pKY3LtSXkcMB2sU/
	92kpOT5Iq/mULSf6A5YF7FrCWmeOiv1jeBqIplU3n8uKLxo8HZ2sk+UWCwTp/eTvK9zAJg4AR9ytD
	+KGryj9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeE7A-0000000HK0W-2YJT;
	Thu, 17 Dec 2026 16:13:56 +0000
Received: from mail-oa1-x2a.google.com ([2001:4860:4864:20::2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeE78-0000000HJxV-0UFT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:13:55 +0000
Received: by mail-oa1-x2a.google.com with SMTP id 586e51a60fabf-483a66818edso554672fac.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 08:13:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524032; cv=none;
        d=google.com; s=arc-20260327;
        b=k2Kz1/5EGvQFdgTbucpuzD1ymhwSJNJ/Fw563V0yri7APoahoK1m6QwgcxCLccFN+o
         Tbcd6qza4khXmzSPxuM4Nb3Xls34z5wFRrpLGKp0ltOncbJBUTYrWsC0QzifU2eY1ZMW
         RcXZINbc8Jp/sNf2+OMZ+hFwF1yDHvH4Tkx46n7PZ6ldefl7Tr0N7D+YHISNBffU5jsY
         yZ2ALlhiM5IX2UwfkBrgkY6nTXIuEmCMPubTRlaLI0T1vYdtOUmbYnA3UjNkd5QL+Y8E
         gwNPp5tUMlAh+y6Jm7Xp0wF1ikS5k73V8HTELQQBj64BNqGRFLnEfqN6gRy9qnmBX7Mp
         PgoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=79pvYwUM4T85fryZ5JSEqPEJx1jvv9zOnYbZQn2u77I=;
        fh=oCcLrAkEQ8uxzQRhVioxmrpdDaS9fxfJqZB7UxlsKfg=;
        b=MZvyhvR0SY5DxXNfQ0NUdUivuuI/Qjdp3RnJlcWtzU3/81xzVXM3pHkBcbLD7RIV4H
         mhi05XVhKDhn1ZV/Jp01kcfrL8+tEXtuNAt2zFWMQrxK7JT9ZCcpcb7iLyiqpQV+/j4H
         qEdq9P3l2x5J28ppVzLzw+BxIqqpfFX6YFJAEde3v94hcy22NmHmcFPGkGI1Q4ZW9so/
         UAP64W2IIa/PGFxIdZU4Ur6H7oLLyCcenxqGJ8K5jl5dgf2vvdibxWArFLsG+IkiyxOK
         y/EoM9amLpWAPmLCRqky/JOeZokCW2ZEQ3Qb3ZmkDk9Dz4T5wYHwnp0XM0pcJZK+XhgT
         NZcg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1797524032; x=1798128832; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=79pvYwUM4T85fryZ5JSEqPEJx1jvv9zOnYbZQn2u77I=;
        b=GvWk8KWqpY3AMFoRHVhkvkcTgr8HwZNFxNy1UkTuO9zZj4hQy6ZoJhGxhzPniuF0Ym
         5OUA55dKM6nLc+s/51Z3ImKvcYA7lCoWjlITxUZsCM8v0bY7SBCNSnpD3KZlVjvR2Gld
         vQLQhVAQcH/l3CCBcrzFntNHOKwpE0SV2yuOP2b9tJMu5h4iUINAyqlKmEYlxT9ZKADW
         d5sqy1pYTa2Avw9yvP/dS+rlxwg5eY179egZgQMOutEMmXEAc4omu1eYkn07Hyv3bUU9
         sAVDCaT1L/6KN//ZGAXKAO5cefhDP0eFUdR22BRq0wQAYyTuBsXUlhACLoWUKd/FOZ0T
         0TWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524032; x=1798128832;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=79pvYwUM4T85fryZ5JSEqPEJx1jvv9zOnYbZQn2u77I=;
        b=sxKpOeFHdVk8UF4cz2Dlkz+kvX1yyEImUZlXcSMgjv/eTR8kGbbQEh2lZlQibkBCx6
         gIDlrg1lj/opsbdKW15Apha5oiefI5PlK2fZTeb65lOKKNbQskfJCg7aYmB1PEJlKuRG
         Cs1m0yQrfDU7oDEtC56jMYhDRGI3lb2ujDVnPy8zGKJ9tW2N8L3EO+NSXX/MdX+AF8lc
         gLn97fZC60wkMRKY4pN+lNnBcWGzB1toYyxt6mDdBBorTbejPHO+1Geq8IhZvxiF1wNP
         BTOb9BReHIxIcDwNGPGdG3uNxYJ7VAA6m8IlYEMlcRA9LuGle6jIxIpkvEOZDX0OG7K3
         vf1w==
X-Forwarded-Encrypted: i=1; AL+hErGqE72Tchs/foVZm+9drAnWtZ6xmfkHxLq9yyVLswXbx4s3TqkXm9/opZuHFzTRjx4gAc6AfuHmT4k97/bScTUi@lists.infradead.org
X-Gm-Message-State: AB4q+uHgeBpCiDI0GgcVRtjTJJQV2fMODUtJVf4c7bojYK9UEJGdEf85
	uBBNOQZB81RJrKaMTWCWIMgB/tn3erx+jnB3fYQDg7PIPFgO8Ly065d1ud8Gr/BSRRJjpet/rjq
	7siKseRqNUxH+2uzhvxXDnqaKU1WjcDJXYYvyEkwrfQ==
X-Gm-Gg: AZFdTZdrqJAgHbOjNDfvFWsQMRaIZm0kprEK2WcyYdN9RBlGX5hT+fgOo9jhOAIdIJa
	zkXvAmaeUnDBAM3qCqS9xnZN55wr/lmoKX9dNrrCiKOWh6Y2vTCOEomzZwg7iOCSBH14XTnxtBC
	qStlzeZQnZ/KzQMQzTChUA7n/ti6twOYP5zGcuVVliVSZzGjkIeCChup2rmmhD5mAtDeGR1bunl
	a2ahPL2XX8IPJSWl+3NfPmrK+ujXjooghhOXog5AYfCi7IYMCuLmsIOZWbf1BZNhTmQn9Qwnmoq
	E5icUySURrZHhlZfMq1sh/pMGzgL2aHYYeuRo/XmUHbYPLmabQIXnOXLufPy5U4XAR0Poa2ko3y
	YDXCUm1+wLvwBnFFDPnfrp3lDWmVQVgIIwkF8bXIDcFzTT36QtQn+fg6Rj7vFxH1c1zliMWL0kz
	WqOdqdK8ih1W+swEmIWkGpuk4o3MR4C+NHhP3+EJduHGh02NHpaDH2mkEw7Ks/E5yXj7AY0FHfB
	1w=
X-Received: by 2002:a05:6870:b3e3:b0:4a6:a925:e13 with SMTP id
 586e51a60fabf-50c8c1a8f3emr1864545fac.14.1797524031697; Thu, 17 Dec 2026
 08:13:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214171834.68328-1-0xbeac@gmail.com>
In-Reply-To: <20261214171834.68328-1-0xbeac@gmail.com>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Thu, 17 Dec 2026 16:13:35 +0000
X-Gm-Features: Aa3M54prDSuFJ_EJJ8TEIC7fbU-ssOUt_gCudnnLIVa-wE9iDrJlJWadmrns8OM
Message-ID: <CAPY8ntCxu_O4XfTt8nv6bC3zD8-axsLG8o0uE2MPPaZO63=TrQ@mail.gmail.com>
Subject: Re: [PATCH] media: bcm2835-unicam: Fix refcount underflow and double
 DMA free
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, Dawei Feng <dawei.feng@seu.edu.cn>, 
	bcm-kernel-feedback-list@broadcom.com, linux-media@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_081354_236348_3A9B1C21 
X-CRM114-Status: GOOD (  27.01  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yuansheng

On Mon, 14 Dec 2026 at 17:18, Yuansheng Yang <0xbeac@gmail.com> wrote:
>
> unicam_async_complete() does not take a reference on struct unicam_device,
> yet its unregister error path calls unicam_put(unicam) after
> unicam_unregister_nodes(). Dropping the baseline reference acquired in
> unicam_probe() frees unicam prematurely while the async notifier and
> platform device remain active, causing immediate use-after-free accesses
> in async unbind and unicam_remove():
>
>   BUG: KASAN: slab-use-after-free in __v4l2_async_register_subdev
>   Read of size 8
>   Call Trace:
>    __v4l2_async_register_subdev
>    v4l2_async_nf_try_complete

Agreed should "unicam_register_node(unicam, UNICAM_IMAGE_NODE);" fail,
but not if "unicam_register_node(unicam, UNICAM_METADATA_NODE);"
fails, which uses the same "unregister:" label.

Based on a relatively quick reading, the unicam_put should be in the
"if (node->registered)" conditional of unicam_unregister_nodes. That
then balances the unicam_get in unicam_register_node succeeding.

> In addition, both unicam_register_node() on video registration failure and
> unicam_unregister_nodes() call dma_free_coherent() on
> node->dummy_buf_cpu_addr without clearing it to NULL, leading to a second
> free when unicam_unregister_nodes() or unicam_remove() runs:
>
>   DMA-API: device driver tries to free DMA memory it has not allocated
>   Call Trace:
>    check_unmap
>    debug_dma_free_coherent
>    unicam_unregister_nodes
>    unicam_async_complete

Separate patch please.

> Remove the unbalanced unicam_put(unicam) from unicam_async_complete() and
> reset node->dummy_buf_cpu_addr to NULL whenever it is freed.

There's no need to describe the patch changes seeing as they are
inherently linked with the commit text.

> An earlier unmerged patch addressed only the dummy buffer double-free;
> this patch retains that fix and also removes the extra unicam_put() on
> the unicam_async_complete() error path.

This is irrelevant for the commit text. Drop, or put after the ---.

Thanks
  Dave

> Fixes: 392cd78d495f ("media: bcm2835-unicam: Add support for CCP2/CSI2 camera interface")
> Link: https://lore.kernel.org/all/20260515152529.1007540-1-dawei.feng@seu.edu.cn/
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
> ---
> Notes:
>   Compile-tested with `make W=1 drivers/media/platform/broadcom/bcm2835-unicam.o`
>   (0 warnings). Reproduced the DMA-API double free and KASAN UAF in
>   QEMU/KASAN using a DT overlay and kprobe failure on unicam-embedded,
>   and verified 10/10 iterations pass cleanly with this fix.
>  drivers/media/platform/broadcom/bcm2835-unicam.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/platform/broadcom/bcm2835-unicam.c b/drivers/media/platform/broadcom/bcm2835-unicam.c
> index e7c708cdd7f..2832fce0ff5 100644
> --- a/drivers/media/platform/broadcom/bcm2835-unicam.c
> +++ b/drivers/media/platform/broadcom/bcm2835-unicam.c
> @@ -2362,6 +2362,7 @@ static int unicam_register_node(struct unicam_device *unicam,
>         dma_free_coherent(unicam->dev, node->dummy_buf.size,
>                           node->dummy_buf_cpu_addr,
>                           node->dummy_buf.dma_addr);
> +       node->dummy_buf_cpu_addr = NULL;
>  err_entity_cleanup:
>         media_entity_cleanup(&vdev->entity);
>  err_unicam_put:
> @@ -2381,10 +2382,12 @@ static void unicam_unregister_nodes(struct unicam_device *unicam)
>                         node->registered = false;
>                 }
>
> -               if (node->dummy_buf_cpu_addr)
> +               if (node->dummy_buf_cpu_addr) {
>                         dma_free_coherent(unicam->dev, node->dummy_buf.size,
>                                           node->dummy_buf_cpu_addr,
>                                           node->dummy_buf.dma_addr);
> +                       node->dummy_buf_cpu_addr = NULL;
> +               }
>         }
>  }
>
> @@ -2510,7 +2513,6 @@ static int unicam_async_complete(struct v4l2_async_notifier *notifier)
>
>  unregister:
>         unicam_unregister_nodes(unicam);
> -       unicam_put(unicam);
>
>         return ret;
>  }
> --
> 2.53.0
>

