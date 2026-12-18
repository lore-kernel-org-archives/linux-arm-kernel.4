Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD68606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 20:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fLnOC+cq;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SMS/OJaz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ukPOtjuiyx9/7r4g5BevMN0+otakqwr0srhLeLX1uF4=; b=fLnOC+cqynz0zd
	gnQjvYFrcu5mty+ooix56qsNbu8rQAbRGg7j1YZhcALYkS4+qM6pXMTc9AozU0XAMV6b5J0X812+H
	MIN0ZphZCY26KN50Qg8bp2MZc0JukoAGTA4QxsLotoMMC4Lu7dphUitZ5nvZuNEyUADChlsh5Gsex
	KkaAx8RCnreOpd75YpvzF0zojVLaFJI6d2dyBVJM5odfHETyYD7rVzU4bVkm4j5iJrvA1ONxkhFcT
	mDsF38j+HipvayHl+KRV5ibrzNqQIqZOhmDGh97u6GvSHPNda6fcLGyO28RlfTp6FvJiRZ+fq4rgm
	LkdhWdp6IO5cPCmYJglQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeelE-00000003dwq-1Ohn;
	Fri, 18 Dec 2026 20:41:04 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeelC-00000003dwE-1w74
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 20:41:03 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c526cd606f0so366269866b.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 12:41:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797626459; cv=none;
        d=google.com; s=arc-20260327;
        b=k2a3ENtNJVMNIM6OcNEbfrTcuEp+dfeXSaMQd1qWlUcCRs+BJYWKNSY0ReAJE5ugko
         WswZHOAFdNmU5kmz3sV88UcBh6uYcXR5JA4k/ysM9fhoZ8jNAROasI+QqkYGT8TkELPT
         Gf673svF3xWUYoCOmU9CXN1jldf8ZUvbNNmQ0N+74HT30ICLEz9aFAhSE0utjodUDfEY
         Sq1xLDYvz3+laIf9R+kSLGuuATGTpKzG35IxesujDyz0Tym3dsGNLH0Zx4ixXAXIImDD
         EZQdfoBLHPH4pPDVyJ0jwcnLJLpoNJ8diq2Pd7xw2nNuhrNAvwW7gDUnC5/4kM1W4r9S
         2fjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ukPOtjuiyx9/7r4g5BevMN0+otakqwr0srhLeLX1uF4=;
        fh=Xw5TGAu0x344sAs9YVHuE+370Z2oePrwtoSXgHhbUUA=;
        b=R0DVFUnONjQ5xW36ZwwNBSJKV8LmVSWkHfgh20RAPhxMo/V13uNTTHxpFnAO1vuBWD
         zcZKcReb8LPLOBsrHbceboFd/kDC1sGshsvd1laBh9EGdRofMtY1YCt4Ex5ymXCvMSRI
         li3NoPuLczJLl0BTXKmwR4IVE+K50OlvZOBLP5/05GlrDPzP54wRsC+H0VU0b5QARLMT
         wZBI1b2aG7HtVlso67Q2o/dGX0c1tndjJyKZMVmAj+m4ZuIdGLTvsFUYAWPbor/jO5QC
         d0BMOntIjZCCac7nXIFBnsNoH+0xbymZTOj8B+GGGQn8Z6OZ2Fj1UiuaP8EMT/MoZvJ7
         ONTA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797626459; x=1798231259; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ukPOtjuiyx9/7r4g5BevMN0+otakqwr0srhLeLX1uF4=;
        b=SMS/OJazJ4KXiuY+6+vVYo+pqwkIFYVW8DFXW4wjnVna1JLg4EVNSw0rtgS6jrLUg+
         1t8WR5XpqSfyO+208HLsRgpEycLTiElgRhp5nwC7meuwVY8+3bchDy3Ugp7SKFZpQ7Qm
         Bi3foiZmz+YLZ/WOMJbaQHgUa1SWopJkJSeSrYlar2Mw6EEbAF+vIEnyeSWjKBTls3gr
         LepcGWyFpwmeVrYebutYvCkEBo4zHrArtxriPxismseOdvGll0lVQfnfs5a4LOlw8YfT
         F90P5bBEy2UbyXW/ZD3wfft5vsjQg6GTqWJKI/7GE0M9zE59NUji+pYY+rhSzRAKc4Jt
         Hogg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626459; x=1798231259;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ukPOtjuiyx9/7r4g5BevMN0+otakqwr0srhLeLX1uF4=;
        b=lWfdK1HxRgvPpJiaz6U/fOmJ6v219ENMLjKmUb6xWzLAU/VvN0XtFrO1N0WX6zTqtv
         TBWo+WojEXmCJD41QTQue1FvnhbIZ9u3ECTEWzMjmePlA/7m1kG/siEpeLo49smhV/x2
         4P0EhQWxHPSFpzaR+vcCDsBdW7DGUWukKa85tMX0T/R0LeexFoqavxvS/Ec+rDotT/Dq
         0sRkbeiqTwMk1eSVqxCjTjmXobf2/sEecF0QJ4VtFMPDame/yqlMcmJl2hYO7QLvmLaP
         N9dSCUoK5rIagiLpvX1GTjw8Zi2P+PTF4BkrKZcFf4AhBntcvwwhJ3Ll0Rv2e6hhCNu9
         ozzA==
X-Forwarded-Encrypted: i=1; AL+hErF0GltDdfc+81RM9UEDut7I+/PqwGH4g2JvRs4nzcyxaFveS9FsBmUlQ1y8P75+zxdVocs0JaSZWhIV/ZuCvNhD@lists.infradead.org
X-Gm-Message-State: AB4q+uFAwUF1zAZDdJuPul0GxLGjUK+pgDBvwqaDaLJJjctSyvTYJZ1k
	e+XBlMBxDhlWTzn0pxQ7CNeyVQb282rfAQSAQGyHEmwieJw+Fabb7GFEOlu+h5uGvnwDzMeM8T2
	C/AB/BcEJxCh+8qM3Rmq+RjdqlSFXNx2CgD66TAyl
X-Gm-Gg: AZFdTZfEBVEL+eKzJ2fpOCl5eBnQC26We+aWeYqecOWzgnnTGBwNbUIslxHMwvEj7fF
	vGcjOrinHENonrDOMp2yklc/wvOrnBW12Oy+Rta9HFIfl1HPVK0ZaFEDS1Mlqmo2yxzrIxKxOkc
	A3bmpfwiR8yujEFxmxI+OSIKFBRwAkDqDnpmsHwdaAbwRm1emXjEHbM7JqpXVbNKKHS4hKT5+Fu
	Pd7FMJJh5a6Gk3gZxlfKrNkkXlWk5swBXqK+0usu3vT3Trs3e2cm/gCD3v+iaYCJ8+85piZvBYP
	w/QQ/humJcbzK3OEqDZsafJuWhO3Q77UN9jaKZdSRhH3dLvOXrKPV66ZUuazYJ2n6aRh666euCq
	Y/IO/e4y8UIQwtMUedhpPZl+7nlMeWLLu4+8AHy5U0C5YUJc7eXDjLV2+MW0=
X-Received: by 2002:a17:906:d54d:b0:c55:9597:ce0 with SMTP id
 a640c23a62f3a-c56a3525c4cmr482539466b.12.1797626458753; Fri, 18 Dec 2026
 12:40:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218202953.3275-11-gsmecher@t0.technology> <20261218202953.3275-17-gsmecher@t0.technology>
In-Reply-To: <20261218202953.3275-17-gsmecher@t0.technology>
From: Joshua Washington <joshwash@google.com>
Date: Fri, 18 Dec 2026 12:40:45 -0800
X-Gm-Features: Aa3M54qdIF7fx0d8V-H2zA_N0CmSf-9iZ_qL1kn4ylGu54wzOKchSLAkl21lUu4
Message-ID: <CALuQH+WiGZtmxGAJfgr7duP9QFwOq1wDYZnmXUfzsH0VM7j0mA@mail.gmail.com>
Subject: Re: [PATCH net v3 6/9] gve: free the frame copy when XSK zero-copy
 XDP_TX fails
To: Graeme Smecher <gsmecher@t0.technology>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
	Harshitha Ramamurthy <hramamurthy@google.com>, Gerhard Engleder <gerhard@engleder-embedded.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Dima Ruinskiy <dima.ruinskiy@intel.com>, 
	Jacob Keller <jacob.e.keller@intel.com>, Jeroen de Borst <jeroendb@google.com>, 
	Kurt Kanzenbach <kurt@linutronix.de>, Praveen Kaligineedi <pkaligineedi@google.com>, 
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>, MD Danish Anwar <danishanwar@ti.com>, 
	Roger Quadros <rogerq@kernel.org>, Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Ankit Garg <nktgrg@google.com>, Jordan Rhee <jordanrhee@google.com>, 
	Philippe Schenker <philippe.schenker@impulsing.ch>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_124102_562881_9E15743A 
X-CRM114-Status: GOOD (  17.66  )
X-Spam-Score: -17.6 (-----------------)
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

On Fri, Dec 18, 2026 at 12:30=E2=80=AFPM Graeme Smecher <gsmecher@t0.techno=
logy> wrote:
>
> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
> and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
> copy is leaked. Free it.
>
> Compile-tested only.
>
> Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for=
 AF_XDP zero-copy")
> Cc: stable@vger.kernel.org
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> ---
>  drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/e=
thernet/google/gve/gve_rx_dqo.c
> index b4dbfb1ba39b0..d40aa660325ea 100644
> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> @@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, str=
uct gve_rx_ring *rx,
>         err =3D gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>         spin_unlock(&tx->dqo_tx.xdp_lock);
>
> +       /* With zero-copy, xdpf is a copy: free it */
> +       if (unlikely(err) && xdpf->mem_type =3D=3D MEM_TYPE_PAGE_ORDER0)

I think using the mem type here is a bit fragile. It is mostly
coincidence that DQ RDA uses MEM_TYPE_PAGE_POOL in the XDP_TX path
when XSK ZC is disabled. I see that using `rx->xsk_pool` directly has
its own problems, as pointed out by Sashiko in v1. I have some fixes
prepared for those synchronization issues, but for the time being,
perhaps a bool (e.g., is_zc) passed to gve_xdp_tx_dqo would be a bit
cleaner?

> +               xdp_return_frame(xdpf);
> +
>         return err;
>  }
>
> --
> 2.47.3
>


--=20

Joshua Washington | Software Engineer | joshwash@google.com | (414) 366-442=
3

