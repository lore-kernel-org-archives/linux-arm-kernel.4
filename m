Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B261606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 04:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sq8VMhlS;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=uptVE58c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g7+dof3Fhj7GchbSskjUTpdjEMb4fE3PqC65VcmK5gs=; b=sq8VMhlS683mm/
	TRIJMpa6JEEgRnoCM44ZTcYLq+39DSb7aBJWoAQ8fUUZ9CqvWpmzN7pIwJDzKDQgKZhChDl/GjAuV
	o1bd61nI241BY3ZotPWzf0u5dkhVYV3jHn8xIaVIfM0S1h7C7UfgWRfTA4YeGQnsji1RULMyVI8zX
	7i+eUHZuCaypzbQuGarg2pPgR2dLCDoCupjE1zWAfd/3lNeQVce8tBa4Uq8sNfYQ+sXl4wDtSKSKP
	f3Dpszlgm9YnCBkxk4/S6DONlx1KZ+GAPvppBT9651kJtwt3dkdc0ybZE75Mzh6iDG9+yN78JLPnj
	Ouh1WdSBPcTspU/jBapg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJTk-0000000Gz49-3s6d;
	Sat, 26 Dec 2026 04:34:00 +0000
Received: from out162-62-58-69.mail.qq.com ([162.62.58.69])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJTg-0000000Gz3c-3zxa;
	Sat, 26 Dec 2026 04:33:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798259629;
	bh=g7+dof3Fhj7GchbSskjUTpdjEMb4fE3PqC65VcmK5gs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=uptVE58cnFU50RDYEwsfp6CN935Ry0xdgkmW+P3rLpsuXgFUcxmlUA8wZxaTNngMG
	 LiUEcLMBSOlPf7ogY+dmgvkQj/npyV2r3u/Avu4hJ5vWQYpm8cfUA0V5JmWHQGa3GA
	 7Ql/LIWBWwBmLsyCg1hVYL1YgVV8QarfW3U5JnzA=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 86EA3041; Sat, 26 Dec 2026 12:33:46 +0800
X-QQ-mid: xmsmtpt1798259626tw8n6kl5j
Message-ID: <tencent_660D88991E79098FC13A759ACFFFBBDC640A@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5Q0zt4vu2FmvheN2gZo/E8TVnQIuv0sMjyGKAK5asn7+9fjim7O
	 JsLG7DguX/V74PoR5HJAmIQbGZjzPcGbWjo+wq8z9ZMWesCR2+5pkf74gTdMZiSRSF3/4hF2LYkq
	 3eFCrq8TQy8Xy46MbcO5qklZ8Po6RypsPK714iKTB/soObEsEigCRObaSEKVCIsqDme/tNtz1HNV
	 Ns+hbjs9zW6e54x8zzNUlC9c33FaGQtK4XL00Loi2tFGNCjavL+EjpRUTedjlLO5XvisS6GAGdHp
	 BOX0YXXqm2zXCwnA5ls969ncynOfsrdHpQbDKPGAwvaWl896r+rz26ubViva/M3CPJc32DeexgtA
	 CgPt6BjGfwFayH3WS+kSGhpDCwNH8Kv4Zt3hx0uCZx1mMqZX+R6366p1LayhDUQL0GhhWRbbvhIc
	 Ue7cHPc2gF1luqjHxqzT3vByEJhkmGjbgzop14HuEgA9J5gTipEcM65+mVItNPmNSe0VTctuUOt0
	 EADdfLcYyCIceubZ+CmnnoDwJUzHSZetQ3eNsaaioh+Z2n1GWr5ta1JLk4UQvQz2r2ydV0uirzGi
	 iyAr81BQAQ6ydQsTzSxfYee7Z+kCoizj2xidOIHAFvBZK+PzIB9zQBylKjBpcvjdJkxxixE1RsLB
	 1+FDnfq9ossuCCIGT3ckX5qaDBceJ28EzAEXGtUUV18s/ON1qok/nK6BNpl1MKVSi96Rgt77x/sD
	 5JGGRwnPCpbnIU94Yp95zA1FyfMqd4BTaj9qMZpnFrySVtbvMTjc1pXTZFsqlKim7q789XKp9HzL
	 1McICBpduYl+TOXjM9gNBGaWOc0g3finBzzz+LpDDqf4iik3JATfLH4zL2fglv0I9vbEpC39fWpv
	 SlQo08EBEtmq2O2TIyL/eRUxcrJk27/4G2MufpUnQ35uPKN0HyUIQymYzUUJDZYNBKnSwGpszDqg
	 i8ofPW6VHjxQl5m5/CpT1VrlNP0TqOPbgT/mBpFAQkhhAaz2aMSLmPF0+IzL2ocTanb4B/BtLxN+
	 NnQu2xZZF1cN7sxARMIdCi8fzU+QTNPU2dnUwt2NH2mH+7fdj4TwI/fhUBPJ9aQNCW81b6yzPQ7Y
	 oak17Rj8NkWDjZCLRAh2UFfjaHHA==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-USESPAMBG: true
Date: Sat, 26 Dec 2026 12:33:46 +0800
X-OQ-MSGID: <d05772805adafbcbb56e9c8d60649ffc@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Shengfei Xu <xsf@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, Alexey Charkov <alchark@flipper.net>, linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806 LDOs
In-Reply-To: <ay8B7eWYmNs_wHuF@saturn>
References: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com> <ay8B7eWYmNs_wHuF@saturn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_203357_569521_47F5F631 
X-CRM114-Status: GOOD (  10.06  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 12:59:14AM +0100, Sebastian Reichel wrote:
> Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
>
> FWIW the unintended bypass for unused-regulator cleanup means that
> this might uncover some bugs, see e.g.:
>
> https://lore.kernel.org/linux-rockchip/20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net/
>
> It might be a good idea to explicitly not backport it to stable
> for that reason.

Hi Sebastian,

Thanks for the review and the pointer to the RK3576 HDMI supplies case.
That makes complete sense -- now that regulator_late_cleanup() can
actually disable unused RK806 LDOs, backporting to stable risks exposing
boards with missing DT supply references.

Mark, would you prefer a v2 dropping Cc: stable@vger.kernel.org (with
Sebastian's Reviewed-by added), or would you rather drop the Cc: stable
tag when applying?

Best regards,
Ruiqi


