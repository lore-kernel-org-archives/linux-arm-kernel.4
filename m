Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED68D606A321
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 23:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uomNo7lq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElNn6qxA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZvM09TiSOn3W01OYRhL5piYyNnh0Fys1TrUDK9bJrgQ=; b=uomNo7lqtj4NLVNJ4VGuqt624S
	Xr10lsL3qOTOfvRhhf463dnDzBm+Nj4SpfPcYTz9q+6hmcFy6uaIDA6exRRss92+TtXxpN2EPnRTt
	RiwjUbioOk9WESgKRYfY7F4daliz94dWmIW2X2gPCHq/VOoQ75VI7TsOZjzRirIWa7irWFtoiTuWi
	y63kD+kszcXjAeiPPZuyc+ghBd1aONHk+h/cfQj8ScUSW8PP+yzCK0TFg8YGQmECUaZiZvu78tIjB
	cYhbu15RlHNBzBl+c2hAVL01eNzJqauKZplSa/GJQYzbg1S25JejAeKN/fz7vcSOIl8zSi1zvIemp
	duS0pzRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsJ9-0000000FmyS-0TeW;
	Thu, 24 Dec 2026 23:33:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsJ7-0000000FmyA-3TaZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 23:33:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 36B3640288;
	Thu, 24 Dec 2026 23:33:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AB471F000D9;
	Thu, 24 Dec 2026 23:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155193;
	bh=ZvM09TiSOn3W01OYRhL5piYyNnh0Fys1TrUDK9bJrgQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ElNn6qxA9K9oEHzOs2+f3fs4TKidgyFYbD2C6JgxJovrpYLFjHXZu4fqL3OODikq5
	 IO8hScctP5klHdywAmY5+gA31LfnGQ14ucWcWCTH3PU8MjFJ85gPeAg+P4JlsGwpBF
	 KvBdyfgFU4CskjoxwCKOjSa6E67gSgJg486DC7Io5bIHzzQn0CYm0tGQDZtD0BWAkv
	 EefLG8Wy015DqI1WEFZj509ZCzOWhlCqmhbzJ8QYWHI7rKi8QjvuZf/B+ZgJE5nR8T
	 DlAKB6h61e1TOTRlz33G0Hym/KrDZy0sfigDQlC56y1KPi7jfVXI1YK80ml3SZPVjn
	 2eXXB11w+c/FQ==
Subject: Re: [PATCH net-next 1/2] driver: soc: ti: k3-ringacc: expose maximum
 ring size common to all K3 SoCs
From: netdev-bot+sashiko@kernel.org
To: a-ray2@ti.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, nm@ti.com, ssantosh@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, s-vadapalli@ti.com, u-kumar1@ti.com,
 srk@ti.com, danishanwar@ti.com
Date: Thu, 24 Dec 2026 23:33:11 +0000
Message-ID: <179815519190.179043.10931678365663238372@kernel.org>
In-Reply-To: <20261221083115.2203565-2-a-ray2@ti.com>
References: <20261221083115.2203565-2-a-ray2@ti.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] soc: ti: k3-ringacc: K3_RING_SIZE_MAX uses min() instead of MIN()
- [Low] soc: ti: k3-ringacc: missing linux/bits.h and linux/minmax.h
  includes

--

> diff --git a/include/linux/soc/ti/k3-ringacc.h b/include/linux/soc/ti/k3-ringacc.h
> --- a/include/linux/soc/ti/k3-ringacc.h
> +++ b/include/linux/soc/ti/k3-ringacc.h
> @@ -85,6 +85,14 @@ struct k3_ring_cfg {
>  
>  #define K3_RINGACC_RING_ID_ANY (-1)
>  
> +/* Ring size fields, in number of elements */
> +#define K3_RINGACC_CFG_RING_SIZE_ELCNT_MASK	GENMASK(19, 0)
> +#define K3_DMARING_CFG_RING_SIZE_ELCNT_MASK	GENMASK(15, 0)
> +
> +/* Largest ring size supported by all ring types */
> +#define K3_RING_SIZE_MAX	min(K3_RINGACC_CFG_RING_SIZE_ELCNT_MASK, \
> +				    K3_DMARING_CFG_RING_SIZE_ELCNT_MASK)
> +
>  /**
>   * of_k3_ringacc_get_by_phandle - find a RA by phandle property
>   * @np: device node

[Severity: Low]
With this patch, the public header k3-ringacc.h uses GENMASK() for
K3_RINGACC_CFG_RING_SIZE_ELCNT_MASK and
K3_DMARING_CFG_RING_SIZE_ELCNT_MASK. It also uses min() for
K3_RING_SIZE_MAX.

The only include in this header is linux/types.h, which provides
neither of them. Any user that expands these macros therefore depends
on linux/bits.h and linux/minmax.h being pulled in by something else,
such as linux/kernel.h or linux/module.h. That holds for the current
users, but it is fragile. linux/dma/k3-udma-glue.h, for example, does
not bring in minmax.h either.

Could you add linux/bits.h and linux/minmax.h here so the header is
self-contained? minmax.h is needed whether this ends up using min()
or MIN().

[Severity: Low]
K3_RING_SIZE_MAX is built with min(), which expands through
__careful_cmp() and __careful_cmp_once() into a statement expression.
A statement expression is not an integer constant expression, and it
is not allowed at file scope.

So a consumer cannot use K3_RING_SIZE_MAX, or any limit derived from
it, in places like these:

- a static initializer
- an array bound or an enum
- a case label
- static_assert() or BUILD_BUG_ON()

Those are fairly natural places to put a maximum ring size.

Both operands are compile-time constants, which is exactly the case
MIN() in linux/minmax.h exists for. Callers that only evaluate the
macro inside a function work today. Still, it would be better not to
build that restriction into a new public API. Could you switch this
to MIN() so K3_RING_SIZE_MAX stays a proper constant?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221083115.2203565-1-a-ray2%40ti.com

