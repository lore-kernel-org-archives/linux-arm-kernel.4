Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80D0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 02:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qqB4SiWd;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dJEGAzxb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2v2PfINDQ8tJVyv60+dWBRlzTmQfEYa9OrYckRDr3ow=; b=qqB4SiWdSCsx78t3QjseBSd8lw
	jgd5MXStQuTeMv9nw+ZInUUIrpi0MBGhI443Ir+HEdy8T2S32+CwnfTxxDJJLQkgZM97tF95cN+Vu
	CmBeAClxa0CGL1edBGCwc2QMx9JmHQnikevUz4+ZaH5Sgc4peojqjffagmImZWPhhqR4pHPQRStC4
	APQH0spwc08f91ctg7AsXe5hheU0yo/eBsXirNArNVDhFcWrwXy/FHg0EX+2h7v5XGO7Td99aQeE1
	NKdb/mLMkq/1xCGQ09WeILDOKYxiK+NVZYopg9D2rWEAQWVqm9PaVrFsCLmGUb4nT632Tuo5Wff4j
	lvv2GErg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqfg-0000000H7t2-0KNe;
	Fri, 11 Dec 2026 02:47:44 +0000
Received: from mail-qv1-xf46.google.com ([2607:f8b0:4864:20::f46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqfc-0000000H7sW-2f9q
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 02:47:42 +0000
Received: by mail-qv1-xf46.google.com with SMTP id 6a1803df08f44-92109408212so7715156d6.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796957258; x=1797562058; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2v2PfINDQ8tJVyv60+dWBRlzTmQfEYa9OrYckRDr3ow=;
        b=dJEGAzxbN9wSjD7U1xFizXg8XgEOEMrjkCT7LO6bg6sXS6J0cDX4xnQEryPo3OhdHk
         Pp5+vEbvvI479FNMp+JPRMk6Co1Zc1hmEfEYTmqk1hsweTewXwgxz3hhgV13Yty1ibth
         moSYIY9lcEX5CDKjcd7HIFwCwiScG7fBeYt3J9qhVHXvY731XbYOLWK+PGLG/6Qr3i/y
         Iy/2ghPvgEVPHoEWRek8FnAJex6ihZrc1ptA/pyl6OBi9C1LaD6PdonEltE0v0ruR74Y
         Y4Y1XoWABfaCrEQIt1NCH2YiT8XTUTbia+rdAlCz/ya8R64B5j5FIZLH1V/Fs+7dwnoF
         566A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957258; x=1797562058;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2v2PfINDQ8tJVyv60+dWBRlzTmQfEYa9OrYckRDr3ow=;
        b=Fx4D/RCYq9c/D/K5bw3OX8l47i803cdfbp4RtA0SUBmqEFdrpVZ/YqtD9yDpF7X8nU
         TDNx7iubjbUx6ZC2EDCWAlx/3XWI9Yu1G7DO/MoeHffqtlxJI9RTmZe5qnaYNCLKe6z9
         CtZU6GTk5IgHHjKBhXcr/Twdm4sZLnfMxtNPAXU70eY05FPsp151nMRBSJ3jZGS1U4JT
         rKa3r3AVno1MJBtjkQYu5Zq4u07qP5YlbcdSOFuT+k8mcFU/02eGZy6lSU2BYfnYH6lA
         evcxgAl0c71xh3w2JmFRdO11kwHazdD1VBxUWa3WC9SOWj0tVWUeWxTdJ8FKYcF/TSxU
         Mwjg==
X-Forwarded-Encrypted: i=1; AL+hErEsGSwV5n98icVxTS4Mne4aY+YlAVEHOdxIW3bGu9fC4bpap+PCO4fp6D7uLby8gA66eTtTeAiJJMT9DsKZNMeF@lists.infradead.org
X-Gm-Message-State: AB4q+uGKT5iWq+MW5tyKnlUFhelDZj9WWnMmVPxThkVU6szFRfgw6hsJ
	PEfqVJDZbWFBiaYFAYYDpUSSgg4py+XHhYq0QbVZXbGa1oBfiwXJOyvqqu/C/hJSxOJDvBtV5hs
	Bf2h6851P8g==
X-Received: from qvbmu18.prod.google.com ([2002:a05:6214:3292:b0:921:c527:e9f9])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:419c:b0:921:6595:a2c6
 with SMTP id 6a1803df08f44-923e52d70b1mr16539696d6.21.1796957258127; Thu, 10
 Dec 2026 18:47:38 -0800 (PST)
Date: Thu, 10 Dec 2026 21:47:37 -0500
In-Reply-To: <20261204-stmmac-rx-mb-v14-1-5506796fd39e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com> <20261204-stmmac-rx-mb-v14-1-5506796fd39e@oss.qualcomm.com>
Message-ID: <willemb.16ee6251f9e7@google.com>
Subject: Re: [PATCH net-next v14 1/5] net: stmmac: selftests: Prevent RXC from
 being disabled in LPI
From: Willem de Bruijn <willemb@google.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Jose Abreu <Jose.Abreu@synopsys.com>, 
	Ong Boon Leong <boon.leong.ong@intel.com>, Simon Horman <horms@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Matthew Gerlach <matthew.gerlach@altera.com>, Boon Khai Ng <boon.khai.ng@altera.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	bpf@vger.kernel.org, Peilin He <he.peilin@zte.com.cn>
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_184740_714270_5CA84A14 
X-CRM114-Status: GOOD (  20.26  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-24.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lorenzo Bianconi wrote:
> From: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> RXC is critical to the RX path and some register banks in stmmac, so
> it is blocked from being disabled in LPI when we know we're going
> to need that clock.
> 
> During selftests, we're in MAC loopback so the PHY may enter LPI and
> stop its RXC. This will prevent the RX path from properly receiving
> the looped-back packets, hence failing the selftests.
> 
> As NETIF_F_VLAN_FEATURES may be empty on some platforms once the
> software VLAN stripping is removed, the phylink config attribute
> 'eee_rx_clk_stop_enable' may no longer be unconditionally set to
> false, hence allowing RXC to be disabled during LPI on platforms
> that don't have any VLAN features. This is already the case for
> CONFIG_VLAN_8021Q=n builds.
> 
> Fixes: 091810dbded9 ("net: stmmac: Introduce selftests support")
> Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Signed-off-by: Peilin He <he.peilin@zte.com.cn>

This lacks your Signed-off-by.

> ---
>  drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> index df696e2c1528..41a8493cf9dd 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> @@ -1940,12 +1940,14 @@ void stmmac_selftest_run(struct net_device *dev,
>  		return;
>  	}
>  
> +	phylink_rx_clk_stop_block(priv->phylink);
>  	for (i = 0; i < count; i++) {
>  		ret = stmmac_selftests[i].fn(priv);
>  		if (ret && (ret != -EOPNOTSUPP))
>  			etest->flags |= ETH_TEST_FL_FAILED;
>  		buf[i] = ret;
>  	}
> +	phylink_rx_clk_stop_unblock(priv->phylink);
>  
>  	stmmac_set_mac_loopback(priv, priv->ioaddr, false);
>  }
> 
> -- 
> 2.56.1
> 



