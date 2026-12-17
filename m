Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD185606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e8tbMOUU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCuQLz4z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CNSCCqEOClEHRKUTUmXWb7DPjVQdrdLj98lS6hZ8Aq8=; b=e8tbMOUUl2TcdHQsMrmzSmC5Nf
	WMb1m3grMRiVQEQobp76BMs2CnINzphZtEDGLRKPSy2L08nd+C2Ej+RimS3PV7B9M4iWmfvQ7iNHa
	JYvbA/pQUGAk2qIOGp9NHUMJrKH2AFX475a/u00T3BdB+en+4o7VzI78OmYvYKuJTLl+AhjO4/IuX
	HCmE1G2GhjOY7Cj8YZynOAVmZFaYkSCeK6qbPQ+4Hks8liHonAVE51ElK0UURmIVVl3aAD8VlTEkb
	LJB79P2fGr4pAzizmnFUAHD0ojkw8zKhp9eSVhgJpNWLcRIwN7KzaMfJIddIEIKVQNDBa4/FNECmE
	3u3owZbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG2V-000000003jf-3K8C;
	Thu, 17 Dec 2026 18:17:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG2C-000000003ZU-2W3j;
	Thu, 17 Dec 2026 18:17:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 853766175C;
	Thu, 17 Dec 2026 18:16:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 316231F000DB;
	Thu, 17 Dec 2026 18:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531415;
	bh=CNSCCqEOClEHRKUTUmXWb7DPjVQdrdLj98lS6hZ8Aq8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RCuQLz4zcnXxbKCP5R7iws43oR180/znhLcrRdFJazvhJJH3ubuoBCARr8ol5rct3
	 2lUUy9InnfDcSMS6HNhBTIm/0yOtG4zzES5ExKgWfLjEvVq9gKSPwWyKQvUvmfKBFx
	 U57ogYu4ZgS9MmBhMnogLiOrdksfdyiewvpvZznOMcEYy71J5UBcTNxramnASlbNlM
	 fGLsw3FT2UylbscDCxFKEMiZirbTYd8USnZhU5hKeZNTevAVzcXxVOtvnJoM+iFtpZ
	 XaXEmi9LNZR0O9BLZeMt7/tBhqFWutpilEBCmowKufPYj6lZkBgD06SpE0YZMHZMf/
	 WqAVPJ6ZUat9w==
Subject: Re: [PATCH RESEND net v10 10/10] can: rockchip_canfd: serialize
 timecounter timestamp conversion
From: netdev-bot+sashiko@kernel.org
To: 1579567540@qq.com
Cc: mkl@pengutronix.de, kernel@pengutronix.de, mailhol@kernel.org,
 heiko@sntech.de, socketcan@hartkopp.net, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 wg@grandegger.com, linux-can@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Date: Thu, 17 Dec 2026 18:16:53 +0000
Message-ID: <179753141375.3144.9802801215053634027@kernel.org>
In-Reply-To: <20261216-rockchip-canfd-restart-close-v10-10-5343c16241a2@qq.com>
References: <20261216-rockchip-canfd-restart-close-v10-10-5343c16241a2@qq.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The patch carries `Fixes: 4e1a18bab124` and a plain `Cc:
  stable@vger.kernel.org`, but it cannot build or work on top of…

--

can: rockchip_canfd: serialize timecounter timestamp conversion

This patch takes timestamp_lock around timecounter_cyc2time() in
rkcanfd_skb_set_timestamp(). The timestamp worker's timecounter_read()
can then no longer race with the RX, TX completion and error-frame
conversions. It also updates the comment on timestamp_lock in struct
rkcanfd_priv.

> diff --git a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
> index 7c7b95343aa8b..76d522ee972e7 100644
> --- a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
> +++ b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
> @@ -15,13 +15,16 @@ static u64 rkcanfd_timestamp_read(struct cyclecounter *cc)
>  	return rkcanfd_get_timestamp(priv);
>  }
>  
> -void rkcanfd_skb_set_timestamp(const struct rkcanfd_priv *priv,
> +void rkcanfd_skb_set_timestamp(struct rkcanfd_priv *priv,
>  			       struct sk_buff *skb, const u32 timestamp)
>  {
>  	struct skb_shared_hwtstamps *hwtstamps = skb_hwtstamps(skb);
> +	unsigned long flags;
>  	u64 ns;
>  
> +	spin_lock_irqsave(&priv->timestamp_lock, flags);
>  	ns = timecounter_cyc2time(&priv->tc, timestamp);
> +	spin_unlock_irqrestore(&priv->timestamp_lock, flags);

[Severity: Low]
Can this patch be backported on top of 4e1a18bab124 alone, as the tags
suggest?

The commit message has:

    Fixes: 4e1a18bab124 ("can: rockchip_canfd: add hardware timestamping support")
    Cc: stable@vger.kernel.org

However, 4e1a18bab124 does not have priv->timestamp_lock. The field,
its spin_lock_init() in rkcanfd_timestamp_work_init(), and the locking
around timecounter_read() in rkcanfd_timestamp_work() all come from the
previous patch in this series, "can: rockchip_canfd: prevent timestamp
work from rearming after bus-off". So does the locking around
timecounter_init() in rkcanfd_timestamp_start().

Without that patch, a backport would not build because
priv->timestamp_lock is undefined. If someone fixed the build by just
adding the lock, the worker would still never take it, so the race
would remain.

The commit message also says the conversion uses "the same lock as
timecounter_read() and timecounter_init()". That is only true once the
prerequisite is applied.

The prerequisite also carries Cc: stable and the same Fixes tag, so an
in-order stable pickup would normally get both patches. Could the stable
tag record the dependency anyway? Other CAN stable fixes do this with:

    Cc: stable@vger.kernel.org # depends on "can: rockchip_canfd: prevent timestamp work from rearming after bus-off"

>  
>  	hwtstamps->hwtstamp = ns_to_ktime(ns);
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2%40qq.com

