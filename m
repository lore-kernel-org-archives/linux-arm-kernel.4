Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD157606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 17:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I+6VRSmX;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FsQP7L82
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MfFfK90DVWZUKw1VaVUlvZC8aSki+llQRLLgGi356rU=; b=I+6VRSmXXaeAdZ2hZSR7RMkCOh
	v4eeV/iHOT6ti+xILf0NAnKGSDvGVk3y5RnSnHvRvAi5G4TDzgYMss8PAN/IhGy15juBoMiyB5Akh
	pa26JuGjISNOVv+7F0KPcJ2Miy18kCTDJoaQ7GmeWAMRc/QdBrwHHxrAmR10rEWduf7Y0cHN1ZHvO
	paEGlOMkeQaH/TvTanraZMyiofr700Mo7BEWkghSxyvDfNuJQKgoY1hXx6w3qNxFYNvyzI0i4+OFy
	/ISX7L5qAbsgjV3+GlM6Yu4q+/Oow9xUIBcD86D+qC14MErgHy3Nc3fqzk/cINROso7J90YVmcH7J
	9RaAOcRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xix72-000000066Zo-15KL;
	Wed, 30 Dec 2026 17:05:20 +0000
Received: from mail-ua1-x946.google.com ([2607:f8b0:4864:20::946])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xix6z-000000066ZT-1nXl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 17:05:19 +0000
Received: by mail-ua1-x946.google.com with SMTP id a1e0cc1a2514c-9a1868f1d81so350559241.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 09:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798650315; x=1799255115; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MfFfK90DVWZUKw1VaVUlvZC8aSki+llQRLLgGi356rU=;
        b=FsQP7L82TQkt0e84Xec157RTUwI9ipXM0Pw9xXIc/QnCC90KJc3BSSyKf2op/cczum
         fy3LpLAHBciubiVb+lLZ7DTeOt9Qe5T+cg5Ea3nlWDACN2ikcNdvX+hQ+Sw1oWdLsQJA
         s7k4i1//ZvNgFNl1qtwN/M5wzt429m5bPMhFHeCYwXRzJfRYQpp7bDiKIWoqtYQd6B+O
         LQ2vtgDSi0WUrLk+Z9NmlH6t1bPGCPDsgDIWA5ttQACg452wN9F3g8r1+KxpxckzL1Zc
         UT5PvxfwKDvd7xzC4l74wCKVL9RZEaziwmHbsBjSzzsA2G07hSu/AJS58lb+qN84eNTV
         0vtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650315; x=1799255115;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MfFfK90DVWZUKw1VaVUlvZC8aSki+llQRLLgGi356rU=;
        b=ZGQckTx2BQZb+2pHBVIk5QED5l2vW5VAxtrHdzsmgGG5bupXO3phBaHdOculVgf5KZ
         GqdE09TjHaj4XVh5ZJ962GmX5AkQd4DlfE0T4U18SjzM1sI0C9WlJFc2niBl5ve/dLp6
         BxfI5PMt5D8oJI8TD8RjvqmTVSZzSbGTClpjee69bZbDXpHtKohfgKr0nAZVNH9drUdD
         uupMn4/x2qcP9jnrSkJzqltvu3ENOxhh5QTPh59jXj3l/T2sCqrhcPQWlS/60ZKmZD16
         GtXtY4sI5DUjujlKtJE9djhnpnnZVRSttHgD8tez6LaC3aI8VZ+sOittM9PeAFwLtzE4
         vLEQ==
X-Forwarded-Encrypted: i=1; AL+hErGUj5fYcMH6HSdl6ENtUNx9T6FYpFwsePZsp7psUgYE/AbNSO4BsQFC1oknRY+OKC0T5gBeMyaPQQj7Wie4Gs+v@lists.infradead.org
X-Gm-Message-State: AB4q+uHxCs+PKL6G4+ToVKRbFQkrDV0huxs0B7ln+mI/0Uy9svg/ttV0
	ngYbDri5URFA4YJ2e5fUZw22Mu/BgxgiLebOFGWx/ep0x2kXTXa1aHv4rdDKw7bTWON9TTMx5py
	IF3zKgdo6yg==
X-Received: from qvt15.prod.google.com ([2002:a05:6214:dcf:b0:926:7dad:921])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6102:158a:b0:7a7:19aa:f0d8
 with SMTP id ada2fe7eead31-7ddc0122a28mr6063660137.37.1798650314801; Wed, 30
 Dec 2026 09:05:14 -0800 (PST)
Date: Wed, 30 Dec 2026 12:05:14 -0500
In-Reply-To: <179790800856.243262.15888685908242976674@whu.edu.cn>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <179790800856.243262.15888685908242976674@whu.edu.cn>
Message-ID: <willemb.9cf051a33cbe@google.com>
Subject: Re: [PATCH] net: ti: icss-iep: avoid deadlock when cancelling cap_cmp work
From: Willem de Bruijn <willemb@google.com>
To: Keqin Zhang <2024302183046@whu.edu.cn>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Richard Cochran <richardcochran@gmail.com>
Cc: MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_090517_509538_DAA3BA99 
X-CRM114-Status: GOOD (  15.17  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Keqin Zhang wrote:
> icss_iep_pps_enable(iep, 0) holds iep->ptp_clk_mutex while calling
> cancel_work_sync(&iep->work). Meanwhile, icss_iep_cap_cmp_work()
> acquires iep->ptp_clk_mutex, deadlocking when PPS is disabled while
> the work item is pending or running.
> 
> Add iep->enable_lock (ordered before iep->ptp_clk_mutex) to serialize
> icss_iep_pps_enable() and icss_iep_perout_enable(), drop
> iep->ptp_clk_mutex before calling synchronize_irq(iep->cap_cmp_irq) and
> cancel_work_sync(&iep->work) when disabling PPS or perout so in-flight
> IRQs cannot re-arm the work item, and skip hardware/PTP updates in
> icss_iep_cap_cmp_work() if neither PPS nor perout is enabled or
> iep->ptp_clock is NULL.
> 
> Fixes: f18ad402cd8b ("net: ti: icss-iep: Enable compare events")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
> ---
> Hi maintainers,
> 
> I noticed this potential deadlock while reviewing the code paths on
> v7.4-rc4 and would appreciate your review on this minimal fix.  Please
> let me know if you prefer a different locking order or any adjustments
> to the commit message or Fixes tag.

Thanks for the patch.

The new mutex should not be needed. The PTP core already provides that
outer serialization via ptp->pincfg_mux. The only caller without out,
icss_iep_exit(), runs after ptp_clock_unregister().

Aside from that the patch LGTM. Can you review the above and respin.

If possible I would have asked for a lockdep_is_held annotation to
document the contract. But that is not feasible for this pincfg_mux.
It's fine to have it at least in the git commit.

pw-bot: cr

